#!/usr/bin/env bash
eval "$(shellspec - -c) exit 1"

mise_action_cache_setting() {
  awk '
    /uses: step-security\/mise-action@/ { in_step = 1; next }
    in_step && /^    - / { exit }
    in_step && /^        cache:/ { print $2; exit }
  ' "$1/action.yml"
}

Describe 'mise data directory ownership'
  Parameters
    config-poetry
    config-uv
    config-npm
  End

  It "keeps the mise cache of $1 disabled so it cannot overwrite a restored mise installation"
    When call mise_action_cache_setting "$1"
    The output should equal 'false'
  End
End
