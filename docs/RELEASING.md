# Releasing Bug-Free Umbrella

> How a release is prepared, validated, tagged and published — and why the
> repository keeps its tag-driven release automation instead of adopting
> `release-please`.

**Current release:** see [../CHANGELOG.md](../CHANGELOG.md) · **Automation:** `.github/workflows/release-module.yml`

---

## How releases work

Releases are **CHANGELOG-driven and tag-triggered**:

1. Feature/fix PRs are merged to `main` with CI green.
2. A release PR (`release/vX.Y.Z` / `chore: release vX.Y.Z ...`) updates every
   version carrier and the changelog entry.
3. The release PR is merged **without a tag**.
4. Pushing an annotated final `vX.Y.Z` tag triggers `release-module.yml`, which
   validates the tag, builds the module, packages the zip, creates or updates the
   GitHub Release, and publishes to PSGallery only when `PSGALLERY_API_KEY` is
   configured.

No tag is created by merging. The tag is the release action.

## Version carriers (must agree)

| Carrier | Updated by |
|---|---|
| `CHANGELOG.md` top heading, version badge and `Last Updated` date | Release PR |
| `src/BugFreeUmbrella/BugFreeUmbrella.psd1` `ModuleVersion` | `tools/Build-Module.ps1 -Version X.Y.Z` |
| `src/BugFreeUmbrella/BugFreeUmbrella.psm1` header | `tools/Build-Module.ps1` (generated) |
| `docs/Module.md` | `tools/Build-Docs.ps1` (generated) |
| `docs/README.md` "Current release" line | Release PR |
| `docs/Script-Catalog.md` "Latest Release" row | Release PR |
| `mcp-server/package.json` + `mcp-server/package-lock.json` version | Release PR |

`tools/Test-ReleaseReadiness.ps1` checks parity across the changelog, module
manifest, MCP package and lockfile, `docs/README.md`, `docs/Script-Catalog.md`
and an optional tag before the workflow builds anything.

## Manual release checklist

1. **Confirm main is green** on the commit you intend to release.
2. **Create the release PR:** add the changelog section
   (`## [X.Y.Z] - YYYY-MM-DD - Name` plus summary, Added/Changed/Fixed/Tests),
   update the TOC, version badge, version-history row and `Last Updated`.
   Then run:

   ```powershell
   pwsh -File tools/Build-Module.ps1 -Version X.Y.Z
   pwsh -File tools/Build-Docs.ps1
   ```

   Bump `mcp-server/package.json` and `package-lock.json` to `X.Y.Z`, update the
   "Current release" line in `docs/README.md`, and the "Latest Release" row in
   `docs/Script-Catalog.md`.
3. **Validate locally:**

   ```powershell
   pwsh -File tools/Test-ReleaseReadiness.ps1 -Version X.Y.Z -Tag vX.Y.Z
   pwsh -File tools/Get-ReleaseNotes.ps1 -Version X.Y.Z
   pwsh -File tools/Build-Catalog.ps1 -Validate
   pwsh -File tools/Build-Docs.ps1 -Validate
   pwsh -File tools/Build-Module.ps1 -Validate
   pwsh -File tools/Test-Standards.ps1
   actionlint -ignore SC2129 .github/workflows/*.yml
   ```

   Run the Pester suite pinned to 5.7.1 (`Tests/CI/ReleaseReadiness.Tests.ps1`
   and `Tests/CI/ReleaseNotes.Tests.ps1` at minimum).
4. **Merge the release PR** after CI is green. Do **not** tag yet.
5. **Rehearse the tag path without publishing:**

   ```bash
   gh workflow run "Release Module" --ref main
   ```

   The manual dispatch resolves the latest changelog version, runs the
   readiness gate, extracts release notes, builds the module, packages the zip
   and uploads the artifact — it does not publish to PSGallery or create a
   GitHub Release.
