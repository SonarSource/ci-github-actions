#!/bin/bash
# Sync the public part of a private repository to its public mirror with Copybara.
#
# The private side is read from the local checkout: the GitHub URLs of this repository in the Copybara config, found by
# repository ID whatever their owner or name, are rewritten to the checkout with git `insteadOf`. The private repository needs no extra token, and the same
# config works whether both repositories are in the same GitHub organization or not. The GitHub token is only used for the public mirror, and all git settings
# live in a temporary config for this run.
#
# Required environment variables (must be explicitly provided):
# - GITHUB_TOKEN: GitHub token with contents and workflows write access to the public mirror
# - GH_TOKEN: GitHub token of the job, used to resolve the repository URLs of the Copybara config
# - COPYBARA_CONFIG: Path to the Copybara configuration, relative to the checkout (e.g. .github/copybara/copy.bara.sky)
# - COPYBARA_WORKFLOW: Name of the Copybara workflow to run (e.g. default)
# - COPYBARA_JAR: Path to the Copybara deploy jar, installed and checksum-verified by mise
# - JAVA_HOME: Java 25+ installation used to run Copybara
#
# GitHub Actions auto-provided:
# - GITHUB_REPOSITORY: Repository name (e.g. Sonar-Private/sonar-dummy-maven-enterprise)
# - GITHUB_REPOSITORY_ID: Repository ID, unchanged by transfers and renames
# - GITHUB_OUTPUT: Path to the step outputs file
# - RUNNER_TEMP: Path to a temporary directory on the runner
#
# Optional user customization:
# - SOURCE_PATH: Path of the private repository checkout (default: current directory)
# - COPYBARA_OPTIONS: Extra Copybara options (e.g. "--force --last-rev <sha>")

# shellcheck source-path=SCRIPTDIR

set -euo pipefail

: "${GITHUB_TOKEN:?}" "${COPYBARA_CONFIG:?}" "${COPYBARA_WORKFLOW:?}" "${JAVA_HOME:?}"
: "${COPYBARA_JAR:?}"
: "${GH_TOKEN:?}" "${GITHUB_REPOSITORY:?}" "${GITHUB_REPOSITORY_ID:?}" "${GITHUB_OUTPUT:?}" "${RUNNER_TEMP:?}"
: "${SOURCE_PATH:=.}" "${COPYBARA_OPTIONS:=}"

readonly COPYBARA_NO_OP_EXIT_CODE=4

# Print the ID of the repository of a GitHub URL, e.g. https://github.com/SonarSource/sonar-iac.git -> 1234, or nothing if
# the job token cannot see it (HTTP 404, e.g. a private repository of another organization). Any other API error fails.
# The GitHub API follows transfers and renames, so an old URL gives the current repository.
repository_id_of() {
  local owner_and_repo="${1#https://github.com/}" output
  owner_and_repo="${owner_and_repo%.git}"
  if output="$(gh api "repos/${owner_and_repo}" --jq .id 2>&1)"; then
    echo "$output"
  elif [[ "$output" != *"HTTP 404"* ]]; then
    echo "::error::Cannot resolve $1 with the GitHub API: $output" >&2
    return 1
  fi
}

# Print the GitHub URLs of the Copybara config that point to this repository, compared by repository ID: the URL from
# before a transfer to Sonar-Private matches, the public mirror does not.
config_origin_urls() {
  local url repository_id
  while IFS= read -r url; do
    repository_id="$(repository_id_of "$url")" || return 1
    if [[ "$repository_id" == "$GITHUB_REPOSITORY_ID" ]]; then
      echo "$url"
    fi
  done < <(grep -oE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' "$SOURCE_PATH/$COPYBARA_CONFIG" | sort -u)
}

check_origin_urls() {
  local origin_urls="$1"
  if [[ -z "$origin_urls" ]]; then
    echo "::error::No URL of $GITHUB_REPOSITORY (repository ID $GITHUB_REPOSITORY_ID) found in $COPYBARA_CONFIG."
    return 1
  fi
}

# actions/checkout only creates the triggering branch under refs/heads: create the other branches from their
# remote-tracking refs, so the Copybara origin can resolve the branch of its `ref`.
create_local_branches() {
  local branch
  while IFS= read -r branch; do
    [[ "$branch" == "HEAD" ]] && continue
    git -C "$SOURCE_PATH" show-ref --verify --quiet "refs/heads/$branch" ||
      git -C "$SOURCE_PATH" update-ref "refs/heads/$branch" "refs/remotes/origin/$branch"
  done < <(git -C "$SOURCE_PATH" for-each-ref --format='%(refname:lstrip=3)' refs/remotes/origin/)
}

configure_git() {
  local work_dir="$1" origin_urls="$2" source_dir url
  source_dir="$(cd "$SOURCE_PATH" && pwd)"
  export GIT_CONFIG_GLOBAL="$work_dir/gitconfig"
  git config --global user.name sonartech
  git config --global user.email sonartech@sonarsource.com
  printf 'https://x-access-token:%s@github.com\n' "$GITHUB_TOKEN" > "$work_dir/git-credentials"
  chmod 600 "$work_dir/git-credentials"
  git config --global credential.helper "store --file=$work_dir/git-credentials"
  while IFS= read -r url; do
    git config --global --add "url.file://${source_dir}.insteadOf" "$url"
  done <<< "$origin_urls"
}

run_copybara() {
  local jar="$1" credentials="$2" status=0
  local -a options=()
  read -r -d '' -a options <<< "$COPYBARA_OPTIONS" || true
  (cd "$SOURCE_PATH" && "$JAVA_HOME/bin/java" -jar "$jar" migrate "$COPYBARA_CONFIG" "$COPYBARA_WORKFLOW" \
    --git-credential-helper-store-file="$credentials" "${options[@]}") || status=$?
  if [[ $status -eq 0 ]]; then
    echo "changed=true" >> "$GITHUB_OUTPUT"
  elif [[ $status -eq $COPYBARA_NO_OP_EXIT_CODE ]]; then
    echo "Copybara found no change to sync to the public repository."
    echo "changed=false" >> "$GITHUB_OUTPUT"
  else
    echo "::error::Copybara failed with exit code $status."
    return "$status"
  fi
}

main() {
  local work_dir origin_urls
  origin_urls="$(config_origin_urls)"
  check_origin_urls "$origin_urls"
  echo "Reading ${origin_urls//$'\n'/ } from the local checkout."
  create_local_branches
  work_dir="$(mktemp -d "$RUNNER_TEMP/public-sync.XXXXXX")"
  # shellcheck disable=SC2064
  trap "rm -rf '$work_dir'" EXIT
  configure_git "$work_dir" "$origin_urls"
  run_copybara "$COPYBARA_JAR" "$work_dir/git-credentials"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
