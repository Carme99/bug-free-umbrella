# GitHub Actions Workflows

This directory contains automated workflows for repository management and quality assurance.

## 📋 Active Workflows

### 1. **Issue Auto-Labeler** (`issue-labeler.yml`)

**Purpose:** Automatically labels new issues based on content analysis

**Triggers:**
- When an issue is opened
- When an issue is edited

**What it does:**
- Analyzes issue title and body for keywords
- Applies relevant technology labels (azure, intune, m365, etc.)
- Applies issue type labels (bug, enhancement, documentation, etc.)
- Applies priority labels (priority-high, good-first-issue)
- Adds a comment when multiple categories are detected
- Adds a helpful comment when no labels match

**Labels Applied** (36 total):
- **Technology** (28): azure, aws, containers, intune, winget, windows-server, active-directory, security, etc.
- **Issue Type** (6): bug, enhancement, documentation, question, performance, testing
- **Priority** (2): priority-high, good-first-issue

Every label this workflow can apply is defined in the canonical catalog, `.github/labels.json`,
which is also what `tools/Sync-Labels.ps1` and `.github/scripts/create-labels.ps1` read.
The catalog holds more labels than the labeler applies (its entries include process labels such
as stale/dependencies that other workflows or maintainers set by hand).

**Configuration:**
- Runs automatically on every new or edited issue
- No manual intervention required
- Labels must exist in the repository (created via `.github/scripts/create-labels.ps1`, which reads `.github/labels.json`)

---

### 2. **Stale Issue/PR Manager** (`stale.yml`)

**Purpose:** Automatically closes inactive issues and pull requests

**Triggers:**
- Daily at midnight UTC (scheduled)
- Manual trigger via workflow_dispatch

**What it does:**
- Marks issues inactive for 60+ days as "stale" (7-day warning)
- Marks PRs inactive for 30+ days as "stale" (7-day warning)
- Closes stale issues/PRs after 7 days if no activity
- Removes stale label if activity resumes
- Exempts important labels from closure (see Exemptions)

**Configuration:**
- `operations-per-run: 100` - Processes up to 100 items per run
- `remove-stale-when-updated: true` - Removes label when activity resumes
- `ascending: false` - Processes newest first

**Exemptions:**
- Issues with labels: `pinned`, `security`, `help-wanted`, `good-first-issue`
- PRs with labels: `pinned`, `security`, `work-in-progress`, `dependencies` (keeps Dependabot PRs open)

---

### 3. **PowerShell Script Validator** (`validate-powershell.yml`)

**Purpose:** Gating validation for the script collection, generated artifacts, module and MCP server

**Triggers:**
- Push to main or develop
- Pull requests targeting main or develop
- Manual trigger via workflow_dispatch

**Jobs (the Validation Summary job fails the workflow if any gating job fails):**
- **PSScriptAnalyzer** — runs one full-repository analysis of `scripts/` with the curated `.vscode/PSScriptAnalyzerSettings.psd1` settings and enforces `.SYNOPSIS` help in every script. Fails on any Error-severity finding (a partial scan also fails closed).
- **PowerShell Syntax Validation** — parses every `scripts/**/*.ps1` and fails on parse errors.
- **Pester Tests** — installs Pester 5.7.1, runs the suite from `Tests/Pester.Config.psd1` (fails on any failed test), enforces one mirrored `Tests/**.Tests.ps1` per script, runs the module import/export-surface smoke check, and uploads `pester-results` (`Tests/TestResults.xml` and `Tests/CodeCoverage.xml`).
- **Generated Artifact Freshness** — runs `Build-Catalog.ps1 -Validate`, `Build-Docs.ps1 -Validate`, `Test-Standards.ps1` and `Build-Module.ps1 -Validate`; fails if committed catalog, docs, standards contract or generated module are stale.
- **MCP Server Build** — runs `npm ci`, `npm run build` and `npm test` (11 Node integration tests) in `mcp-server/` on Node 24, verifies `build/index.js` exists, and checks the catalog and filesystem-fallback launch paths report the same 381-script inventory.
- **Validation Summary** — aggregates the job results and fails the workflow if any gating job did not succeed.

**Configuration:**
- Uses curated PSScriptAnalyzer settings (`.vscode/PSScriptAnalyzerSettings.psd1`) shared with local development
- Gates on Error-severity findings; warnings are reported but do not block
- Workflow-level `concurrency` cancels superseded pull-request runs; each job has a `timeout-minutes` guard