6. **Tag and push:**

   ```bash
   git checkout main && git pull --ff-only
   git tag -a vX.Y.Z -m "vX.Y.Z <Name>"
   git push origin vX.Y.Z
   ```

   On a tag push the workflow additionally verifies the tag is a final
   `vX.Y.Z` (prerelease/build tags are rejected), that the tag commit is
   contained in `main`, and then creates/updates the GitHub Release.
7. **Verify from the consumer end:**

   ```bash
   gh release view vX.Y.Z --json name,tagName,isDraft,assets,url
   gh release download vX.Y.Z -p "BugFreeUmbrella-X.Y.Z.zip" -D /tmp/verify
   unzip -l /tmp/verify/BugFreeUmbrella-X.Y.Z.zip | head
   ```

   Confirm the release title/notes match the changelog section, the zip asset is
   attached, and the module manifest inside reports `ModuleVersion = 'X.Y.Z'`.
   If `PSGALLERY_API_KEY` is configured, also confirm the PSGallery publish step
   succeeded; otherwise the workflow logs an explicit skipped warning.

## Release safety rules

- **Never move or delete a published tag.** If a released tag has a defect, fix
  forward with a patch release and say what was wrong in its notes.
- **No prerelease tags through this workflow.** Only final `vX.Y.Z` tags publish.
- **Tags must point into `main`.** The workflow compares the tag commit to
  `main` via the GitHub API before building.
- **Secrets stay optional.** Without `PSGALLERY_API_KEY`, tag releases still
  build, validate and publish the GitHub Release with the zip; the PSGallery
  step reports skipped.
- **Never tag from a release branch before its PR merges.** Tag the merge commit
  on `main`.

## Is `release-please` suitable here?

**Recommendation: not as a replacement for the current workflow.** It is a good
tool in the right shape of repository, but this repository's release has three
mismatches:

1. **Version carriers are generated, not single-manifest.** `release-please`
   performs targeted text/JSON/YAML/TOML edits via `extra-files` and
   `x-release-please-*` annotations. This repo's module manifest, exported
   wrapper `.psm1`, `docs/Module.md` and catalog are generated by PowerShell
   scripts (`tools/Build-Module.ps1`, `tools/Build-Docs.ps1`) from the catalog
   and changelog; a simple version bump in a manifest is not sufficient and
   release-please cannot run those generators without a custom plugin/updater.
2. **Changelog entries are authored, not commit-generated.** The repo keeps
   Keep-a-Changelog sections, dates and optional descriptive release names
   (`Squall`, `Breeze`, `Aurora`) with a TOC and historical lineage. Release
   Please's default `default`/`github` changelog types group conventional
   commits and do not reproduce those hand-curated notes without a custom
   changelog implementation.
3. **One release mechanism, not two.** `release-please` owns its own release
   PR, tag and GitHub Release lifecycle. Running it beside
   `release-module.yml` would create two actors for the same tag/release unless
   its GitHub Release creation were disabled (`skip-github-release` /
   `force-tag-creation` tuning) and the custom workflow kept as the publisher.
   That adds moving parts for little gain: the tag-driven workflow already
   builds, validates, packages and creates the release, and is exercised by the
   rehearsal and v2.1.0 release.

What is worth borrowing from the release-please approach is already here:
conventional commit prefixes, a single release PR that bumps every carrier,
a changelog section required before tagging, and an automated readiness gate
(`tools/Test-ReleaseReadiness.ps1`). Revisit adopting `release-please` if the
generated module/docs pipeline collapses to a single version manifest managed
by a generic updater, or if a custom updater is added for the PowerShell
generators — otherwise the current tag-driven workflow is lower risk.

---

## Reference

- [../CHANGELOG.md](../CHANGELOG.md) — release history and changelog format
- [ARCHITECTURE.md](ARCHITECTURE.md) — workflow and repository layout
- [../.github/workflows/README.md](../.github/workflows/README.md) — workflow reference
