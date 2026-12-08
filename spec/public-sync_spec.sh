#!/bin/bash
eval "$(shellspec - -c) exit 1"

TEMP_DIR="${SHELLSPEC_TMPBASE:-/tmp}/public-sync"

Mock gh
  case "$2" in
    repos/SonarSource/sonar-dummy-maven-enterprise | repos/Sonar-Private/sonar-dummy-maven-enterprise | \
      repos/sonar-private/Sonar-Dummy-Maven-Enterprise | repos/SonarSource/old-dummy-name)
      echo 839217274 ;;
    repos/SonarSource/sonar-dummy-maven) echo 838879846 ;;
    repos/SonarSource/rate-limited) echo "gh: API rate limit exceeded (HTTP 403)" >&2; exit 1 ;;
    *) echo "gh: Not Found (HTTP 404)" >&2; exit 1 ;;
  esac
End

write_config() {
  mkdir -p "$TEMP_DIR/source/.github/copybara"
  cat > "$TEMP_DIR/source/.github/copybara/copy.bara.sky"
}

single_workflow_config() {
  write_config <<EOF
core.workflow(
    name = "default",
    origin = git.origin(
        url = "$1",
        ref = "master",
    ),
    destination = git.destination(
        url = "https://github.com/SonarSource/sonar-dummy-maven.git",
        push = "master",
    ),
)
EOF
}

common_setup() {
  rm -rf "$TEMP_DIR"
  mkdir -p "$TEMP_DIR/runner" "$TEMP_DIR/java/bin"
  export RUNNER_TEMP="$TEMP_DIR/runner"
  export GITHUB_OUTPUT="$TEMP_DIR/github_output"
  export GITHUB_REPOSITORY="Sonar-Private/sonar-dummy-maven-enterprise"
  export GITHUB_REPOSITORY_ID="839217274"
  export GH_TOKEN="job-token"
  export GITHUB_TOKEN="public-token"
  export COPYBARA_CONFIG=".github/copybara/copy.bara.sky"
  export COPYBARA_WORKFLOW="default"
  export COPYBARA_OPTIONS=""
  export JAVA_HOME="$TEMP_DIR/java"
  export COPYBARA_JAR="$TEMP_DIR/copybara_deploy.jar"
  export FAKE_JAVA_LOG="$TEMP_DIR/java.log"
  export FAKE_JAVA_EXIT=0
  echo "jar" > "$COPYBARA_JAR"
  : > "$GITHUB_OUTPUT"
  cat > "$JAVA_HOME/bin/java" <<'EOF'
#!/bin/bash
{
  echo "args: $*"
  echo "pwd: $PWD"
  git config --global --get-all "url.file://${EXPECTED_SOURCE_DIR}.insteadOf" | sed 's/^/insteadOf: /'
  git config --global --get credential.helper | sed 's/^/helper: /'
  git config --global --get user.name | sed 's/^/user: /'
  for arg in "$@"; do
    [[ "$arg" == --git-credential-helper-store-file=* ]] && sed 's/^/credentials: /' "${arg#*=}"
  done
} > "$FAKE_JAVA_LOG"
exit "$FAKE_JAVA_EXIT"
EOF
  chmod +x "$JAVA_HOME/bin/java"
  git init -q "$TEMP_DIR/source"
  export SOURCE_PATH="$TEMP_DIR/source"
  export EXPECTED_SOURCE_DIR="$TEMP_DIR/source"
  single_workflow_config "https://github.com/SonarSource/sonar-dummy-maven-enterprise.git"
}

common_cleanup() {
  rm -rf "$TEMP_DIR"
}

BeforeEach 'common_setup'
AfterEach 'common_cleanup'

Describe 'public-sync.sh'
  It 'reads the origin from the local checkout and keeps the token in the temporary credentials'
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading https://github.com/SonarSource/sonar-dummy-maven-enterprise.git from the local checkout."
    The contents of file "$FAKE_JAVA_LOG" should include \
      "args: -jar $COPYBARA_JAR migrate .github/copybara/copy.bara.sky default --git-credential-helper-store-file=${RUNNER_TEMP}/public-sync."
    The contents of file "$FAKE_JAVA_LOG" should include "pwd: $TEMP_DIR/source"
    The contents of file "$FAKE_JAVA_LOG" should include \
      "insteadOf: https://github.com/SonarSource/sonar-dummy-maven-enterprise.git"
    The contents of file "$FAKE_JAVA_LOG" should include "helper: store --file=${RUNNER_TEMP}/public-sync."
    The contents of file "$FAKE_JAVA_LOG" should include "credentials: https://x-access-token:public-token@github.com"
    The contents of file "$FAKE_JAVA_LOG" should include "user: sonartech"
    The contents of file "$GITHUB_OUTPUT" should equal "changed=true"
    The value "$(find "$RUNNER_TEMP" -mindepth 1 | wc -l | tr -d ' ')" should equal "0"
  End

  It 'works when both repositories are in the same organization'
    export GITHUB_REPOSITORY="SonarSource/sonar-dummy-maven-enterprise"
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading https://github.com/SonarSource/sonar-dummy-maven-enterprise.git"
    The contents of file "$FAKE_JAVA_LOG" should include \
      "insteadOf: https://github.com/SonarSource/sonar-dummy-maven-enterprise.git"
  End

  Describe 'origin URL variants'
    Parameters
      "https://github.com/Sonar-Private/sonar-dummy-maven-enterprise.git"
      "https://github.com/sonar-private/Sonar-Dummy-Maven-Enterprise"
      "https://github.com/SonarSource/sonar-dummy-maven-enterprise"
      "https://github.com/SonarSource/old-dummy-name.git"
    End
    It "rewrites the origin URL exactly as written in the config ($1)"
      single_workflow_config "$1"
      When run script public-sync/public-sync.sh
      The status should be success
      The output should include "Reading $1 from the local checkout."
      The contents of file "$FAKE_JAVA_LOG" should include "insteadOf: $1"
      The contents of file "$FAKE_JAVA_LOG" should not include "insteadOf: https://github.com/SonarSource/sonar-dummy-maven.git"
    End
  End

  It 'rewrites the URL of a top-level constant, not the public mirror'
    write_config <<'EOF'