**Note:** This workflow is gating and includes the full Pester suite, per-script test mirror, artifact freshness, standards contract, module smoke check and MCP server build.

---


### 4. **Markdown Link Check** (`markdown-link-check.yml`)

**Purpose:** Validates links across all repository markdown files

**Triggers:**
- Pushes to `main` touching `**/*.md` files
- Pull requests touching `**/*.md` files
- Weekly schedule (Mondays 06:00 UTC)
- Manual dispatch

**What it does:**
- Runs `lychee` over all repository Markdown files (gating: any error fails the workflow)
- Excludes mailto links, unstable self-repo patterns and hosts that return 403 to non-browser clients (documented in the workflow file)

---

### 5. **Release Module** (`release-module.yml`)

**Purpose:** Builds and publishes the `BugFreeUmbrella` module on release tags

**Triggers:**
- Push of a final `vX.Y.Z` tag
- Manual dispatch (`workflow_dispatch`)

**What it does:**
- Resolves the release version from a final `vX.Y.Z` tag (prerelease/build tags are rejected before any build) or from the latest `CHANGELOG.md` heading on manual dispatch
- Runs `tools/Test-ReleaseReadiness.ps1`: version parity across `CHANGELOG.md`, `BugFreeUmbrella.psd1` and `mcp-server/package.json`, plus release-notes extraction via `tools/Get-ReleaseNotes.ps1`
- On tag pushes only, verifies the tag commit is contained in `main` via the GitHub compare API (stops unmerged branches being released)
- Builds the module from `src/BugFreeUmbrella/` with pinned PSScriptAnalyzer 1.25.0 and runs the `Test-ModuleManifest` gate
- Packages `BugFreeUmbrella-<version>.zip` (both tag and manual dispatch; dispatch is a full build/packaging rehearsal)
- Publishes to PSGallery **only** on tag pushes with `PSGALLERY_API_KEY` configured; otherwise the publish step is skipped with an explicit notice
- Creates or updates the GitHub Release on tag pushes with CHANGELOG notes and module zip asset (via `gh release create/edit/upload`)
- Manual `workflow_dispatch` validates, builds, extracts notes and packages the zip without publishing or creating a release
- Uploads the built module directory and release zip as the `bugfreeumbrella-module` artifact

**Configuration:**
- Requires `PSGALLERY_API_KEY` secret for actual PSGallery publishing (optional)
- `contents: write` permission for GitHub Release creation and asset upload

---

### 6. **Pull Request Labeler** (`pr-labeler.yml`)

**Purpose:** Applies path-based labels to pull requests from `.github/labeler.yml`

**Triggers:**
- Pull request opened, synchronised or reopened (`pull_request_target`, so fork PRs can be labelled without executing PR code)

> **Repository setting required:** since 2026-12-02 GitHub blocks `pull_request_target` by default on
> public repositories unless an Actions event policy allows it. This repository has a path-scoped policy
> ("Allow pull_request_target for PR labeler", id 33841) that permits only `.github/workflows/pr-labeler.yml`
> to use `pull_request_target`. Without it every run ends in `startup_failure` with zero jobs. Recreate with
> `POST repos/Carme99/bug-free-umbrella/actions/policies` if the policy is ever removed.

**What it does:**
- Uses `actions/labeler@v7` to label documentation, testing, devops, mcp-server and security changes
- `sync-labels: true` removes labels from the managed set when they no longer match
- Every label in `.github/labeler.yml` exists in `.github/labels.json` (guarded by `Tests/CI/Automation.Tests.ps1`)

---

### 7. **CodeQL** (`codeql.yml`)

**Purpose:** Static application security testing for the JavaScript/TypeScript MCP server

**Triggers:**
- Push to `main` or pull request touching `mcp-server/**` or the workflow itself
- Weekly schedule (Mondays 06:00 UTC)
- Manual dispatch

**What it does:**
- Runs `github/codeql-action` (`init@v4` + `analyze@v4`) for `javascript-typescript` with `build-mode: none`
- Uploads findings to GitHub code scanning; needs `security-events: write`
- PowerShell scripts remain covered by PSScriptAnalyzer in `validate-powershell.yml`

---

### 8. **Dependency Review** (`dependency-review.yml`)

