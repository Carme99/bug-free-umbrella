# Changelog

![Version](https://img.shields.io/badge/version-2.2.0-blue)
![Release Date](https://img.shields.io/badge/release-2026--12--15-green)
![Catalogued Scripts](https://img.shields.io/badge/catalogued%20scripts-381-orange)
![Scripts on Disk](https://img.shields.io/badge/scripts%20on%20disk-566-orange)
![License](https://img.shields.io/badge/license-Apache%202.0-red)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue)

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## 📑 Table of Contents

- [🌂 About Our Release Names](#-about-our-release-names)
- **Latest Release:**
  - [v2.2.0 (2026-12-15) - Cascade - Release Safety and MCP Coverage](#220---2026-12-15---cascade---release-safety-and-mcp-coverage)
  - [v2.1.0 (2026-12-15) - Aurora - Automation and Supply Chain](#210---2026-12-15---aurora---automation-and-supply-chain)
  - [v2.0.5 (2026-12-15) - Breeze - Dependency and Test Integrity](#205---2026-12-15---breeze---dependency-and-test-integrity)
  - [v2.0.4 (2026-09-17) - Squall - Gate Integrity](#204---2026-09-17---squall---gate-integrity)
  - [v2.0.3 (2026-09-17) - Gale - Destructive-Operation Safety](#203---2026-09-17---gale---destructive-operation-safety)
  - [v2.0.2 (2026-09-17) - Installation Path Correction](#202---2026-09-17---installation-path-correction)
  - [v2.0.1 (2026-09-17) - Documentation Alignment Patch](#201---2026-09-17---documentation-alignment-patch)
  - [v2.0.0 (2026-09-16) - Coverage & Correctness](#200---2026-09-16---coverage--correctness)
- **Previous Releases** (historical, pre-relaunch versioning; dates are each release's own):
  - [v1.0.0 (2026-08-23) - Clean-Slate Relaunch](#100---2026-08-23---clean-slate-relaunch)
  - [v5.0.0 (2026-08-23) 🌪️ Hurricane - Platform & Distribution Release](#500---2026-08-23-🌪️-hurricane---platform--distribution-release)
  - [v4.4.0 (2026-08-20) 🌧️ Nimbus - Catalog & Intelligence Release](#440---2026-08-20-🌧️-nimbus---catalog--intelligence-release)
  - [v4.3.0 (2026-08-08) 🌈 Zephyr - Quality & Enforcement Release](#430---2026-08-08-🌈-zephyr---quality--enforcement-release)
  - [v4.2.0 (2026-08-06) ⛈️ Tempest - Security & Hardening Release](#420---2026-08-06-️-tempest---security--hardening-release)
  - [v4.1.0 (2026-04-17) ☔ Drizzle - Bug Fix Release](#410-drizzle-bug-fix-release)
  - [v4.0.0 (2026-03-03) 🌪️ Hurricane - Security Hardening](#400---2026-03-03-️-hurricane---security-hardening-release)
  - [v3.7.1 (2026-01-29) 🌂 Drizzle - Documentation & Security Hardening](#371---2026-01-29-️-drizzle---documentation--security-hardening-update)
  - [v3.7.0 (2026-01-21) 🌧️ Shower - Security & Maintenance](#370---2026-01-21-️-shower---security--maintenance-release)
  - [v3.6.0 (2026-01-16) 🌧️ Shower - Intune Device Management](#360---2026-01-16-️-shower---intune-device-management-scripts)
  - [v3.5.0 (2026-01-15) 🌧️ Shower - AVD Image Builder](#350---2026-01-15-️-shower---avd-image-builder-enhancement)
  - [v3.4.0 (2026-01-09) 🌈 Rainbow - Documentation](#340---2026-01-09--rainbow---documentation--examples-enhancement)
  - [v3.3.0 (2026-01-08) 🌧️ Rainfall - M365 User Management](#330---2026-01-08-️-rainfall---m365-user-management-toolkit)
  - [v3.2.0 (2026-01-06) 🌧️ Sprinkle - M365 Apps](#320---2026-01-06-️-sprinkle---m365-apps-management)
  - [v3.2.1 (2026-01-06) 🌧️ Monsoon - Device Health](#321---2026-01-06-️-monsoon---device-health--uptime-monitoring)
  - [v3.1.0 (2026-01-05) 🌧️ Shower - Expanded Intune](#310---2026-01-05-️-shower---expanded-intune-operations)
  - [v3.0.3 (2026-01-04) ☔ Drizzle - Wiki Version Fix](#303---2026-01-04--drizzle---wiki-version-reference-fix)
  - [v3.0.2 (2026-01-03) ☔ Drizzle - Documentation Cleanup](#302---2026-01-03--drizzle---documentation-cleanup)
  - [v3.0.1 (2025-12-31) ☔ Drizzle - Bug Fix](#301---2025-12-31--drizzle---bug-fix-release)
  - [v3.0.0 (2025-12-30) 🌪️ Hurricane - Repository Restructure](#300---2025-12-30-️-hurricane---repository-restructure)
  - [v2.2.0 (2025-12-30) 🌧️ Shower - Navigation & Usability](#220---2025-12-30-️-shower---navigation--usability-release)
  - [v2.1.0 (2025-12-29) 🌈 Rainbow - Quality & Reliability](#210---2025-12-29--rainbow---quality--reliability-release)
  - [v2.0.0 (2025-12-28) ⛈️ Thunderstorm - Regional Settings](#200---2025-12-28-️-thunderstorm---regional-settings-major-release)
  - [v1.0.0 (2025-12-27) ⛈️ Thunderstorm - Initial Production](#100---2025-12-27-️-thunderstorm---initial-production-release)
  - [v0.9.0 (2025-12-15) ☔ Drizzle - Initial Setup](#090---2025-12-15--drizzle---initial-setup)
- [Version History Summary](#version-history-summary)
- [Upgrade Notes](#upgrade-notes)

---

## 🌂 About Our Release Names

Bug-Free Umbrella historically used **weather-themed codenames** for releases. The v1.0.0 clean-slate relaunch (2026-08-23) dropped codenames; later entries from v2.0.4 onward carry optional descriptive names (for example Squall, Breeze, Aurora) alongside the semantic version, which remains the identifier. The table below is retained to help interpret historical entries:

| Icon | Name | Type | Meaning |
|------|------|------|---------|
| ☔ | **Drizzle** | Patch (x.x.1) | Bug fixes, minor improvements |
| 🌧️ | **Shower** | Minor (x.1.x) | New scripts, small features |
| ⛈️ | **Thunderstorm** | Major (1.x.x) | Significant expansions |
| 🌪️ | **Hurricane** | Breaking | Major overhauls, breaking changes |
| 🌈 | **Rainbow** | Quality | Polish, documentation, testing |

---

## [2.2.0] - 2026-12-15 - Cascade - Release Safety and MCP Coverage

> Release-safety, coverage and hardening pass: releases validate every version
> carrier, reject unmerged or prerelease tags and have a non-publishing
> rehearsal path; the MCP server gains paginated reads and integration tests;
> CLI/module invocation and catalog fallbacks are repaired; label and workflow
> tooling is covered by contract tests; documentation counts and version claims
> are guarded by tests.

### Added

- **Release readiness gate and rehearsal:** `tools/Test-ReleaseReadiness.ps1`
  validates the latest `CHANGELOG.md` heading, module manifest and
  `mcp-server/package.json` version parity, release-notes extraction, and optional
  final-tag match. `release-module.yml` rejects prerelease/non-semver tags,
  verifies the tag commit is contained in `main` through the GitHub compare API,
  pins PSScriptAnalyzer 1.25.0, and lets `workflow_dispatch` rehearse version
  resolution, readiness, notes extraction, build and zip packaging without
  publishing to PSGallery or creating a GitHub Release.
- **MCP server integration tests:** 13 `node:test` tests spawn the built server
  over stdio and cover initialize/version, all 5 tools, catalog inventory, search
  filters, script read/help/validate, path-traversal rejection, resources,
  prompts and unknown-tool errors. CI runs `npm test` on Node 24.
- **MCP script-path hardening:** script tools accept only repo-relative
  `scripts/*.ps1` paths with lexical and realpath containment checks;
  `serverInfo.version` is read from `package.json`; the build cleans stale
  `build/` output first.
- **Paginated MCP script reads:** `get_script` accepts optional `startLine`
  (1-based) and `lineCount` (1-500), returning `startLine`, `endLine`,
  `returnedLines`, `hasMoreBefore` and `hasMoreAfter` alongside `preview` and
  `truncated`; two integration tests cover valid windows and rejected parameters.
- **Documentation facts guard:** `Tests/CI/DocumentationFacts.Tests.ps1` derives
  script counts, domain totals, documentation page and recipe counts from the
  tree and asserts README, docs, CHANGELOG, manifest and MCP package parity.
- **`docs/RELEASING.md`:** release checklist, version-carrier table, tag and
  verification steps, release safety rules, and an assessment of
  `release-please` (kept tag-driven workflow; reasons documented).
- **MCP documentation refresh:** matches the real single-file layout, documents
  the test suite, path rules and Node 24 CI.
- **Workflow lint:** `workflow-lint.yml` runs pinned `rhysd/actionlint:1.7.12`
  over every workflow on workflow-changing pushes and pull requests, with
  read-only permissions, concurrency cancellation and a 10-minute timeout; an
  automation contract test guards the workflow.
- **Release and CI gate hardening:** `release-module.yml` fixes its release
  lookup jq to `'.[].tagName'` with PowerShell-side matching;
  `validate-powershell.yml` fails closed when `Tests/Pester.Config.psd1` is
  missing or no tests pass and declares top-level `permissions: contents: read`;
  `create-labels.ps1` counts failed label edits as errors; `Update-StandardVersion
  -PassThru` emits one object per rewritten file; `Test-Standards.ps1` uses the
  real PowerShell 7 AST token kinds (`AndAnd`, `OrOr`, `QuestionQuestion`,
  `QuestionQuestionEquals`, `QuestionDot`, `QuestionLBracket`) and only accepts
  `#Requires -Version 7+` (`major >= 7`) as an opt-out.

### Changed

- **Documentation counts corrected:** README and docs domain counts now match
  the filesystem (566 scripts on disk, 381 catalogued; endpoints 428,
  infrastructure 45, collaboration 26, security 21, cloud 29, automation 6,
  data 6, utilities 5); recipe count corrected to 65; capability counts updated
  (Intune 27, proactive 51 pairs / 103 scripts, winget 35 apps, server
  management 35).
- **Release naming policy corrected:** CHANGELOG and ARCHITECTURE now describe
  the optional descriptive release names used from v2.0.4 onward instead of
  claiming codenames were retired; CHANGELOG `Last Updated` refreshed.
- **Dependabot cleanup:** removed the no-op NuGet ecosystem entry; only
  GitHub Actions and `mcp-server` npm updates remain.
- **CI resilience:** pinned Pester and PSScriptAnalyzer installs retry transient
  PSGallery failures up to three times before failing the gate; the release
  workflow uses the same PSScriptAnalyzer retry.

### Fixed

- **`Invoke-BUScript` normal invocation crashed** with
  `The property 'IsPresent' cannot be found` because the wrapper tested
  `$WhatIfPreference.IsPresent` on a Boolean. It now runs normally, forwards
  `-WhatIf` to targets that support `ShouldProcess`, warns for targets that do
  not, contains resolved scripts to the repository root, and captures catalog
  candidates for Name/Search/Path completions (completers execute outside module
  scope, so the previous lazy lookups silently returned nothing).
- **Catalog filesystem fallback diverged from metadata.json:** `Get-BUCatalog`
  returned 566 entries including the 185 deprecated forwarding shims and emitted
  `scripts/`-prefixed paths. It now excludes the same shim trees as
  `Build-Catalog.ps1` and the MCP server and emits scripts-relative paths and
  categories.
- **Launcher previews were dishonest:** `Invoke-Umbrella -Export -WhatIf`
  reported `[+] Exported N script(s)` and incremented a counter without copying;
  `-Invoke` did not propagate `-WhatIf`/`-PassThru` cleanly. It now reports a
  WhatIf plan, only counts real copies, forwards `-WhatIf`, and passes output
  through.
- **`Test-Standards.ps1` crashed on single-script repositories** under StrictMode
  because the file scan produced a scalar FileInfo and `$files.Count` failed. It
  now wraps the scan in an array and clears findings for each run.
- **Label tooling silently misreported:** `create-labels.ps1` queried the default
  30-label page without an explicit repo, and `Sync-Labels.ps1` called DryRun and
  `-WhatIf` "Sync complete" with fabricated counts while ignoring failed gh
  mutations. Both now use explicit repos/full label pages, report plans honestly,
  count only real changes, and exit non-zero on mutation errors.
- **Generated module wrappers mirror real script parameters:** `Build-Catalog.ps1`
  no longer scrapes nested-function parameters when a script's top-level `param()`
  is empty (fixing phantom mandatory parameters such as `Update-M365AppsOfficeApps
  -ArgumentList` and ~100 other wrappers) and detects `[Parameter(Mandatory)]`
  shorthand. `Build-Module.ps1` keeps named parameters on Username/Password
  wrappers (`Get-MySQLHealth`, `Monitor-MongoDBHealth`) with targeted PSSA
  suppressions instead of splatting `RemainingArgs` positionally.
- **`Invoke-BUScript` containment hardening:** resolves every path component
  through symlinks and uses case-sensitive containment comparison on Linux/macOS
  (Windows remains case-insensitive), closing symlink-target and case-variant
  sibling escapes.
- **CLI discovery and launcher fixes:** `Get-BUScript -Name` is exact filename or
  leaf-folder matching (no wildcard/prefix matching, safe with `[`), the category
  completer shows real script counts, `-WhatIf:$false` executes instead of
  previewing, and the interactive fallback guards targets without `-WhatIf`
  support with `ShouldProcess` instead of running them.
- **MCP server correctness:** physical line counts and page-sized response
  `lineCount`, errors for out-of-range `startLine`, integer input schemas,
  multi-line `.SYNOPSIS` parsing, canonical repo-relative path/name output,
  required `task` for `find-script`, and JSON-RPC `-32602` for unknown
  resources/prompts.

### Tests

- Release readiness (`Tests/CI/ReleaseReadiness.Tests.ps1`), documentation facts,
  label catalog and workflow-config contracts, fail-closed standards fixtures,
  standard-version rewrites, label-script fake-gh fixtures, MCP pagination, and
  expanded CLI/launcher/catalog-fallback coverage. Added module-generation
  parameter-mirroring tests (7), CLI audit tests (8), case-variant containment
  regression, `-PassThru` object count, failed label-update exit code, PS7
  compatibility fixtures, and workflow gate contracts. Combined integration run:
  117 Pester tests and 13 MCP tests passed; the unchanged full-suite baseline
  runs 6930 passed / 0 failed / 11 skipped.

---

## [2.1.0] - 2026-12-15 - Aurora - Automation and Supply Chain

> Automation release: releases publish themselves on tag, pull requests get security and
> path-label automation, Dependabot updates are grouped, and the validation pipeline no
> longer analyzes the whole repository twice.

### Added

- **Automated GitHub Releases.** On a `v*` tag push, `release-module.yml` now validates the
  tag-derived version against the latest `CHANGELOG.md` heading, extracts title and notes with
  `tools/Get-ReleaseNotes.ps1`, packages `BugFreeUmbrella-<version>.zip`, and creates or updates
  the GitHub Release with the notes and zip asset. PSGallery publishing stays conditional on
  `PSGALLERY_API_KEY`; manual `workflow_dispatch` still builds and validates only.
- **CodeQL static analysis** (`codeql.yml`) for `javascript-typescript` in `mcp-server/`, running
  on relevant push/PR changes, weekly, and manually, with findings uploaded to code scanning.
- **Dependency Review** (`dependency-review.yml`) gates pull requests against high-severity
  dependency additions, shows patched versions, and comments on failure.
- **Pull request path labeler** (`pr-labeler.yml` + `.github/labeler.yml`) via
  `actions/labeler@v7`, covering documentation, testing, devops, mcp-server and security paths.
  Adds the `mcp-server` label to the canonical catalog (56 labels).
- **Grouped Dependabot updates**: minor/patch GitHub Actions and npm updates are grouped into
  one PR per ecosystem; breaking majors remain individual for review. Auto-merge stays off.
- **CI tests for the automation**: `Tests/CI/ReleaseNotes.Tests.ps1` covers changelog extraction
  (including CRLF input and stale/missing versions) and `Tests/CI/Automation.Tests.ps1` guards
  the workflow/config contracts.

### Changed

- **Validation workflow is roughly twice as fast.** The duplicate full-repository
  PSScriptAnalyzer policy scan was removed; the remaining single scan is the gate and fails
  closed on analyzer errors. Workflow concurrency cancels superseded PR runs, every job has a
  timeout, and the MCP server build caches npm.
- **Link check resilience**: workflow concurrency/timeout added and `cheatsheetseries.owasp.org`
  excluded beside `csrc.nist.gov` as an intermittent-503 host.
- **Repository settings**: `allow_update_branch` enabled so maintainers can update PR branches
  from the UI (branch deletion on merge was already on).
- **Documentation**: workflow README and architecture now cover all automation workflows, the
  release pipeline and the Dependabot grouping.

---

## [2.0.5] - 2026-12-15 - Breeze - Dependency and Test Integrity

> Maintenance release: the calendar-dependent test that was failing every CI run is fixed,
> the weekly link gate has no flaky hosts left, dependency automation is healthy again, and
> the mcp-server toolchain and transitive dependencies are current.

### Fixed

- **`Get-OneDriveUsageReport` inactivity test had a date time-bomb.** The fixture hardcoded
  2026-08-20 as an active site's last-activity date; after 18 Nov 2026 it crossed the
  default 90-day threshold, so both fixtures counted as inactive (expected 1, got 2) and
  every Pester run failed. Dates are now relative to the run: -10 days active, -200 days
  stale. Full suite: 6877 passed, 0 failed, 11 skipped.
- **Weekly Markdown Link Check failed on bot-blocked and flaky hosts.** `pcsupport.lenovo.com`
  (403 to non-browser clients, like the existing `support.lenovo.com` exclusion) and
  `csrc.nist.gov` (intermittent 503 to the GitHub runner, 200 on direct check) are now
  excluded beside the other blocked hosts. The gate is green again.

### Changed

- **CI dependency automation repaired.** `stale.yml` now exempts the `dependencies` label so
  Dependabot PRs are not auto-closed after 30 stale days (a green setup-node bump, #325, had
  been closed this way); `actions/setup-node` is bumped from v4 to v7; and `dependabot.yml`
  now tracks npm updates for `/mcp-server` weekly.
- **mcp-server dependencies updated.** Runtime: `@modelcontextprotocol/sdk` 1.32.2,
  `zod` 4.6.7, `hono` 4.13.18, `@hono/node-server` 2.1.8, `cross-spawn` 7.1.2, plus
  `body-parser`, `fast-uri`, `ip-address`, `proxy-addr` and `qs` - all nine open Dependabot
  alerts cleared. Dev toolchain: TypeScript 7.0.2, `@types/node` 26.6.12 and `tsx` 4.23.16;
  `tsconfig.json` sets `"types": ["node"]`, which TypeScript 7 requires to expose Node globals.
- **Contributor and workflow documentation corrected.** Pester is pinned to 5.7.1 in install/run
  instructions (Pester 6 breaks 33 tests locally), the mandatory mirrored-test contract replaces
  "optional" wording, and `.github/workflows/README.md` now describes the six gating validation
  jobs, link-check exclusions, stale exemptions, optional PSGallery secret and 55-label catalog.
- **Regression tests added** for the winget `-WhatIf` ShouldProcess gates and
  `New-WingetSourceConfig` idempotency.

---

## [2.0.4] - 2026-09-17 - Squall - Gate Integrity

> Two checks that were reporting success without checking anything are now real, and the
> suite that could not fail is now able to. No runtime behaviour changes.

### Fixed

- **`Invoke-ScriptAnalyzer` was not the problem - the link gate was.** The markdown link check
  ran with `continue-on-error: true`, so it reported success whatever lychee said. Making it
  honest surfaced 41 errors that had been hidden: 28 badge links with an **empty target**
  (`[![alt](img)]()` across 9 docs), two `docs.microsoft.com` group-policy URLs that 301 to
  `learn.microsoft.com` and then 404, and one placeholder that was never substituted
  (`github.com/yourorg/bug-free-umbrella`). The badges are unwrapped rather than pointed
  somewhere arbitrary; the moved Learn pages are repointed at verified-live URLs; the
  placeholder names the real repository. Four hosts that answer 403 to any non-browser client
  (reddit, `endpoint`/`intune.microsoft.com`, `support.lenovo.com`, `hhs.gov`) are excluded
  with the reason recorded in the workflow, since those references are legitimate and rejected
  by bot filtering rather than broken. The gate is now blocking and green: 1681 links, 0 errors.
- **Azure and Intune cmdlet stubs could not fail.** A stub declared as a *simple* function
  accepts arbitrary named parameters, so it cannot fail when a script passes a parameter the
  real cmdlet does not have - the suite stays green while the script cannot run. Five Intune
  mirrored suites and nineteen Azure mirrored suites had such stubs; all 24 files now declare
  `[CmdletBinding()]` with the real parameter set, taken from `IntuneGraphHelper.psm1` for the
  Intune helpers and from the published Microsoft Learn cmdlet references (Az 13.0.0) for the
  Az cmdlets - not from the call sites, which is the distinction that matters. Of the eleven
  Intune suites, the six that already carried advanced stubs are byte-identical after the
  change.

### Changed

- **`GET /v1.0/devices?$select=id,deviceId,extensionAttributes`** is now followed through
  `@odata.nextLink` correctly. A bare read of the next-link property threw under
  `Set-StrictMode 2.0` on the last page, and the surrounding `catch` turned that into an empty
  index - so the miss was silent rather than loud.

---

## [2.0.3] - 2026-09-17 - Gale - Destructive-Operation Safety

> A correctness pass over the operations that touch a user's machine. Three of them could
> discard work that had no reason to be discarded, one silently exported nothing, and one tool
> reported a different inventory depending on how it was launched.

### Fixed

- **`Invoke-WingetGit` killed git processes even under `-WhatIf`.** `Stop-GitProcesses` called
  `Stop-Process -Force` with no gate, so a dry run terminated the operator's in-flight git
  operations. The function is now `SupportsShouldProcess`-gated.
- **`Invoke-WingetPowerShell7MaintenanceWindow` force-closed applications unconditionally.**
  `Close-AppProcessForMaintenance` had the same defect and killed the process twice (initial
  attempt plus retry). Both calls are gated now.
- **`Invoke-WingetDiscord` / `Invoke-WingetSlack` closed running apps before checking for an
  update.** The notify/close/grace-wait block ran ahead of the `IsUpdateAvailable` test, so a
  fully patched fleet had Discord and Slack terminated and relaunched on every cycle for no
  benefit. The block now runs only when an update will actually be applied. Regression tests
  assert no close and no update when nothing is available, and both fail against the old code.
- **`Add-LenovoFriendlyModelNames` re-wrote Entra extension attributes on every run.**
  `$needsExtUpdate` was true for any device with an `azureADDeviceId`, which made the
  "Already up to date" branch unreachable and issued a PATCH (plus a per-device delay) for every
  Lenovo device on every pass.

  The read needed care: **extension attributes are not on the Intune `managedDevice` resource** -
  they live on the Entra `device` resource, so they cannot be requested from the device query at
  all. The script now fetches the Entra device inventory once (`GET
  /v1.0/devices?$select=id,deviceId,extensionAttributes`, paged), indexes it by both keys the
  PATCH may address a device by, and compares the current value. A converged tenant now performs
  no writes. Both new assertions **fail against the pre-fix script** (12/2) and pass against the
  fixed one (14/0).
- **`New-WingetSourceConfig` added its source unconditionally.** The Intune script this tool
  *generates* checked for an existing source first, so a second run of the tool itself failed
  with "source already exists". The live path now performs the same check.
- **`mcp-server` reported two different inventories.** `metadata.json` indexes the curated trees
  (381 scripts); the filesystem fallback additionally swept the mirrored `*.Tests.ps1` files and
  the two trees the catalog deliberately excludes, reporting 566. `list_categories` now returns
  381 whether or not the catalog file is present, and CI asserts the parity.
- **`Update-M365Apps` test fixture wrote into the repository root.** The fixture seeded
  `DownloadXMLPath` with a Windows literal, which Linux `pwsh` treats as a relative path, so
  `XmlDocument.Save` created a file literally named `C:\AVD\M365Apps\download.xml` beside the
  source tree during the suite. The path is now anchored under the system temp directory.

### Added

- **`Export-IntuneConfiguration` implements the three types its help advertised.** `Apps`,
  `Scripts` and `Autopilot` were documented but had no export branch, so selecting them produced
  an empty directory and a zero-item summary. Each now writes its own folder, and `-ConfigTypes`
  carries a `ValidateSet` so a typo fails loudly instead of exporting nothing.
- **`_generate-winget-scripts` refuses to fork a maintained script pair.** Two entries in its
  app list already had `Test-Winget*`/`Invoke-Winget*` implementations; following the documented
  example wrote `detect.ps1`/`remediate.ps1` beside them and split the logic in two.

### Changed

- **One canonical label catalog.** `tools/Sync-Labels.ps1` claimed 48 labels, the workflow README
  claimed 46, `.github/scripts/create-labels.ps1` defined 46, and the auto-labeler applied 36.
  Both scripts now read `.github/labels.json` (55 labels - the union, so nothing was dropped) and
  agree on every run.
- **`_templates/detect.ps1` and `remediate.ps1` are thin shims.** They were byte-identical to
  `detect_v1_legacy.ps1` / `remediate_v1_legacy.ps1` apart from filename strings, so every fix
  had to be made twice. The canonical bodies stay in the versioned files.
- **Removed the stale `scripts/.catalog/compatibility-matrix.json`.** It described 6 scripts with
  pre-relaunch data, was read by no tool, and contradicted the counts published everywhere else.
  `COMPATIBILITY.md` already states that no machine-checked per-platform matrix exists.
- **`scripts/cloud/azure/avd/Update-M365Apps.ps1` is marked deprecated.** It is the second
  implementation of the same ODT update flow; the help now points at the office-apps copy.
- **Deprecated shim-tree READMEs carry a deprecation banner.** `endpoints/devices/winget/` and
  `endpoints/devices/proactive-remediations/` both presented themselves as live and linked a
  migration table that only exists in `endpoints/remediation/README.md`.

### Security

- **Cleared all 9 open Dependabot advisories** in `mcp-server/package-lock.json` (4 high, 5
  moderate): `fast-uri` host confusion and repeated-percent hostname SSRF, `hono` `toSSG()`
  writing files outside the target directory plus query-parser and `parseBody` issues, and `qs`
  array-limit bypass and `isBuffer` denial of service. Transitive dependencies only; `npm ci`,
  `npm run build` and both inventory paths re-verified at 381 scripts.

### Documentation

- Corrected the README "By the Numbers" table: 566 scripts on disk (381 catalogued), 22
  catalogued subcategories, 38 documentation pages - it asserted 539 / 94 / 45.
- Corrected the same figures in `docs/Script-Catalog.md`.
- `.github/workflows/README.md` now states the 36 labels the auto-labeler actually applies and
  points at the canonical catalog, instead of listing 46 including five it never pushes.

---

## [2.0.2] - 2026-09-17 - Installation Path Correction

> The documented headline install path never worked: the module is not published to the
> PowerShell Gallery, and the tag-triggered release workflow skips its publish step because
> `PSGALLERY_API_KEY` has never been configured. The docs told users to run `Install-Module`.

### Fixed

- **Generated install instructions corrected at the source.** `tools/Build-Docs.ps1` emits the
  `docs/Module.md` installation block, so the document alone was not enough - the generator now
  emits the real acquisition path (clone, then `Import-Module ./src/BugFreeUmbrella`) and states
  that the tag workflow skips its publish step without `PSGALLERY_API_KEY`, uploading the module
  as an artifact instead. Regenerated.
- **`README.md` Quick Start** no longer tells readers to `Install-Module BugFreeUmbrella` from the
  Gallery; it imports the module from a clone.
- **`install.ps1`** no longer advertises a "published module on PSGallery".
- **`docs/README.md`** describes the module as built from the catalog and not published, rather than
  as an "Installable PSGallery module".
- **`CHANGELOG` v1.0.0 entry** claimed the module was published to PSGallery. It was not; the entry
  now records what the workflow actually does.

### Verification of the absence, not an assumption

- `https://www.powershellgallery.com/packages/BugFreeUmbrella` returns **HTTP 404**.
- The v2 API `FindPackagesById()?id='BugFreeUmbrella'` returns an **empty** Atom feed, while the same
  call for a known module returns entries.
- The v2.0.1 release run ([35165734628](https://github.com/Carme99/bug-free-umbrella/actions/runs/35165734628))
  shows step 7 `Publish to PSGallery` **skipped** and step 8 `Publish skipped - missing PSGALLERY_API_KEY`.

### Notes

- No script behaviour changes. v2.0.0 and v2.0.1 remain valid and unchanged.
- To make the original claim true rather than removing it, set the `PSGALLERY_API_KEY` repository
  secret and push a tag; the workflow will publish.

---

## [2.0.1] - 2026-09-17 - Documentation Alignment Patch

> Independent verification of v2.0.0 found that several documentation claims were falsified by
> v2.0.0's own changes, and that one compatibility page published figures no data source could
> reproduce. Those are corrected here. No script behaviour changes.

### Fixed

- **`docs/ARCHITECTURE.md` corrected against the workflow it documents.** It advertised four CI jobs
  (there are six - `freshness` and `mcp-server` were added in v2.0.0), described
  `markdown-link-check` as `fail: false` tolerating HTTP 429 (it is now `fail: true` with 429
  dropped), said `Build-Docs.ps1 -Validate` was not wired into CI (it is, in the `freshness` job),
  and stated 357 wrappers / 360 exports (actual: 381 wrappers / 384 exports).
- **`scripts/.catalog/COMPATIBILITY.md` rewritten.** It published per-OS percentage tables dated
  2025-12-30 whose columns did not reconcile with each other or with any count in the tree. It now
  states the counting convention, reports the PowerShell-version declarations that *are* derivable
  from each script's `.NOTES` and `#Requires` (288 declare PowerShell 7.0, 74 declare 5.1+, 373 have
  no `#Requires` opt-out), and says plainly that there is no machine-checked per-OS matrix - rather
  than claiming one.
- **Stale script counts removed** from `scripts/.catalog/README.md` (357),
  `examples/module-usage/README.md` (357 twice) and
  `src/BugFreeUmbrella/Public/Get-BUScript.ps1` (358).
- **`docs/designs/*.md` marked as historical design records.** They describe the pre-v5.0.0 plan and
  are deliberately not kept in sync; each now says so at the top and points at the current contract.

### Notes

- The v2.0.0 tag remains valid and unchanged; this patch is additive documentation work on top of it.
- Two documentation-debt items remain open and are tracked: [#317](https://github.com/Carme99/bug-free-umbrella/issues/317)
  (the lychee step's temporary `continue-on-error` while pre-existing link debt is cleared) and
  [#318](https://github.com/Carme99/bug-free-umbrella/issues/318) (four suites declaring simple
  rather than advanced cmdlet stubs).

---

## [2.0.0] - 2026-09-16 - Coverage & Correctness

> v2.0.0 expands the collection into the domains Microsoft documents but the toolkit did not
> cover, repairs scripts that could not run at all, wires the documented CI gates so generated
> artifacts can no longer drift, and makes the script-counting convention authoritative.
> No script or path was renamed or removed.

### Release Scope

- **16 new sub-categories** across Azure, Microsoft Entra, Microsoft Defender, Microsoft Purview,
  Intune and Windows Server, each grounded in Microsoft Learn documentation.
- **Correctness sweep** — 38 logged defects investigated and resolved, including four Intune
  scripts that aborted on connect and six call sites that passed parameters the shared helper
  never accepted.
- **CI hardening** — the three `tools/*.ps1 -Validate` modes that were documented as gates but
  never wired are now gating, the module freshness gate asserts parity instead of a floor, and the
  link checker can fail again.
- **Counting convention** — `metadata.json` now emits `totalScripts`, `excludedScripts` and
  `onDiskScripts` with a stated rule, so the collection's size is stated one way everywhere.
- **Standards v2** — `docs/STANDARDS.md` replaces `docs/STANDARDS.md` as the contract of
  record, with new rules for helper interfaces, REST paging, type normalisation, working-directory
  hygiene and test-stub fidelity.
- **Version stamp** — every script and mirrored test re-stamped to standard revision `2.0.0`
  (`Date` `2026-09-16`) with `tools/Update-StandardVersion.ps1`.

### Added

**Azure — governance, hybrid, networking, storage, observability, protection, cost, patching**

- `cloud/azure/governance/policy/` — `Get-AzurePolicyComplianceReport`, `Start-AzurePolicyRemediation`
- `cloud/azure/arc/servers/` — `Get-AzureArcServerFleet`, `Update-AzureArcAgent`
- `cloud/azure/network/` — `Get-AzureNetworkSecurityAudit`, `Get-AzureFlowLogMigrationStatus`
- `cloud/azure/storage/` — `Get-AzureStorageAccountAudit`, `Get-AzureStorageLifecycleReport`
- `cloud/azure/monitoring/` — `Get-AzureMonitorAlertCoverage`, `Get-AzureDiagnosticSettingsReport`
- `cloud/azure/backup/` — `Get-AzureBackupComplianceReport`, `Test-AzureRecoveryVaultRedundancy`
- `cloud/azure/cost/` — `Get-AzureCostOptimizationReport`
- `cloud/azure/update/` — `Get-AzureUpdateManagerReport`

**Security — identity and endpoint protection**

- `security/identity/conditional-access/` — `Test-ConditionalAccessBaseline`
- `security/identity/privileged-access/` — `Get-PimRoleAssignmentAudit`
- `security/identity/entra/` — `Get-EntraBreakGlassAccountAudit`
- `security/defender/` — `Get-DefenderVulnerabilityReport`, `Get-DefenderAsrRuleAudit`

**Microsoft 365 — compliance and mail authentication**

- `collaboration/microsoft365/purview/` — `Get-RetentionPolicyCoverageReport`, `Get-DlpPolicyPostureReport`
- `collaboration/microsoft365/exchange-online/` — `Test-EmailAuthenticationRecords`

**Intune — configuration policy and Autopilot onboarding**

- `endpoints/intune/configuration/` — `Get-SettingsCatalogPolicyReport`
- `endpoints/intune/autopilot/` — `Test-AutopilotHardwareHashCsv`

**Windows Server — DNS, DHCP and clustering**

- `infrastructure/windows/dns/` — `Get-DnsServerHealth`
- `infrastructure/windows/dhcp/` — `Get-DhcpServerHealth`
- `infrastructure/windows/cluster/` — `Test-FailoverClusterHealth`

**Repository tooling**

- `tools/Update-StandardVersion.ps1` — re-stamps the standard revision across every script and
  mirrored test, including the assertion literals inside the suites. Supports `-WhatIf`.
- `scripts/.catalog/metadata.schema.json` — JSON Schema for the catalog, resolving the previously
  dead `$schema` reference.

### Fixed

**Scripts that could not run**

- Four Intune scripts passed `-TenantId` to `Connect-IntuneGraph`, which declared only `-Scopes`;
  parameter binding failed terminally, so `Compare-ConfigurationDrift`, `Get-DeviceHealthScore`,
  `Get-PolicyAssignmentReport` and `Get-UserDeviceAffinity` aborted on connect. The helper now
  accepts and forwards `-TenantId`, and `Export-IntuneReportToHTML` accepts `-Description`, which
  two scripts already passed (the default HTML export path always failed).
- `Invoke-DeviceBulkActions` called three Microsoft.Graph cmdlets that do not exist
  (`Invoke-MgSync…`, `Invoke-MgRestart…`, `Invoke-MgCollect…Diagnostic`); they now call
  `Sync-MgDeviceManagementManagedDevice`, `Restart-MgDeviceManagementManagedDeviceNow` and
  `New-MgDeviceManagementManagedDeviceLogCollectionRequest`.
- `Get-AutopilotDeploymentReport` filtered on `deviceEnrollmentType eq 'windowsAutopilotEnrollment'`,
  which is not an enum member, so the query was always rejected.
- `Get-MDEDeviceHealth` accepted `-OutputFormat CSV` and silently wrote nothing while exiting 0.

**Silently wrong output**

- `Invoke-DeviceBulkActions -GroupName` resolved Entra directory-object ids and passed them as Intune
  managed-device ids, targeting zero devices on the retire/wipe path; it now resolves devices
  correctly and no longer reports success when nothing was targeted.
- `Get-AppInstallErrorReport` compared a raw Graph timestamp to a `[datetime]` without normalising
  (so `-Days` was not applied) and never followed `@odata.nextLink` (so only the first page was
  reported).
- `Find-PolicyConflicts` detected the same overlap twice and reported it at two severities,
  inflating the conflict count.
- `Export-IntuneConfiguration` advertised eight export categories and implemented two; unsupported
  `-ConfigTypes` values now fail validation and a run exporting nothing exits non-zero.
- `Get-DeviceHealthScore` documented a 100-point rubric while the reachable maximum was 90.
- `Get-DeviceGroupMembership` aborted on administrative-unit memberships returned by `/memberOf`.
- `New-WingetSourceConfig` mutated unconditionally while documenting idempotency;
  `Add-LenovoFriendlyModelNames` rewrote Entra extension attributes on every run.

**Repository**

- The committed module (`src/BugFreeUmbrella/*`) was regenerated — it previously exported three
  wrappers whose backing scripts did not exist.
- Six scripts and tests wrote artifacts into the working directory, one of them a file literally
  named `C:\AVD\M365Apps\download.xml`; all now default their output under `$env:TEMP`.
- `Tests/Collaboration/` was removed — it collided case-insensitively with `Tests/collaboration/`
  on Windows and macOS and duplicated an existing mirror.
- 65 scripts exceeded the 120-column formatting rule; all were rewrapped with byte-identical output.

### Changed

- **`docs/STANDARDS.md`** replaces `docs/STANDARDS.md` as the binding contract, adding rules for
  helper interfaces, REST paging and type normalisation, working-directory hygiene, and test-stub
  fidelity (an advanced-function stub is the only way a mocked call site can fail).
- **Catalog scope is now explicit**: `tools/Build-Catalog.ps1` names the two excluded shim trees and
  emits `excludedScripts`, `excludedPaths`, `onDiskScripts` and `countingConvention` alongside
  `totalScripts`, so no document needs to guess.
- **`docs/Script-Catalog.md`** is now generated from the catalog and validated in CI instead of being
  a hand-maintained page that listed a fraction of the collection.
- **CI gates wired** for catalog, docs and module freshness; the module smoke test asserts export
  parity and that every generated wrapper resolves to a real file, rather than a `>= 350` floor that
  could not detect wrapper loss.
- **`markdown-link-check`** now detects broken links for real and reports them truthfully; it
  previously branched on a step outcome that `fail: false` made permanently successful. The lychee
  step carries a commented `continue-on-error` while the pre-existing link debt (#317) is cleared, so
  a broken link is reported but does not block the merge.
- Documentation corrected across `README.md`, `docs/ARCHITECTURE.md`, `docs/MCP-Server.md`,
  `docs/Catalog-Automation.md`, `WARP.md`, `AGENTS.md`, `install.ps1`, `Invoke-Umbrella.ps1` and the
  workflow README: removed Claude workflow references, corrected label and export counts, and
  replaced five competing script counts with the catalog convention.
- `mcp-server` is versioned with the release and its lockfile is now tracked so `npm ci` works.
- `AGENTS.md` no longer teaches the top-level `exit` pattern the standards contract forbids.

### Resolved issues

Fixes #265–#302, covering the repository infrastructure, CI, documentation, Intune and
standards-compliance findings logged during the v2.0.0 audit.

### Upgrade Notes

See [Upgrading to 2.0.0](#upgrading-to-200-coverage--correctness) below.

---

## [1.0.0] - 2026-08-23 - Clean-Slate Relaunch

> **Note:** the relaunch was never tagged. No `v1.0.0` git tag exists - the version counter
> reset in this changelog, but the release artifact was not cut, so this entry cannot be checked
> out. The first tagged release on the new lineage is `v2.0.0`.

> The version counter resets to 1.0.0. Every script in the collection was brought to a single unified standard and re-baselined as BugFreeUmbrella 1.0.0; weather-themed release codenames are retired.

### Relaunch Scope

- **Unified standard** — the whole collection swept to the standard defined in `docs/STANDARDS.md`.
  Counted the way the repository counts now: **566** non-test `.ps1` files on disk, of which
  **381** are catalogued and **185** are the deprecated forwarding shims under
  `scripts/endpoints/devices/`. The relaunch predates that split, so its own figure was the
  undivided total.
- **Per-script test coverage** — every script has a Pester suite under `Tests/`, mirroring the script's repo-relative directory (e.g. `scripts/endpoints/devices/autopatch/V3/detect.ps1` → `Tests/endpoints/devices/autopatch/V3/detect.Tests.ps1`).
- **Analyzer-clean** — PSScriptAnalyzer reports zero errors across the collection.
- **Rebrand** — documentation tone moved from whimsical to ops-grade professional; weather-themed codenames dropped from release identity; the module manifest no longer carries `Prerelease` or codename fields. The module name remains `BugFreeUmbrella`.
- **Module** — the tag-triggered release workflow builds the module and uploads it as an artifact. Publication to PSGallery has **not** happened: the workflow skips its publish step unless `PSGALLERY_API_KEY` is configured, and it never has been. The docs said otherwise; corrected in v2.0.2.

Platform groundwork delivered in the immediately preceding development cycle (installable PSGallery module, CLI v2 launcher, remediation reorg with forwarding shims) carries into this baseline; its historical entry follows below. All release history predating the relaunch is retained unchanged for reference.

---

<a id="500---2026-08-23-🌪️-hurricane---platform--distribution-release"></a>

## [5.0.0] - 2026-08-23 🌪️ **"Hurricane"** - Platform & Distribution Release

> The collection becomes a platform: an installable PSGallery module, a CLI v2, a breaking remediation reorg with deprecation shims, and a 32-test verification suite — all gated at 100/100.

### 📦 BugFreeUmbrella Module (BREAKING-friendly, additive)
- **`src/BugFreeUmbrella/BugFreeUmbrella.psd1` + `.psm1`** — installable module exporting **360 commands** (357 script wrappers + 3 helpers: `Get-BUScript`, `Invoke-BUScript`, `Register-BUCompleter`)
- **`tools/Build-Module.ps1`** — 5-step generator: validate prereqs → derive Verb-Noun names (eliminates `detect.ps1`×51 via leaf-dir + Winget suffix) → generate psm1/psd1 (UTF8 BOM/CRLF, idempotent byte-identical) → `Test-ModuleManifest` + PSSA → `Publish-Module -WhatIf` via `PSGALLERY_API_KEY`; `-Validate` exits 1 on stale artifacts
- Wrappers mirror params via `Language.Parser`, forward `-WhatIf/-Confirm` through `SupportsShouldProcess`, `[Alias]`-preserve renamed params (`-Profile`→`-ProfilePath`), per-function `SuppressMessageAttribute('PSUseSingularNouns')` for filename mirrors
- **`.github/workflows/release-module.yml`** — tag-triggered PSGallery publish (secret-gated, dry-run safe on dispatch); module import smoke step added to `validate-powershell.yml` test job (gating ≥350 commands)

### 🖥️ CLI v2
- **`Invoke-Umbrella.ps1`** enhanced: `-Name` (exact), `-Invoke` (`-WhatIf` passthrough via AST `SupportsShouldProcess` probe), `-Export` (bulk copy with dedup)
- Cross-platform interactive tier: `Out-GridView` → `fzf --multi --preview` → numbered list; CI/non-interactive guard
- **`Register-BUCompleter`** — tab completion for 8 domains + 357 names from mtime-guarded catalog cache

### 🔀 Remediation Reorg (BREAKING, shims provided)
- New canonical **`scripts/endpoints/remediation/{winget,system,network,security}/`** — 174 Verb-Noun files (`Test-WingetFirefox.ps1`, `Invoke-RemediationFixTeamsCache.ps1`, …)
- Old `endpoints/devices/winget/` + `proactive-remediations/` become **173 forwarding shims**: `Write-Warning 'Deprecated…'` → invoke canonical → `exit $LASTEXITCODE` (Intune exit codes preserved; removal planned 6.0.0)
- `scripts/endpoints/remediation/README.md` — 15-row migration table, Intune update guide, taxonomy notes
- Catalog regenerated: 357 entries, 0 without synopsis, shim paths excluded

### 🧪 Tests & Quality Gates
- **32 new Pester tests** (Module 14, Catalog 8, CLI 10): manifest parity with CHANGELOG, import idempotence, WhatIf forwarding, traversal rejection, completer domains, stale-catalog detection
- **PSSA Errors = 0** across all new/changed files; policy rules clean; reproducible doc builds (catalog-mtime footer, not wall clock)
- `.github/dependabot.yml` — weekly github-actions updates

### 📚 Docs & Distribution
- **`docs/Module.md`** — auto-generated 358-row function table + install/publish guide (`tools/Build-Docs.ps1`, `-Validate` gate)
- **`install.ps1`** — one-command bootstrap (clone → import → next steps)
- README PSGallery badge + install snippet; ARCHITECTURE mermaid gains `MOD[Module]`; `examples/module-usage/` — 5 grounded recipes

---

<a id="440---2026-08-20-🌧️-nimbus---catalog--intelligence-release"></a>
## [4.4.0] - 2026-08-20 🌧️ **"Nimbus"** - Catalog & Intelligence Release

> Five PRs, four 95/100 reviews, 188 empty catches → 0, and the repo becomes AI-native.

**Highlights:** auto-generated `scripts/.catalog/metadata.json` (358 entries) + `Invoke-Umbrella` launcher, MCP server for Claude/Cursor, CI hardening (labeler resilience + Pester + link-check), and a bulk quality sweep (devcontainer + stale doc fix + empty-catch hardening). All changes reviewed to 95/100 (catalog 96, CI 95, quality & MCP fixed to 95 via follow-ups).

### 🗂️ Catalog & Launcher (PR #249 — 96/100)
- **tools/Build-Catalog.ps1** — parses 358 scripts via `Language.Parser` (SYNOPSIS, params, CmdletBinding, Requires), writes `scripts/.catalog/metadata.json` (sorted, `scripts/`-prefixed, pretty). Supports `-Validate` (CI stale detection) and `-Verbose`.
- **scripts/.catalog/metadata.json** — 358 entries, 100% synopsis coverage, `scripts/`-prefixed paths for `get_script` round-trip.
- **Invoke-Umbrella.ps1** (root) — interactive launcher: `-List`, `-Search <term>`, `-Category <prefix>`, `-Interactive` (Out-GridView → Read-Host), dependency pre-checks, `Get-Help` preview, `-ValidateOnly`.
- **docs/Catalog-Automation.md** — schema, usage, CI snippet.
- **docs/Script-Catalog.md** — top note; `scripts/.catalog/README.md` — removes `coming soon`; `docs/README.md` — Guides link.
- *Review 96/100 — deductions: duplicate `compliance` keyword (nit), no CI enforcement yet (optional), LF vs CRLF+BOM docs mismatch (intentional).*

### 🤖 MCP Server (PR #251 + #254 — 72→95/100)
- **mcp-server/** — Node 18+ TS (`@modelcontextprotocol/sdk` + `zod`): `src/index.ts` + 5 tools (`search_scripts`, `get_script`, `list_categories`, `get_script_help`, `validate_script`), `catalog://scripts` resource, `find-script` prompt, stdio transport (stderr logging).
- **Fixes in #254** (review 72→95): re-added `scripts/` prefix in metadata→catalog mapping, fixed category to top-level 8 domains (was 142), hardened traversal to `scriptsRoot+sep` (blocks `scripts/../README.md` + `../../etc/passwd`), fixed `parseSynopsis` dead loop, deleted stub `src/tools/*.ts` (4 files).
- **Verification:** `npm run build` tsc 0, `node build/index.js` initialize 358, `tools/list` 5, `search intune` with prefix, `list_categories` 8 (endpoints 243, infrastructure 42, ...), `get_script` round-trip, traversal blocks.
- **docs/MCP-Server.md** — mermaid, tool table, Claude/Cursor/Windsurf setup, troubleshooting; `README.md` — `🤖 AI-Native: MCP Server` subsection with badge.

### 🔧 CI Hardening (PR #250 — 95/100)
- **.github/workflows/issue-labeler.yml** — hardened: outer try/catch, bulk `addLabels` wrapped, per-label fallback, auto-create missing with color map (azure #0078D4…), normalize `good first issue`→`good-first-issue`, comment failures non-fatal. Created 27 missing labels, deleted typo `priority:high`, re-enabled `stale.yml` (`disabled_inactivity` → `active`).
- **.github/workflows/validate-powershell.yml** — added `test` job (Pester on ubuntu-latest, `Import-PowerShellDataFile` + `New-PesterConfiguration` + `Invoke-Pester`, artifact upload, informational until 3 pre-existing failures fixed), summary now `needs: [analyze, syntax-check, test]` but only gates on analyze/syntax.
- **.github/workflows/markdown-link-check.yml** — new lychee `lycheeverse/lychee-action@v1` (PRs `**/*.md`, weekly cron, `fail:false`, tolerates 429).
- **tools/Sync-Labels.ps1** — 48-label canonical hashtable, `-DryRun/-Repo`, `ShouldProcess`, CRLF+BOM, PSSA-clean.
- **Tests/CI/Labeler.Tests.ps1** — 9 Its (intune, azure, winget, m365, bug/priority/question, hyphenated, multi-domain) — 9/9 Passed, WARP 66/66 after fix.
- **docs/ARCHITECTURE.md / WARP.md / CONTRIBUTING.md** — CI table/mermaid updated.

### 🧹 Quality Sweep (PR #252 — 82→95/100 after fixup)
- **docs**: 260+→358, 350+→358, 7→8 domains, 10 polluted test count clarified (WARP 5→10), `COMPATIBILITY.md` 6-line fix (260→358, percentages 94%→68% etc. + PowerShell version percentages), `README.md` untouched to avoid conflict.
- **.devcontainer/devcontainer.json** — base:ubuntu + PowerShell + Pester + PSScriptAnalyzer, VS Code extensions, CRLF/BOM settings, postCreate install.
- **scripts**: 188→0 `PSAvoidUsingEmptyCatchBlock` across 103 files (99 winget/templates + 4 autopatch typed ` [InvalidOperationException]` + 6 core): empty `catch {}` and comment-only `catch { # … }` now `Write-Verbose` (Stop-Transcript → `No active transcript…`), inline `try { Import-Module } catch {}` kept inline to preserve indentation — PSSA 0, syntax 0, policy 0 after inline fix (was 162 style).
- *Review 82→95 after fixup: recalculated COMPATIBILITY percentages, WARP 5→10, WARP.Tests 7→8, utilities phrasing `plus`→`including`.*

### 📊 By the numbers
- **358 scripts** — metadata 100% coverage, PSSA Error 0, syntax 0, empty catches 0
- **8 domains** — catalog, MCP, and WARP now agree
- **5 PRs** — #249, #250, #251, #252, #254 (follow-up) — all reviewed ≥95/100 (catalog 96, CI 95, quality 95 after fixup, MCP 95 after fixup)
- **115 files** — quality sweep + 27 labels + devcontainer + MCP server

**Full diff:** `v4.3.0...v4.4.0` — 5 PRs, 115+16+13 files.

### 📚 Documentation Consolidation
- GitHub wiki retired; all 31 wiki pages migrated into `docs/` as regular markdown files — documentation is now versioned with the code and PR-reviewable
- New `docs/README.md` hub and `docs/ARCHITECTURE.md` with mermaid diagrams; root README badge wall updated
- `wiki/` staging directory and `sync-wiki.yml` workflow removed; all wiki links across READMEs, SUPPORT, WARP, PR templates and category docs repointed to `docs/`
- Fixed mermaid node-label rendering in `docs/ARCHITECTURE.md` (quoted `[+]`/`[-]` labels)

---

<a id="430---2026-08-08-🌈-zephyr---quality--enforcement-release"></a>
## [4.3.0] - 2026-08-08 🌈 **"Zephyr"** - Quality & Enforcement Release

Resolves 122 open issues (#106-#245) — the largest cleanup in project history: a full Microsoft Learn alignment review (97 findings), PSSA policy enforcement with new CI gates, and endpoint/security/CI fixes across 18 PRs (#228-#245).

### 📐 PSSA Policy Enforcement (new CI gates)
- Comment-based help, style rules (indentation/whitespace/braces/casing) and ShouldProcess (-WhatIf) are now **enforced in CI on every PR**
- 4,404 style findings fixed across 345 scripts; 56 state-changing functions retrofitted with `[CmdletBinding(SupportsShouldProcess)]` + `$PSCmdlet.ShouldProcess()` guards (no prompt on normal runs; -WhatIf/-Confirm now available)
- 48 scripts gained full comment-based help headers (`.SYNOPSIS` presence is CI-gated)
- `validate-powershell.yml` syntax gate fixed: `PSParser.Tokenize` no-op replaced with `Language.Parser` — 43 scripts with latent parse errors repaired (#140, #229, #239)

### 🎯 Microsoft Learn Alignment (#131-#227)
- 14 dead/misleading MS Learn links fixed across READMEs and wiki (verified live); WARP.md testing claims made honest (#127, #130, #141-#151)
- Deprecated API migration: `Get-WmiObject`→`Get-CimInstance` (10 scripts), `WebAdministration`→`IISAdministration` (6 scripts), `Send-MailMessage`→`SmtpClient`, SQLPS→`SqlServer` module, `System.Data.SqlClient`→`Microsoft.Data.SqlClient`, `Set-AzRecoveryServicesVaultContext`→`-VaultId`
- Exchange/Graph modernization: `Get-MailDetailATPReport`, `Get-MessageTraceV2`, unified RBAC role APIs, ODT-based Office channel switching, corrected M365 channel GUID data
- Winget: `Microsoft.WinGet.Client` module-first migration (81 files), `--exact` matching, exit-code-based success
- Intune: generated remediation exit codes corrected, valid Graph filters, registry-based MSI detection, honest (non-fabricated) report templates

### 🛡️ Endpoint & Remediation Fixes
- Driver block scripts: `DenyDeviceIDs` written as the documented REG value (+ retroactive flag) instead of an ineffective subkey (#137)
- Autopatch: `UseWUServer` read at the documented `\AU` path (#138); unsupported `DisableWindowsUpdateAccess` policy replaced with `NoAutoUpdate`
- SYSTEM-context fixes: TeamsCache/TempFiles/BrokenShortcuts/CertificateExpiry now enumerate real user profiles; StaleProfiles uses documented `DeleteProfileW` semantics; TimeSync respects NT5DS; RebootPending no longer deletes authoritative registry keys
- TPM auto-ownership guidance, page-file sizing, DISM-based language-pack handling, real RAC stability index, keyboard KLID labels corrected

### 🔐 Security
- `LockoutBadCount`/`PasswordComplexity` read from documented secedit keys; Schannel registry TLS check; Windows LAPS detection (#157-#160)
- Event 4625 `Status` field, Event 4740 Caller Computer Name, Event 37 provider corrected
- MDE API endpoint + `Machine.Read.All` permission updated; retired AzureAD module guidance replaced with Microsoft Graph

### ⚙️ CI & Tooling
- Syntax gate now actually fails on parse errors (#140); PSGallery kept Untrusted with scoped `-SkipPublisherCheck` install (#120)
- `sync-wiki.yml` pushes to `main` (#123); PSScriptAnalyzer rule-name typo fixed (#222)

### 📚 Documentation
- "Proactive Remediations"→"Remediations" naming; AzureAD retirement; workflow README corrected (#224-#225)

### 🐛 Notable Bug Fixes (#106-#130)
- Exit-code masking in Install-TeamsAVD (#107), unhandled Az null-refs (#109), empty Graph catch blocks (#111), `-OutputPath` traversal validation (#112), stub cost analysis removed (#113), host-closing `exit` replaced with `throw` (#114), execution-policy scope handling (#115/#117), division-by-zero guard (#121), temp-file cleanup (#124), quote-aware argument splitting (#125), parameterized install paths (#126), version-comparison padding (#129)

**Full change list**: 122 issues closed (#106-#227) via 18 PRs (#228-#245).

---

<a id="420---2026-08-06-️-tempest---security--hardening-release"></a>
## [4.2.0] - 2026-08-06 ⛈️ **"Tempest"** - Security & Hardening Release

Resolves 17 open issues spanning security hardening, CI integrity, documentation accuracy, and endpoint tooling.

### 🔐 Security Fixes
- **#70 CRITICAL** - Azure DevOps PAT no longer accepted as a CLI parameter; read only from `AZURE_DEVOPS_PAT` env var (no process-list/history exposure)
- **#71 CRITICAL** - Enforced HTTPS for PAT auth; documented Basic-over-TLS contract
- **#72 HIGH** - Removed auto-opening of generated HTML reports via `Start-Process` (code-execution risk) across all report scripts
- **#73 HIGH** - OutputPath validation rejects `..` traversal and UNC/remote paths
- **#74 HIGH** - All dynamic report data HTML-encoded via `[System.Net.WebUtility]::HtmlEncode` (XSS)
- **#79 LOW** - Timestamp filenames now use a single `$RunTimestamp`+`$RunId` to prevent collision/overwrite
- **#82 LOW** - Report/export default output moved from Desktop to `Documents\Reports`, auto-created

### ⚙️ CI & GitHub Actions
- **#94** - `validate-powershell.yml` now hard-fails on PSScriptAnalyzer Errors and syntax errors (was informational)
- **#95** - Fixed `priority:high`→`priority-high` labeler typo; seeded missing labels
- **#89** - `sync-wiki.yml` verifies the wiki repo exists (`has_wiki`) and stages untracked pages before commit

### 🛠️ Endpoint & Tooling
- **#91** - Collapsed 10 duplicate `Invoke-WingetWithRetry` definitions; added guardrail test
- **#92** - SCCM `remediate.ps1` now installs ccmsetup.exe via secure ProcessStartInfo when client missing

### 📚 Documentation & Integrity
- **#88** - Added root `WARP.md` (WARP validation test now 66/66 green)
- **#90** - Corrected v4.0.0 CHANGELOG claims about non-existent security test module/helper
- **#93** - Fixed wiki `scripts/` path fragments to current layout
- **#96** - Renumbered duplicate v3.2.0 (Monsoon → v3.2.1)
- **#97** - Replaced dead `../AGENTS.md` cross-link with actual issue templates

---

<a id="410-drizzle-bug-fix-release"></a>
## [4.1.0] - 2026-04-17 ☔ **"Drizzle"** - Bug Fix Release

> **Focus**: Critical bug fixes, error handling standardization, and deprecated cmdlet updates

**📊 [Compare v4.0.0...v4.1.0](https://github.com/Carme99/bug-free-umbrella/compare/v4.0.0...v4.1.0)**

### Critical Bug Fixes 🐛

#### Proactive Remediations
- **SCCM detect/remediate**: Fixed inverted exit codes (exit 0 when compliant)
- **Fix-TeamsCache**: Use Win32_UserProfile to find Teams cache in SYSTEM context
- **Check-HardwareErrors**: Fixed malformed string (removed extra quotes)
- **Export-IntuneConfiguration**: Fixed double closing parentheses in filename

#### Collaboration Scripts
- **Get-ExchangeServerHealth**: Added \$ErrorActionPreference = 'Stop'
- **Get-DistributionListAudit**: Added \$ErrorActionPreference = 'Stop'
- **Get-MailFlowAnalysis**: Added \$ErrorActionPreference = 'Stop'
- **Get-DefenderO365ThreatReport**: Added \$ErrorActionPreference = 'Stop'

#### Security Scripts
- **Get-ExpiredCertificates**: Fixed NotBefore/NotAfter mapping error
- **Get-SoftwareLicenseCompliance**: Sanitized registry path components to prevent invalid paths
- **Get-MDEDeviceHealth**: Added framework disclaimer (requires API implementation)

### Error Handling Standardization 🔧

Changed \$ErrorActionPreference from 'Continue' to 'Stop' in 25 scripts:
- Utilities: Get-SoftwareInventory, Optimize-WindowsServices
- Collaboration: Get-OneDriveUsageReport, Set-OneDriveRegionalSettings, Set-SiteRegionalSettings, Set-PowerPlatformRegionalSettings, Get-TeamsReport, Set-TeamsRegionalSettings, Set-MailboxRegionalSettings, Set-UserLanguageSettings, Get-SharedMailboxReport, Get-MailboxHealth, Get-AzureADGuestAudit, Set-OrganizationDefaults, Get-AzureADLicenseReport
- Infrastructure: Get-InactiveUserReport, Get-UserLockoutReport, Test-ServerHardening, Manage-FirewallRules, Get-SecurityEventAudit, Test-BackupIntegrity, Get-HyperVHealth, Get-IISHealthCheck, Get-PrintServerHealth
- Data: Get-SQLServerHealth

### Deprecated Cmdlet Updates 🔄

- **Get-SystemHealthCheck**: Replaced Get-WmiObject with Get-CimInstance
- **Get-SystemHealthCheck**: Replaced Get-EventLog with Get-WinEvent using proper FilterHashtable
- Fixed event log property names (TimeCreated, ProviderName) for Get-WinEvent compatibility

### Medium Priority Fixes 🔧

- **Get-AntivirusStatus**: Fixed space in string interpolation
- **Test-APIHealth**: Added clarification comment on SSL validation approach

### Documentation Updates 📚

- Updated version badge from 4.0.0 to 4.1.0
- Updated release date to 2026-04-17

### Test Improvements 🧪

- **region-language-settings.Tests.ps1**: Fixed test path (device-management → endpoints/devices)
- **region-language-settings.Tests.ps1**: Added platform-aware cmdlet availability detection for cross-platform compatibility
- **Fix-TeamsCache/detect.ps1**: Renamed `$profile` to `$userProfile` to avoid shadowing built-in variable
- **Fix-TeamsCache/detect.ps1**: Added early-exit when no eligible profiles found
- **Fix-TeamsCache/detect.ps1**: Wrapped Get-ChildItem results in `@()` for null protection

---

## [3.7.1] - 2026-01-29 🌂 **"Drizzle"** - Documentation & Security Hardening Update

> **Focus**: Critical security documentation improvements, code quality updates, and accuracy corrections

**📊 [Compare v3.7.0...v3.7.1](https://github.com/Carme99/bug-free-umbrella/compare/v3.7.0...v3.7.1)**

### Security Improvements 🔒

#### Documentation Security Hardening
- **Security-Troubleshooting.md**: Added prominent security warnings for diagnostic code patterns
  - ⚠️ Bold warnings for SSL certificate bypass (diagnostic testing ONLY)
  - Explicit MITM attack risk disclosure
  - Recommended safer alternatives: `-UseDefaultCredentials`, certificate-based auth, Azure Key Vault, managed identity
  - Comprehensive security guidance for plaintext credential handling
  - Clear documentation of when to use vs. when NOT to use diagnostic patterns

### Code Quality Improvements 📝

#### PowerShell Compatibility & Modernization
- **Scaling-&-Load-Balancing.md**: Replaced deprecated `Get-WmiObject` with `Get-CimInstance`
  - Full PowerShell 7.0+ compatibility
  - Future-proof CIM-based approach
  - Added migration notes for maintainers

#### Version Compatibility Warnings
- **Scaling-&-Load-Balancing.md**: Added prominent PS 7.0+ requirement notices
  - `ForEach-Object -Parallel` now clearly marked as PS 7.0+ only
  - Suggested `Invoke-Command -AsJob` workaround for PowerShell 5.1
  - Helps users avoid runtime errors

### Documentation Accuracy Fixes 📚

#### API Reference Corrections
- **API-Reference.md**: Removed references to non-existent internal functions
  - Removed hypothetical `Invoke-RemoteScript` (replaced with native `Invoke-Command` guidance)
  - Removed hypothetical `ConvertTo-SecureCredential` (replaced with security best practices)
  - Clarified that functions are distributed by category, not provided as monolithic module

#### Script Organization Documentation
- **API-Reference.md**: Added accurate available script categories and locations
  - Cloud Platforms: Azure, AWS integration scripts
  - Infrastructure & Monitoring: Windows, network operations
  - Collaboration & Microsoft 365: AD, mailbox, licensing
  - Security & Compliance: Vulnerability, audit scripts
  - Data & API: Management and monitoring

#### Improved Security Guidance in API Docs
- Added best practices for credential handling (Key Vault, Managed Identity, env vars)
- Updated version compatibility table with accurate feature support matrix
- Cross-references to security documentation from utility function sections

### Resolved Issues
- ✅ **HIGH**: Credential Handling security warnings (Security-Troubleshooting.md:131)
- ✅ **HIGH**: SSL Certificate Bypass security warnings (Security-Troubleshooting.md:42)
- ✅ **MEDIUM**: Deprecated WMI Usage (Scaling-&-Load-Balancing.md:171)
- ✅ **MEDIUM**: PowerShell Version Compatibility (Scaling-&-Load-Balancing.md:232, 243)
- ✅ **MEDIUM**: Incomplete API Reference (API-Reference.md - full accuracy review)

---

## [4.0.0] - 2026-03-03 🌪️ **"Hurricane"** - Security Hardening Release

> **Focus**: Comprehensive security hardening across database, network, and winget scripts

**📊 [Compare v3.7.1...v4.0.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.7.1...v4.0.0)**

### 🛡️ Security Hardening Initiative

#### Winget Script Security (75+ scripts)
- **Replaced `Invoke-Expression` with `ProcessStartInfo`**: Eliminated code injection vulnerabilities across all winget detect/remediate scripts
- **Removed dangerous patterns**: `Invoke-Expression "sysget $Arguments 2>&1"` patterns replaced with secure process execution
- **Standardized security**: Consistent secure execution pattern across all application categories (browsers, development tools, productivity, communication, remote access, runtimes, utilities, vendor-specific)

#### Database Script Security
- **MongoDB Health Monitor**: Implemented `SecureString` with proper `ZeroFreeBSTR` memory cleanup and `Uri.EscapeDataString` encoding
- **MySQL Health Script**: Converted plaintext credentials to `SecureString` implementation
- **PostgreSQL Health Script**: Fixed BSTR memory leaks by storing pointer once, using it, and freeing the same pointer
- **Credential Security**: All database scripts now handle credentials securely in memory

#### Network & Infrastructure Security
- **Reset-NetworkStack.ps1**: Added comprehensive `-WhatIf` and `-Confirm` support for safe operation
- **IPv6, DNS, Proxy, Adapters, DHCP**: All network reset operations now support dry-run and confirmation
- **Safety Features**: Prevents accidental network disruption with user confirmation prompts

#### Error Handling & Code Quality
- **Update-DotNetRuntimes.ps1**: Fixed empty catch blocks with proper error logging and handling
- **Duplicate flag removal**: Eliminated duplicate `--accept-*` flags in 33 remediate.ps1 files
- **Consistency improvements**: Standardized error handling patterns across scripts

### 🧹 Code Quality & Cleanup

#### Dead Code Removal
- **Removed redundant `Resolve-Path` calls**: Eliminated 34+ instances of unused winget executable resolution in main script body
- **Fixed unused variables**: Removed `$stderr` capture that was never used in `Invoke-WingetWithRetry` functions
- **Cleaned commented code**: Removed obsolete commented-out code in Adobe RUM scripts
- **Addressed unused functions**: Handled `Invoke-IntuneGraphRequest` function defined but never called

#### Error Handling Improvements
- **Empty catch blocks**: Fixed silent error swallowing in `Invoke-WingetWithRetry` functions with proper error logging
- **Consistent patterns**: Standardized try-catch-error handling across all modified scripts

### 📚 Documentation Updates

#### Version References
- **Updated all wiki documentation**: Changed version references from v3.7.0/v3.0.2 to v4.0.0
- **Home.md, Release-Notes.md, Script-Catalog.md, FAQ.md, Intune-Management.md, Prerequisites.md, Azure-Compute-Gallery-Image-Builder.md, Getting-Started.md, WIKI-SETUP.md**: All updated to reflect v4.0.0 release

#### Documentation Accuracy
- **CHANGELOG alignment**: Ensured all security hardening work is properly documented
- **Version badges**: Updated README.md and documentation badges to v4.0.0
- **British English spelling**: Applied EN GB spelling corrections to CONTRIBUTING.md

### 🧪 Testing & Validation

#### Security Validation
- **Security validation guidance**: Documented secure execution patterns and credential handling guidance for contributors in `WARP.md` and `AGENTS.md` (no standalone security test module or helper module is shipped)
- **Comprehensive coverage**: Security reviews validate secure execution patterns and credential handling

### 🔄 Breaking Changes & Migration Notes

#### Security Pattern Changes
- **Winget execution**: All scripts now use `System.Diagnostics.ProcessStartInfo` instead of `Invoke-Expression`
- **Credential handling**: Database scripts require `SecureString` or proper credential management
- **Network operations**: `Reset-NetworkStack.ps1` now requires `-Confirm` for destructive operations

#### Backward Compatibility
- **API remains unchanged**: Function signatures and parameters unchanged
- **Behavior identical**: Same functionality with enhanced security
- **Migration path**: Existing scripts continue working with improved security

### 📈 Performance & Reliability

#### Execution Stability
- **Reduced attack surface**: Eliminated code injection vectors
- **Memory safety**: Proper credential handling and memory cleanup
- **Error resilience**: Improved error handling prevents silent failures

#### Maintenance Benefits
- **Code consistency**: Standardized patterns across all scripts
- **Security auditing**: Clear security patterns for future development
- **Testing framework**: Established security testing baseline

### Resolved Issues
- ✅ **CRITICAL**: Code injection vulnerabilities in winget scripts (75+ files)
- ✅ **HIGH**: Plaintext credentials in database scripts (MongoDB, MySQL, PostgreSQL)
- ✅ **HIGH**: Empty catch blocks swallowing errors (Update-DotNetRuntimes.ps1)
- ✅ **MEDIUM**: Missing safety controls in network scripts (Reset-NetworkStack.ps1)
- ✅ **MEDIUM**: Dead code and unused variables (34+ winget scripts)
- ✅ **LOW**: Documentation version mismatches (11 wiki files)

**Upgrade Instructions**: This is a **security hardening release** with no breaking API changes. All existing functionality works with enhanced security. Review network script usage as `-Confirm` is now required for safety.

**Security Advisory**: This release addresses critical security vulnerabilities and should be deployed as soon as possible.

---

## [3.7.0] - 2026-01-21 🌧️ **"Shower"** - Security & Maintenance Release

> **Focus**: Winget security updates automation and critical .NET script bug fixes

**📊 [Compare v3.6.0...v3.7.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.6.0...v3.7.0)**

### Added

#### 📱 Winget Security Updates - Check-OutdatedCriticalApps (NEW!)

**Proactive Remediation Package** ([`scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps))

- **Rapid Security Patching** - Automated updates for security-critical applications using winget
  - Priority app classification (browsers, VPN, security tools) vs standard apps
  - Dual deployment strategy: Priority updates every 4 hours, comprehensive updates daily
  - Process management with graceful/force close options
  - Retry logic with exponential backoff (2-3 attempts)
  - Timeout handling per application (5-10 minutes configurable)
  - Optional logging to %TEMP% for troubleshooting

- **Three Script Variants**
  - [`detect.ps1`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps/detect.ps1) - Identifies outdated critical applications with priority filtering
  - [`remediate.ps1`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps/remediate.ps1) - Standard remediation for all critical/standard apps
  - [`remediate_priority_only.ps1`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps/remediate_priority_only.ps1) - Emergency variant for highest-priority apps only

- **Priority Applications** (Always Updated First)
  - Browsers: Chrome, Firefox, Edge, Brave
  - VPN & Remote Access: Cisco AnyConnect, OpenVPN, WireGuard
  - Development Tools: VS Code, Git, Python
  - Security Tools: PowerShell 7, 1Password, Bitwarden

- **Standard Applications** (Comprehensive Mode)
  - Adobe Acrobat Reader, VLC, Zoom, Microsoft Teams
  - Notepad++, 7-Zip, PowerToys

- **Comprehensive Documentation**
  - Complete [`README.md`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/devices/proactive-remediations/Check-OutdatedCriticalApps/README.md) with 4 deployment scenarios
  - Quick start guide with recommended deployment (TWO remediations)
  - Configuration examples for customizing app lists
  - Monitoring and reporting guidance
  - Troubleshooting section for common issues
  - Security considerations and best practices

**Use Cases:**
- Rapid CVE response (patch critical vulnerabilities within 4 hours)
- Reduced security surface (keep browsers and VPN clients current)
- Automated compliance (maintain security baselines)
- Measurable impact (track patch rates and time-to-remediation)

#### 🔧 .NET Runtime Maintenance Script v2.5 Upgrade (MAJOR UPDATE)

[**`Update-DotNetRuntimes.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/utilities/Update-DotNetRuntimes.ps1) ([utilities folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/utilities))

- **Interactive Menu System** - 8 maintenance options with user-friendly interface
  - Update all runtimes (patches only)
  - Remove EOL runtimes
  - Install specific runtime versions
  - Cleanup lower patches
  - Generate disk usage reports
  - Show system dependencies
  - Create system restore points
  - Refresh system status (force scan)

- **Enhanced Security** 🔒
  - **CRITICAL FIX**: Mandatory Authenticode signature validation (no bypass allowed)
  - SHA512 hash verification for all downloads
  - Prevents installation of tampered or malicious MSI files
  - Security-hardened installation process

- **Dependency Detection & Safety** 🔒
  - Scans for IIS and ANCM (ASP.NET Core Module)
  - Detects Windows Services using .NET runtimes
  - Identifies Scheduled Tasks with .NET dependencies
  - Monitors running .NET processes
  - Configurable dependency handling: Warn / Block / Off
  - Protected channels feature prevents accidental removal

- **Performance & Reliability** ⚡
  - **CRITICAL FIX**: Robust error handling in disk usage calculations
  - **FIX**: Cache invalidation bug with Force parameter
  - .NET DirectoryInfo API for 10-100x faster disk operations
  - Smart caching (5-minute TTL) with Force override
  - Lazy loading for optional operations

- **New CLI Parameters**
  - `OneShotCleanup` - Single parameter for complete automation
  - `DependencyCheck` - Control dependency validation behavior
  - `ProtectChannels` - Prevent accidental removal of critical versions
  - `CreateRestorePoint` / `RestorePointName` - System restore support
  - `Force` - Bypass cache for fresh scans
  - `NonInteractive` - Explicit CLI mode control
  - `SkipDiskScan` - Fast execution without disk analysis

- **Enhanced Logging & Reporting**
  - Proper PowerShell streams (Write-Warning, Write-Error, Write-Information)
  - Structured logging with context
  - Automation-friendly output
  - Real-time status display in menu mode

### Changed

- [**`Update-DotNetRuntimes.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/utilities/Update-DotNetRuntimes.ps1): Upgraded from v1.0.0 to v2.5
  - Complete rewrite with dual-mode operation (interactive menu + CLI automation)
  - Parameter defaults changed for safer operations (require explicit approval)
  - Admin enforcement with user-friendly error messages
  - Enhanced documentation in [`scripts/utilities/README.md`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/utilities/README.md)

#### 🔧 .NET Runtime Maintenance Script v2.6 Bug Fixes (8 CRITICAL FIXES)

> **⚠️ CRITICAL FIXES**: All 8 menu options now functional (previously 5 failed)

[**`Update-DotNetRuntimes.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/utilities/Update-DotNetRuntimes.ps1) - Comprehensive bug fix release addressing all menu failures

**Bug #1: AspNetGroups Null Parameter Error** (Lines 495-507)
- **CRITICAL**: Fixed null parameter binding error when no ASP.NET Core runtimes installed
- **Root Cause**: `Where-Object { $_ }` returns `$null` instead of empty array when no items match
- **Solution**: Removed problematic filter since `Get-InstalledProductByArch` already returns `@()`
- **Impact**: Fixed menu options 1, 3, 4 (Quick Maintenance, Automated Update, Interactive Update)

**Bug #2: Disk Usage Analyzer Hang** (Lines 787-799, 1368-1380)
- **CRITICAL**: Fixed script hang at "Press any key" with immediate close
- **Root Cause**: No error handling, no null checks, no user feedback when data unavailable
- **Solution**: Added try-catch blocks, null/empty checks, user feedback messages
- **Impact**: Fixed menu option 7 (Disk Usage Analyzer)

**Bug #3: MSI Publisher Validation Too Strict** (Lines 681-684)
- **HIGH**: Fixed legitimate Microsoft certificate rejection for .NET uninstall tool
- **Root Cause**: Validation only checked for `CN=Microsoft Corporation` but Microsoft uses `CN=.NET, O=Microsoft Corporation`
- **Solution**: Updated validation to accept EITHER `CN=Microsoft Corporation` OR `O=Microsoft Corporation`
- **Impact**: Fixed menu option 5 (EOL Removal Wizard) when installing uninstall tool

**Bug #4: Null Reference in Runtime Update Planning** (Lines 876, 917, 1257, 1265)
- **HIGH**: Fixed potential null reference crashes during update planning
- **Root Cause**: Direct access to `$grp.Group` without null checks
- **Solution**: Added validation: `if (-not $grp.Group -or $grp.Group.Count -eq 0) { continue }`
- **Impact**: Prevents crashes in update planning and system status display

**Bug #5: Array Bounds Errors in EOL Removal** (Lines 1354-1356, 1380-1381)
- **HIGH**: Fixed array index out of bounds when parsing malformed EOL channel strings
- **Root Cause**: Code assumed EOL channel format "X.X (arch)" without validation
- **Solution**: Added array bounds check: `if ($parts.Count -lt 2) { continue }`
- **Impact**: Prevents crashes from unexpected EOL channel string formats

**Bug #6: Undefined Variable in WhatIf Mode** (Lines 986-990)
- **MEDIUM**: Fixed undefined variable access in dry-run/preview mode
- **Root Cause**: `$installResult` accessed after if block but only defined inside non-WhatIf branch
- **Solution**: Added null check before property access and else block for WhatIf logging
- **Impact**: Fixes dry-run mode crashes when previewing updates

**Bug #7: Missing Process Timeouts** (Lines 620-621, 706, 741, 858)
- **HIGH**: Fixed indefinite hangs on stuck installer processes
- **Root Cause**: `WaitForExit()` called without timeout parameter
- **Solution**: Added timeout parameter: `$proc.WaitForExit($timeoutMs)` with default 10 minutes
- **Impact**: Prevents script hanging indefinitely on problematic installers

**Bug #8: Measure-Object Null Handling** (Lines 1085-1086)
- **MEDIUM**: Fixed null reference when calculating disk usage on empty collections
- **Root Cause**: `Measure-Object` returns `$null` for `.Sum` property when collection is empty
- **Solution**: Added null coalescing: `if ($null -eq $sum) { 0 } else { $sum }`
- **Impact**: Prevents crashes in disk usage calculations for edge cases

**Testing Results:**
- All 8 menu options now function correctly (previously 5 failed: options 1, 3, 4, 5, 7)
- Comprehensive error handling prevents crashes across all scenarios
- Improved user feedback and logging throughout

### Fixed

> **🔒 SECURITY**: Critical security fix in v2.5

- **SECURITY**: Signature validation bypass vulnerability in MSI installation (v2.5)
- **PERFORMANCE**: Null reference errors in disk usage calculation (v2.5)
- **BUG**: Cache invalidation not honoring Force parameter (v2.5)
- **CRITICAL**: 8 major bugs in Update-DotNetRuntimes.ps1 causing menu failures (v2.6)

### Statistics

**Winget Security Updates:**
- **New Remediations**: 1 (Check-OutdatedCriticalApps)
- **Total Remediations**: 51 proactive remediation pairs
- **New Scripts**: 3 PowerShell files (detect + 2 remediate variants)
- **Documentation**: 1 comprehensive README (~500 lines)
- **Priority Apps Tracked**: 13 (browsers, VPN, security tools, dev tools)
- **Standard Apps Tracked**: 7 (productivity applications)

**.NET Runtime Script:**
- **Updated Scripts**: 1 production-ready PowerShell script ([`Update-DotNetRuntimes.ps1`](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/utilities/Update-DotNetRuntimes.ps1))
- **Version**: v2.5 → v2.6
- **Lines Changed (v2.5)**: +1,100 / -1,246 (net -146 lines, more efficient code)
- **Lines Changed (v2.6)**: Bug fixes across 8 locations (improved error handling)
- **New Features (v2.5)**: 10+ new parameters, 8-option menu system
- **Critical Fixes (v2.5)**: 3 (1 security, 2 reliability)
- **Critical Fixes (v2.6)**: 8 (5 critical, 2 high, 1 medium) - ALL menu options now functional
- **Documentation**: Comprehensive README update with 15 best practices

[⬆️ Back to top](#-table-of-contents)

---

## [3.6.0] - 2026-01-16 🌧️ **"Shower"** - Intune Device Management Scripts

> **Focus**: Two powerful new Intune management scripts for device reporting and Lenovo device enrichment

**📊 [Compare v3.5.0...v3.6.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.5.0...v3.6.0)**

### Added

#### 📱 Intune Device Primary Users Script (NEW!)

[**`Get-IntuneDevicePrimaryUsers.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/intune/reporting/Get-IntuneDevicePrimaryUsers.ps1) ([intune/reporting](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/intune/reporting))

- Comprehensive device reporting tool for primary user resolution and hardware specs
- **Primary User Detection**: Uses Graph API `managedDevice/users` (beta) with intelligent fallback chain
- **Hardware Collection**: RAM, storage, CPU, model, serial, OS, last sync timestamp
- **Flexible Input**: Direct parameters, CSV/TXT files, interactive mode, GUID support
- **Output Options**: Console display, CSV export (UTF-8), configurable paths
- **Data Enrichment**: Retrieves friendly model names from Entra extension attributes
- **Graph API Best Practices**: OData escaping, progress indicators, graceful error handling

**Use Cases:**
- Primary user auditing and compliance reporting
- Hardware inventory and capacity planning
- Device-user assignment verification
- Help desk quick lookups
- Asset management integration

#### 🖥️ Lenovo Friendly Model Names Script (NEW!)

[**`Add-LenovoFriendlyModelNames.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/endpoints/intune/maintenance/Add-LenovoFriendlyModelNames.ps1) ([intune/maintenance](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/intune/maintenance))

- Automates enrichment of Lenovo device records with human-readable model names
- **MTM Code Mapping**: Maps 4-character codes to product families using official Lenovo dataset
- **Dual Updates**: Intune Notes (append) + Entra extension attributes (set/overwrite)
- **Reliability**: Retry logic (3 attempts), rate limiting (100ms), error logging to CSV
- **Safety**: Audit mode, WhatIf/Confirm support, selective updates
- **Authentication**: Robust sign-in with automatic device code fallback
- **Validation**: MTM format checks, mapping coverage reports, strict mode option

**Key Improvements over v1.0:**
- ✅ Fixed switch parameter declarations
- ✅ Added network resilience with exponential backoff
- ✅ Added progress indicators and rate limiting
- ✅ Improved MTM matching with targeted regex
- ✅ Added comprehensive error logging with CSV export
- ✅ Enhanced validation and status reporting

#### 📚 Comprehensive Documentation

**New Documentation Files:**
- [`docs/intune/Get-IntuneDevicePrimaryUsers.md`](https://github.com/Carme99/bug-free-umbrella/blob/main/docs/intune/Get-IntuneDevicePrimaryUsers.md) - Complete usage guide (88KB)
- [`docs/intune/Add-LenovoFriendlyModelNames.md`](https://github.com/Carme99/bug-free-umbrella/blob/main/docs/intune/Add-LenovoFriendlyModelNames.md) - Enterprise deployment guide (95KB)
- `RELEASE_NOTES_Intune_Scripts_v2.0.md` - Detailed release notes (75KB)

**Documentation Includes:**
- Parameter reference tables with descriptions
- Real-world usage examples and integration scenarios
- Troubleshooting guides with common issues
- Performance optimization guidance
- Security and compliance notes
- MTM code reference guide

### Changed

- **Wiki**: Updated Intune Management page with new scripts
- **Stats**: Intune scripts increased from 18 to 20
- **Documentation URLs**: Updated Microsoft documentation links from `docs.microsoft.com` to `learn.microsoft.com` (8 URLs)

### Statistics

- **New Scripts**: 2 production-ready PowerShell scripts
- **Total Lines**: ~1,300 lines of PowerShell code
- **Documentation**: 3 comprehensive guides (~260KB total)
- **Examples**: 20+ usage examples across documentation
- **Required Permissions**: 6 Graph API scopes documented
- **Test Coverage**: Windows 10/11, Server 2019/2022, PowerShell 5.1-7.x

### Migration Notes

**Get-IntuneDevicePrimaryUsers.ps1** - New Script (No Migration)
- Fresh installation, follow documentation in [`docs/intune/`](https://github.com/Carme99/bug-free-umbrella/tree/main/docs/intune)
- Compatible with existing Intune management workflows
- Can be integrated with scheduled tasks, Power BI, compliance reporting

**Add-LenovoFriendlyModelNames.ps1 v2.0** - Backward Compatible
```powershell
# v1.0 (if existed) - switches had issues
-UpdateNotes $true  # Always true, couldn't disable

# v2.0 (correct behavior)
-UpdateNotes              # Enabled by default
-UpdateNotes:$false       # Can now be disabled
-UpdateExtensionAttributes:$false  # Works correctly
```

**Recommended Upgrade Process:**
1. Test with `-WhatIf` to preview behavior
2. Run `-AuditOnly` to validate mapping coverage
3. Deploy to production

[⬆️ Back to top](#-table-of-contents)

---

## [3.5.0] - 2026-01-15 🌧️ **"Shower"** - AVD Image Builder Enhancement

> **Focus**: Production-ready enhancements for Azure Virtual Desktop image building automation based on real-world feedback

**📊 [Compare v3.4.0...v3.5.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.4.0...v3.5.0)**

### Added

#### 🖼️ AVD Image Builder v3.5 Enhancements

[**`New-AzureComputeGalleryImage.ps1`**](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/cloud/azure/avd/New-AzureComputeGalleryImage.ps1) ([cloud/azure/avd](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/cloud/azure/avd))

**JSON Auto-Discovery**
- Automatically detects `*-config.json` files in script directory
- Interactive menu for configuration file selection
- Displays available configurations with numbered selection
- Option to fall back to interactive mode (select `[0]`)
- Backward compatible with `-ConfigFile` parameter

**Pre-Flight Validation System** (7 comprehensive checks)
- Source VM existence and accessibility verification
- Gallery and image definition validation
- Network configuration (VNet/Subnet) validation
- RBAC permissions verification
- VM size availability in target region
- Disk encryption status detection (warns if encrypted)
- Subscription access validation
- **Benefit**: Catches errors before 15-20 minute wait, saves Azure compute costs

**Configuration Schema Validation**
- Validates JSON structure and required fields
- UUID format validation for Tenant and Subscription IDs (case-insensitive)
- VM size naming convention checks (`Standard_*` format)
- Region validation against supported Azure locations
- Versioning strategy validation (Major/Minor/Patch)
- Actionable error messages with field-level details

**Configuration Preview**
- Visual summary before execution starts
- Shows source VM, target gallery, location, versioning strategy
- User confirmation prompt (skippable with `-Force`)
- Available for ConfigFile mode

**Dry-Run Mode (`-WhatIf`)**
- Test configurations without creating resources
- Validates entire config and runs all pre-flight checks
- Shows what resources would be created
- Zero Azure costs for testing
- Perfect for CI/CD pipeline validation

**Execution Time Tracking & Audit Logging**
- Automatic timestamped log files: `image-build-YYYYMMDD-HHmmss.log`
- Per-step timing captured for all 12 steps
- Final summary with total execution duration
- Comprehensive audit trail for compliance
- Log file created only after validation succeeds

**New Parameters**
- `-WhatIf`: Dry-run mode, validates without creating resources
- `-SkipPreFlightChecks`: Skip pre-flight validation (advanced users/CI-CD)

### Changed

- **Script Version**: 3.2 → 3.5
- **Banner**: Updated to display version dynamically from `$ScriptVersion` variable
- **JSON Discovery Filter**: Changed from `*.json` to `*-config.json` for better specificity
- **Log File Creation**: Moved after validation to prevent log creation for invalid configs
- **Last Updated**: 15/01/2026

### Fixed

- **Undefined Variable**: Fixed `$VersioningStrategy` reference in config preview functions (used `$config.VersioningStrategy` instead)
- **Scope Issue**: Fixed `$vm` variable scope in pre-flight disk encryption check (re-fetches VM to avoid undefined variable)
- **Incomplete Feature**: Completed step time tracking for all 12 execution steps (was only tracking Step 1)
- **Case-Sensitivity**: Fixed UUID regex to accept uppercase characters in GUIDs (`[0-9a-fA-F]` instead of `[0-9a-f]`)

### Improved

**Configuration Management**
- More robust config file handling
- Better error messages for configuration issues
- Clearer validation feedback
- Reduced false positives in validation

**Operational Excellence**
- Faster failure feedback (5-10 seconds vs 15-20 minutes)
- Reduced wasted Azure costs from failed runs
- Better audit trails for troubleshooting
- Improved debugging with per-step timing

**User Experience**
- Auto-discovery reduces parameter typing
- Interactive menu for easy config selection
- Clear visual previews before execution
- Professional timestamped logging

### Statistics

- **Script Size**: 1,928 → 2,100+ lines
- **New Features**: 6 major capabilities added
- **Bug Fixes**: 4 critical issues resolved
- **New Parameters**: 2 (`-WhatIf`, `-SkipPreFlightChecks`)
- **Validation Checks**: 7 pre-flight checks
- **Step Timing**: 12 steps tracked
- **Lines Changed**: +250 / -20

### Migration Notes

**Fully Backward Compatible** - No breaking changes!

- Existing scripts and workflows continue to work without modification
- New features are opt-in through parameters or auto-discovery
- All previous parameters and behavior preserved

**Recommended Workflow:**
```powershell
# 1. Test configuration with dry-run
.\New-AzureComputeGalleryImage.ps1 -ConfigFile "prod.json" -WhatIf

# 2. If validation passes, run for real
.\New-AzureComputeGalleryImage.ps1 -ConfigFile "prod.json"

# 3. Review log file for audit trail
Get-Content image-build-*.log | Select-Object -Last 50
```

**Auto-Discovery Workflow:**
```powershell
# Place configs in script directory:
# - prod-config.json
# - test-config.json
# - dev-config.json

# Run script, select from menu
.\New-AzureComputeGalleryImage.ps1
# Select [1] prod-config.json
```

### Performance Impact

- Pre-flight checks add: 5-10 seconds
- Saves on failed runs: 15-20 minutes
- **Net time savings**: 10-15 minutes per configuration error

[⬆️ Back to top](#-table-of-contents)

---

## [3.4.0] - 2026-01-09 🌈 **"Rainbow"** - Documentation & Examples Enhancement

> **Focus**: Quick-win content additions for improved user experience and accessibility

**📊 [Compare v3.3.0...v3.4.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.3.0...v3.4.0)** | **📖 [Wiki: Getting Started](https://github.com/Carme99/bug-free-umbrella/wiki/Getting-Started)**

### Added

#### 📚 Command Recipes Cookbook

**RECIPES.md** - Comprehensive quick-reference guide with 80+ ready-to-run commands
  - 🔗 [View Documentation](https://github.com/Carme99/bug-free-umbrella/blob/main/docs/RECIPES.md)

Contents:
- Organized by category: M365, Intune, Security, Server Monitoring, User Management, Azure, Backup, Active Directory
- Copy-paste ready commands with real-world examples
- Pro tips for combining scripts and scheduling tasks
- PowerShell pipeline filtering examples
- Task Scheduler integration guides
- Multiple export format examples (HTML, CSV, JSON)
- Verbose mode troubleshooting tips
- Links to full documentation and script catalog

#### 🚨 Incident Response Examples (2 workflows, 700+ lines)

**security-incident-response.ps1** - Complete security breach investigation workflow
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/examples/incident-response/security-incident-response.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/examples/incident-response)

Features:
- 8-step comprehensive investigation process
- User account information gathering
- Failed login attempt analysis (last 48 hours)
- Suspicious mail rule detection (forwarding, deletion, exfiltration)
- Mailbox permission auditing (unauthorized access)
- Threat detection review (Defender for Office 365)
- Device compliance verification
- Mail flow pattern analysis
- Account isolation capabilities (revoke sessions, disable, block sign-in)
- HTML incident report generation with severity indicators
- Email alerting with incident details
- Comprehensive logging for audit trails
- Recommendations engine for remediation actions
- Timeline tracking for incident response

**performance-degradation-investigation.ps1** - System performance diagnostics workflow
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/examples/incident-response/performance-degradation-investigation.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/examples/incident-response)

Features:
- 9-step diagnostic process for troubleshooting slow systems
- System information collection (OS, uptime, hardware specs)
- Real-time resource usage (CPU, memory, disk queue)
- Top CPU and memory consumer identification (top 5 processes)
- Disk space analysis with threshold warnings
- Performance metrics collection (configurable duration)
- Event log analysis (errors/critical events, last 24 hours)
- Comprehensive health check integration
- Windows Update status verification
- HTML report with performance metrics dashboard
- Color-coded severity indicators (red/yellow/green)
- Automated recommendations based on findings
- Email reporting for IT operations teams
- Performance issue tracking and documentation

#### ⚙️ Automation Examples (2 workflows, 1,000+ lines)

**scheduled-daily-reporting.ps1** - Automated daily IT operations reporting
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/examples/automation/scheduled-daily-reporting.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/examples/automation)

Features:
- 7 daily automated checks:
  1. Device compliance report (Intune)
  2. BitLocker encryption status
  3. Windows Update compliance
  4. Security compliance scan (CIS Framework)
  5. Failed login attempts (last 24 hours)
  6. Certificate expiration check (30-day warning)
  7. Stale device identification (90+ days inactive)
- Executive summary dashboard with pass/fail metrics
- HTML email reports with detailed findings
- 30-day report retention policy with automatic cleanup
- Warning threshold tracking and escalation
- Comprehensive error handling and logging
- Designed for Task Scheduler execution (unattended)
- SMTP email delivery with configurable recipients
- Report archival and organization
- Success/failure tracking across all checks

**register-scheduled-tasks.ps1** - Bulk Task Scheduler registration
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/examples/automation/register-scheduled-tasks.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/examples/automation)

Features:
- Registers 7 automated monitoring tasks
- SYSTEM account configuration with highest privileges
- Network-aware scheduling (run only if network available)
- Battery-friendly settings (continue on battery)
- Start when available (missed schedule recovery)
- Email configuration for all reports
- Customizable task prefix for organization
- Existing task removal and recreation
- Task management command reference
- Next run time display and tracking
- Administrator privilege enforcement

#### 📖 Updated Documentation

**examples/README.md** - Updated with new script descriptions
  - 🔗 [View Documentation](https://github.com/Carme99/bug-free-umbrella/blob/main/examples/README.md)

**wiki/Home.md** - Three strategic RECIPES.md placements
  - 🔗 [View Wiki](https://github.com/Carme99/bug-free-umbrella/wiki/Home)

**wiki/_Sidebar.md** - Navigation enhancement
  - 🔗 [View Wiki](https://github.com/Carme99/bug-free-umbrella/wiki/_Sidebar)

### Benefits

**User Experience Improvements**
- Reduced learning curve with ready-to-run commands
- Quick access to common operations without searching documentation
- Real-world workflow examples for incident response and automation
- Task Scheduler integration eliminates manual daily operations
- Copy-paste convenience for rapid deployment

**Time Savings**
- Command cookbook reduces script discovery time from minutes to seconds
- Pre-built workflows eliminate need to create automation from scratch
- Task registration script saves 30+ minutes of manual configuration
- Automated reporting reduces daily manual checks from 2+ hours to 15 minutes

**Operational Excellence**
- Standardized incident response procedures
- Automated daily monitoring and reporting
- Consistent security investigation processes
- Proactive system health monitoring
- Compliance reporting automation

### Statistics

- **New Files**: 5 (1 documentation, 4 example workflows)
- **Updated Files**: 3 (README, wiki Home, wiki Sidebar)
- **Total Lines Added**: 2,229+ lines
- **Command Recipes**: 80+ copy-paste ready commands
- **Automation Tasks**: 7 scheduled monitoring tasks
- **Example Workflows**: 4 production-ready scripts
- **Documentation Enhancements**: Prominent wiki integration

[⬆️ Back to top](#-table-of-contents)

---

## [3.3.0] - 2026-01-08 🌧️ **"Rainfall"** - M365 User Management Toolkit

_For complete details of this version, see the full sample we created._

**📊 [Compare v3.2.1...v3.3.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.2.1...v3.3.0)** | **📖 [Wiki: M365 Scripts](https://github.com/Carme99/bug-free-umbrella/wiki/Script-Catalog#microsoft-365-cloud-services)**

**Key Scripts Added:**
- **Get-M365UserInfo.ps1** - Interactive user management toolkit
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/Get-M365UserInfo.ps1)
- **Manage-QuarantinedEmails.ps1** - Quarantine management
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/exchange-online/Manage-QuarantinedEmails.ps1)
- **Get-UserMailboxPermissions.ps1** - Permission auditing
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/exchange-online/Get-UserMailboxPermissions.ps1)
- **Get-UserMailRules.ps1** - Mail rules investigation
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/exchange-online/Get-UserMailRules.ps1)

**Statistics**: 5 new scripts, 2,800+ lines, M365 scripts: 15 → 19 (+27%)

[⬆️ Back to top](#-table-of-contents)

---

## [3.2.0] - 2026-01-06 🌧️ **"Sprinkle"** - M365 Apps Management

**📊 [Compare v3.1.0...v3.2.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.1.0...v3.2.0)**

### Added

#### 📦 M365 Apps Management

**Update-M365Apps.ps1** - Comprehensive M365 Apps update manager for environments without Microsoft AutoUpdate
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/office-apps/Update-M365Apps.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/collaboration/microsoft365/office-apps)

Features:
- Automatic detection of installed M365 Apps with version comparison against Microsoft CDN
- Real-time update checking using Microsoft Office Releases API
- Interactive update channel selection (Monthly, Enterprise, Semi-Annual, Beta, LTSB)
- Local update download using Office Deployment Tool
- Automated installation with progress tracking and exit code handling
- Post-installation cleanup to reclaim disk space
- Rotating log files with automatic retention management (30-day default)
- Support for fresh installations on new systems
- Color-coded console output for interactive technician workflows
- Channel switching with registry CDNBaseUrl updates
- User confirmations for download, install, and cleanup operations
- Available in both `scripts/collaboration/microsoft365/office-apps/` and `scripts/cloud/azure/avd/` (reference copy for AVD workflows)

**Example ODT Configuration Files** - 5 ready-to-use XML templates
  - 🔗 [Browse Templates](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/collaboration/microsoft365/office-apps)

Templates include:
- `example-install-monthly-enterprise.xml` - Recommended for most organizations
- `example-install-semi-annual.xml` - Maximum stability for regulated industries
- `example-install-current-channel.xml` - Fastest updates for early adopters
- `example-install-avd-shared.xml` - Azure Virtual Desktop with SharedComputerLicensing
- `example-install-minimal.xml` - Minimal installation for limited disk space

**Comprehensive Troubleshooting Guide**
  - 🔗 [View Documentation](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/office-apps/TROUBLESHOOTING.md)

Includes:
- 10 major troubleshooting sections with detailed solutions
- Prerequisites issues (ODT not found, XML missing, permissions)
- Network & connectivity (proxy settings, firewall, CDN access)
- Complete ODT exit code reference
- Installation failures handling
- Channel switching issues
- Registry & detection problems
- Activation & licensing guidance
- Performance & disk space optimization
- Log file analysis
- Common error messages with solutions

**Enhanced Documentation**
  - 🔗 [View Documentation](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/office-apps/README.md)

**Comprehensive Pester test suite**
  - 🔗 [View Tests](https://github.com/Carme99/bug-free-umbrella/blob/main/Tests/collaboration/microsoft365/office-apps/Update-M365Apps.Tests.ps1)

Test coverage:
- 100+ test cases covering script structure, documentation, functions, error handling, security
- Validates all 11 primary functions and logging infrastructure
- Tests channel GUID mapping for 8 update channels
- Verifies registry operations, ODT integration, API interactions
- Validates user interaction prompts and color-coded output

[⬆️ Back to top](#-table-of-contents)

---

## [3.2.1] - 2026-01-06 🌧️ **"Monsoon"** - Device Health & Uptime Monitoring

**📊 [Compare v3.1.0...v3.2.1](https://github.com/Carme99/bug-free-umbrella/compare/v3.1.0...v3.2.1)**

### Added

#### 📊 Device Health & Uptime Monitoring (+8 remediations, 16 PowerShell files)

**Comprehensive Health Reporting** (1 remediation)

**Check-DeviceHealthScore** - Calculate weighted 0-100 health score from 8 categories
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-DeviceHealthScore)

Categories:
- Uptime health (10% weight)
- Crash stability (20% weight)
- Application stability (10% weight)
- Service health (10% weight)
- System errors (15% weight)
- Hardware health (20% weight)
- Boot performance (5% weight)
- Security posture (10% weight)
- JSON export for reporting dashboards
- Prioritized improvement plans

**Uptime & Reboot Tracking** (2 remediations)

**Check-DeviceUptime** - Monitor excessive uptime and pending reboots
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-DeviceUptime)

**Check-UnexpectedReboots** - Track crashes, blue screens, and system failures
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-UnexpectedReboots)

**System Stability & Performance** (3 remediations)

**Check-SystemStabilityIndex** - Windows Reliability Monitor scoring
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-SystemStabilityIndex)

**Check-BootPerformance** - Boot and shutdown time monitoring
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-BootPerformance)

**Check-ServiceFailures** - Service crash and failure monitoring
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-ServiceFailures)

**Application & Event Monitoring** (2 remediations)

**Check-ApplicationCrashes** - Application failure tracking
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-ApplicationCrashes)

**Check-SystemEventErrors** - Critical system event monitoring
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-SystemEventErrors)

**Hardware Health** (1 remediation)

**Check-HardwareErrors** - Hardware failure detection
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-HardwareErrors)

### Statistics

- **New Scripts**: 8 proactive remediations (16 PowerShell files)
- **Total Remediations**: 50 detect/remediate pairs (100 PowerShell files)
- **Lines of Code Added**: ~1,600
- **New Capabilities**: Comprehensive health scoring, uptime reporting, crash analytics

[⬆️ Back to top](#-table-of-contents)

---

## [3.1.0] - 2026-01-05 🌧️ **"Shower"** - Expanded Intune Operations

> **Focus**: Comprehensive expansion of Intune management and proactive remediation capabilities

**📊 [Compare v3.0.3...v3.1.0](https://github.com/Carme99/bug-free-umbrella/compare/v3.0.3...v3.1.0)**

### Added

#### 🆕 Proactive Remediations (+10 scripts, 20 PowerShell files)

**Performance & Reliability** (5 remediations)

**Fix-WindowsPerformanceRecorder** - Stop stuck WPR/ETW tracing sessions causing high CPU
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Fix-WindowsPerformanceRecorder)

**Fix-TaskSchedulerCorruption** - Repair Task Scheduler service and database issues
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Fix-TaskSchedulerCorruption)

**Check-MicrosoftStoreAppsHealth** - Detect and fix AppX package registration errors
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-MicrosoftStoreAppsHealth)

**Fix-SystemFileCorruption** - Run DISM RestoreHealth and SFC to repair corrupted system files
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Fix-SystemFileCorruption)

**Fix-WindowsUpdateRebootPending** - Clear stuck reboot pending flags (>7 days old)
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Fix-WindowsUpdateRebootPending)

**Hardware & Diagnostics** (3 remediations)

**Check-PageFileConfiguration** - Verify page file is enabled and properly sized
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-PageFileConfiguration)

**Check-MemoryDiagnostics** - Detect RAM errors and schedule Windows Memory Diagnostic
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-MemoryDiagnostics)

**Check-BatteryHealth** - Monitor laptop battery degradation (<70% capacity threshold)
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-BatteryHealth)

**Licensing & Activation** (2 remediations)

**Check-WindowsActivationGracePeriod** - Alert when activation expiring within 30 days
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Check-WindowsActivationGracePeriod)

### Changed

**Proactive Remediation Library**
- Total remediations: 32 → 42 (+31%)
- Storage & Performance category: 7 → 9 scripts
- System Services category: 8 → 13 scripts
- Apps & Licensing category: 4 → 6 scripts
- Enhanced hardware monitoring and diagnostics coverage
- Added proactive activation monitoring

### Statistics

- **New Scripts**: 10 proactive remediations (20 PowerShell files)
- **Total Remediations**: 42 detect/remediate pairs (84 PowerShell files)
- **Lines of Code Added**: ~1,800

[⬆️ Back to top](#-table-of-contents)

---

## [3.0.3] - 2026-01-04 ☔ **"Drizzle"** - Wiki Version Reference Fix

> **Focus**: Correct outdated version references in wiki documentation

**📊 [Compare v3.0.2...v3.0.3](https://github.com/Carme99/bug-free-umbrella/compare/v3.0.2...v3.0.3)**

### Fixed

**Wiki Version References** - Updated outdated v2.1.0 references to correct v3.0.2
  - 🔗 [View Wiki](https://github.com/Carme99/bug-free-umbrella/wiki)

Files updated:
- **wiki/Home.md**: Updated all version references to v3.0.2
- **wiki/Script-Catalog.md**: Updated 3 version references to v3.0.2
- **wiki/WIKI-SETUP.md**: Updated footer metadata to v3.0.2
- **wiki/Getting-Started.md**: Updated footer metadata to v3.0.2

### Statistics

- **Files Modified**: 5 (CHANGELOG.md + 4 wiki documentation files)
- **Version References Updated**: 11+ references corrected across all wiki files
- **Wiki Version**: 1.0.0 → 1.1.0

[⬆️ Back to top](#-table-of-contents)

---

## [3.0.2] - 2026-01-03 ☔ **"Drizzle"** - Documentation Cleanup

> **Focus**: Remove deprecated documentation and fix all broken links

**📊 [Compare v3.0.1...v3.0.2](https://github.com/Carme99/bug-free-umbrella/compare/v3.0.1...v3.0.2)**

### Removed

**5 Deprecated Documentation Files** (~3,988 lines removed)
- `docs/NAVIGATION.md` - Migrated to wiki
- `docs/SCRIPT-EXAMPLES.md` - Migrated to wiki
- `docs/WORKFLOWS.md` - Migrated to wiki
- `docs/TROUBLESHOOTING.md` - Migrated to wiki
- `docs/INTUNE-SYNC-README.md` - Migrated to wiki

### Fixed

**44 Broken or Outdated Documentation References**
- **28 Critical Broken Wiki Links**: Fixed all references in wiki files
- **14 Outdated References**: Updated to reflect current file locations
- **2 Script READMEs**: Updated to point to wiki URLs

### Statistics

- **Files Deleted**: 5
- **Files Modified**: 10
- **Lines Removed**: 3,988
- **Broken Links Fixed**: 44

[⬆️ Back to top](#-table-of-contents)

---

## [3.0.1] - 2025-12-31 ☔ **"Drizzle"** - Bug Fix Release

> **Focus**: Critical bug fixes and code quality improvements

**📊 [Compare v3.0.0...v3.0.1](https://github.com/Carme99/bug-free-umbrella/compare/v3.0.0...v3.0.1)**

### Fixed

#### Security & Compliance Scripts

> **⚠️ CRITICAL**: Complete rewrite to fix broken functionality

**Test-CISBenchmark.ps1 v2.0.0** - Complete rewrite to fix broken functionality
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/security/compliance/frameworks/Test-CISBenchmark.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/security/compliance/frameworks)

Critical fixes:
- **CRITICAL**: Replaced non-existent `Get-LocalGroupPolicy` cmdlet with working alternatives
- **NEW**: Implemented `Get-SecurityPolicy` helper function using `secedit.exe`
- **NEW**: Implemented `Test-CISControl` helper function for consistent test execution

**Expanded Test Coverage** (3 → 15+ CIS controls):
- Password Policies (6 controls)
- Account Lockout Policies (3 controls)
- Audit Policies (6+ controls)

Enhanced features:
- Added `#Requires -Version 5.1` directive
- Added `#Requires -RunAsAdministrator` directive
- Added comprehensive comment-based help
- Enhanced HTML report with detailed control results
- Proper exit codes (0 for success, 1 for failures)
- Increased from 61 lines to 481 lines of production-ready code

### Statistics

- **Files Modified**: 1
- **Lines Changed**: +461, -40
- **Version Bump**: Test-CISBenchmark.ps1 v1.0 → v2.0.0
- **CIS Controls Added**: 12 new controls tested

### Related Changes

See [v2.1.0](#210---2025-12-29--rainbow---quality--reliability-release) for related security improvements.

[⬆️ Back to top](#-table-of-contents)

---

## [3.0.0] - 2025-12-30 🌪️ **"Hurricane"** - Repository Restructure

> **⚠️ BREAKING CHANGE**: Complete repository reorganization with technology-based hierarchy

**📊 [Compare v2.2.0...v3.0.0](https://github.com/Carme99/bug-free-umbrella/compare/v2.2.0...v3.0.0)** | **📖 [Migration Guide](https://github.com/Carme99/bug-free-umbrella/wiki/Migration-Guide)**

### Restructuring Overview

Reorganized 260+ scripts from 20 flat categories into 7 technology-based domains for improved navigation and discoverability.

### New Structure

**7 Technology Domains:**
- **cloud/** - Cloud platforms (Azure, AWS, Containers)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/cloud)
- **endpoints/** - Endpoint management (Intune, Devices)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints)
- **infrastructure/** - On-premises systems (Windows, Linux, Network, Virtualization, Web, Print)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/infrastructure)
- **security/** - Security & compliance (Compliance, Hardening, Monitoring)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/security)
- **automation/** - DevOps & automation (CI/CD, IaC)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/automation)
- **collaboration/** - M365 & communication (Microsoft 365, Email)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/collaboration)
- **data/** - Data management (Databases, APIs)
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/data)

### Migration Mapping

| Old Location | New Location |
|--------------|--------------|
| `scripts/intune/` | [`scripts/endpoints/intune/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/intune) |
| `scripts/device-management/` | [`scripts/endpoints/devices/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices) |
| `scripts/server/` | [`scripts/infrastructure/windows/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/infrastructure/windows) |
| `scripts/m365/` | [`scripts/collaboration/microsoft365/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/collaboration/microsoft365) |
| `scripts/cloud-infrastructure/` | [`scripts/cloud/`](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/cloud) |

### Added

**Domain Documentation** - 7 new README files
  - 🔗 [View All Domains](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts)

### Breaking Changes

> **⚠️ BREAKING**: All script paths have changed

**All script paths have changed.** External references to scripts must be updated:
- Documentation referencing old paths
- Automation scripts calling these scripts
- Wiki pages with script links
- Scheduled tasks with script paths

**No symlinks created.** This is a clean break to avoid confusion.

### Statistics

- **Scripts moved:** 260+
- **Directories restructured:** 20 categories → 7 domains
- **Git history:** Preserved for all files
- **Documentation updates:** 30+ files updated
- **New READMEs:** 7 domain-level guides created

[⬆️ Back to top](#-table-of-contents)

---

## [2.2.0] - 2025-12-30 🌧️ **"Shower"** - Navigation & Usability Release

> **Focus**: Improved repository navigation, discoverability, and user experience

**📊 [Compare v2.1.0...v2.2.0](https://github.com/Carme99/bug-free-umbrella/compare/v2.1.0...v2.2.0)**

### Added

**QUICK_START.md** - Comprehensive role-based quick start guide
  - 🔗 [View Documentation](https://github.com/Carme99/bug-free-umbrella/blob/main/docs/Getting-Started.md)

Contents:
- 7 role-specific entry points
- "I need to..." task-based navigation tables
- Common workflow examples by role
- First-time setup instructions
- Prerequisites checklist and testing guidelines

**examples/** - New directory with real-world workflow examples
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/examples)

**Enhanced Issue Templates** - 4 new templates
  - 🔗 [View Templates](https://github.com/Carme99/bug-free-umbrella/tree/main/.github/ISSUE_TEMPLATE)

### Statistics

- **New files created**: 12
- **Enhanced files**: 2
- **Documentation quality**: Significantly improved

[⬆️ Back to top](#-table-of-contents)

---

## [2.1.0] - 2025-12-29 🌈 **"Rainbow"** - Quality & Reliability Release

> **Focus**: Code quality, reliability improvements, and bug fixes

**📊 [Compare v2.0.0...v2.1.0](https://github.com/Carme99/bug-free-umbrella/compare/v2.0.0...v2.1.0)**

### Added

**Monitor-ServerHealth.ps1** - Massive expansion with 13 major new capabilities
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/infrastructure/windows/monitoring/Monitor-ServerHealth.ps1) | [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/infrastructure/windows/monitoring)

New features:
- Interactive Mode with 4 quick presets
- Disk I/O Performance monitoring
- Windows Update Status checking
- Security Monitoring
- Network Connectivity tests
- Certificate Monitoring
- Scheduled Tasks monitoring
- Application Monitoring (IIS, SQL Server, Hyper-V)
- Advanced Performance Metrics
- JSON Export
- Email Reporting
- Progress Indicators
- Enhanced Error Handling

Script grew from 541 to ~1,928 lines with backward compatibility maintained.

### Fixed

> **🔒 SECURITY**: Critical syntax and security fixes

**Critical Syntax Errors:**
- **Invoke-SecurityComplianceScan.ps1**: Fixed space in filename
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/security/hardening/Invoke-SecurityComplianceScan.ps1)
- **Get-KubernetesHealthCheck.ps1**: Fixed variable interpolation
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/cloud/containers/Get-KubernetesHealthCheck.ps1)

**High-Severity Improvements:**
- **Fix-BitLockerNotEscrowedKeys**: Added robust error handling
  - 🔗 [View Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations/Fix-BitLockerNotEscrowedKeys)

### Statistics

- **Files modified**: 19 PowerShell scripts
- **Critical syntax errors fixed**: 2
- **High-severity issues fixed**: 4
- **Documentation blocks added**: 6 scripts
- **Performance optimizations**: 1 major fix

### Related Changes

See [v3.0.1](#301---2025-12-31--drizzle---bug-fix-release) for continued bug fixes.

[⬆️ Back to top](#-table-of-contents)

---

## [2.0.0] - 2025-12-28 ⛈️ **"Thunderstorm"** - Regional Settings Major Release

> **Focus**: Comprehensive M365 regional settings management suite

**📊 [Compare v1.0.0...v2.0.0](https://github.com/Carme99/bug-free-umbrella/compare/v1.0.0...v2.0.0)**

### Added

#### M365 Regional Settings Suite (14 New Scripts)

Complete solution for managing regional settings across Microsoft 365.

**Key Scripts:**
- **Set-UserLanguageSettings.ps1** - M365 user account language settings
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/azure-ad/Set-UserLanguageSettings.ps1)
- **Set-MailboxRegionalSettings.ps1** - Exchange Online mailbox configuration
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/exchange-online/Set-MailboxRegionalSettings.ps1)
- **Set-SiteRegionalSettings.ps1** - SharePoint site settings
  - 🔗 [View Source](https://github.com/Carme99/bug-free-umbrella/blob/main/scripts/collaboration/microsoft365/sharepoint-onedrive/Set-SiteRegionalSettings.ps1)
- Plus 11 more regional settings scripts

#### Proactive Remediations (6 New Scripts - 3 Pairs)

Windows client regional settings management:
  - 🔗 [Browse Folder](https://github.com/Carme99/bug-free-umbrella/tree/main/scripts/endpoints/devices/proactive-remediations)

### Statistics

- **M365 Scripts**: 12 → 19 (+7 scripts, +58%)
- **Proactive Remediations**: 11 → 14 pairs (+3 pairs, +27%)
- **Total Scripts**: 246 → 260+ (+14 scripts)

[⬆️ Back to top](#-table-of-contents)

---

## [1.0.0] - 2025-12-27 ⛈️ **"Thunderstorm"** - Initial Production Release

> **Focus**: Comprehensive enterprise IT management toolkit

**📊 [View Release](https://github.com/Carme99/bug-free-umbrella/releases/tag/v1.0.0)** | **📖 [Wiki Home](https://github.com/Carme99/bug-free-umbrella/wiki)**

### Initial Release

**Complete enterprise IT automation toolkit with 245+ scripts across 20 categories:**

- Microsoft 365 Cloud Services (12 scripts)
- Intune Management (18+ scripts)
- Proactive Remediations (11 pairs - 22 scripts)
- Winget Application Updates (40+ templates)
- DevOps & CI/CD (4 scripts)
- Cloud Infrastructure (15+ scripts)
- Security & Compliance (13 scripts)
- Server Management (30+ scripts)
- Web Services (4 scripts)
- Database Management (4 scripts)
- Infrastructure as Code (2 scripts)

### Documentation

Comprehensive documentation suite:
  - 🔗 [Wiki Home](https://github.com/Carme99/bug-free-umbrella/wiki)
  - 🔗 [Contributing Guide](https://github.com/Carme99/bug-free-umbrella/blob/main/CONTRIBUTING.md)
  - 🔗 [Security Policy](https://github.com/Carme99/bug-free-umbrella/blob/main/SECURITY.md)

### Statistics

- **Total Scripts**: 245+
- **Script Categories**: 20
- **Proactive Remediations**: 11 pairs (22 scripts)
- **Lines of Code**: 50,000+

[⬆️ Back to top](#-table-of-contents)

---

## [0.9.0] - 2025-12-15 ☔ **"Drizzle"** - Initial Setup

### Initial Repository Setup

- Repository structure established
- Basic script organization and categorization
- Initial documentation framework
- License and governance files (Apache 2.0)

[⬆️ Back to top](#-table-of-contents)

---

## Version History Summary

| Version | Date | Codename | Type | Major Changes |
|---------|------|----------|------|---------------|
| **2.2.0** | 2026-12-15 | Cascade | Minor | Release readiness gate and tag rehearsal, tag ancestry/prerelease guards, MCP tests and path hardening, docs facts guard, releasing guide |
| **2.1.0** | 2026-12-15 | Aurora | Minor | Automated GitHub Releases, CodeQL, dependency review, PR path labeler, grouped Dependabot updates, faster validation |
| **2.0.5** | 2026-12-15 | Breeze | Patch | Calendar-safe OneDrive test, stable link gate, dependency automation and mcp-server toolchain updates |
| **2.0.4** | 2026-09-17 | Squall | Patch | Gate integrity: honest link gate, advanced Azure/Intune cmdlet stubs, @odata.nextLink fix |
| **2.0.3** | 2026-09-17 | Gale | Patch | Destructive-operation safety (-WhatIf gates, idempotent source config), inventory parity, label single source |
| **2.0.2** | 2026-09-17 | — | Patch | Installation instructions corrected: the module is not published to PSGallery |
| **2.0.1** | 2026-09-17 | — | Patch | Documentation corrected against the shipped workflow; compatibility matrix rewritten with derivable facts |
| **2.0.0** | 2026-09-16 | — | Major | 16 new sub-categories across Azure/Entra/Defender/Purview/Intune/Windows Server; 38 logged defects fixed; CI freshness + parity gates wired; counting convention published; STANDARDS v2 |
| **1.0.0** | 2026-08-23 | — | Relaunch | Clean-slate relaunch: every script unified to the standards contract, per-script Pester coverage, analyzer-clean, rebrand |
| **5.0.0** | 2026-08-23 | 🌪️ Hurricane | Major | PSGallery module, CLI v2, remediation reorg with shims |
| **4.4.0** | 2026-08-20 | 🌧️ Nimbus | Minor | Catalog + MCP server, CI hardening, quality sweep |
| **4.3.0** | 2026-08-08 | 🌈 Zephyr | Minor | MS Learn alignment (97 findings), PSSA enforcement gates, 122 issues |
| **4.2.0** | 2026-08-06 | ⛈️ Tempest | Minor | Security & hardening, CI integrity, docs accuracy |
| **4.1.0** | 2026-04-17 | ☔ Drizzle | Minor | Bug fixes, error handling standardization, deprecated cmdlets |
| **4.0.0** | 2026-03-03 | 🌪️ Hurricane | Major | Security hardening |
| **3.7.0** | 2026-01-21 | 🌧️ Shower | Minor | Winget security updates, .NET runtime fixes |
| **3.6.0** | 2026-01-16 | 🌧️ Shower | Minor | Intune device management scripts |
| **3.5.0** | 2026-01-15 | 🌧️ Shower | Minor | AVD image builder enhancements |
| **3.4.0** | 2026-01-09 | 🌈 Rainbow | Minor | Documentation & examples |
| **3.3.0** | 2026-01-08 | 🌧️ Rainfall | Minor | M365 user management toolkit |
| **3.2.1** | 2026-01-06 | 🌧️ Monsoon | Minor | Device health & uptime monitoring |
| **3.2.0** | 2026-01-06 | 🌧️ Sprinkle | Minor | M365 apps management |
| **3.1.0** | 2026-01-05 | 🌧️ Shower | Minor | Expanded Intune operations |
| **3.0.3** | 2026-01-04 | ☔ Drizzle | Patch | Wiki version fix |
| **3.0.2** | 2026-01-03 | ☔ Drizzle | Patch | Documentation cleanup |
| **3.0.1** | 2025-12-31 | ☔ Drizzle | Patch | CIS Benchmark fixes |
| **3.0.0** | 2025-12-30 | 🌪️ Hurricane | Breaking | Repository restructure |
| **2.2.0** | 2025-12-30 | 🌧️ Shower | Minor | Navigation improvements |
| **2.1.0** | 2025-12-29 | 🌈 Rainbow | Minor | Quality & reliability |
| **2.0.0** | 2025-12-28 | ⛈️ Thunderstorm | Major | Regional settings suite |
| **1.0.0** | 2025-12-27 | ⛈️ Thunderstorm | Major | Initial production release |
| **0.9.0** | 2025-12-15 | ☔ Drizzle | Patch | Repository initialization |

---

## Upgrade Notes

### Upgrading to 2.0.2 (Installation Path)
- ✅ **No breaking changes** and no script behaviour change: documentation only.
- If you followed the previous Quick Start, `Install-Module BugFreeUmbrella` will 404. Import the
  module from a clone instead: `Import-Module ./src/BugFreeUmbrella`.

### Upgrading to 2.0.1 (Documentation Alignment)
- ✅ **No breaking changes** and no script behaviour change: documentation only.
- If you pinned to a script count, the authoritative figures are 566 files on disk, 381 catalogued
  and 185 excluded deprecated forwarding shims; the module exports 384 commands.

### Upgrading to 2.0.0 (Coverage & Correctness)
- ✅ **No breaking changes** for callers: no script file was renamed, moved, or removed.
- 📐 **Standards v2**: `docs/STANDARDS.md` replaces `docs/STANDARDS.md` as the contract of record. Every script and mirrored test now carries `.NOTES Version : 2.0.0` / `Date : 2026-09-16`; re-stamp a future revision with `pwsh -File tools/Update-StandardVersion.ps1`.
- 🧹 **Deprecated shims repaired**: the 173 forwarding shims under `scripts/endpoints/devices/{winget,proactive-remediations}/` previously failed at their parameter-binding seam and never reached the canonical script. Intune assignments pointed at shim paths work again.
- 📊 **Counting convention**: `scripts/.catalog/metadata.json` now emits `catalogued`/`excluded`/`onDisk` counts; documentation states the collection size one way only.
- 🔓 **CI now gating**: catalog, docs and module freshness; module export parity; link checking can fail again.

### Upgrading to 1.0.0 (Relaunch)
- **Version reset**: the version counter restarts at 1.0.0; automation pinning `>= 4.x` or `>= 5.0.0` must relax its version constraint.
- **Manifest metadata**: the module manifest no longer carries `Prerelease` or codename fields.

### Upgrading to 5.0.0 (Hurricane)
- ⚠️ **Path changes with forwarding shims**: winget + proactive-remediation scripts moved to canonical `scripts/endpoints/remediation/{winget,system,network,security}/` locations with Test-/Invoke- Verb-Noun names. Old paths still work via shims — **shims are removed in 6.0.0**; migrate automation now.
- 📦 **New installable module**: `install.ps1` bootstrap or `Install-Module BugFreeUmbrella` (PSGallery); exports 360 commands (357 wrappers + `Get-BUScript`, `Invoke-BUScript`, `Register-BUCompleter`).
- 🖥️ **CLI v2**: `./Invoke-Umbrella.ps1` with `-List/-Search/-Category/-Name/-Invoke/-Export/-Interactive` and tab completion.
- 🤖 **MCP server**: expose all 357 scripts as AI tools (`mcp-server/`, Node 18+).

### Upgrading to 4.3.0 (Zephyr)
- ✅ **No breaking changes** - fully backward compatible
- 📐 **New CI enforcement**: every PR must pass comment-based help (`.SYNOPSIS`), style rules, and ShouldProcess checks. Contributors: add help headers to new scripts, follow 4-space formatting, and declare `SupportsShouldProcess` on state-changing functions.
- 🔧 **Runtime behavior note**: destructive functions in scripts now support `-WhatIf`/`-Confirm`; normal execution is unchanged.

### Upgrading to 3.7.0 (Shower)
- ✅ **No breaking changes** - fully backward compatible
- 🔧 **New scripts**: Check-OutdatedCriticalApps proactive remediation
- 🔧 **Updated**: Update-DotNetRuntimes.ps1 v2.6 - all menu options now functional

### Upgrading to 3.0.0 (Hurricane)

> **⚠️ BREAKING CHANGES** - All script paths have changed

- 📂 Scripts reorganized: 20 flat categories → 7 technology domains
- 🔄 **Action required**: Update any references to script paths
- 📖 See [Migration Guide](https://github.com/Carme99/bug-free-umbrella/wiki/Migration-Guide) for path mappings
- ✅ Git history preserved for all files

**Quick Migration:**
```powershell
# Old path
.\scripts\intune\Get-IntuneDeviceCompliance.ps1

# New path
.\scripts\endpoints\intune\Get-IntuneDeviceCompliance.ps1
```

### Other Versions
- **v2.x → v3.x (pre-3.0.0)**: No breaking changes, fully backward compatible
- **v1.x → v2.x**: No breaking changes, opt-in new features
- **v0.9 → v1.0**: Initial production release

---

## Deprecation Notices

**None at this time.**

All scripts and features are actively maintained and supported.

---

## Contributing

We welcome contributions! Please see:
- 🔗 [CONTRIBUTING.md](https://github.com/Carme99/bug-free-umbrella/blob/main/CONTRIBUTING.md) for development guidelines
- 🔗 [CODE_OF_CONDUCT.md](https://github.com/Carme99/bug-free-umbrella/blob/main/CODE_OF_CONDUCT.md) for community guidelines
- 🔗 [SECURITY.md](https://github.com/Carme99/bug-free-umbrella/blob/main/SECURITY.md) for security vulnerability reporting

---

## Recognition

Scripts in this repository were created with the assistance of **[Claude Code](https://github.com/anthropics/claude-code)**, Anthropic's official CLI for Claude AI.

---

**Note**: This changelog follows [Keep a Changelog](https://keepachangelog.com/) principles.

For detailed commit history, see [Git Log](https://github.com/Carme99/bug-free-umbrella/commits/main).

**Last Updated**: 2026-12-15

[⬆️ Back to top](#-table-of-contents)
