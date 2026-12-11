#!/bin/bash
# Build script for SonarSource Poetry projects.
# Supports building, testing, SonarQube analysis, and JFrog Artifactory deployment.
#
# Required inputs (must be explicitly provided):
# - BUILD_NUMBER: Build number for versioning
# - ARTIFACTORY_URL: URL to Artifactory repository
# - ARTIFACTORY_DEPLOY_REPO: Deployment repository name
# - ARTIFACTORY_DEPLOY_ACCESS_TOKEN: Access token to deploy to the repository
# - DEFAULT_BRANCH: Default branch name (e.g. main)
# - PULL_REQUEST: Pull request number (e.g. 1234) or empty string
# - SONAR_PLATFORM: SonarQube primary platform (next, sqc-eu, sqc-us, or none). Use 'none' to skip sonar scans.
# - NEXT_URL: URL of SonarQube server for next platform
# - NEXT_TOKEN: Access token to send analysis reports to SonarQube for next platform
# - SQC_US_TOKEN: Access token to send analysis reports to SonarQube for sqc-us platform
# - SQC_EU_TOKEN: Access token to send analysis reports to SonarQube for sqc-eu platform
# - RUN_SHADOW_SCANS: If true, run sonar scanner on all 3 platforms. If false, run on the platform provided by SONAR_PLATFORM.
#     When enabled, SONAR_PLATFORM is ignored.
#
# GitHub Actions auto-provided:
# - GITHUB_REF_NAME: Git branch name
# - GITHUB_SHA: Git commit SHA
# - GITHUB_REPOSITORY: Repository name (e.g. sonarsource/sonar-dummy-poetry)
# - GITHUB_RUN_ID: GitHub Actions run ID
# - GITHUB_EVENT_NAME: Event name (e.g. push, pull_request)
# - GITHUB_EVENT_PATH: Path to the event webhook payload file
# - GITHUB_ENV: Path to GitHub Actions environment file
# - GITHUB_OUTPUT: Path to GitHub Actions output file
# - GITHUB_BASE_REF: Base branch for pull requests (only during pull_request events)
#
# Optional user customization:
# - DEPLOY: Whether to deploy (default: true)
# - DEPLOY_PULL_REQUEST: Whether to deploy pull request artifacts (default: false)
#
# Auto-derived by script:
# - PROJECT: Project name derived from GITHUB_REPOSITORY
# shellcheck source-path=SCRIPTDIR

set -euo pipefail

# shellcheck source=../shared/common-functions.sh
source "$(dirname "${BASH_SOURCE[0]}")/../shared/common-functions.sh"

: "${ARTIFACTORY_URL:?}" "${RUN_SHADOW_SCANS:?}"
: "${ARTIFACTORY_DEPLOY_REPO:?}" "${DEPLOY_PULL_REQUEST:=false}"
: "${GITHUB_REF_NAME:?}" "${BUILD_NUMBER:?}" "${GITHUB_REPOSITORY:?}" "${GITHUB_EVENT_NAME:?}" "${GITHUB_EVENT_PATH:?}"
: "${PULL_REQUEST?}" "${DEFAULT_BRANCH:?}" "${GITHUB_ENV:?}" "${GITHUB_OUTPUT:?}" "${GITHUB_SHA:?}" "${GITHUB_RUN_ID:?}"
if [[ "${DEPLOY:=true}" != "false" && "$RUN_SHADOW_SCANS" != "true" ]]; then
  : "${ARTIFACTORY_DEPLOY_ACCESS_TOKEN:?}"
fi
require_sonar_env
export DEPLOY DEPLOY_PULL_REQUEST

# Unshallow and fetch all commit history for SonarQube analysis and issue assignment
git_fetch_unshallow() {
  if [[ "$SONAR_PLATFORM" = "none" && "$RUN_SHADOW_SCANS" != "true" ]]; then
    echo "Skipping git fetch (sonar analysis disabled)"
    return 0
  fi

  if git rev-parse --is-shallow-repository --quiet >/dev/null 2>&1; then
    echo "Fetch Git references for SonarQube analysis..."
    git fetch --unshallow || true # Ignore errors like "fatal: --unshallow on a complete repository does not make sense"
  elif [[ -n "${GITHUB_BASE_REF:-}" ]]; then
    echo "Fetch ${GITHUB_BASE_REF} for SonarQube analysis..."
    git fetch origin "${GITHUB_BASE_REF}"
  fi
}

