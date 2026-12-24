#!/usr/bin/env bash
eval "$(shellspec - -c) exit 1"

Describe 'Repox resolve defaults'
  Parameters
    config-bun
    config-go
    config-gradle
    config-maven
    config-npm
    config-nuget
    config-pip
    config-poetry
    config-uv
    build-gradle
    build-maven
    build-npm
    build-poetry
    build-yarn
  End

  repox_default() {
    local action="$1"
    awk '
      /^  repox-url:/ { input = 1; next }
      input && /^    default:/ { sub(/^    default: /, ""); print; exit }
      input && /^  [^ ]/ { exit }
    ' "$action/action.yml"
  }

  It "$1 selects SaaS for GitHub-hosted runners and the production Edge otherwise"
    When call repox_default "$1"
    The status should be success
    The output should equal "\${{ runner.environment == 'github-hosted' && 'https://repox.jfrog.io' || 'https://repox.sonar.build' }}"
  End
End
