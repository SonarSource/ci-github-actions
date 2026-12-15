#!/usr/bin/env bash
eval "$(shellspec - -c) exit 1"

export ARTIFACTORY_URL="https://repox.jfrog.io/artifactory"
export ARTIFACTORY_USERNAME="test-user"
export ARTIFACTORY_ACCESS_TOKEN="test-token"
export GO_REPOSITORY="sonarsource-go"
export GITHUB_ENV=/dev/null

MESSAGE_CONFIGURING_GO="Configuring Go to use Artifactory..."

Describe 'config-go/config.sh'
  It 'does not run main when sourced'
    When run source config-go/config.sh
    The status should be success
    The lines of output should equal 0
    The lines of error should equal 0
  End
End

Include config-go/config.sh

common_setup() {
  TEST_ENV_FILE=$(mktemp)
  export GITHUB_ENV="$TEST_ENV_FILE"

  return 0
}

common_cleanup() {
  [[ -f "$TEST_ENV_FILE" ]] && rm -f "$TEST_ENV_FILE"

  return 0
}

Describe 'configure_go()'
  BeforeEach 'common_setup'
  AfterEach 'common_cleanup'

  It 'exports GOPROXY pointing at the Repox Go repository without a direct fallback'
    When call configure_go
    The status should be success
    The lines of output should equal 3
    The lines of error should equal 0
    The line 1 should equal "$MESSAGE_CONFIGURING_GO"
    The line 2 should equal "Repox host: repox.jfrog.io/artifactory"
    The line 3 should equal "::add-mask::test-token"
    The contents of file "$GITHUB_ENV" should equal \
      "GOPROXY=https://test-user:test-token@repox.jfrog.io/artifactory/api/go/sonarsource-go"
  End

  It 'handles a custom Go repository key and URL with port'
    export ARTIFACTORY_URL="https://repox.jfrog.io:8080/artifactory"
    export GO_REPOSITORY="other-go"
    When call configure_go
    The status should be success
    The lines of error should equal 0
    The line 2 should equal "Repox host: repox.jfrog.io:8080/artifactory"
    The contents of file "$GITHUB_ENV" should equal \
      "GOPROXY=https://test-user:test-token@repox.jfrog.io:8080/artifactory/api/go/other-go"
  End
End

Describe 'main()'
  BeforeEach 'common_setup'
  AfterEach 'common_cleanup'

  It 'wraps the configuration in a log group'
    When call main
    The status should be success
    The line 1 should equal "::group::Configure Go"
    The line 5 should equal "::endgroup::"
  End
End