set_sonar_platform_vars() {
  local platform="$1"

  # TODO: The SONAR_REGION variable can be removed once SCANPY-203 is fixed

  case "$platform" in
    "next")
      export SONAR_HOST_URL="$NEXT_URL"
      export SONAR_TOKEN="$NEXT_TOKEN"
      export SONAR_REGION=""
      ;;
    "sqc-us")
      unset SONAR_HOST_URL
      export SONAR_TOKEN="$SQC_US_TOKEN"
      export SONAR_REGION="us"
      ;;
    "sqc-eu")
      unset SONAR_HOST_URL
      export SONAR_TOKEN="$SQC_EU_TOKEN"
      export SONAR_REGION=""
      ;;
    "none")
      echo "Sonar analysis disabled (platform: none)"
      return 0
      ;;
    *)
      echo "::error title=Invalid Sonar platform::Unknown sonar platform '$platform'. Expected: next, sqc-us, sqc-eu, or none" >&2
      return 1
      ;;
  esac

  echo "Using Sonar platform: $platform (URL: ${SONAR_HOST_URL:-default})"
}

run_sonar_scanner() {
    local additional_params=("$@")
    local location_args=()
    if [[ -n "${SONAR_HOST_URL:-}" ]]; then
        location_args+=("-Dsonar.host.url=${SONAR_HOST_URL}")
    fi
    if [[ -n "${SONAR_REGION:-}" ]]; then
        location_args+=("-Dsonar.region=${SONAR_REGION}")
    fi

    # Install pysonar into Poetry's virtual environment without modifying project files
    poetry run pip install pysonar
    echo "Poetry command: poetry run pysonar ..." \
        "${location_args[@]+${location_args[@]}}" \
        "-Dsonar.analysis.buildNumber=${BUILD_NUMBER}" \
        "-Dsonar.analysis.pipeline=${GITHUB_RUN_ID}" \
        "-Dsonar.analysis.repository=${GITHUB_REPOSITORY}" \
        "${additional_params[@]+${additional_params[@]}}"
    poetry run pysonar \
        "${location_args[@]+${location_args[@]}}" \
        -Dsonar.token="${SONAR_TOKEN}" \
        -Dsonar.analysis.buildNumber="${BUILD_NUMBER}" \
        -Dsonar.analysis.pipeline="${GITHUB_RUN_ID}" \
        -Dsonar.analysis.repository="${GITHUB_REPOSITORY}" \
        "${additional_params[@]+${additional_params[@]}}"
}

run_sonar_analysis() {
  local sonar_args=("$@")
  echo "run_sonar_analysis()"
  if [[ "${RUN_SHADOW_SCANS}" = "true" ]]; then
      echo "=== Running Sonar analysis on all platforms (shadow scan enabled) ==="
      local platforms=("${SONAR_PLATFORMS[@]}")

      for platform in "${platforms[@]}"; do
          echo "::group::Sonar analysis on $platform"
          echo "--- ORCHESTRATOR: Analyzing with platform: $platform ---"
          set_sonar_platform_vars "$platform"
          run_sonar_scanner "${sonar_args[@]+${sonar_args[@]}}"
          echo "::endgroup::"
      done

      echo "=== Completed Sonar analysis on all platforms ==="
  else
      if [[ "$SONAR_PLATFORM" = "none" ]]; then
          echo "=== Sonar platform set to 'none'. Skipping Sonar analysis."
          return 0
      fi
      echo "=== Running Sonar analysis on selected platform: $SONAR_PLATFORM ==="
      echo "::group::Sonar analysis on $SONAR_PLATFORM"
      set_sonar_platform_vars "$SONAR_PLATFORM"
      run_sonar_scanner "${sonar_args[@]+${sonar_args[@]}}"
      echo "::endgroup::"
  fi
}

