#!/bin/bash
# Config script for Go to resolve modules through SonarSource Artifactory.
#
# Required environment variables (must be explicitly provided):
# - ARTIFACTORY_URL: URL to Artifactory repository
# - ARTIFACTORY_USERNAME: Username for Artifactory authentication
# - ARTIFACTORY_ACCESS_TOKEN: Access token to read Repox repositories
# Optional environment variables:
# - GO_REPOSITORY: Key of the Repox virtual repository that proxies Go modules (default: sonarsource-go)
#
# GitHub Actions auto-provided:
# - GITHUB_ENV: File to export environment variables to the following steps

set -euo pipefail

: "${ARTIFACTORY_URL:?}" "${ARTIFACTORY_USERNAME:?}" "${ARTIFACTORY_ACCESS_TOKEN:?}" "${GITHUB_ENV:?}"

GO_REPOSITORY="${GO_REPOSITORY:-sonarsource-go}"

configure_go() {
  echo "Configuring Go to use Artifactory..."

  local repox_host="${ARTIFACTORY_URL#https://}"
  repox_host="${repox_host#http://}"
  echo "Repox host: $repox_host"

  echo "::add-mask::${ARTIFACTORY_ACCESS_TOKEN}"
  # `direct` is deliberately not listed: every module must come through Repox.
  echo "GOPROXY=https://${ARTIFACTORY_USERNAME}:${ARTIFACTORY_ACCESS_TOKEN}@${repox_host}/api/go/${GO_REPOSITORY}" >> "$GITHUB_ENV"
  return 0
}

main() {
  echo "::group::Configure Go"
  configure_go
  echo "::endgroup::"
  return 0
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main
fi