**Purpose:** Blocks pull requests that introduce high-severity vulnerable dependencies

**Triggers:**
- Pull requests targeting `main`

**What it does:**
- Runs `actions/dependency-review-action@v5` with `fail-on-severity: high`
- Posts a PR summary comment only on failure (`pull-requests: write`), showing patched versions
- Complements Dependabot alerts by gating the PR before merge

---

### 9. **Dependabot** (`.github/dependabot.yml`)

**Purpose:** Weekly dependency update PRs for GitHub Actions and the MCP server

**Configuration:**
- `github-actions` (root) and `npm` (`/mcp-server`), weekly, commit prefix `chore(deps)`, limit 5 open PRs each
- Minor and patch updates are grouped into one PR per ecosystem; major updates remain individual for review
- PRs carry the `dependencies` label, which `stale.yml` exempts from auto-closure
- No auto-merge: every dependency PR is reviewed and merged manually

---

## 🚀 Setup & Configuration

### 10. **Workflow Lint** (`workflow-lint.yml`)

**Purpose:** Lint every GitHub Actions workflow with actionlint on workflow changes

**Triggers:**
- Push to main or develop touching `.github/workflows/**`
- Pull requests targeting main or develop touching `.github/workflows/**`
- Manual trigger via workflow_dispatch

**What it does:**
- Pulls the pinned `rhysd/actionlint:1.7.12` container image and lints `.github/workflows/*.yml`
- Ignores ShellCheck `SC2129` to match the existing multi-echo shell-step style
- Runs with read-only contents permission, workflow-level concurrency and a 10-minute timeout

---

### Prerequisites

Only the Release Module workflow uses a secret, and it is optional:
- `PSGALLERY_API_KEY` - For PSGallery publishing on `v*` tags (release-module.yml). Without it, tag pushes still build and validate the module and report that publish was skipped.

### Creating Labels

The issue-labeler workflow requires labels to exist. Create them using:

```bash
pwsh .github/scripts/create-labels.ps1
```

This creates all 56 labels from `.github/labels.json` with descriptions and color codes; the auto-labeler applies 36 of them.

### Manual Triggers

Workflows with `workflow_dispatch` can be triggered manually:
1. Go to Actions tab
2. Select the workflow
3. Click "Run workflow"
4. Choose branch and confirm

---

## 📊 Monitoring

### View Workflow Runs
- **Actions Tab** → Select workflow → View recent runs
- Check logs for detailed execution information
- Download artifacts (Pester results or the built module)

### Common Issues

**Issue Labeler not working:**
- Verify labels exist: `gh label list`
- Check workflow permissions (needs `issues: write`)
- Review logs for API errors

**Stale workflow closing too many issues:**
- Adjust `operations-per-run` to process fewer items
- Add exempt labels to protect important issues
- Increase `days-before-stale` threshold

---

## 🔧 Customization

### Modifying Issue Labels

Edit `issue-labeler.yml` to adjust keyword patterns:
- **Technology detection** (lines 28-68): Add/remove technology keywords
- **Issue types** (lines 72-100): Adjust bug, enhancement, documentation patterns
- **Priority** (lines 104-112): Modify priority detection logic

### Adjusting Stale Timelines

Edit `stale.yml`:
- `days-before-issue-stale: 60` - Days before marking issue stale
- `days-before-pr-stale: 30` - Days before marking PR stale
- `days-before-close: 7` - Days after stale before closing

---

## 📝 Best Practices

1. **Test workflows on feature branches** before merging to main
2. **Monitor workflow runs** regularly for failures
3. **Review stale issues** before they're auto-closed
4. **Keep labels updated** as technology keywords evolve
5. **Update documentation** when modifying workflows

---

## 🤖 Maintenance

### Regular Tasks

**Weekly:**
- Check stale issue queue
- Monitor workflow success rates

**Monthly:**
- Review label usage and effectiveness
- Adjust keyword patterns based on false positives/negatives
- Update exclusions as needed

**Quarterly:**
- Review workflow permissions and secrets
- Update action versions (dependabot recommended)
- Audit exempt labels for stale workflow

---

## 📚 Additional Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [github-script Action](https://github.com/actions/github-script)
- [stale Action](https://github.com/actions/stale)
- [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer)

---

**Last Updated:** 2026-12-15
**Maintained by:** @Carme99
