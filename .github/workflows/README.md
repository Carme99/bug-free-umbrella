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
- **PSScriptAnalyzer** — analyzes `.ps1` files under `scripts/` with the curated `.vscode/PSScriptAnalyzerSettings.psd1` settings, re-checks the policy rules, and enforces `.SYNOPSIS` help in every script. Fails on any Error-severity finding.
- **PowerShell Syntax Validation** — parses every `scripts/**/*.ps1` and fails on parse errors.
- **Pester Tests** — installs Pester 5.7.1, runs the suite from `Tests/Pester.Config.psd1` (fails on any failed test), enforces one mirrored `Tests/**.Tests.ps1` per script, runs the module import/export-surface smoke check, and uploads `pester-results` (`Tests/TestResults.xml` and `Tests/CodeCoverage.xml`).
- **Generated Artifact Freshness** — runs `Build-Catalog.ps1 -Validate`, `Build-Docs.ps1 -Validate`, `Test-Standards.ps1` and `Build-Module.ps1 -Validate`; fails if committed catalog, docs, standards contract or generated module are stale.
- **MCP Server Build** — runs `npm ci` and `npm run build` in `mcp-server/`, verifies `build/index.js` exists, and checks the catalog and filesystem-fallback launch paths report the same 381-script inventory.
- **Validation Summary** — aggregates the job results and fails the workflow if any gating job did not succeed.

**Configuration:**
- Uses curated PSScriptAnalyzer settings (`.vscode/PSScriptAnalyzerSettings.psd1`) shared with local development
- Gates on Error-severity findings; warnings are reported but do not block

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
- Push of a `v*` tag
- Manual dispatch (`workflow_dispatch`)

**What it does:**
- Builds the module from `src/BugFreeUmbrella/` (type check + `Test-ModuleManifest` gate)
- Publishes to PSGallery **only** when the tag starts with `v` AND `PSGALLERY_API_KEY` is configured; otherwise the publish step is skipped with an explicit notice (the key never appears inline in step scripts)
- Manual `workflow_dispatch` builds and validates only — it never publishes
- Uploads the built module directory as the `bugfreeumbrella-module` artifact

**Configuration:**
- Requires `PSGALLERY_API_KEY` secret for actual publishing
- `contents: read` permission only

---

## 🚀 Setup & Configuration

### Prerequisites

Only the Release Module workflow uses a secret, and it is optional:
- `PSGALLERY_API_KEY` - For PSGallery publishing on `v*` tags (release-module.yml). Without it, tag pushes still build and validate the module and report that publish was skipped.

### Creating Labels

The issue-labeler workflow requires labels to exist. Create them using:

```bash
pwsh .github/scripts/create-labels.ps1
```

This creates all 55 labels from `.github/labels.json` with descriptions and color codes; the auto-labeler applies 36 of them.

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
