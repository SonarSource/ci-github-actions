#!/usr/bin/env bash
eval "$(shellspec - -c) exit 1"

mise_step_settings() {
  awk '
    /uses: / && in_step { exit }
    /uses: SonarSource\/mise-action-wrapper@[0-9a-f]{40} # [0-9]/ { in_step = 1; print "wrapper"; next }
    in_step && /^    - / { exit }
    in_step && /^        cache:/ { print "cache=" $2 }
  ' "$1/action.yml"
}

direct_mise_action_steps() {
  grep -c 'uses: step-security/mise-action@' "$1/action.yml" || true
}

Describe 'mise data directory ownership'
  Parameters
    config-poetry
    config-uv
    config-npm
  End

  It "installs the tools of $1 through the wrapper with its cache disabled"
    When call mise_step_settings "$1"
    The line 1 of output should equal 'wrapper'
    The line 2 of output should equal 'cache=false'
  End

  It "does not call step-security/mise-action directly in $1"
    When call direct_mise_action_steps "$1"
    The output should equal '0'
  End
End
