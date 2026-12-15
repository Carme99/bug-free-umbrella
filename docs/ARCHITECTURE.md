# Bug-Free Umbrella — Architecture

> How the repository is organized, built, and shipped. 566 PowerShell scripts on disk — 381 catalogued across 8 technology domains plus 185 deprecated forwarding shims excluded from the catalog.

**Applies to:** v2.2.0 "Cascade" - Release Safety and MCP Coverage · **Last verified:** 2026-12-15

---

## 1. Overview

Bug-Free Umbrella is a collection of **566 PowerShell scripts on disk** for enterprise IT management — **381 catalogued** in `scripts/.catalog/metadata.json` plus **185 deprecated forwarding shims** excluded from the catalog (`onDiskScripts = totalScripts + excludedScripts`): endpoint management (Intune/Winget), server administration, security compliance, M365, cloud (Azure/AWS), databases, and CI/CD automation.

- **PowerShell:** developed on PowerShell 7 (5.1-compatible where noted)
- **Style:** enforced by PSScriptAnalyzer + a CI gate (see [§3 CI/CD](#3-cicd-pipeline))
- **Docs:** in-repo, under `docs/` (this page is part of the docs tree)
- **License:** Apache 2.0

## 2. Repository Layout

```text
bug-free-umbrella/
├── scripts/                  # 566 scripts on disk (381 catalogued), organized by domain
│   ├── automation/           #   CI/CD pipelines, Infrastructure as Code
│   ├── cloud/                #   Azure (incl. AVD), AWS, containers
│   ├── collaboration/        #   M365, Exchange, Teams, SharePoint
│   ├── data/                 #   Databases, APIs
│   ├── endpoints/            #   Intune, Winget, proactive remediations, device health
│   ├── infrastructure/       #   Windows servers, AD, network, virtualization, IIS
│   ├── security/             #   Compliance frameworks, hardening, monitoring
│   ├── utilities/            #   General-purpose toolbox
│   └── .catalog/             #   Machine-readable script metadata + compatibility matrix
├── docs/                     # All documentation (this tree) — single source of truth
├── examples/                 # End-to-end workflow examples (onboarding, incident response, …)
├── Tests/                    # Pester 5 suites, mirroring scripts/ 1:1
├── templates/                # Script templates (e.g. Intune app detection)
└── .github/                  # Issue/PR templates, workflows, CODEOWNERS
```

```mermaid
flowchart LR
    subgraph SCRIPTS[scripts/ — 8 domains]
        A[automation<br/>CI/CD · IaC]
        C[cloud<br/>Azure · AWS · containers]
        L[collaboration<br/>M365 · Exchange · Teams]
        D[data<br/>Databases · APIs]
        E[endpoints<br/>Intune · Winget · Remediations]
        I[infrastructure<br/>Windows · AD · Network · IIS]
        S[security<br/>Compliance · Hardening]
        U[utilities]
    end
    CAT[.catalog<br/>metadata + compatibility] -. indexes .-> SCRIPTS
    MOD[Module<br/>BugFreeUmbrella.psd1 + .psm1] -. exports .-> SCRIPTS
    DOC[docs/ · Architecture · Catalog · Guides] -. documents .-> SCRIPTS
    TST[Tests/ — mirrors scripts/ 1:1] -. validates .-> SCRIPTS
```

## 3. CI/CD Pipeline

Every push/PR runs **six jobs** in `validate-powershell.yml` — `analyze` (PSScriptAnalyzer + comment-based help SYNOPSIS check), `syntax-check` (Language.Parser), `test` (Pester + per-script test mirror + module smoke with wrapper/catalog parity), `freshness` (Build-Catalog/-Docs/-Module `-Validate` plus `tools/Test-Standards.ps1`), `mcp-server` (install + build + Node integration tests + smoke) and `summary` (the aggregate merge gate); supporting workflows keep the repo tidy and docs healthy.

```mermaid
flowchart TD
    PUSH[Push / Pull Request] --> CO[Checkout]
    CO --> PSSA[analyze<br/>PSScriptAnalyzer · curated settings]
    CO --> SYN[syntax-check<br/>Language.Parser]
    CO --> PESTER[test<br/>Pester + test mirror + module smoke]
    PSSA -->|Error findings| FAIL[❌ Fail]
    PSSA -->|Warnings only| OK1[✅ Pass]
    SYN -->|Parse errors| FAIL
    SYN -->|Clean| OK1
    PESTER -->|Failed tests| FAIL
    PESTER -->|Passed| OK1
    OK1 --> SUM[summary<br/>aggregate merge gate]
    SUM --> MERGE[Merge to main]
    MERGE --> LABELER[issue-labeler<br/>auto-labels new issues<br/>resilient fallback]
    MERGE --> STALE[stale<br/>closes inactive issues/PRs]
    PUSH -.->|PRs touching *.md / weekly| LINK[markdown-link-check<br/>lychee]
```

| Workflow | Trigger | Role |
|---|---|---|
| `validate-powershell.yml` | PRs + pushes to main | **Gating:** `analyze` (PSSA errors), `syntax-check`, `test` (Pester + mirror + module smoke; coverage informational), `freshness` (Build-*-Validate + Test-Standards), `mcp-server` (build + npm test + smoke), `summary` aggregate gate |
| `workflow-lint.yml` | Push/PR touching `.github/workflows/**`, manual | Lints all workflow files with pinned `rhysd/actionlint:1.7.12` (ignores SC2129); read-only permissions, 10-minute timeout |
| `issue-labeler.yml` | Issue open/edit | Auto-applies 36 technology/type/priority labels (28 technology + 6 issue type + 2 priority; resilient: bulk → per-label fallback → auto-create missing) |
| `markdown-link-check.yml` | PRs touching `*.md`, push to main (`*.md`), weekly, manual | Gating lychee check over all repository Markdown; bot-blocked/flaky hosts excluded in the workflow args |
| `stale.yml` | Daily | Marks/closes inactive issues (60d) and PRs (30d); `dependencies` PRs are exempt |
| `pr-labeler.yml` | PR open/sync/reopen | Path-based PR labels from `.github/labeler.yml` via `actions/labeler@v7` |
| `codeql.yml` | Push/PR on `mcp-server/**`, weekly, manual | CodeQL SAST for JavaScript/TypeScript, uploaded to code scanning |
| `dependency-review.yml` | PRs to main | Fails high-severity dependency additions via `actions/dependency-review-action@v5` |
| `release-module.yml` | final `vX.Y.Z` tag push, manual dispatch | Runs `Test-ReleaseReadiness.ps1` (version carriers, tag/CHANGELOG parity, main ancestry on tags), builds/validates module, packages zip, publishes to PSGallery when configured, creates/updates the GitHub Release; manual dispatch rehearses without publishing |

> **Note:** Pester tests run both locally (`Invoke-Pester` via `Tests/Pester.Config.psd1`) and in CI (`test` job in `validate-powershell.yml`). Coverage is enabled but not gating — low coverage does not fail the pipeline.
## 4. Release Process

Releases are CHANGELOG-driven and validated across multiple version carriers — `CHANGELOG.md`, the module manifest (`BugFreeUmbrella.psd1`/`.psm1`), `docs/README.md`, `docs/Script-Catalog.md` and `mcp-server/package.json` must agree. (Pre-relaunch releases used weather-themed codenames; recent releases may add optional descriptive names alongside the semantic version.) A release PR updates the carriers and generated artifacts; tagging `vX.Y.Z` triggers `release-module.yml`, which runs `tools/Test-ReleaseReadiness.ps1` (semver tag, tag equals the latest CHANGELOG heading, version parity), checks that the tag commit is contained in `main`, builds the module, creates/updates the GitHub Release with `tools/Get-ReleaseNotes.ps1` notes and a `BugFreeUmbrella-X.Y.Z.zip` asset, and (when `PSGALLERY_API_KEY` is configured) publishes to PSGallery. Before tagging, a `workflow_dispatch` run rehearses the same readiness, notes, build and packaging path without publishing. See [RELEASING.md](RELEASING.md) for the full runbook.

```mermaid
flowchart LR
    F[Feature branch] -->|PR| M[Merge to main]
    M --> R[Release PR:<br/>version carriers + CHANGELOG]
    R --> G{Test-ReleaseReadiness<br/>carrier parity · latest heading}
    G --> RT[Tag vX.Y.Z]
    RT --> REL[GitHub Release]
```

Releases follow [Semantic Versioning](https://semver.org). Pre-relaunch weather codenames (Drizzle/Shower/Thunderstorm/Hurricane/Rainbow) remain documented in the CHANGELOG historical mapping; recent releases may add an optional descriptive name alongside the version.

## 5. Script Conventions

Every script follows a strict contract (enforced by PSScriptAnalyzer settings + CI):

- **Header:** comment-based help (`.SYNOPSIS` presence is CI-gated) — `Get-Help .\Script.ps1 -Detailed` must work
- **Functions:** `[CmdletBinding()]`, approved verbs (`Get-Verb`), `SupportsShouldProcess` + `-WhatIf` for state-changing scripts
- **Errors:** `$ErrorActionPreference = 'Stop'`, `try/catch` with `Write-Host "[-] ..."` (red) / `"[+]"` (green) / `"[!]"` (yellow) / `"[*]"` (cyan) messaging
- **Exit codes:** `0` success, `1` failure
- **Formatting:** 4-space indent, CRLF + UTF-8 BOM, ≤120 chars/line, no trailing whitespace
- **Credentials:** never hardcoded — env vars, Key Vault, or secure prompts

```mermaid
flowchart LR
    HELP[Comment-based help] --> PARAM[[CmdletBinding + validation]]
    PARAM --> FLOW{try / catch}
    FLOW -->|success| OK["Write-Host [+] · exit 0"]
    FLOW -->|error| ERR["Write-Host [-] · exit 1"]
```

## 6. Testing

- **Pester 5.7.1 (pinned in CI)**, config in `Tests/Pester.Config.psd1`. Install and import 5.7.1 explicitly; Pester 6 breaks parts of the suite.
- One suite per script, mirrored 1:1: `scripts/X/Y/Z.ps1` → `Tests/X/Y/Z.Tests.ps1`, gated by the `test` job's mirror check. Never flatten to `Tests/<Name>.Tests.ps1` — basenames like `detect.ps1` collide.
- Run locally: `Import-Module Pester -RequiredVersion 5.7.1 -Force; Invoke-Pester -Configuration (New-PesterConfiguration -Hashtable (Import-PowerShellDataFile ./Tests/Pester.Config.psd1))`

## 7. Documentation Architecture

Docs live **in the repository** — no external wiki (retired 2026-08-08). Benefits: versioned with code, PR-reviewable, link-checked by review, impossible to silently drift.

`docs/Module.md` is auto-generated from the manifest + catalog (see `tools/Build-Docs.ps1`)
and is the PSGallery-facing reference. It **is** validated in CI: the `freshness` job runs
`pwsh -File tools/Build-Docs.ps1 -Validate` and fails the pipeline when the committed
document is stale.

Module loads 381 generated wrapper functions (+3 helpers = 384 exported commands) via Build-Module; version carriers are synchronized across CHANGELOG, manifest, docs and package metadata (checked by `Test-ReleaseReadiness.ps1`), PSSA 0

```mermaid
flowchart LR
    HUB[docs/README.md<br/>entry point + map]
    HUB --> GS[Getting Started]
    HUB --> CAT[Script Catalog]
    HUB --> ARCH[This page]
    GS --> FAQ[FAQ] & TRO[ Troubleshooting]
    CAT --> DOMAIN[Category guides<br/>Intune · Server · Security · M365 · Cloud · Data]
    DOMAIN --> SCRIPTS2[scripts/ tree]
```
- **`docs/README.md`** — entry point, documentation map, by-domain index
- **`docs/Script-Catalog.md`** — full index of all scripts with paths
- **Category guides** — one page per domain (Intune, Server Management, Security, M365, Cloud…)
- **`docs/ARCHITECTURE.md`** — this page
- **Per-category `README.md` files** under `scripts/` — directory-level docs next to the code they describe

## 8. Community Files

| File | Purpose |
|---|---|
| [CONTRIBUTING.md](../CONTRIBUTING.md) | How to contribute (issues, PRs, coding standards) |
| [GOVERNANCE.md](../GOVERNANCE.md) | Project governance, solo-maintainer model |
| [SECURITY.md](../SECURITY.md) | Vulnerability reporting policy |
| [SUPPORT.md](../SUPPORT.md) | Getting help, response-time expectations |
| [CODE_OF_CONDUCT.md](../CODE_OF_CONDUCT.md) | Community standards |
| [WARP.md](../WARP.md) | Working practices for AI-assisted contributors |
| [CHANGELOG.md](../CHANGELOG.md) | Full version history with codenames |