# FIXME BUILD-8337? this is similar to source github-env <BUILD|BUILD-PRIVATE>
set_build_env() {
  export PROJECT=${GITHUB_REPOSITORY#*/}
  echo "PROJECT: $PROJECT"
  git_fetch_unshallow
}

# Determine build configuration based on branch type
get_build_config() {
  local enable_sonar enable_deploy
  local sonar_args=()

  if is_default_branch && ! is_pull_request; then
    echo "======= Building main branch ======="

    enable_sonar=true
    enable_deploy=true

  elif is_maintenance_branch && ! is_pull_request; then
    echo "======= Building maintenance branch ======="

    enable_sonar=true
    enable_deploy=true
    sonar_args=("-Dsonar.branch.name=${GITHUB_REF_NAME}")

  elif is_pull_request; then
    echo "======= Building pull request ======="

    enable_sonar=true
    sonar_args=("-Dsonar.analysis.prNumber=${PULL_REQUEST}")

    if [[ "${DEPLOY_PULL_REQUEST:-false}" == "true" ]]; then
      echo "======= with deploy ======="
      enable_deploy=true
    else
      echo "======= no deploy ======="
      enable_deploy=false
    fi

  elif is_dogfood_branch && ! is_pull_request; then
    echo "======= Build dogfood branch ======="
    enable_sonar=false
    enable_deploy=true

  elif is_long_lived_feature_branch && ! is_pull_request; then
    echo "======= Build long-lived feature branch ======="
    enable_sonar=true
    enable_deploy=true
    sonar_args=("-Dsonar.branch.name=${GITHUB_REF_NAME}")

  else
    echo "======= Build other branch ======="
    enable_sonar=false
    enable_deploy=false
  fi

  # Disable deployment when explicitly requested
  if [[ "${DEPLOY}" != "true" ]]; then
    enable_deploy=false
  fi

  # Disable deployment when shadow scans are enabled to prevent duplicate artifacts
  if [[ "${RUN_SHADOW_SCANS}" = "true" ]]; then
    echo "::warning title=Deployment disabled::Shadow scans enabled - disabling deployment" >&2
    enable_deploy=false
  fi

  # Export the configuration for use by build_poetry
  export BUILD_ENABLE_SONAR="$enable_sonar"
  export BUILD_ENABLE_DEPLOY="$enable_deploy"
  [[ "$enable_deploy" = "true" ]] || export ARTIFACTORY_URL="${ARTIFACTORY_RESOLVE_URL:-$ARTIFACTORY_URL}"
  if [[ "$enable_deploy" = "true" ]]; then
    echo "deployed=true" >> "$GITHUB_OUTPUT"
  fi
  export BUILD_SONAR_ARGS="${sonar_args[*]:-}"
}

jfrog_poetry_publish() {
  jf config remove repox > /dev/null 2>&1 || true # Ignore inexistent configuration
  jf config add repox --url "${ARTIFACTORY_URL%/artifactory*}" --artifactory-url "$ARTIFACTORY_URL" --access-token "$ARTIFACTORY_DEPLOY_ACCESS_TOKEN"
  jf config use repox
  project_name=$(poetry version | awk '{print $1}')
  pushd dist
  jf rt upload ./ "$ARTIFACTORY_DEPLOY_REPO/$project_name/$PROJECT_VERSION/" --module="$project_name:$PROJECT_VERSION" \
    --build-name="$PROJECT" --build-number="$BUILD_NUMBER"
  popd
  jf rt build-collect-env "$PROJECT" "$BUILD_NUMBER"
  jf rt build-publish "$PROJECT" "$BUILD_NUMBER" \
    --env-include 'PROJECT;GIT_*;*VERSION*;BUILD_*;GITHUB_*;*BRANCH*;*ID;PULL_REQUEST*;ARTIFACTORY*' \
    --env-exclude "*login*;*pass*;*psw*;*pwd*;*secret*;*key*;*token*;*auth*" \
    --overwrite # avoid duplicate builds on re-runs
}

build_poetry() {
  echo "=== Poetry Build, Deploy, and Analyze ==="
  echo "Branch: ${GITHUB_REF_NAME}"
  echo "Pull Request: ${PULL_REQUEST}"
  echo "Deploy Pull Request: ${DEPLOY_PULL_REQUEST}"

  get_build_config

  echo "::group::Install dependencies"
  echo "Installing dependencies..."
  poetry install
  echo "::endgroup::"

  echo "::group::Build project"
  echo "Building project..."
  poetry build
  echo "::endgroup::"

  if [[ "${BUILD_ENABLE_SONAR}" = "true" ]]; then
    read -ra sonar_args <<< "$BUILD_SONAR_ARGS"
    # run_sonar_analysis emits its own groups
    run_sonar_analysis "${sonar_args[@]+${sonar_args[@]}}"
  fi

  if [[ "${BUILD_ENABLE_DEPLOY}" = "true" ]]; then
    echo "::group::Publish to Artifactory"
    jfrog_poetry_publish
    echo "::endgroup::"
    export_built_artifacts
  fi

  echo "=== Build completed successfully ==="
}

export_built_artifacts() {
  local deployed
  deployed=$(grep "deployed=" "$GITHUB_OUTPUT" 2>/dev/null | cut -d= -f2)
  [[ "$deployed" != "true" ]] && return 0

  echo "::group::Capturing built artifacts for attestation"

  local artifacts
  artifacts=$(/usr/bin/find dist -type f \( -name '*.tar.gz' -o -name '*.whl' -o -name '*.json' \) 2>/dev/null || true)

  if [[ -z "$artifacts" ]]; then
    echo "::warning title=No artifacts found::No artifacts found for attestation in build output directories" >&2
    echo "::endgroup::"
    return 0
  fi

  echo "Found artifacts for attestation:"
  echo "$artifacts"

  {
    echo "artifact-paths<<EOF"
    echo "$artifacts"
    echo "EOF"
  } >> "$GITHUB_OUTPUT"

  echo "::endgroup::"
}

main() {
  echo "::group::Check tools"
  check_tool jq --version
  check_tool python --version
  check_tool poetry --version
  check_tool jf --version
  echo "::endgroup::"

  echo "::group::Configure build environment"
  set_build_env
  echo "::endgroup::"

  build_poetry
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
