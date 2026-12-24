# ci-github-actions

[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=SonarSource_ci-github-actions&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=SonarSource_ci-github-actions)

## Dogfooding Status

These badges show the status of workflows in dummy repositories that use (or should use) `ci-github-actions@master`:

### sonar-dummy (Maven)

[![Build](https://github.com/SonarSource/sonar-dummy/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy/actions/workflows/build.yml)
[![pre-commit](https://github.com/SonarSource/sonar-dummy/actions/workflows/pre-commit.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy/actions/workflows/pre-commit.yml)
[![Cleanup caches and artifacts on PR close](https://github.com/SonarSource/sonar-dummy/actions/workflows/pr-cleanup.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy/actions/workflows/pr-cleanup.yml)
[![Integration Test](https://github.com/SonarSource/sonar-dummy/actions/workflows/integration-test.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy/actions/workflows/integration-test.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy/actions/workflows/unified-dogfooding.yml)

### sonar-dummy-gradle-oss (Gradle)

[![Build](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/build.yml)
[![Cleanup caches and artifacts on PR close](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/pr-cleanup.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/pr-cleanup.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-gradle-oss/actions/workflows/unified-dogfooding.yml)

### sonar-dummy-js (NPM)

[![Build](https://github.com/SonarSource/sonar-dummy-js/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-js/actions/workflows/build.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy-js/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-js/actions/workflows/unified-dogfooding.yml)

### sonar-dummy-maven-enterprise (Maven)

[![Build](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/build.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/unified-dogfooding.yml)
[![pre-commit](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/pre-commit.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/pre-commit.yml)
[![Public Sync](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/public-sync.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-maven-enterprise/actions/workflows/public-sync.yml)

### sonar-dummy-python-oss (Python)

[![Build](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/build.yml)
[![Cleanup caches and artifacts on PR close](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/pr-cleanup.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/pr-cleanup.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-python-oss/actions/workflows/unified-dogfooding.yml)

### sonar-dummy-yarn (Yarn)

[![Build](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/build.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/build.yml)
[![Pre-commit checks](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/pre-commit.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/pre-commit.yml)
[![Unified Dogfooding scans](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/unified-dogfooding.yml/badge.svg?branch=master)](https://github.com/SonarSource/sonar-dummy-yarn/actions/workflows/unified-dogfooding.yml)

---

## Actions provided in this repository

- [`get-build-number`](#get-build-number)
- [`config-maven`](#config-maven)
- [`build-maven`](#build-maven)
- [`config-poetry`](#config-poetry)
- [`build-poetry`](#build-poetry)
- [`config-gradle`](#config-gradle)
- [`build-gradle`](#build-gradle)
- [`config-npm`](#config-npm)
- [`build-npm`](#build-npm)
- [`build-yarn`](#build-yarn)
- [`config-pip`](#config-pip)
- [`config-go`](#config-go)
- [`config-uv`](#config-uv)
- [`config-bun`](#config-bun)
- [`config-nuget`](#config-nuget)
- [`promote`](#promote)
- [`pr_cleanup`](#pr_cleanup)
- [`code-signing`](#code-signing)
- [`check-sca`](#check-sca)
- [`update-release-channel`](#update-release-channel)
- [`report-ci-metrics`](#report-ci-metrics)
- [`public-sync`](#public-sync)

## Resolving through the JFrog Edge

The `config-*` and `build-*` actions select the dependency resolve endpoint from `runner.environment` when `repox-url` is omitted:

- GitHub-hosted runners use SaaS Repox (`https://repox.jfrog.io`).
- Self-hosted runners use the production JFrog Edge (`https://repox.sonar.build`).
- An explicit `repox-url` always overrides runner selection, including SaaS, dev Edge and production Edge URLs.

The selected URL also determines the matching Vault server and reader-token engine.

Use `https://repox.dev.sonar.build` to select the dev Edge. The production and dev Edge hosts replace
`repox-internal.sonar.build` and `repox-internal.dev.sonar.build`. The new hosts serve the same content from the same Edge.
Inside the AWS VPC, internal DNS keeps self-hosted runners on the private load balancer. Explicit `repox-url` values remain
accepted, including the old hostnames, but consumers must update those overrides before the old hostnames are retired.

- Deployment, publication, build info and promotion always use SaaS Repox (`https://repox.jfrog.io`): the Edge is read-only.
- `repox.sonar.build` resolves to the Edge's internal load balancer from the SonarSource runner networks and to its public load
  balancer elsewhere, so the same URL works for runners, developer machines and committed lockfiles.
- Self-hosted runners that must not use the Edge must set `repox-url: https://repox.jfrog.io` on every affected `config-*`
  and `build-*` action, including actions called through composite wrappers. GitHub-hosted runners can explicitly select
  `repox-url: https://repox.sonar.build`.
- Repositories resolving through Edge during Orchestrator-based integration tests need an Orchestrator release that recognizes
  `repox.sonar.build` as a SonarSource Artifactory host (6.4.4.4797 or later). Until they adopt that release, set
  `repox-url: https://repox.jfrog.io` to preserve authenticated private downloads and version alias resolution.
- Match hardcoded package indexes and credentials to the selected `repox-url`. For example, update a named uv index and its
  lockfile when moving to the Edge, and avoid overwriting Edge credentials with independently fetched SaaS tokens.
- Consumers following `@master` must complete these prerequisites before the default change merges; consumers following a
  release branch such as `@v2` must complete them before that branch is updated. Update tests that assert a download URL to
  use the configured resolve URL instead of a hardcoded SaaS hostname.
- To resolve from SaaS Repox instead, set `repox-url: https://repox.jfrog.io`.

## SonarQube Cloud authentication

The `build-*` actions authenticate to SonarQube Cloud (`sonar-platform: sqc-eu` or `sqc-us`, and the matching platforms of
`run-shadow-scans`) with the GitHub OIDC token of the job by default (`secretless: true`), through
[`sonarqube-auth-action`](https://github.com/SonarSource/sonarqube-auth-action), instead of with tokens stored in Vault.
The `next` platform still reads its URL and token from Vault.

All SonarQube Cloud scans, including `secretless: false`, use scanner region resolution. The actions pass `sonar.region=us`
for `sqc-us` and no `sonar.host.url` for `sqc-eu`. This requires SonarScanner for Gradle 6.1+ (`org.sonarqube` plugin).
The SonarScanner for Maven is pinned by the action. A `sonar.host.url` set in the project must match the selected region,
or be removed. Disabling secretless authentication does not restore the previous URL handling.

Requirements for each SonarQube Cloud platform analyzed with `secretless: true`:

- The job has the `id-token: write` permission.
- The repository is bound to a SonarQube Cloud project on that platform through the GitHub integration, and an administrator of the
  organization has enabled trusted scanning for GitHub Actions.
- The `sonar.organization` and `sonar.projectKey` of the build match the project bound to the repository: the token only grants
  access to that project.
- The build, the tests and the analysis complete within 30 minutes. The token is requested right before the build and lasts 30
  minutes, which is the delay the analysis report must be uploaded within.

A token authorizes one bound project only, and each `build-*` call requests one token per platform. A build that scans multiple
SonarQube projects or organizations needs a separate migration plan before enabling WIF. For these consumers and builds exceeding
the 30-minute token lifetime, set `secretless: false` to keep using the shared legacy Vault tokens:

```yaml
with:
  sonar-platform: sqc-eu
  secretless: false
```

A repository bound to several SonarQube Cloud projects (monorepo) selects the project of each `build-*` call with
`sonar-project-key`, which is passed to the token exchange as the `project-key` of `sonarqube-auth-action`:

```yaml
with:
  sonar-platform: sqc-eu
  sonar-project-key: my-org_my-project
```

The key must belong to a project bound to the repository, and must match the `sonar.projectKey` of the build. With
`run-shadow-scans`, the same key is requested on every Cloud platform, so it only fits builds using the same project key on EU and US.
`sonar-project-key` is optional, and ignored when `secretless` is `false`.

`secretless` accepts only `true` or `false`. It applies to Cloud scans, including shadow scans; Next authentication is unchanged.
There is no automatic fallback to legacy tokens if the WIF exchange fails.

Alternatively, for Maven, move analysis after the long build into a separate job using [`skip-build`](#skip-build), `deploy: false`, and the
selected Cloud `sonar-platform`. Restore compiled output and reports before invoking the action, so the token is requested for
the analysis phase rather than before compilation and tests. The analysis itself must still finish within the token lifetime.

The token exchange fails the job when the repository is not bound, or when the job has no OIDC token. As with Vault
authentication, the job must be allowed to obtain a GitHub OIDC token; this migration does not add fork pull request support.

The shared long-lived tokens in `development/kv/data/sonarcloud` and `development/kv/data/sonarqube-us` are still used by
`secretless: false` scans and [`check-sca`](#check-sca), so they must not be revoked yet.

---

## `get-build-number`

Get a unique, strictly increasing build number for a repository, reusing one already claimed by the current workflow run when applicable.
It sets `BUILD_NUMBER` as both an environment variable and a GitHub Actions output. Safe to call from multiple jobs in the same workflow
run - only one of them claims a number, the others wait for it and reuse it - and from concurrent workflow runs (e.g. several GitHub
Stacked PRs opened at once), where no two runs will ever get the same number. A job waiting for another job's claim fails after a bounded
timeout (a few minutes) if that claim never completes, rather than claiming an independent number - see [Git References](#git-references)
below for how this is coordinated.

During execution the action temporarily writes `.build_number.txt` at the repository root; the file is removed before the action
completes. Do not track a file named `.build_number.txt` in your repository.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic recovery of abandoned locks

> **Breaking change:** this action used to require only `contents: read`. Claiming now needs `contents: write` to create the
> [Git references](#git-references) below - `contents: read` alone will fail with a 403 on every claim except the narrow case where this
> exact workflow run already has a marker to reuse (e.g. certain reruns), since that path is read-only. There is no working
> read-only/rerun-only mode: any run that needs a genuinely new number will fail until the caller's `permissions:` block is updated.

Existing callers must add `actions: read` to enable automatic recovery. Without it, new claims still work, but an abandoned
lock remains locked because its owner cannot be verified.

#### Required Vault Permissions

- `build-number`: GitHub preset used to read the legacy `build_number` repository property, needed only for repositories that predate this
  action's current design. Built-in to the Vault `auth.github` permission. This dependency will be dropped once no repository needs it
  anymore.

### Usage

```yaml
jobs:
  get-build-number:
    runs-on: sonar-xs
    permissions:
      id-token: write
      contents: write
      actions: read
    steps:
      - uses: SonarSource/ci-github-actions/get-build-number@v1
```

### Input Environment Variables

| Environment Variable | Description                                                          |
|----------------------|----------------------------------------------------------------------|
| `BUILD_NUMBER`       | If present in the environment, it will be reused as the build number |

### Inputs

No inputs are required for this action.

### Outputs

| Output         | Description              |
|----------------|--------------------------|
| `BUILD_NUMBER` | The current build number |

### Output Environment Variables

| Environment Variable | Description              |
|----------------------|--------------------------|
| `BUILD_NUMBER`       | The current build number |

### Git References

This action coordinates through Git references on the repository. Claims and run markers point at the default branch HEAD.
The lock points at a unique metadata commit with the same tree and the default branch HEAD as its parent. Its message records
the owner run ID, attempt, creation time, and acquisition identity. No branch content changes.
The timestamp is taken before the first acquisition attempt and reused while waiting. A lock acquired after two minutes of
waiting is already two minutes old. Recovery still requires confirmation that its owner attempt has completed.
Each invocation that needs a new lock creates one metadata commit. After lock removal, the commit is unreachable; this action
does not delete commit objects or manage their retention. GitHub controls their storage and garbage collection.

A waiter can recover a lock after five minutes only when the GitHub Actions API confirms that the recorded owner attempt has
completed. Recovery requires `actions: read` in addition to `contents: write`. Failed lookups and active owners preserve the lock.
Recovery and normal cleanup use an exact-object Git lease, so they cannot delete a replacement lock. Git uses the existing job
token through an ephemeral credential helper. No caller checkout or persistent Git authentication change is required.

| Reference                             | Lifetime                                                                                     | Purpose                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------------- | -------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `refs/build-number/<number>`          | Deleted once superseded by the next claim                                                    | The atomic claim itself and the sole source of truth for uniqueness. Deleting the superseded ref is only safe because it happens while holding the exclusive `build-number-lock` below - without that, a claim stalled in flight for an older number could resurrect it after deletion, republishing a number already used elsewhere (a real bug found in review before this lock existed). At most one ref (rarely a couple, if a past deletion failed and self-heals on the next claim) exists at a time.     |
| `refs/build-runs/<run_id>/<number>`   | Not automatically deleted - see [Inspecting current refs](#inspecting-current-refs) below    | Marker recording which number a workflow run claimed. Checked first, and lock-free, so a rerun or another job in the same run reuses it without ever touching `build-number-lock`. A completed run can still be re-run much later, so "the run finished" does not make its marker safe to delete - only the run's own record being gone from GitHub (confirmed via a 404, never inferred from age) does, since that's what makes re-running it impossible.                                                      |
| `refs/build-number-lock/global`       | Seconds: created, used, and deleted again within a single claim, not a persistent artifact   | Exclusive, repository-wide lock serializing every new claim (not just those within one run) - what makes deleting a superseded `build-number` ref above safe. Assumes claims are infrequent and each is fast enough that the resulting wait queue stays short; every other claimant waits for either this lock or the marker above instead of racing independently.                                                                                                                                             |

### Known limitations

- Legacy locks have no reliable owner or acquisition time. They remain locked until an operator confirms that no claim is active
  and removes them with the command in the timeout error. Older action versions can still create these locks. All versions
  contend on the same global ref; upgrade callers to enable automatic recovery for new locks.
- A waiter gives up after about two minutes, but recovery needs a lock at least five minutes old. A claim that arrives while
  an abandoned lock is younger than about three minutes can time out; re-run it, or a later claim recovers the lock.
- An owner attempt that GitHub still reports as active cannot be recovered, even if its runner has disappeared. Waiters retain
  their bounded timeout (40 attempts, three seconds apart). A later invocation can recover the lock after the owner completes.
- If the owner run was deleted or expired under GitHub retention, its lookup can return 404. The action cannot confirm completion
  and preserves the lock. Remove it manually only after confirming that no claim is active, as for a legacy lock.
- `refs/build-runs/<run_id>/<number>` markers are never automatically deleted, so they accumulate for the lifetime of the
  repository - see [Inspecting current refs](#inspecting-current-refs) below to check what currently exists. Not expected to
  matter in practice for a long time; no automated cleanup is implemented today.

### Inspecting current refs

These refs aren't pulled by a normal `git fetch`/`git clone` (they live outside the default `refs/heads/*`/`refs/tags/*`
namespaces), but can be listed directly with `git ls-remote` or the GitHub API.

Current build number - only one `refs/build-number/*` ref exists at a time, since each new claim deletes the one it supersedes:

```shell
$ git ls-remote origin 'refs/build-number/*'
7345fe785a3fc8705e3d8204a28ca4f909628e7e    refs/build-number/12106
```

History - mapping a workflow run to the build number it claimed or reused, one `refs/build-runs/<run_id>/<number>` ref per run:

```shell
$ git ls-remote origin 'refs/build-runs/*'
3cfd2386fdd965247c0e465ff4774239036894ec    refs/build-runs/32867023550/12093
002e0fb9a88da75c89316635b1f0a62a6ad9aff4    refs/build-runs/32868621162/12095
```

---

## `config-maven`

Configure Maven build environment with build number, authentication, and default settings.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

This action sets up the complete Maven environment for SonarSource projects, including:

- Build number management
- Artifactory authentication and repository setup
- Maven settings configuration for Repox
- Maven local repository caching
- Common Maven flags and JVM options
- Project version management: Automatically replaces `-SNAPSHOT` versions with the build number (skipped if both `CURRENT_VERSION` and
  `PROJECT_VERSION` environment variables are set)

### Caching Configuration

By default, Maven caches `~/.m2/repository`. You can customize this behavior:

**Cache custom directories:**

```yaml
- uses: SonarSource/ci-github-actions/config-maven@v1
  with:
    cache-paths: |
      ~/.m2/repository
      .custom-cache
      target/cache
```

**Disable caching entirely:**

```yaml
- uses: SonarSource/ci-github-actions/config-maven@v1
  with:
    disable-caching: 'true'
```

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.

#### Other Dependencies

The Maven tool must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: SonarSource/ci-github-actions/config-maven@v1
  - run: mvn verify
```

### Input Environment Variables

| Environment Variable                    | Description                                                                          |
|-----------------------------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`                          | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |
| `CURRENT_VERSION` and `PROJECT_VERSION` | If both are set, they will be used as-is and no version update will be performed.    |
| `MAVEN_OPTS`                            | JVM options for Maven execution. Defaults to `-Xmx1536m -Xms128m`.                   |
| `JAVA_TOOL_OPTIONS`                     | JVM options. Defaults to `-XX:-UseContainerSupport`.                                 |
| `CONFIG_MAVEN_COMPLETED`                | For internal use. If set, the action is skipped                                      |

### Inputs

| Input                      | Description                                                                                                    | Default                                                                                                                 |
|----------------------------|----------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------|
| `working-directory`        | Relative path under github.workspace to execute the build in                                                   | `.`                                                                                                                     |
| `artifactory-reader-role`  | Suffix for the Artifactory reader role in Vault                                                                | `private-reader` for private repos, `public-reader` for public repos                                                    |
| `common-mvn-flags`         | Maven flags for all subsequent mvn calls                                                                       | `--batch-mode --no-transfer-progress --errors --fail-at-end --show-version -Dmaven.test.redirectTestOutputToFile=false` |
| `repox-url`                | URL for Repox                                                                                                  | Runner-dependent (see Edge section)                                                                                     |
| `use-develocity`           | Whether to use Develocity for build tracking                                                                   | `false`                                                                                                                 |
| `develocity-url`           | URL for Develocity                                                                                             | `https://develocity.sonar.build/`                                                                                       |
| `develocity-auth`          | How to authenticate to Develocity: `vault` (shared key) or `oidc` (GitHub OIDC token, needs `id-token: write`) | `vault`                                                                                                                 |
| `cache-paths`              | Custom cache paths (multiline).                                                                                | (optional)                                                                                                              |
| `disable-caching`          | Whether to disable Maven caching entirely                                                                      | `false`                                                                                                                 |

### Outputs

| Output            | Description                                                                                                     |
|-------------------|-----------------------------------------------------------------------------------------------------------------|
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER`                                       |
| `current-version` | The project version set in the pom.xml (before replacement). Also set as environment variable `CURRENT_VERSION` |
| `project-version` | The project version with build number (after replacement). Also set as environment variable `PROJECT_VERSION`   |

### Output Environment Variables

| Environment Variable          | Description                                                                                                                                                                                                                               |
|-------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `ARTIFACTORY_ACCESS_TOKEN`    | Access token for Artifactory authentication                                                                                                                                                                                               |
| `ARTIFACTORY_ACCESS_USERNAME` | Deprecated alias for `ARTIFACTORY_USERNAME`                                                                                                                                                                                               |
| `ARTIFACTORY_USERNAME`        | Username for Artifactory authentication                                                                                                                                                                                                   |
| `ARTIFACTORY_PASSWORD`        | Deprecated alias for `ARTIFACTORY_ACCESS_TOKEN`                                                                                                                                                                                           |
| `ARTIFACTORY_URL`             | Artifactory (Repox) URL. E.x.: `https://repox.jfrog.io/artifactory`                                                                                                                                                                       |
| `BASH_ENV`                    | Path to a file defining the mvn function that adds common flags to Maven calls                                                                                                                                                            |
| `CURRENT_VERSION`             | The original project version from pom.xml                                                                                                                                                                                                 |
| `DEVELOCITY_ACCESS_KEY`       | The Develocity access key when `use-develocity` is true                                                                                                                                                                                   |
| `MAVEN_OPTS`                  | JVM options for Maven execution.                                                                                                                                                                                                          |
| `PROJECT_VERSION`             | The project version with build number (after replacement)                                                                                                                                                                                 |
| `SONARSOURCE_REPOSITORY_URL`  | URL for SonarSource Artifactory root virtual repository (i.e.: [`sonarsource`](https://repox.jfrog.io/artifactory/sonarsource) for release builds or [`sonarsource-qa`](https://repox.jfrog.io/artifactory/sonarsource-qa) for QA builds) |
| `CONFIG_MAVEN_COMPLETED`      | For internal use. If set, the action is skipped                                                                                                                                                                                           |
| `MAVEN_CONFIG`                | Path to m2 root `$HOME/.m2`                                                                                                                                                                                                               |

See also [`get-build-number`](#get-build-number) output environment variables.

---

## `build-maven`

Build and deploy a Maven project with SonarQube analysis and Artifactory deployment.

> **Note:** This action automatically calls [`config-maven`](#config-maven) to set up the Maven environment.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.
- `public-deployer` or `qa-deployer`: Artifactory role for deployment.
- `development/kv/data/develocity`: Develocity access token (only fetched when `use-develocity: true`).

#### SonarQube Cloud Authentication

Analysis on `sqc-eu` and `sqc-us` uses the GitHub OIDC token by default, see [SonarQube Cloud authentication](#sonarqube-cloud-authentication).

#### Other Dependencies

- The Java and Maven tools must be pre-installed. Use of `mise` is recommended.
- The "Sonar parent POM" (`[org|com].sonarsource.parent:parent`) must be used. There's a public POM (org) and a private POM (com),
  respectively for public or private code.
- **Develocity**: In order to access Develocity from GitHub hosted runner e.g. `github-ubuntu-latest-s` you need to adjust your
  Develocity plugin configuration to use the following URL:

```xml
<develocity>
  <server>
    <url>https://develocity-public.sonar.build</url>
  </server>
</develocity>
```

**You also need to provide the same url in `develocity-url` parameter.**

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: SonarSource/ci-github-actions/config-maven@v1
  - uses: SonarSource/ci-github-actions/build-maven@v1
```

### Input Environment Variables

| Environment Variable                | Description                                                                                 | Default                  |
|-------------------------------------|---------------------------------------------------------------------------------------------|--------------------------|
| `ARTIFACTORY_PRIVATE_DEPLOY_REPO`   | Only if `mixed-privacy == true`. Repository to deploy private artifacts.                    | `sonarsource-private-qa` |
| `ARTIFACTORY_PRIVATE_DEPLOYER_ROLE` | Only if `mixed-privacy == true`. Suffix for the Artifactory private deployer role in Vault. | `qa-deployer`            |

See also [`config-maven`](#config-maven) input environment variables.

### Inputs

| Input                       | Description                                                                                                                  | Default                                                                                     |
|-----------------------------|------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------|
| `artifactory-deploy-repo`   | Deployment repository                                                                                                        | `sonarsource-private-qa` for private repositories, `sonarsource-public-qa` for public repos |
| `artifactory-reader-role`   | Suffix for the Artifactory reader role in Vault                                                                              | `private-reader` for private repos, `public-reader` for public repos                        |
| `artifactory-deployer-role` | Suffix for the Artifactory deployer role in Vault                                                                            | `qa-deployer` for private repos, `public-deployer` for public repos                         |
| `deploy`                    | Whether to deploy on master, maintenance, dogfood and long-lived branches                                                    | `true`                                                                                      |
| `deploy-pull-request`       | Whether to also deploy for pull requests. If deploy is false, this has no effect.                                            | `false`                                                                                     |
| `skip-build`                | If `true`, analyze existing `target/` output without compiling, testing or deploying. Requires `deploy: false`.              | `false`                                                                                     |
| `maven-args`                | Additional arguments to pass to Maven                                                                                        | (optional)                                                                                  |
| `scanner-java-opts`         | Additional Java options for the Sonar scanner (`SONAR_SCANNER_JAVA_OPTS`). `-XX:-UseBASE64Intrinsics` is always appended.    | `-Xmx512m`                                                                                  |
| `repox-url`                 | URL for Repox                                                                                                                | Runner-dependent (see Edge section)                                                         |
| `use-develocity`            | Whether to use Develocity for build tracking                                                                                 | `false`                                                                                     |
| `develocity-url`            | URL for Develocity                                                                                                           | `https://develocity.sonar.build/`                                                           |
| `develocity-auth`           | How to authenticate to Develocity: `vault` (shared key) or `oidc` (GitHub OIDC token, needs `id-token: write`)               | `vault`                                                                                     |
| `sonar-platform`            | SonarQube primary platform - 'next', 'sqc-eu', 'sqc-us', or 'none'. Use 'none' to skip sonar scans                           | `next`                                                                                      |
| `secretless`                | Use WIF for Cloud scans; set to `false` to use legacy Vault tokens                                                           | `true`                                                                                      |
| `sonar-project-key`         | SonarQube Cloud project key for the WIF token, required for repos bound to several projects; ignored if `secretless: false`  | (optional)                                                                                  |
| `working-directory`         | Relative path under github.workspace to execute the build in                                                                 | `.`                                                                                         |
| `run-shadow-scans`          | If true, run SonarQube analysis on all 3 platforms (next, sqc-eu, sqc-us); if false, only on the selected `sonar-platform`   | `false`                                                                                     |
| `cache-paths`               | Custom cache paths (multiline). Overrides default `~/.m2/repository`.                                                        | (optional)                                                                                  |
| `cache-cleanup`             | Whether to clean up the cache before saving it.                                                                              | `true`                                                                                      |
| `disable-caching`           | Whether to disable Maven caching entirely                                                                                    | `false`                                                                                     |
| `provenance`                | Whether to generate provenance attestation for built artifacts                                                               | `false`                                                                                     |
| `provenance-artifact-paths` | Relative paths of artifacts for provenance attestation (glob pattern). See [Provenance Attestation](#provenance-attestation) | (optional)                                                                                  |
| `mixed-privacy`             | Whether the repository contains both public and private code                                                                 | `false`                                                                                     |
| `generate-summary`          | Whether to generate a workflow summary after the build                                                                       | `true`                                                                                      |

#### `skip-build`

`skip-build` runs the configured Sonar analysis using build output already present in the working directory. Set `deploy: false`
and enable Sonar analysis. Provide compiled `target/classes` output and any coverage or test reports the analysis needs.

For example, a build job can upload its `target/` trees for a separate analysis job to restore. Run the analysis job only where
this action scans: pull requests, the default branch, `branch-*` and `feature/long/*`. Skip it on merge-queue and dogfood refs.
The example assumes a v2 release containing `skip-build`; until then, pin the analysis action to a commit from this PR.

```yaml
# Build job, after checkout and Maven setup:
- uses: SonarSource/ci-github-actions/build-maven@v2
  id: build
  with:
    sonar-platform: none
    maven-args: -Pcoverage
- uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7.0.1
  with:
    name: maven-target
    path: '**/target'
    retention-days: 7
    overwrite: true

# Analysis job, after checkout and Maven setup, with a job condition as described above:
- uses: actions/download-artifact@3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c # v8.0.1
  with:
    name: maven-target
- uses: SonarSource/ci-github-actions/build-maven@v2
  with:
    deploy: false
    skip-build: true
```

Make the analysis job depend on the build job, check out the same revision, and pass the producer's `BUILD_NUMBER` to it. The job
can then be retried while the artifact is retained. Use `maven-args: -Pcoverage` in the producer when coverage is required:
`sonar-platform: none` disables the action's automatic coverage profile.

#### `cache-cleanup`

Adds an extra step to delete the `<org|com>/sonarsource` artifacts from the cache before saving it.

This is useful for avoiding the caching of Sonar artifacts which are built in the same repository and will not be reused. However, they may
need to be kept, or deleted later in the workflow, if other steps depend on them.

#### `mixed-privacy`

When set to `true`, this input option configures the build to handle both public and private artifacts.

- The Maven Artifactory plugin will not publish the artifacts.
- The artifacts are individually deployed after the build with the JFrog CLI to their respective repositories.
- This feature relies on Maven install being enabled (`maven.install.skip=false`).

It is possible to customize the target public and private repository names and the roles used for deployment by setting the input parameters
for the public values, and by setting the environment variables for the private values:

- `artifactory-deploy-repo` input
- `artifactory-deployer-role` input
- `ARTIFACTORY_PRIVATE_DEPLOY_REPO` environment variable
- `ARTIFACTORY_PRIVATE_DEPLOYER_ROLE` environment variable

### Outputs

| Output            | Description                                                                                                   |
|-------------------|---------------------------------------------------------------------------------------------------------------|
| `project-version` | The project version with build number (after replacement). Also set as environment variable `PROJECT_VERSION` |
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER`                                     |
| `deployed`        | `true` if the build succeed and was supposed to deploy                                                        |

### Output Environment Variables

- `SONARSOURCE_REPOSITORY_URL`: URL for SonarSource Artifactory root virtual repository is set to
  [`sonarsource`](https://repox.jfrog.io/artifactory/sonarsource)

See also [`config-maven`](#config-maven) output environment variables.

---

## `config-poetry`

Configure Poetry build environment with build number, JFrog authentication, and caching.

This action configures Poetry to pull packages from the internal JFrog Artifactory registry instead of the public PyPI.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies

#### Other Dependencies

The Python and Poetry tools must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: SonarSource/ci-github-actions/config-poetry@v1
  - run: poetry install
```

### Input Environment Variables

| Environment Variable                    | Description                                                                          |
|-----------------------------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`                          | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |
| `CURRENT_VERSION` and `PROJECT_VERSION` | If both are set, they will be used as-is and no version update will be performed.    |

See also [`get-build-number`](#get-build-number) input environment variables.

### Inputs

| Input                     | Description                                                                 | Default                                                              |
|---------------------------|-----------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`       | Relative path under github.workspace to execute the build in                | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                             | `private-reader` for private repos, `public-reader` for public repos |
| `artifactory-pypi-repo`   | PyPI virtual repository to resolve dependencies from                        | `sonarsource-pypi`                                                   |
| `repox-url`               | URL for Repox                                                               | Runner-dependent (see Edge section)                                  |
| `poetry-virtualenvs-path` | Path to the Poetry virtual environments, relative to GitHub workspace       | `.cache/pypoetry/virtualenvs`                                        |
| `poetry-cache-dir`        | Path to the Poetry cache directory, relative to GitHub workspace            | `.cache/pypoetry`                                                    |
| `disable-caching`         | Whether to disable Poetry caching entirely                                  | `false`                                                              |

### Outputs

| Output            | Description                                                                                                      |
|-------------------|------------------------------------------------------------------------------------------------------------------|
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER`                                        |
| `current-version` | The project version from pyproject.toml (before replacement). Also set as environment variable `CURRENT_VERSION` |
| `project-version` | The project version with build number (after replacement). Also set as environment variable `PROJECT_VERSION`    |

### Output Environment Variables

| Environment Variable               | Description                                                  |
|------------------------------------|--------------------------------------------------------------|
| `BUILD_NUMBER`                     | The current build number                                     |
| `CURRENT_VERSION`                  | The project version from pyproject.toml (before replacement) |
| `PROJECT_VERSION`                  | The project version with build number (after replacement)    |
| `POETRY_HTTP_BASIC_REPOX_USERNAME` | Repox username for Poetry                                    |
| `POETRY_HTTP_BASIC_REPOX_PASSWORD` | Repox access token for Poetry                                |

See also [`get-build-number`](#get-build-number) output environment variables.

---

## `build-poetry`

Build, analyze, and publish a Python project using Poetry with SonarQube integration and Artifactory deployment.

> **Note:** This action automatically calls [`config-poetry`](#config-poetry) to set up the Poetry environment.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies
- `public-deployer` or `qa-deployer`: Artifactory role for deployment

#### SonarQube Cloud Authentication

Analysis on `sqc-eu` and `sqc-us` uses the GitHub OIDC token by default, see [SonarQube Cloud authentication](#sonarqube-cloud-authentication).

#### Other Dependencies

The Python and Poetry tools must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
name: Build
on:
  push:
    branches:
      - master
      - branch-*
  pull_request:
  merge_group:
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: true # or ${{ github.ref_name != github.event.repository.default_branch }}

jobs:
  build:
    runs-on: sonar-xs
    name: Build
    permissions:
      id-token: write
      contents: write
      actions: read
    steps:
      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
      - uses: SonarSource/ci-github-actions/build-poetry@v1
```

**Disable caching entirely:**

```yaml
- uses: SonarSource/ci-github-actions/build-poetry@v1
  with:
    disable-caching: 'true'
```

### Input Environment Variables

See also [`config-poetry`](#config-poetry) input environment variables.

### Inputs

| Input                       | Description                                                                                                                                                                                   | Default                                                                                               |
|-----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------|
| `public`                    | Deprecated                                                                                                                                                                                    | Repository visibility                                                                                 |
| `artifactory-reader-role`   | Suffix for the Artifactory reader role in Vault                                                                                                                                               | `private-reader` for private repos, `public-reader` for public repos                                  |
| `artifactory-deployer-role` | Suffix for the Artifactory deployer role in Vault                                                                                                                                             | `qa-deployer` for private repos, `public-deployer` for public repos                                   |
| `artifactory-deploy-repo`   | Deployment repository                                                                                                                                                                         | `sonarsource-pypi-private-qa` for private repositories, `sonarsource-pypi-public-qa` for public repos |
| `deploy`                    | Whether to deploy on master, maintenance, dogfood and long-lived branches                                                                                                                     | `true`                                                                                                |
| `deploy-pull-request`       | Whether to also deploy pull request artifacts. If `deploy` is `false`, this has no effect                                                                                                     | `false`                                                                                               |
| `poetry-virtualenvs-path`   | Path to the Poetry virtual environments, relative to GitHub workspace                                                                                                                         | `.cache/pypoetry/virtualenvs`                                                                         |
| `poetry-cache-dir`          | Path to the Poetry cache directory, relative to GitHub workspace                                                                                                                              | `.cache/pypoetry`                                                                                     |
| `repox-url`                 | URL for Repox                                                                                                                                                                                 | Runner-dependent (see Edge section)                                                                   |
| `sonar-platform`            | SonarQube primary platform - 'next', 'sqc-eu', sqc-us, or 'none'. Use 'none' to skip sonar scans                                                                                              | `next`                                                                                                |
| `secretless`                | Use WIF for Cloud scans; set to `false` to use legacy Vault tokens                                                                                                                            | `true`                                                                                                |
| `sonar-project-key`         | SonarQube Cloud project key for the WIF token, required for repos bound to several projects; ignored if `secretless: false`                                                                   | (optional)                                                                                            |
| `run-shadow-scans`          | If true, run sonar scanner on all 3 platforms using the provided URL and token. If false, run on the platform provided by sonar-platform. When enabled, the sonar-platform setting is ignored | `false`                                                                                               |
| `working-directory`         | Relative path under github.workspace to execute the build in                                                                                                                                  | `.`                                                                                                   |
| `disable-caching`           | Whether to disable Poetry caching entirely                                                                                                                                                    | `false`                                                                                               |
| `provenance`                | Whether to generate provenance attestation for built artifacts                                                                                                                                | `false`                                                                                               |
| `provenance-artifact-paths` | Relative paths of artifacts for provenance attestation (glob pattern). See [Provenance Attestation](#provenance-attestation)                                                                  | (optional)                                                                                            |
| `generate-summary`          | Whether to generate a workflow summary after the build                                                                                                                                        | `true`                                                                                                |

### Outputs

| Output            | Description                                                                                                   |
|-------------------|---------------------------------------------------------------------------------------------------------------|
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER`                                     |
| `project-version` | The project version from pyproject.toml with build number. Also set as environment variable `PROJECT_VERSION` |
| `deployed`        | `true` if the build succeed and was supposed to deploy                                                        |

---

## `config-gradle`

Configure Gradle build environment with build number, authentication, and default settings.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

This action sets up the complete Gradle environment for SonarSource projects, including:

- Build number management
- Artifactory authentication and repository setup
- Gradle authentication configuration for Repox
- Gradle caching (caches and wrapper directories)
- JVM options configuration
- Develocity integration for build tracking (optional)
- Project version management: Automatically replaces `-SNAPSHOT` versions with the build number (skipped if both `CURRENT_VERSION` and
  `PROJECT_VERSION` environment variables are set)

### Caching Configuration

By default, Gradle caches `~/.gradle/caches` and `~/.gradle/wrapper`. You can customize this behavior:

**Cache custom directories:**

```yaml
- uses: SonarSource/ci-github-actions/config-gradle@v1
  with:
    cache-paths: |
      ~/.gradle/caches
      ~/.gradle/wrapper
      ~/custom/directory
```

**Disable caching entirely:**

```yaml
- uses: SonarSource/ci-github-actions/config-gradle@v1
  with:
    disable-caching: 'true'
```

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.
- `development/kv/data/develocity`: Develocity access token (only fetched when `use-develocity: true`).

#### Other Dependencies

**Java**: Must be pre-installed in the runner image. We recommend using `mise` to install and manage Java versions.

**Gradle**: Must be pre-installed in the runner image. We recommend including the Gradle wrapper (`gradlew`) in your repository,
which will be used automatically. If the Gradle wrapper is not available, you can install Gradle using `mise` in your pipeline.

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: SonarSource/ci-github-actions/config-gradle@v1
  - run: ./gradlew build
```

### Input Environment Variables

| Environment Variable                    | Description                                                                          |
|-----------------------------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`                          | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |
| `CURRENT_VERSION` and `PROJECT_VERSION` | If both are set, they will be used as-is and no version update will be performed.    |
| `ARTIFACTORY_URL`                       | Artifactory (Repox) URL. Default: `https://repox.jfrog.io/artifactory`               |
| `SONARSOURCE_REPOSITORY`                | SonarSource Repox repository (e.x.: `sonarsource` (default) or `sonarsource-qa`)     |

If provided, `ARTIFACTORY_URL` is used at runtime by the Gradle init script to configure the Artifactory URL. `artifactoryUrl` Gradle
property can also be used instead.

If provided, `SONARSOURCE_REPOSITORY` is used at runtime by the Gradle init script to configure the source repository for artifacts.

### Inputs

| Input                      | Description                                                                                                                                                      | Default                                                              |
|----------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`        | Relative path under github.workspace to execute the build in                                                                                                     | `.`                                                                  |
| `artifactory-reader-role`  | Suffix for the Artifactory reader role in Vault                                                                                                                  | `private-reader` for private repos, `public-reader` for public repos |
| `use-develocity`           | Whether to use Develocity for build tracking                                                                                                                     | `false`                                                              |
| `develocity-url`           | URL for Develocity                                                                                                                                               | `https://develocity.sonar.build/`                                    |
| `develocity-auth`          | How to authenticate to Develocity: `vault` (shared key) or `oidc` (GitHub OIDC token, needs `id-token: write`)                                                   | `vault`                                                              |
| `develocity-injection`     | Whether `setup-gradle` injects the Develocity plugin. Set to `false` when the project applies the plugin itself                                                  | `true`                                                               |
| `repox-url`                | URL for Repox                                                                                                                                                    | Runner-dependent (see Edge section)                                  |
| `cache-paths`              | Custom cache paths (multiline).                                                                                                                                  | `~/.gradle/caches`<br>`~/.gradle/wrapper`                            |
| `disable-caching`          | Whether to disable Gradle caching entirely                                                                                                                       | `false`                                                              |

### Outputs

| Output            | Description                                                                                                           |
|-------------------|-----------------------------------------------------------------------------------------------------------------------|
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER`                                             |
| `current-version` | The project version set in gradle.properties (before replacement). Also set as environment variable `CURRENT_VERSION` |
| `project-version` | The project version with build number (after replacement). Also set as environment variable `PROJECT_VERSION`         |

### Output Environment Variables

| Environment Variable          | Description                                                         |
|-------------------------------|---------------------------------------------------------------------|
| `BUILD_NUMBER`                | The current build number.                                           |
| `CURRENT_VERSION`             | The original project version from gradle.properties                 |
| `PROJECT_VERSION`             | The project version with build number (after replacement)           |
| `ARTIFACTORY_READER_ROLE`     | Reader role for Artifactory authentication                          |
| `ARTIFACTORY_USERNAME`        | Username for Artifactory authentication                             |
| `ARTIFACTORY_ACCESS_TOKEN`    | Access token for Artifactory authentication                         |
| `ARTIFACTORY_URL`             | Artifactory (Repox) URL. E.x.: `https://repox.jfrog.io/artifactory` |
| `ARTIFACTORY_ACCESS_USERNAME` | Deprecated alias for `ARTIFACTORY_USERNAME`                         |
| `ARTIFACTORY_PASSWORD`        | Deprecated alias for `ARTIFACTORY_ACCESS_TOKEN`                     |
| `DEVELOCITY_ACCESS_KEY`       | The Develocity access key when `use-develocity` is true             |
| `GRADLE_CACHE_KEY`            | The Gradle cache key generated from all gradle files                |

See also [`get-build-number`](#get-build-number) output environment variables.

---

## `build-gradle`

Build and publish a Gradle project with SonarQube analysis and Artifactory deployment.

> **Note:** This action automatically calls [`config-gradle`](#config-gradle) to set up the Gradle environment.
> **Note:** Uses the Gradle wrapper (`./gradlew`) by default, falling back to the `gradle` binary if not found.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `development/kv/data/develocity`: Develocity access token (only fetched when `use-develocity: true`)
- `public-reader` or `private-reader`: Artifactory role for reading dependencies
- `public-deployer` or `qa-deployer`: Artifactory role for deployment

#### SonarQube Cloud Authentication

Analysis on `sqc-eu` and `sqc-us` uses the GitHub OIDC token by default, see [SonarQube Cloud authentication](#sonarqube-cloud-authentication).

#### Other Dependencies

**Java**: Not pre-installed in the runner image. We recommend using `mise` to install and manage Java versions.

**Gradle**: Not pre-installed in the runner image. We recommend including the Gradle wrapper (`gradlew`) in your repository, which will be
used automatically. If the Gradle wrapper is not available, you can install Gradle using `mise` in your pipeline.

**Develocity**: In order to access Develocity from GitHub hosted runner e.g. `github-ubuntu-latest-s` you need to adjust your
Develocity plugin configuration to use the following URL:

```kotlin
  develocity {
    server = "https://develocity-public.sonar.build"
    // ...
  }
```

**You also need to provide the same url in `develocity-url` parameter.**

**Additional Configuration**: The Gradle Artifactory plugin configuration is required in `build.gradle` file.

### Usage

```yaml
name: Build
on:
  push:
    branches:
      - master
      - branch-*
  pull_request:
  merge_group:
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: true # or ${{ github.ref_name != github.event.repository.default_branch }}

jobs:
  build:
    runs-on: sonar-xs
    name: Build
    permissions:
      id-token: write
      contents: write
      actions: read
    steps:
      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
      - uses: SonarSource/ci-github-actions/build-gradle@v1
```

### Input Environment Variables

| Environment Variable | Description                                          |
|----------------------|------------------------------------------------------|
| `JAVA_TOOL_OPTIONS`  | JVM options. Defaults to `-XX:-UseContainerSupport`. |

See also [`config-gradle`](#config-gradle) input environment variables.

### Inputs

| Input                       | Description                                                                                                                                                                                                               | Default                                                                                     |
|-----------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------|
| `artifactory-deploy-repo`   | Deployment repository                                                                                                                                                                                                     | `sonarsource-private-qa` for private repositories, `sonarsource-public-qa` for public repos |
| `artifactory-reader-role`   | Suffix for the Artifactory reader role in Vault                                                                                                                                                                           | `private-reader` for private repos, `public-reader` for public repos                        |
| `artifactory-deployer-role` | Suffix for the Artifactory deployer role in Vault                                                                                                                                                                         | `qa-deployer` for private repos, `public-deployer` for public repos                         |
| `deploy`                    | Whether to deploy on master, maintenance, dogfood and long-lived branches                                                                                                                                                 | `true`                                                                                      |
| `deploy-pull-request`       | Whether to also deploy for pull requests. If deploy is false, this has no effect.                                                                                                                                         | `false`                                                                                     |
| `skip-tests`                | Whether to skip running tests                                                                                                                                                                                             | `false`                                                                                     |
| `use-develocity`            | Whether to use Develocity for build tracking                                                                                                                                                                              | `false`                                                                                     |
| `gradle-args`               | Additional arguments to pass to Gradle                                                                                                                                                                                    | (optional)                                                                                  |
| `develocity-url`            | URL for Develocity                                                                                                                                                                                                        | `https://develocity.sonar.build/`                                                           |
| `develocity-auth`           | How to authenticate to Develocity: `vault` (shared key) or `oidc` (GitHub OIDC token, needs `id-token: write`)                                                                                                            | `vault`                                                                                     |
| `develocity-injection`      | Whether `setup-gradle` injects the Develocity plugin. Set to `false` when the project applies the plugin itself                                                                                                           | `true`                                                                                      |
| `repox-url`                 | URL for Repox                                                                                                                                                                                                             | Runner-dependent (see Edge section)                                                         |
| `sonar-platform`            | SonarQube variant - 'next', 'sqc-eu', 'sqc-us', or 'none'. Use 'none' to skip sonar scans                                                                                                                                 | `next`                                                                                      |
| `secretless`                | Use WIF for Cloud scans; set to `false` to use legacy Vault tokens                                                                                                                                                        | `true`                                                                                      |
| `sonar-project-key`         | SonarQube Cloud project key for the WIF token, required for repos bound to several projects; ignored if `secretless: false`                                                                                               | (optional)                                                                                  |
| `working-directory`         | Relative path under github.workspace to execute the build in                                                                                                                                                              | `.`                                                                                         |
| `run-shadow-scans`          | Enable analysis across all 3 SonarQube platforms (unified platform dogfooding)                                                                                                                                            | `false`                                                                                     |
| `cache-paths`               | Custom cache paths (multiline).                                                                                                                                                                                           | `~/.gradle/caches`<br>`~/.gradle/wrapper`                                                   |
| `disable-caching`           | Whether to disable Gradle caching entirely                                                                                                                                                                                | `false`                                                                                     |
| `provenance`                | Whether to generate provenance attestation for built artifacts                                                                                                                                                            | `false`                                                                                     |
| `provenance-artifact-paths` | Relative paths of artifacts for provenance attestation (glob pattern). See [Provenance Attestation](#provenance-attestation)                                                                                              | (optional)                                                                                  |
| `generate-summary`          | Whether to generate a workflow summary after the build                                                                                                                                                                    | `true`                                                                                      |
| `job-identifier`            | Unique identifier for the problems-report artifact name. Set to a matrix dimension (e.g. `${{ matrix.module }}`) when using this action inside a reusable workflow invoked in a matrix. Auto-generated UUID when omitted. | (optional)                                                                                  |

> [!TIP]
> When using this action inside a reusable workflow that is itself called in a matrix, set
> `job-identifier` to a matrix dimension to produce readable artifact names:
>
> ```yaml
> - uses: SonarSource/ci-github-actions/build-gradle@v1
>   with:
>     job-identifier: ${{ matrix.module }}
> ```
>
> Without this, a UUID is generated automatically — artifact names will be unique but opaque.

<!-- -->

> [!TIP]
> When using `working-directory`, Java must be available at root due to a limitation
> of [setup-gradle](https://github.com/gradle/actions/tree/main/setup-gradle).
> For instance, if the `mise.toml` file is in the working directory, and not at root.
>
> ```yaml
>      - name: Workaround for setup-gradle which has no working-directory input
>        run: |
>          cp <working-directory>/mise.toml mise.toml
>      - uses: step-security/mise-action@a225bbd7c202ddf57dd76dff22bb7992f6314173 # v5.1.2
>        with:
>          version: 2025.11.1
>      - uses: SonarSource/ci-github-actions/build-gradle@v1
>        with:
>          working-directory: <working-directory>
> ```

### Outputs

| Output            | Description                                                               |
|-------------------|---------------------------------------------------------------------------|
| `project-version` | The project version from gradle.properties                                |
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER` |
| `deployed`        | `true` if the build succeed and was supposed to deploy                    |

### Caching Configuration

By default, Gradle caches `~/.gradle/caches` and `~/.gradle/wrapper`. You can customize this behavior:

**Cache custom directories:**

```yaml
- uses: SonarSource/ci-github-actions/build-gradle@v1
  with:
    cache-paths: |
      ~/.gradle/caches
      ~/.gradle/wrapper
      ~/custom/directory
```

**Disable caching entirely:**

```yaml
- uses: SonarSource/ci-github-actions/build-gradle@v1
  with:
    disable-caching: 'true'
```

### Repox Authentication

The action configures Repox authentication using [repoxAuth.init.gradle.kts](build-gradle/resources/repoxAuth.init.gradle.kts) Gradle hook.

Follow [the xtranet/Developer Box documentation](https://xtranet-sonarsource.atlassian.net/wiki/spaces/DEV/pages/776711/Developer+Box) for
the developer local setup.

The Gradle project must be configured to use Repox for dependency resolution and deployment.

See for instance the configuration in <https://github.com/SonarSource/sonar-dummy-gradle-oss>.

`gradle.properties`:

```properties
group=org.sonarsource.dummy
version=2.8-SNAPSHOT
projectType=application
org.gradle.caching=true
```

`build.gradle`:

```groovy
// Replaces the version defined in sources, usually x.y-SNAPSHOT, by a version identifying the build.
def buildNumber = System.getProperty("buildNumber")
if (version.endsWith('-SNAPSHOT') && buildNumber != null) {
  version = version.replace('-SNAPSHOT', ".0.$buildNumber")
}

repositories {
  mavenLocal()
  mavenCentral()
  maven {
    url System.env.'ARTIFACTORY_URL' + '/sonarsource'
  }
}

artifactory {
  clientConfig.setIncludeEnvVars(true)
  clientConfig.setEnvVarsExcludePatterns('*password*,*PASSWORD*,*secret*,*MAVEN_CMD_LINE_ARGS*,sun.java.command,*token*,*TOKEN*,*LOGIN*,*login*,*signing*')
  contextUrl = System.getenv('ARTIFACTORY_URL')
  publish {
    repository {
      repoKey = System.getenv('ARTIFACTORY_DEPLOY_REPO')
      username = System.getenv('ARTIFACTORY_DEPLOY_USERNAME')
      password = System.getenv('ARTIFACTORY_DEPLOY_ACCESS_TOKEN')
    }
    defaults {
      properties = [
        'build.name'      : 'sonar-dummy-gradle-oss',
        'build.number'    : System.getenv('BUILD_NUMBER'),
        'pr.branch.target': System.getenv('PULL_REQUEST_BRANCH_TARGET'),
        'pr.number'       : System.getenv('PULL_REQUEST_NUMBER'),
        'vcs.branch'      : System.getenv('GIT_BRANCH'),
        'vcs.revision'    : System.getenv('GIT_COMMIT'),
        'version'         : version
      ]
      publications('mavenJava')
      publishPom = true
      publishIvy = false
    }
    clientConfig.info.addEnvironmentProperty('ARTIFACTS_TO_PUBLISH', 'org.sonarsource.dummy:sonar-dummy-gradle-oss-plugin:jar,org.sonarsource.dummy:sonar-dummy-gradle-oss-plugin:json:cyclonedx')
  }

  clientConfig.info.setBuildName('sonar-dummy-gradle-oss')
  clientConfig.info.setBuildNumber(System.getenv('BUILD_NUMBER'))
  clientConfig.info.addEnvironmentProperty('PROJECT_VERSION', "${version}")
}
```

---

## `config-npm`

Configure NPM and JFrog build environment with build number, authentication, and settings.

Set the project version in `package.json` with the build number if the file exists.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies

#### Other Dependencies

The Node.js and NPM tools must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
config:
  runs-on: sonar-xs
  name: Build
  permissions:
    id-token: write
    contents: write
    actions: read
  steps:
    - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
    - uses: SonarSource/ci-github-actions/config-npm@v1
```

### Input Environment Variables

| Environment Variable                    | Description                                                                          |
|-----------------------------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`                          | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |
| `CURRENT_VERSION` and `PROJECT_VERSION` | If both are set, they will be used as-is and no version update will be performed.    |

See also [`get-build-number`](#get-build-number) input environment variables.

### Inputs

| Input                     | Description                                                                 | Default                                                              |
|---------------------------|-----------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`       | Relative path under github.workspace to execute the build in                | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                             | `private-reader` for private repos, `public-reader` for public repos |
| `disable-caching`         | Whether to disable NPM caching entirely                                     | `false`                                                              |
| `cache-npm`               | Deprecated. Use `disable-caching: 'true'` instead                           | `true`                                                               |
| `repox-url`               | URL for Repox                                                               | Runner-dependent (see Edge section)                                  |

### Outputs

| Output            | Description                                               |
|-------------------|-----------------------------------------------------------|
| `current-version` | The project version from package.json                     |
| `project-version` | The project version with build number (after replacement) |
| `BUILD_NUMBER`    | The current build number                                  |

### Output Environment Variables

| Environment Variable | Description                                               |
|----------------------|-----------------------------------------------------------|
| `CURRENT_VERSION`    | The project version from package.json                     |
| `PROJECT_VERSION`    | The project version with build number (after replacement) |

See also [`get-build-number`](#get-build-number) output environment variables.

---

## `build-npm`

Build, test, analyze with SonarQube, and deploy an NPM project to JFrog Artifactory.

> **Note:** This action automatically calls [`config-npm`](#config-npm) to set up the NPM environment.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies
- `public-deployer` or `qa-deployer`: Artifactory role for deployment

#### SonarQube Cloud Authentication

Analysis on `sqc-eu` and `sqc-us` uses the GitHub OIDC token by default, see [SonarQube Cloud authentication](#sonarqube-cloud-authentication).

#### Other Dependencies

The Node.js and NPM tools must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
name: Build
on:
  push:
    branches:
      - master
      - branch-*
  pull_request:
  merge_group:
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: true # or ${{ github.ref_name != github.event.repository.default_branch }}

jobs:
  build:
    runs-on: sonar-xs
    name: Build
    permissions:
      id-token: write
      contents: write
      actions: read
    steps:
      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
      - uses: SonarSource/ci-github-actions/build-npm@v1
```

### Input Environment Variables

| Environment Variable | Description                | Default |
|----------------------|----------------------------|---------|
| `SQ_SCANNER_VERSION` | SonarQube scanner version. | '5.1.0' |

See also [`config-npm`](#config-npm) input environment variables.

### Inputs

| Input                       | Description                                                                                                                                                                                                        | Default                                                                                      |
|-----------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------|
| `working-directory`         | Relative path under github.workspace to execute the build in                                                                                                                                                       | `.`                                                                                          |
| `artifactory-reader-role`   | Suffix for the Artifactory reader role in Vault                                                                                                                                                                    | `private-reader` for private repos, `public-reader` for public repos                         |
| `artifactory-deployer-role` | Suffix for the Artifactory deployer role in Vault                                                                                                                                                                  | `qa-deployer` for private repos, `public-deployer` for public repos                          |
| `artifactory-deploy-repo`   | Deployment repository                                                                                                                                                                                              | `sonarsource-npm-private-qa` for private repos, `sonarsource-npm-public-qa` for public repos |
| `deploy`                    | Whether to deploy on master, maintenance, dogfood and long-lived branches                                                                                                                                          | `true`                                                                                       |
| `deploy-pull-request`       | Whether to also deploy pull request artifacts. If `deploy` is `false`, this has no effect                                                                                                                          | `false`                                                                                      |
| `skip-tests`                | Whether to skip running tests                                                                                                                                                                                      | `false`                                                                                      |
| `disable-caching`           | Whether to disable NPM caching entirely                                                                                                                                                                            | `false`                                                                                      |
| `cache-npm`                 | Deprecated. Use `disable-caching: 'true'` instead                                                                                                                                                                  | `true`                                                                                       |
| `repox-url`                 | URL for Repox                                                                                                                                                                                                      | Runner-dependent (see Edge section)                                                          |
| `sonar-platform`            | SonarQube primary platform - 'next', 'sqc-eu', or 'sqc-us'                                                                                                                                                         | `next`                                                                                       |
| `secretless`                | Use WIF for Cloud scans; set to `false` to use legacy Vault tokens                                                                                                                                                 | `true`                                                                                       |
| `sonar-project-key`         | SonarQube Cloud project key for the WIF token, required for repos bound to several projects; ignored if `secretless: false`                                                                                        | (optional)                                                                                   |
| `run-shadow-scans`          | Enable analysis across all 3 SonarQube platforms (unified platform dogfooding)                                                                                                                                     | `false`                                                                                      |
| `build-name`                | Name of the JFrog build to publish.                                                                                                                                                                                | `<Repository name>`                                                                          |
| `provenance`                | Whether to generate provenance attestation for built artifacts                                                                                                                                                     | `false`                                                                                      |
| `provenance-artifact-paths` | Relative paths of artifacts for provenance attestation (glob pattern). See [Provenance Attestation](#provenance-attestation)                                                                                       | (optional)                                                                                   |
| `generate-summary`          | Whether to generate a workflow summary after the build                                                                                                                                                             | `true`                                                                                       |
| `job-identifier`            | Unique identifier for the npm-logs artifact name. Set to a matrix dimension (e.g. `${{ matrix.module }}`) when using this action inside a reusable workflow invoked in a matrix. Auto-generated UUID when omitted. | (optional)                                                                                   |

> [!TIP]
> When using this action inside a reusable workflow that is itself called in a matrix, set
> `job-identifier` to a matrix dimension to produce readable artifact names:
>
> ```yaml
> - uses: SonarSource/ci-github-actions/build-npm@v1
>   with:
>     job-identifier: ${{ matrix.module }}
> ```
>
> Without this, a UUID is generated automatically — artifact names will be unique but opaque.

### Outputs

| Output            | Description                                               |
|-------------------|-----------------------------------------------------------|
| `current-version` | The project version from package.json                     |
| `project-version` | The project version with build number (after replacement) |
| `BUILD_NUMBER`    | The current build number                                  |
| `deployed`        | `true` if the build succeed and was supposed to deploy    |

### Output Environment Variables

| Environment Variable | Description              |
|----------------------|--------------------------|
| `BUILD_NUMBER`       | The current build number |

See also [`config-npm`](#config-npm) output environment variables.

---

## `build-yarn`

Build, test, analyze, and deploy a Yarn project with SonarQube integration and Artifactory deployment.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies
- `public-deployer` or `qa-deployer`: Artifactory role for deployment

#### SonarQube Cloud Authentication

Analysis on `sqc-eu` and `sqc-us` uses the GitHub OIDC token by default, see [SonarQube Cloud authentication](#sonarqube-cloud-authentication).

#### Other Dependencies

The Node.js and Yarn tools must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
name: Build
on:
  push:
    branches:
      - master
      - branch-*
  pull_request:
  merge_group:
  workflow_dispatch:

concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: true # or ${{ github.ref_name != github.event.repository.default_branch }}

jobs:
  build:
    runs-on: sonar-xs
    name: Build
    permissions:
      id-token: write
      contents: write
      actions: read
    steps:
      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
      - uses: SonarSource/ci-github-actions/build-yarn@v1
```

### Input Environment Variables

| Environment Variable | Description                                                                          | Default |
|----------------------|--------------------------------------------------------------------------------------|---------|
| `BUILD_NUMBER`       | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |         |
| `SQ_SCANNER_VERSION` | SonarQube scanner version.                                                           | '5.1.0' |

### Inputs

| Input                       | Description                                                                                                                  | Default                                                                                     |
|-----------------------------|------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------|
| `working-directory`         | Relative path under github.workspace to execute the build in                                                                 | `.`                                                                                         |
| `public`                    | Deprecated                                                                                                                   | Repository visibility                                                                       |
| `artifactory-reader-role`   | Suffix for the Artifactory reader role in Vault                                                                              | `private-reader` for private repos, `public-reader` for public repos                        |
| `artifactory-deployer-role` | Suffix for the Artifactory deployer role in Vault                                                                            | `qa-deployer` for private repos, `public-deployer` for public repos                         |
| `artifactory-deploy-repo`   | Deployment repository                                                                                                        | `sonarsource-private-qa` for private repositories, `sonarsource-public-qa` for public repos |
| `deploy`                    | Whether to deploy on master, maintenance, dogfood and long-lived branches                                                    | `true`                                                                                      |
| `deploy-pull-request`       | Whether to also deploy pull request artifacts. If `deploy` is `false`, this has no effect                                    | `false`                                                                                     |
| `skip-tests`                | Whether to skip running tests                                                                                                | `false`                                                                                     |
| `disable-caching`           | Whether to disable Yarn caching entirely                                                                                     | `false`                                                                                     |
| `cache-yarn`                | Deprecated. Use `disable-caching: 'true'` instead                                                                            | `true`                                                                                      |
| `repox-url`                 | URL for Repox                                                                                                                | Runner-dependent (see Edge section)                                                         |
| `sonar-platform`            | SonarQube primary platform - 'next', 'sqc-eu', 'sqc-us', or 'none'. Use 'none' to skip sonar scans                           | `next`                                                                                      |
| `secretless`                | Use WIF for Cloud scans; set to `false` to use legacy Vault tokens                                                           | `true`                                                                                      |
| `sonar-project-key`         | SonarQube Cloud project key for the WIF token, required for repos bound to several projects; ignored if `secretless: false`  | (optional)                                                                                  |
| `run-shadow-scans`          | Enable analysis across all 3 SonarQube platforms (unified platform dogfooding)                                               | `false`                                                                                     |
| `provenance`                | Whether to generate provenance attestation for built artifacts                                                               | `false`                                                                                     |
| `provenance-artifact-paths` | Relative paths of artifacts for provenance attestation (glob pattern). See [Provenance Attestation](#provenance-attestation) | (optional)                                                                                  |
| `generate-summary`          | Whether to generate a workflow summary after the build                                                                       | `true`                                                                                      |

### Outputs

| Output            | Description                                                               |
|-------------------|---------------------------------------------------------------------------|
| `BUILD_NUMBER`    | The current build number. Also set as environment variable `BUILD_NUMBER` |
| `project-version` | The project version from package.json                                     |
| `deployed`        | `true` if the build succeed and was supposed to deploy                    |

---

## `config-pip`

Configure pip build environment with build number, authentication, and default settings.

This action configures pip to pull packages from the internal JFrog Artifactory registry instead of the default PyPI.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.
> **Note:** This action replaces the deprecated `configure-pipx-repox` action from `sonarqube-cloud-github-actions` repository.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: SonarSource/ci-github-actions/config-pip@v1
  - uses: actions/setup-python@a26af69be951a213d495a4c3e4e4022e16d87065 # v5.6.0
    with:
      python-version: 3.12
  - run: pip install pipenv
```

### With Custom Artifactory Reader Role

```yaml
steps:
  - uses: SonarSource/ci-github-actions/config-pip@v1
    with:
      artifactory-reader-role: custom-reader
```

### With Working Directory and Caching Options

```yaml
steps:
  - uses: SonarSource/ci-github-actions/config-pip@v1
    with:
      working-directory: ./python-project
      disable-caching: false
```

### Input Environment Variables

| Environment Variable | Description                                                                          |
|----------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`       | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |

### Inputs

| Input                     | Description                                                                 | Default                                                              |
|---------------------------|-----------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`       | Relative path under github.workspace to execute the build in                | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                             | `private-reader` for private repos, `public-reader` for public repos |
| `repox-url`               | URL for Repox                                                               | Runner-dependent (see Edge section)                                  |
| `cache-paths`             | Cache paths to use (multiline)                                              | `~/.cache/pip`                                                       |
| `disable-caching`         | Whether to disable pip caching entirely                                     | `false`                                                              |

### Outputs

| Output         | Description                                                               |
|----------------|---------------------------------------------------------------------------|
| `BUILD_NUMBER` | The current build number. Also set as environment variable `BUILD_NUMBER` |

### Output Environment Variables

| Environment Variable          | Description                                                         |
|-------------------------------|---------------------------------------------------------------------|
| `BUILD_NUMBER`                | The current build number                                            |
| `ARTIFACTORY_ACCESS_TOKEN`    | Access token for Artifactory authentication                         |
| `ARTIFACTORY_USERNAME`        | Username for Artifactory authentication                             |
| `ARTIFACTORY_URL`             | Artifactory (Repox) URL. E.x.: `https://repox.jfrog.io/artifactory` |

See also [`get-build-number`](#get-build-number) output environment variables.

### Migration from configure-pipx-repox

If you're currently using `SonarSource/sonarqube-cloud-github-actions/configure-pipx-repox@master`, you can replace it with:

```yaml
# Old
- uses: SonarSource/sonarqube-cloud-github-actions/configure-pipx-repox@master

# New
- uses: SonarSource/ci-github-actions/config-pip@v1
```

Both actions produce the same configuration and are functionally equivalent.

---

## `config-go`

Configure Go to resolve modules through the internal JFrog Artifactory registry (Repox) instead of the public Go proxy.

The action reads the read-only Repox credentials from Vault and exports `GOPROXY` for the following steps, without a `direct`
fallback. `GOSUMDB` is left at its default value. Run it after `actions/setup-go` and
before any `go` command.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: read` for `actions/checkout`

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.

### Usage

```yaml
permissions:
  id-token: write
  contents: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: actions/setup-go@v6
  - uses: SonarSource/ci-github-actions/config-go@v2
  - run: go test ./...
```

### Inputs

| Input                     | Description                                     | Default                                                                                |
| ------------------------- | ----------------------------------------------- | -------------------------------------------------------------------------------------- |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault | `private-reader` for private repositories, and `public-reader` for public repositories |
| `repox-url`               | URL for Repox used to resolve dependencies      | SaaS on GitHub-hosted runners and the production Edge on self-hosted runners           |

On self-hosted runners, the default is the production Edge, whose Go repository currently serves only content already cached on SaaS;
pass `repox-url: https://repox.jfrog.io` to resolve all modules.

### Environment variables

| Variable  | Description                                                                |
| --------- | -------------------------------------------------------------------------- |
| `GOPROXY` | Repox Go repository URL with credentials, exported for the following steps |

---

## `config-uv`

Configure uv build environment with build number, JFrog CLI authentication, and caching.

This action configures `jf config` for the Repox server.
It also sets native `UV_INDEX_*` credentials so uv resolves dependencies from Artifactory instead of PyPI.

There is no `jf uv-config` command. Configure indexes in `pyproject.toml` and run `jf uv` subcommands.

See the [JFrog uv documentation](https://docs.jfrog.com/artifactory/docs/jf-uv).

Repositories using uv should declare the Repox index in `pyproject.toml`:

```toml
[[tool.uv.index]]
name = "repox"
url = "https://repox.jfrog.io/artifactory/api/pypi/sonarsource-pypi/simple"
default = true
```

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies

#### Other Dependencies

The `uv` tool must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
permissions:
  id-token: write
  contents: write
  actions: read
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: step-security/mise-action@a225bbd7c202ddf57dd76dff22bb7992f6314173 # v5.1.2
  - uses: SonarSource/ci-github-actions/config-uv@v1
  - run: jf uv sync
```

For build-info collection, pass `--build-name` and `--build-number` to `jf uv` and publish with `jf rt build-publish`.

### Input Environment Variables

| Environment Variable | Description                                                                          |
|----------------------|--------------------------------------------------------------------------------------|
| `BUILD_NUMBER`       | If present, it will be reused by the [`get-build-number`](#get-build-number) action. |

### Inputs

| Input                     | Description                                                                 | Default                                                              |
|---------------------------|-----------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`       | Relative path under github.workspace to execute the build in                | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                             | `private-reader` for private repos, `public-reader` for public repos |
| `uv-index-name`           | Name of the uv index in `pyproject.toml` to authenticate                    | `repox`                                                              |
| `repox-url`               | URL for Repox                                                               | Runner-dependent (see Edge section)                                  |
| `uv-cache-dir`            | Path to the uv cache directory, relative to GitHub workspace                | `.cache/uv`                                                          |
| `disable-caching`         | Whether to disable uv caching entirely                                      | `false`                                                              |

### Outputs

| Output         | Description                                                               |
|----------------|---------------------------------------------------------------------------|
| `BUILD_NUMBER` | The current build number. Also set as environment variable `BUILD_NUMBER` |

### Output Environment Variables

| Environment Variable      | Description                                           |
|---------------------------|-------------------------------------------------------|
| `BUILD_NUMBER`            | The current build number                              |
| `UV_INDEX_REPOX_USERNAME` | Repox username for uv (`repox` index name)            |
| `UV_INDEX_REPOX_PASSWORD` | Repox access token for uv                             |
| `UV_KEYRING_PROVIDER`     | Set to `disabled` when index credentials are injected |
| `UV_CACHE_DIR`            | Path to the uv cache directory                        |

See also [`get-build-number`](#get-build-number) output environment variables.

---

## `config-bun`

Configure Bun to resolve npm packages from Repox with the matching reader token, and cache Bun installs.

The action sets [Bun's registry environment variables](https://bun.sh/docs/pm/cli/install). They replace the default
registry and token configured in `bunfig.toml` or `.npmrc`; scoped registries are not changed.

Bun downloads each locked package from the tarball URL written in `bun.lock`, not from the configured registry. Commit a
`bun.lock` resolved through the same Repox as the selected `repox-url`.

The action does not install Bun or dependencies, and does not manage the build number.

### Requirements

#### Required GitHub Permissions

- `id-token: write`

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies

#### Other Dependencies

The `bun` tool must be pre-installed. Use of `mise` is recommended.

### Usage

```yaml
permissions:
  id-token: write
steps:
  - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
  - uses: step-security/mise-action@a225bbd7c202ddf57dd76dff22bb7992f6314173 # v5.1.2
  - uses: SonarSource/ci-github-actions/config-bun@v2
  - run: bun ci
```

### Inputs

| Input                     | Description                                                                 | Default                                                              |
|---------------------------|-----------------------------------------------------------------------------|----------------------------------------------------------------------|
| `working-directory`       | Relative path under github.workspace containing `bun.lock`                  | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                             | `private-reader` for private repos, `public-reader` for public repos |
| `repox-url`               | URL for Repox                                                               | Runner-dependent (see Edge section)                                  |
| `disable-caching`         | Whether to disable Bun install caching entirely                             | `false`                                                              |

### Outputs

| Output     | Description                                                                                     |
|------------|-------------------------------------------------------------------------------------------------|
| `registry` | The npm registry URL selected for Bun. Also set as environment variable `BUN_CONFIG_REGISTRY`   |

### Output Environment Variables

| Environment Variable       | Description                                       |
|----------------------------|---------------------------------------------------|
| `BUN_CONFIG_REGISTRY`      | npm registry URL under the selected Repox         |
| `BUN_CONFIG_TOKEN`         | Repox reader access token for that registry       |
| `ARTIFACTORY_USERNAME`     | Repox reader username                             |
| `ARTIFACTORY_ACCESS_TOKEN` | Repox reader access token                         |

---

## `config-nuget`

Configure NuGet authentication and resolve the Repox package sources of NuGet configuration files through `repox-url`.

The action reads a Repox reader token from Vault and exports it as `ARTIFACTORY_USER` and `ARTIFACTORY_PASSWORD`, the variables
referenced by the `packageSourceCredentials` of the NuGet configuration files. Unless `repox-url` is `https://repox.jfrog.io`,
every package source `value` starting with `https://repox.jfrog.io/artifactory/` in the listed files is rewritten to `repox-url`,
so the committed files can keep SaaS Repox for local builds. Other attributes, such as `trustedSigners` service indexes, are unchanged.

> **Note:** The listed files are rewritten in place, so the checkout has local modifications for the rest of the job. Do not commit them,
> for example with `git add -A`, and exclude them from any diff check.

Calling the action again in the same job, for example with other `nuget-config-files`, is supported: files that already resolve
through `repox-url` are skipped. Unlike `config-maven` or `config-npm`, it therefore has no `CONFIG_NUGET_COMPLETED` guard.

The action does not cache NuGet packages. The global packages folder or a `RestorePackagesPath` is specific to each repository, so
cache it in the calling workflow, for example with [`SonarSource/gh-action_cache`](https://github.com/SonarSource/gh-action_cache)
keyed on `packages.lock.json`.

### Requirements

#### Required GitHub Permissions

- `id-token: write`

#### Required Vault Permissions

- `public-reader` or `private-reader`: Artifactory role for reading dependencies.

### Usage

```yaml
permissions:
  id-token: write
steps:
  - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
  - uses: SonarSource/ci-github-actions/config-nuget@v2
    with:
      nuget-config-files: |
        NuGet.Config
        its/NuGet.config
  - run: dotnet restore
```

### Inputs

| Input                     | Description                                                                           | Default                                                              |
|---------------------------|---------------------------------------------------------------------------------------|----------------------------------------------------------------------|
| `nuget-config-files`      | NuGet configuration files to update (multiline), relative to `working-directory`      | `NuGet.Config`                                                       |
| `working-directory`       | Relative path under github.workspace to execute the action in                         | `.`                                                                  |
| `artifactory-reader-role` | Suffix for the Artifactory reader role in Vault                                       | `private-reader` for private repos, `public-reader` for public repos |
| `repox-url`               | URL for Repox                                                                         | Runner-dependent (see Edge section)                                  |

### Output Environment Variables

| Environment Variable       | Description                                 |
|----------------------------|---------------------------------------------|
| `ARTIFACTORY_URL`          | Repox Artifactory URL used for resolving    |
| `ARTIFACTORY_USERNAME`     | Repox username                              |
| `ARTIFACTORY_ACCESS_TOKEN` | Repox access token                          |
| `ARTIFACTORY_USER`         | Repox username for NuGet configurations     |
| `ARTIFACTORY_PASSWORD`     | Repox access token for NuGet configurations |

---

## `promote`

This action promotes a build in JFrog Artifactory and updates the GitHub status check accordingly.

The GitHub status check is named `repox-${GITHUB_REF_NAME}`.

> **Note:** This action automatically calls [`get-build-number`](#get-build-number) to manage the build number. `promote` is intended
> to run as a job in the same workflow run as the job that built and deployed the artifacts (e.g. `needs: [build]`) - it then
> automatically reuses that job's build number, no manual wiring through job outputs/`env:` is needed. Since v2 this reuse is
> coordinated through [Git References](#git-references).

When `promote` is called several times in the same job, the mise installation is done by the first call only.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: write`
- `actions: read` for automatic build-number lock recovery

Automatic lock recovery requires `actions: read`. See [Git References](#git-references) for recovery conditions.

#### Required Vault Permissions

- `promoter`: Artifactory role for the promotion.
- `promotion`: custom GitHub token for promotion.

#### Other Dependencies

Required properties in the build info:

- `buildInfo.env.ARTIFACTORY_DEPLOY_REPO`: Repository to deploy to (e.g. `sonarsource-deploy-qa`). It can also be set as an input.
- `buildInfo.env.PROJECT_VERSION`: Version of the project (e.g. 1.2.3). Can also be set as an environment variable to override the build
  info value.

### Usage

**Basic usage (version from JFrog build info):**

```yaml
promote:
  needs:
    - build
  runs-on: sonar-xs
  name: Promote
  permissions:
    id-token: write
    contents: write
    actions: read
  steps:
    # BUILD_NUMBER is automatically reused from the `build` job's run - no manual wiring needed.
    - uses: SonarSource/ci-github-actions/promote@v1
```

**With custom project version:**

```yaml
promote:
  needs:
    - build
  runs-on: sonar-xs
  name: Promote
  permissions:
    id-token: write
    contents: write
    actions: read
  env:
    PROJECT_VERSION: '2.0.0-custom'  # Override version from JFrog build info
  steps:
    - uses: SonarSource/ci-github-actions/promote@v1
```

### Input Environment Variables

| Environment Variable | Description                                                                                                                                                                                            |
|----------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `BUILD_NUMBER`       | If present, it will be reused by the [`get-build-number`](#get-build-number) action. Not needed when `promote` runs in the same workflow run as the job that built the artifacts - see the note above. |
| `PROJECT_VERSION`    | Version of the project (e.g. 1.2.3). If set, it takes precedence over the version from JFrog build info.                                                                                               |

### Inputs

| Input                     | Description                                                                                                               | Default                  |
|---------------------------|---------------------------------------------------------------------------------------------------------------------------|--------------------------|
| `promote-pull-request`    | Whether to promote pull request artifacts. Requires `deploy-pull-request` input to be set to `true` in the build action   | `false`                  |
| `multi-repo`              | If true, promotes to public and private repositories. For projects with both public and private artifacts                 | (optional)               |
| `artifactory-deploy-repo` | Repository to deploy to. If not set, it will be retrieved from the build info                                             | (optional)               |
| `artifactory-target-repo` | Target repository for the promotion. If not set, it will be determined based on the branch type and the deploy repository | (optional)               |
| `build-name`              | Name of the JFrog build to promote.                                                                                       | `<Repository name>`      |

### Outputs

This action does not provide any outputs.

---

## `pr_cleanup`

Automatically clean up caches and artifacts associated with a pull request when it is closed.

### Requirements

#### Required GitHub Permissions

- `actions: write`: Required to delete caches and artifacts.

### Usage

```yaml
name: Cleanup PR Resources
on:
  pull_request:
    types:
      - closed

jobs:
  cleanup:
    runs-on: sonar-xs
    permissions:
      actions: write
    steps:
      - uses: SonarSource/ci-github-actions/pr_cleanup@v1
```

### Inputs

No inputs are required for this action.

### Outputs

No outputs are provided by this action.

---

## `code-signing`

Install and configure DigiCert smctl and jsign tools for code signing with caching support.

This action provides a complete setup for DigiCert's SigningManager tools (smctl) and jsign with intelligent caching
to avoid re-downloading tools on every run. It handles all DigiCert authentication setup and environment configuration.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: read`

#### Required Vault Permissions

- `development/kv/data/sign/digicert`: DigiCert signing credentials including:
  - `apikey`: DigiCert API key for downloading tools
  - `client_cert_file_base64`: Base64-encoded client certificate
  - `cert_fp`: Certificate fingerprint (SHA1 hash)
  - `client_cert_password`: Client certificate password
  - `host`: DigiCert SigningManager host URL

#### Other Dependencies

- Linux runner
- Java installed

### Usage

```yaml
    steps:
      - build:
        # Build artifacts
      - name: Setup DigiCert Client Tools
        uses: SonarSource/ci-github-actions/code-signing@v1
      - name: Sign artifacts
        run: |
          # smctl and jsign are now available and configured, use them in run block or in your custom scripts
          smctl sign --keypair-alias=key_525594307 --config-file "${SMTOOLS_PATH}/pkcs11properties.cfg" --input ${fileToSign}.dll --tool jsign
```

### Inputs

| Input                  | Description                                                     | Default |
|------------------------|-----------------------------------------------------------------|---------|
| `jsign-version`        | Version of jsign to install                                     | `7.2`   |
| `force-download-tools` | Force download both DigiCert and jsign tools (disables caching) | `false` |

### Environment Variables Set

After running this action, the following environment variables are available:

- `SM_HOST`: DigiCert SigningManager host URL
- `SM_API_KEY`: DigiCert API key
- `SM_CLIENT_CERT_FILE`: Path to the decoded client certificate file
- `SM_CLIENT_CERT_PASSWORD`: Client certificate password
- `SM_CODE_SIGNING_CERT_SHA1_HASH`: Certificate fingerprint for signing
- `SMTOOLS_PATH`: Path where SMTools are installed, certificate and `.cfg` file is stored.

---

## `check-sca`

Verify that SonarQube SCA (Software Composition Analysis) ran for the project.

The action discovers project keys from `.github/repo-metadata.yaml`, `.sonarlint/connectedMode.json`, `sonar-project.properties`,
`pom.xml`, `build.gradle(.kts)`, and `GITHUB_REPOSITORY`, then polls the Next, SonarCloud US, and SonarCloud EU instances. It fails
if SCA data is missing on every platform after the timeout.

### Manually setting the project key for the check

For repos that don't have standard SonarQube config files (e.g. repos using SonarCloud Automatic Analysis), create
`.github/repo-metadata.yaml` with the project key under the `check-sca` section:

```yaml
check-sca:
  project-key: your-project-key
```

### Monorepos

Use `all` mode to require SCA data for every explicit project key. Configure it in `.github/repo-metadata.yaml`:

```yaml
check-sca:
  project-key:
    - capability-backend
    - capability-frontend
  project-key-mode: all
  repository-key-fallback: false
```

Use a scalar with comma-separated keys or the block sequence shown above. Action inputs accept comma- or
newline-separated keys:

```yaml
with:
  project-key: |
    capability-backend
    capability-frontend
  project-key-mode: all
  repository-key-fallback: 'false'
```

Each option is resolved in this order:

1. The action input, when not empty.
2. `check-sca.<option>` in `.github/repo-metadata.yaml` (`.yaml` takes precedence over `.yml`).
3. The default: `any` for `project-key-mode`, `true` for `repository-key-fallback`.

If the `project-key` input is set, the metadata keys are ignored, not merged. Entries are trimmed, and blank entries and
duplicates are dropped.

In `all` mode, only explicit keys are checked. Discovered aliases and the repository-name key cannot
satisfy a missing required key. In `any` mode, configuration discovery remains enabled and one successful
key is sufficient. Set `repository-key-fallback: false` to omit the derived repository-name key in `any`
mode. Both `all` mode and disabled fallback require at least one explicit key. Invalid modes and boolean
values fail before polling. `working-directory` does not change the root metadata location.

Each key can have SCA data on a different platform or supported branch/PR probe. A measure of zero is valid.
Completed keys are retained between polling rounds. One overall timeout applies to the set. A timeout
reports each unresolved key and its own diagnosis. The workflow summary lists verified and unresolved keys.
See the [SCA Scanning Checks FAQ](https://xtranet-sonarsource.atlassian.net/wiki/spaces/Platform/pages/5136908364/SCA+Scanning+Checks#FAQ)
for troubleshooting.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: read`

#### Vault Access

The action reads shared SonarQube credentials from Vault using the repo's auto-provisioned `github-{org}-{repo}` role. No per-repo
configuration is required for SonarSource repositories. If Vault auth fails (e.g. the repo doesn't have a Vault role provisioned), the
action fails with a link to the
[Vault End-User docs](https://xtranet-sonarsource.atlassian.net/wiki/x/ooAenQ#GitHub-Presets). The following Vault paths are read:

- `development/kv/data/next`
- `development/kv/data/sonarqube-us`
- `development/kv/data/sonarcloud`

### Usage

```yaml
name: SCA Check
on:
  pull_request:
  merge_group:

permissions:
  id-token: write
  contents: read

jobs:
  verify-sca:
    runs-on: sonar-xs
    steps:
      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
      - uses: SonarSource/ci-github-actions/check-sca@v1
```

### Inputs

| Input                     | Description                                                                                                                                                                                                                                                                                                                                        | Default |
| ------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- |
| `project-key`             | Explicit SonarQube project keys, separated by commas or newlines. In `any` mode they are checked first, then keys discovered from config files. In `all` mode they are the only keys checked and every one must have SCA data.                                                                                                                     | `''`    |
| `project-key-mode`        | How many project keys must have SCA data: `any` (default) passes when one key has data, `all` requires every explicit key. If empty, `check-sca.project-key-mode` from `.github/repo-metadata.yaml` is used, then `any`.                                                                                                                           | `''`    |
| `repository-key-fallback` | In `any` mode, whether to also check the project key derived from the repository name (`SonarSource/my-repo` becomes `SonarSource_my-repo`): `true` (default) or `false`. Ignored in `all` mode. If empty, `check-sca.repository-key-fallback` from `.github/repo-metadata.yaml` is used, then `true`. `false` requires at least one explicit key. | `''`    |
| `poll-timeout`            | Maximum time in seconds to poll for SCA results before failing.                                                                                                                                                                                                                                                                                    | `300`   |
| `poll-interval`           | Time in seconds between polling attempts.                                                                                                                                                                                                                                                                                                          | `15`    |
| `working-directory`       | Relative path under `github.workspace` to look for project config files.                                                                                                                                                                                                                                                                           | `.`     |

### Outputs

| Output                | Description                                                                                                                                    |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `sca-verified`        | Whether the selected `any` or `all` requirement passed (`true` or `false`)                                                                     |
| `platform`            | The SonarQube platform where SCA was found (`next`, `sqc-us`, or `sqc-eu`). Only set on success in `any` mode.                                 |
| `project-key`         | The project key where SCA was verified. Only set on success in `any` mode.                                                                     |
| `verified-projects`   | JSON array of verified pairs, for example `[{"project-key":"backend","platform":"next"}]`. Available after polling, including partial failure. |
| `unresolved-projects` | JSON array of project keys still missing data after polling.                                                                                   |

In `all` mode the legacy `platform` and `project-key` outputs remain empty. Use `verified-projects`
for the complete result.

---

## `update-release-channel`

Updates per-channel release files on `binaries.sonarsource.com` so consumers can discover the currently published
version for each release channel of a product. Writes two files per channel:
`<prefix>/<product>/<channel>.json` and `<prefix>/<product>/<channel>.version`. The JSON body follows the
[v1 schema](update-release-channel/schema/v1.json); the `.version` file contains only the version string. See
[schema/README.md](update-release-channel/schema/README.md) for the JSON field contract.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: read`

#### Required Vault Permissions

- `development/aws/sts/downloads`: STS credentials to write to `s3://downloads-cdn-eu-central-1-prod`. This is the same
  preset already provisioned for `SonarSource/gh-action_release`.

#### Other Dependencies

The action installs the AWS CLI on demand via `mise` — no other tooling needs to be pre-installed on the runner.

### Usage

As a release-workflow follow-up job (automated `latest` promotion):

```yaml
jobs:
  release:
    uses: SonarSource/gh-action_release/.github/workflows/main.yaml@7.0.1
    with: { ... }

  update-channel:
    needs: release
    if: ${{ !inputs.dryRun }}
    runs-on: sonar-xs
    permissions:
      id-token: write
      contents: read
    steps:
      - uses: SonarSource/ci-github-actions/update-release-channel@v1
        with:
          version: ${{ inputs.version }}
```

As a standalone `workflow_dispatch` (manual ops — rollback, delayed promotion, backfill):

```yaml
on:
  workflow_dispatch:
    inputs:
      version: { required: true, type: string }
      channel: { required: true, type: choice, options: [latest, stable, beta, rc, dogfood] }

jobs:
  update-channel:
    runs-on: sonar-xs
    environment: release-channel-admin   # recommended; see note below
    permissions:
      id-token: write
      contents: read
    steps:
      - uses: SonarSource/ci-github-actions/update-release-channel@v1
        with:
          version: ${{ inputs.version }}
          channel: ${{ inputs.channel }}
```

Referencing a `release-channel-admin` GitHub Environment (configured with required reviewers) is recommended for
manual-ops workflows so every manual write requires an approver. The action runs without it — the gate is opt-in,
set up per consuming repo. Environments at SonarSource are managed in
[`re-service-config`](https://github.com/SonarSource/re-service-config) via the `github_repository_environment`
Terraform resource; add the environment for your repo there alongside the existing examples.

### Inputs

| Input     | Description                                                                                                | Default                               |
|-----------|------------------------------------------------------------------------------------------------------------|---------------------------------------|
| `version` | Version the channel should point at (e.g. `0.9.0.977`). Required.                                          | —                                     |
| `channel` | Release channel name. One of `latest`, `stable`, `beta`, `rc`, `dogfood`.                                  | `latest`                              |
| `prefix`  | S3 key prefix under the bucket. Other values warn but are accepted.                                        | `Distribution`                        |
| `product` | Product folder name on S3. Set explicitly when the S3 folder differs from the GitHub repo name.            | `${{ github.event.repository.name }}` |
| `dryRun`  | Resolve and validate inputs, print the planned `PutObject`, skip Vault + AWS calls.                        | `false`                               |

### Outputs

| Output        | Description                                                                                           |
|---------------|-------------------------------------------------------------------------------------------------------|
| `bucket`      | S3 bucket of the channel files.                                                                       |
| `key`         | S3 key of the JSON pointer file (e.g. `Distribution/<product>/<channel>.json`).                       |
| `url`         | Public URL of the JSON pointer file.                                                                  |
| `body`        | Content of the JSON pointer file.                                                                     |
| `version-key` | S3 key of the sibling plain-text version file (e.g. `Distribution/<product>/<channel>.version`).      |
| `version-url` | Public URL of the sibling plain-text version file.                                                    |
| `version`     | Content of the sibling plain-text version file.                                                       |

---

## `report-ci-metrics`

Aggregate per-job CI resource metrics from the current workflow run and post a sticky pull-request comment summarising them,
with trend deltas against the latest default-branch run. On a default-branch push it writes the same summary (delta vs the
previous default-branch run) to the job summary instead of a comment.

### Usage

Add a dedicated reporting job that runs after all the jobs you want covered. It must run on every outcome (`if: always()`) so the
report is produced even when an earlier job fails. To get trend lines, let it run on both pull requests and default-branch pushes:

```yaml
jobs:
  report-ci-metrics:
    needs: [build, test, lint]  # list every job whose metrics you want reported
    if: always() && (github.event_name == 'pull_request' || github.ref == format('refs/heads/{0}', github.event.repository.default_branch))
    runs-on: sonar-xs
    permissions:
      actions: read           # read sibling job logs via the Actions API
      pull-requests: write    # post / update the sticky comment (PR runs)
    steps:
      - uses: SonarSource/ci-github-actions/report-ci-metrics@v1
```

### How it works

1. Lists the run's jobs via the GitHub Actions API and downloads each completed sibling's log.
2. Recovers the metrics JSON that the runner-side CI-metrics hook emitted into the log (a sentinel-wrapped block), skipping the
   report job itself and any job without a metrics block.
3. Renders a headline of run totals (CPU-seconds, peak memory, network, cache) plus foldable per-job and cache breakdown tables.
4. Computes a **trend line** against a baseline run found via the Actions API (latest default-branch run for a PR; the previous
   default-branch run for a default-branch push), showing the cache hit-rate delta and the worst-job peak-memory-vs-limit delta.
   Shows `no baseline yet` on the first run or when the baseline's logs have aged out.
5. On a pull request, posts a sticky comment matched by a hidden marker — re-runs update the same comment instead of duplicating
   it. On a default-branch push, writes the headline + trend to the job summary. If no sibling produced metrics, nothing is posted.

### Scope and behaviour

- Metrics are produced only on **Linux ARC and WarpBuild runners** where the CI Metrics runner hook runs; jobs on other runners
  simply contribute no data.
- **Fail-open**: any error is logged as a warning and the step exits `0`, so this action never fails the workflow.
- The trend deliberately covers only **cache hit-rate** and **peak memory vs limit** — the two signals attributable to a PR's
  diff. Run duration and network bandwidth are dominated by infrastructure noise, so they are shown as current values only (in
  the per-job table), not as trend deltas.
- Baselines are recovered by re-reading the baseline run's job logs (same mechanism as the current run); there is no separate
  persisted store, so trend availability is bounded by Actions log retention.

---

## `public-sync`

This action syncs the public part of a private repository to its public mirror with [Copybara](https://github.com/google/copybara),
e.g. `sonar-iac-enterprise` to `sonar-iac`. It is the standard for private to public mirrors; `public-git-sync` is deprecated.

The action works the same whether the private and public repositories are in the same GitHub organization or not:

- It checks out the private repository with full history and reads it from that checkout. Each GitHub URL of the Copybara
  configuration is resolved with the GitHub API, which follows transfers and renames, and the URLs whose repository ID is the one
  of this repository are rewritten to the checkout with git `insteadOf`. For example, `https://github.com/SonarSource/<repo>.git`
  still matches after a transfer to `Sonar-Private`, while the public mirror does not. The private repository needs no extra
  token, and the configuration needs no change when the repository moves or is renamed.
- The action fails before running Copybara if no URL of the configuration resolves to this repository.

The Vault `public-sync` token is only used to push to the public mirror. The git settings and credentials are written to a
temporary directory removed at the end of the step; the runner's global git configuration is not changed.

Java 25 (required by current Copybara) and the Copybara jar are installed with mise through
[`mise-action-wrapper`](https://github.com/SonarSource/mise-action-wrapper), from
[`public-sync/mise/mise.toml`](public-sync/mise/mise.toml) and its lock file
[`public-sync/mise/mise.lock`](public-sync/mise/mise.lock). The lock file pins the SHA-256 of each download, and mise fails the
install on a mismatch. Copybara uses the `github:` backend rather than `ubi:`, because mise records checksums for `github:` tools
in the lock file. Renovate updates both files in the same pull request, and the wrapper caches the installation in S3.

Unlike `config-npm`, which moves the caller's mise files aside while it runs, the mise files of this action live in their own
`public-sync/mise/` folder, and the action limits mise to that folder (`MISE_CEILING_PATHS`). mise then reads neither the
caller's configuration nor this repository's, and the caller's files are never moved, so a failed step cannot leave them
displaced.

Copybara exit code 4 (nothing to sync) is a success, with output `changed=false`.

### Requirements

#### Required GitHub Permissions

- `id-token: write`
- `contents: read`

#### Required Vault Permissions

- `private-reader` (or `public-reader` for a public repository): Artifactory role, required by `mise-action-wrapper` to configure
  Repox for mise.
- `public-sync`: custom GitHub token on the organization of the **public** repository, with `contents: write` and
  `workflows: write` on the public repository. When the private repository is in another organization, set `organization` to the
  public repository's organization:

```yaml
customs:
  - suffix: public-sync
    description: sync sonar-iac-enterprise to sonar-iac
    organization: SonarSource
    repositories: [sonar-iac]
    permissions:
      contents: write
      workflows: write
```

#### Other Dependencies

- A Copybara configuration in the repository whose origin is an HTTPS URL of this repository, current or from before a transfer
  or rename, as a string literal or a top-level constant (e.g. `privateUrl = "https://github.com/SonarSource/<repo>.git"`).
- The action sets up Java 25 with mise, which also sets `JAVA_HOME` and `PATH` for the next steps of the job.

### Usage

```yaml
name: Public Sync
on:
  push:
    branches:
      - master
  workflow_dispatch:

jobs:
  public-sync:
    runs-on: sonar-xs
    permissions:
      id-token: write
      contents: read
    concurrency:
      group: public-sync
      cancel-in-progress: false
    steps:
      - uses: SonarSource/ci-github-actions/public-sync@v2
        with:
          config: .github/copybara/copy.bara.sky
```

**First sync to an existing public repository.** When the public repository has no `GitOrigin-RevId` label from Copybara yet,
start from the private commit it currently matches:

```yaml
      - uses: SonarSource/ci-github-actions/public-sync@v2
        with:
          config: .github/copybara/copy.bara.sky
          copybara-options: --force --last-rev 0123456789abcdef0123456789abcdef01234567
```

### Inputs

| Input              | Description                                                                                                            | Default   |
|--------------------|------------------------------------------------------------------------------------------------------------------------|-----------|
| `config`           | Path to the Copybara configuration, relative to the repository root (e.g. `.github/copybara/copy.bara.sky`). Required. | -         |
| `workflow`         | Name of the Copybara workflow to run.                                                                                  | `default` |
| `copybara-options` | Extra Copybara options, e.g. `--force --last-rev <sha>` for a first sync.                                              | (empty)   |

### Outputs

| Output    | Description                                                                                   |
|-----------|-----------------------------------------------------------------------------------------------|
| `changed` | `true` if changes were pushed to the public repository, `false` if there was nothing to sync. |

## Deployment Strategy

All build actions (`build-maven`, `build-gradle`, `build-npm`, `build-yarn`, `build-poetry`) share the same branch-based deployment and
SonarQube analysis strategy. Shared helper predicates and orchestration utilities are provided by `shared/common-functions.sh`, while the
concrete deploy and scan behavior is implemented in each build script:

| Branch                                | Deploy   | SonarQube |
|---------------------------------------|----------|-----------|
| Default branch (`master`, `main`)     | yes      | yes       |
| Maintenance (`branch-*`)              | yes      | yes       |
| Pull request                          | optional | yes       |
| Dogfood (`dogfood-on-*`)              | yes      | no        |
| Long-lived feature (`feature/long/*`) | yes      | yes       |
| Other branches                        | no       | no        |

- Pull request deployment requires `deploy-pull-request: 'true'`.
- SonarQube analysis also requires either `sonar-platform` to be set (not `none`) or `run-shadow-scans: 'true'` (in which case
  `sonar-platform` is ignored and the deployment is disabled).
- All build actions support a `deploy: 'false'` input to override deployment regardless of branch.

---

## Provenance Attestation

The build actions in this repository can automatically generate SLSA build provenance
attestations for produced artifacts when the build is considered deployable. This feature is
powered by [`actions/attest-build-provenance`](https://github.com/actions/attest-build-provenance).

Attestations identify the artifact(s) that serve as the subject of the attestation. The `build-*` actions
attempt to discover these subjects automatically using conventional build output locations and
common file types for each ecosystem. Automatic discovery runs only when deployment is enabled.
The attestation step runs when `provenance` parameter is enabled and artifact paths are available (either via
`provenance-artifact-paths` or from the build output); otherwise, it is skipped.

### Ecosystem assumptions (automatic discovery)

- Gradle
  - Locations: `**/build/libs/**`, `**/build/distributions/**`, `**/build/reports/**` (for SBOM JSONs)
  - File types: `*.jar`, `*.war`, `*.ear`, `*.zip`, `*.tar.gz`, `*.tar`, `*.json`
  - Exclusions: `*-sources.jar`, `*-javadoc.jar`, `*-tests.jar`

- Maven
  - Location: `**/<project.build.directory>/**` (queried via Maven); falls back to `target/`
  - File types: `*.jar`, `*.war`, `*.ear`, `*.zip`, `*.tar.gz`, `*.tar`, `*.pom`, `*.json`
  - Exclusions: `*-sources.jar`, `*-javadoc.jar`, `*-tests.jar`
  - Skip rule: if `maven.deploy.skip=true` is effective, attestation is skipped for that module

- Poetry (Python)
  - Location: `dist/`
  - File types: `*.whl`, `*.tar.gz`, `*.json`

- NPM
  - Location: `.attestation-artifacts/`
  - File types: `*.tgz`

- Yarn
  - Location: `.attestation-artifacts/`
  - File types: `*.tgz`

These assumptions are based on widely-used industry conventions and on how artifacts are currently
published to our Artifactory. They should cover most repositories, but they are not exhaustive. If
needed, you can customize the paths via the `provenance-artifact-paths` input.

### Manually specify subjects when needed

For complete accuracy, we recommend explicitly specifying the artifacts to attest using the
`provenance-artifact-paths` input. Repository owners know best what their build produces, so
providing explicit paths might be sometimes preferable. `provenance-artifact-paths` is passed to
`actions/attest-build-provenance` as the `subject-path` input. It may be a glob pattern or a
newline-separated list of paths (total subject count cannot exceed 1024). See upstream docs for
details and more examples: [`actions/attest-build-provenance`](https://github.com/actions/attest-build-provenance).

Example with a build action (same idea applies to other actions):

```yaml
- uses: SonarSource/ci-github-actions/build-maven@v1
  with:
    provenance-artifact-paths: |
      target/*.jar
      target/*bom.json
```

---

## Release

Before making a release, ensure that all the dummy dogfooding actions succeed and that their badges are green.
See the [Dogfooding Status](#dogfooding-status) at the top of this README.

Follow semantic versioning principles when determining the new version number based on the nature of the changes (**new features**,
improvements, fixes, documentation, and **breaking changes**).

1. Create a new GitHub release on <https://github.com/SonarSource/ci-github-actions/releases>

    Semantic versioning is crucial for clear communication of the changes in each release:

    - Increase the **patch** number for **bug fixes**, **improvements**, and **documentation updates**,
    - Increase the **minor** number for **new features**,
    - Increase the **major** number for **breaking changes**.

    Edit the generated release notes to curate the highlights and key fixes. Make sure that the notes are clear and informative.

    ```markdown
    ## What's Changed
    ### New Features
    * BUILD-... by @username in https://github.com/SonarSource/ci-github-actions/pull/...

    ### Improvements
    * ...

    ### Bug Fixes
    * ...

    ### Documentation
    * ...

    ## New Contributors
    * ...

    ---

    Additional notes, examples, or references if applicable.

    **Full Changelog**: https://github.com/SonarSource/ci-github-actions/compare/...
    ```

    Make sure to include any **breaking changes** in the notes.

2. After release, the `v*` branch must be updated for pointing to the new tag.

    ```shell
    git fetch --tags
    git update-ref -m "reset: update branch v1 to tag 1.y.z" refs/heads/v1 1.y.z
    git push origin v1
    ```

3. Communicate Updates, Changes and Migrations

    Communicate the new release on the [#ops-platform-releases](https://sonarsource.enterprise.slack.com/archives/C0A6RL3L9BP) Slack
    channel.

    > 🚀 **New release `1.y.z` of `ci-github-actions`** (`v1` branch updated) 🚀
    >
    > ---
    >
    > **✨ What's New**
    >
    > - _Curated highlights from release notes: new features, important new options_
    >
    > **⚡ Improvements**
    >
    > - _Curated highlights from release notes: improvement and upgrades_
    >
    > **🐛 Bug Fixes**
    >
    > - _Curated highlights from release notes_
    >
    > **📚 Documentation**
    >
    > - _Curated highlights from release notes_
    >
    >
    > For all the details, you can
    > [read the full release notes on GitHub](https://github.com/SonarSource/ci-github-actions/releases/tag/1.y.z).

    Communicate major updates, changes and migrations that require action from users following as indicated in
    the [Updates, Changes and Migrations for Squads - Platform](https://xtranet-sonarsource.atlassian.net/wiki/spaces/Platform/pages/4385374219/Updates+Changes+and+Migrations+for+Squads+-+Platform#Usage-of-Communication-Channels)
    xtranet page.