privateUrl = "https://github.com/SonarSource/sonar-dummy-maven-enterprise.git"
publicUrl = "https://github.com/SonarSource/sonar-dummy-maven.git"

core.workflow(
    name = "default",
    origin = git.origin(url = privateUrl, ref = "master"),
    destination = git.destination(url = publicUrl, push = "master"),
)
EOF
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading https://github.com/SonarSource/sonar-dummy-maven-enterprise.git from the local checkout."
    The value "$(grep -c '^insteadOf: ' "$FAKE_JAVA_LOG")" should equal "1"
  End

  It 'ignores repositories with the same name in another organization'
    write_config <<'EOF'
core.workflow(
    name = "default",
    origin = git.origin(url = "https://github.com/SonarSource/sonar-dummy-maven-enterprise.git", ref = "master"),
    destination = git.destination(url = "https://github.com/Other-Org/sonar-dummy-maven-enterprise.git", push = "master"),
)
EOF
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading https://github.com/SonarSource/sonar-dummy-maven-enterprise.git from the local checkout."
    The contents of file "$FAKE_JAVA_LOG" should not include "insteadOf: https://github.com/Other-Org/"
  End

  It 'fails when the config has no URL of the repository'
    single_workflow_config "https://github.com/SonarSource/another-repository.git"
    When run script public-sync/public-sync.sh
    The status should be failure
    The output should include "::error::No URL of Sonar-Private/sonar-dummy-maven-enterprise (repository ID 839217274) found in .github/copybara/copy.bara.sky."
    The path "$FAKE_JAVA_LOG" should not be exist
  End

  It 'fails on a GitHub API error other than a 404'
    single_workflow_config "https://github.com/SonarSource/rate-limited.git"
    When run script public-sync/public-sync.sh
    The status should be failure
    The error should include "::error::Cannot resolve https://github.com/SonarSource/rate-limited.git with the GitHub API: gh: API rate limit exceeded (HTTP 403)"
    The output should not include "No URL of"
    The path "$FAKE_JAVA_LOG" should not be exist
  End

  It 'creates local branches for the remote branches of the checkout'
    git init -q "$TEMP_DIR/upstream"
    git -C "$TEMP_DIR/upstream" -c user.name=t -c user.email=t@t commit -q --allow-empty -m first
    git -C "$TEMP_DIR/upstream" branch -q -M master
    git -C "$TEMP_DIR/upstream" branch -q feature
    rm -rf "$TEMP_DIR/source/.git"
    git -C "$TEMP_DIR/source" init -q
    git -C "$TEMP_DIR/source" remote add origin "file://$TEMP_DIR/upstream"
    git -C "$TEMP_DIR/source" fetch -q origin
    git -C "$TEMP_DIR/source" checkout -q -b feature origin/feature
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading"
    The value "$(git -C "$TEMP_DIR/source" for-each-ref --format='%(refname)' refs/heads/ | sort | tr '\n' ' ')" \
      should equal "refs/heads/feature refs/heads/master "
  End

  It 'passes extra Copybara options'
    export COPYBARA_OPTIONS="--force --last-rev abc123"
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading"
    The contents of file "$FAKE_JAVA_LOG" should include "--force --last-rev abc123"
  End

  It 'passes Copybara options written on several lines'
    export COPYBARA_OPTIONS=$'--force\n--last-rev abc123\n'
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Reading"
    The contents of file "$FAKE_JAVA_LOG" should include "--force --last-rev abc123"
  End

  It 'succeeds without change when Copybara has nothing to sync'
    export FAKE_JAVA_EXIT=4
    When run script public-sync/public-sync.sh
    The status should be success
    The output should include "Copybara found no change to sync to the public repository."
    The contents of file "$GITHUB_OUTPUT" should equal "changed=false"
  End

  It 'fails when Copybara fails'
    export FAKE_JAVA_EXIT=1
    When run script public-sync/public-sync.sh
    The status should equal 1
    The output should include "::error::Copybara failed with exit code 1."
    The contents of file "$GITHUB_OUTPUT" should equal ""
  End
End
