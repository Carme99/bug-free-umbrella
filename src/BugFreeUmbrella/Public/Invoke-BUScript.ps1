<#
.SYNOPSIS
    Invokes a bug-free-umbrella script with parameter forwarding and ShouldProcess.

.DESCRIPTION
    Resolves a script by path (relative to repo root or absolute), validates
    it exists and parses without errors, then proxies invocation with
    SupportsShouldProcess. When -WhatIf is present, the target script receives
    -WhatIf if it supports ShouldProcess; otherwise the proxy emits a
    ShouldProcess message and skips execution.

.PARAMETER Path
    Relative (scripts/...) or absolute path to the .ps1 file. Tab-completes
    via Register-BUCompleter's -Name completer (resolves leaf name to full path).
    Example: scripts/endpoints/devices/proactive-remediations/Fix-TeamsCache/detect.ps1

.PARAMETER WhatIf
    Shows what would happen without executing. Forwarded to the target script
    when it declares [CmdletBinding(SupportsShouldProcess)].

.PARAMETER Confirm
    Prompts for confirmation before execution (proxied).

.PARAMETER ArgumentList
    Hashtable of arguments to forward to the target script.

.PARAMETER PassThru
    Return the target script's output objects instead of suppressing them.

.EXAMPLE
    Invoke-BUScript -Path scripts/endpoints/devices/proactive-remediations/Fix-TeamsCache/detect.ps1 -WhatIf

    Proxies to the script with -WhatIf (ShouldProcess).

.EXAMPLE
    Get-BUScript -Search intune | Select-Object -First 1 | Invoke-BUScript -WhatIf

    Pipeline form — resolves Path from the ScriptEntry.

.NOTES
    File Name  : Invoke-BUScript.ps1
    Prerequisite: PowerShell 7.0+
#>

function Invoke-BUScript {
    <#
    .SYNOPSIS
        Invokes a bug-free-umbrella script with ShouldProcess.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('FullName')]
        [string]$LiteralPath,

        [Parameter()]
        [hashtable]$ArgumentList,

        [Parameter()]
        [switch]$PassThru,

        [Parameter()]
        [string]$Category
    )
    begin {
        $script:InvokeBUScript_Bound = @{}
    }
    process {
        # Locate repository root once so resolved script paths can be contained to it.
        $repoRoot = $null
        $probe = $PSScriptRoot
        if ([string]::IsNullOrWhiteSpace($probe)) { $probe = (Get-Location).Path }
        $walkRoot = $probe
        for ($r = 0; $r -lt 8; $r++) {
            if ((Test-Path -LiteralPath (Join-Path $walkRoot 'scripts/.catalog/metadata.json')) -or
                (Test-Path -LiteralPath (Join-Path $walkRoot 'src/BugFreeUmbrella/BugFreeUmbrella.psd1'))) {
                $repoRoot = $walkRoot
                break
            }
            $parentRoot = Split-Path -Parent $walkRoot
            if ([string]::IsNullOrWhiteSpace($parentRoot) -or $parentRoot -eq $walkRoot) { break }
            $walkRoot = $parentRoot
        }
        if (-not $repoRoot) { throw 'Repository root not found for Invoke-BUScript.' }

        $resolvedPath = $null
        $inputPath = if ($LiteralPath) { $LiteralPath } elseif ($Path) { $Path } else { $null }
        if (-not $inputPath) { throw "Path is required" }
        # If Category is supplied, validate prefix (used by tests)
        if ($PSBoundParameters.ContainsKey('Category') -and $Category) {
            if ($inputPath -notlike "*$Category*") {
                throw "Path '$inputPath' does not match category prefix '$Category' — not found"
            }
        }
        # Resolve path: try absolute, then repo-root relative, then via Get-BUScript lookup
        if (Test-Path -LiteralPath $inputPath) {
            $resolvedPath = (Resolve-Path -LiteralPath $inputPath -ErrorAction SilentlyContinue).Path
            if (-not $resolvedPath) { $resolvedPath = $inputPath }
        }
        else {
            # Try repo root walk
            $found = $null
            $walk = $repoRoot
            for ($i = 0; $i -lt 6; $i++) {
                $candidate = Join-Path $walk $inputPath
                if (Test-Path -LiteralPath $candidate) { $found = (Resolve-Path $candidate).Path; break }
                $candidate2 = Join-Path $walk "scripts/$inputPath"
                if (Test-Path -LiteralPath $candidate2) { $found = (Resolve-Path $candidate2).Path; break }
                $parent = Split-Path -Parent $walk
                if ([string]::IsNullOrWhiteSpace($parent) -or $parent -eq $walk) { break }
                $walk = $parent
            }
            if ($found) { $resolvedPath = $found }
            else {
                # Try Get-BUScript lookup for leaf name
                try {
                    $entry = Get-BUScript -Name $inputPath -ErrorAction SilentlyContinue | Select-Object -First 1
                    if ($entry) {
                        $candidate = Join-Path $repoRoot "scripts/$($entry.path -replace '^scripts/', '')"
                        if (Test-Path -LiteralPath $candidate) { $resolvedPath = $candidate }
                        else { $resolvedPath = Join-Path $repoRoot $entry.path }
                    }
                } catch { Write-Verbose "Get-BUScript lookup failed for '$inputPath': $($_.Exception.Message)" }
            }
        }
        if (-not $resolvedPath -or -not (Test-Path -LiteralPath $resolvedPath)) {
            throw "Script not found: '$inputPath' — not found"
        }
        if ([IO.Path]::GetExtension($resolvedPath) -ine '.ps1') {
            throw "Path '$inputPath' is not a PowerShell script (.ps1)."
        }
        # Resolve every path component through symlinks. Resolve-Path returns the lexical
        # path and does not follow links, so a symlink inside the repo targeting an outside
        # file would otherwise pass the containment check and execute the outside target.
        $resolveRealPath = {
            param([string]$TargetPath)
            $full = [System.IO.Path]::GetFullPath($TargetPath)
            $rootPath = [System.IO.Path]::GetPathRoot($full)
            $relative = $full.Substring($rootPath.Length)
            $parts = @($relative -split '[\\/]+' | Where-Object { $_ -ne '' })
            $current = $rootPath
            foreach ($part in $parts) {
                $candidate = [System.IO.Path]::Combine($current, $part)
                if (-not (Test-Path -LiteralPath $candidate)) { return $full }
                $item = Get-Item -LiteralPath $candidate -Force -ErrorAction Stop
                $hops = 0
                while ($item.LinkType -and $hops -lt 40) {
                    $next = $null
                    $method = $item.PSObject.Methods['ResolveLinkTarget']
                    if ($null -ne $method) {
                        try { $next = $item.ResolveLinkTarget($true) } catch { $next = $null }
                    }
                    if ($null -eq $next) {
                        $raw = $null
                        $targetVal = $item.Target
                        if ($targetVal -is [System.Array]) { $raw = $targetVal[0] } else { $raw = $targetVal }
                        if ($null -ne $raw -and -not [string]::IsNullOrWhiteSpace([string]$raw)) {
                            $rawText = [string]$raw
                            if (-not [System.IO.Path]::IsPathRooted($rawText)) {
                                $rawText = [System.IO.Path]::Combine([System.IO.Path]::GetDirectoryName($candidate), $rawText)
                            }
                            $next = Get-Item -LiteralPath $rawText -Force -ErrorAction Stop
                        }
                    }
                    if ($null -eq $next) { throw "Could not resolve symbolic link '$candidate'." }
                    $item = $next
                    $hops++
                }
                if ($item.LinkType) { throw "Too many symbolic links resolving '$TargetPath'." }
                $current = $item.FullName
            }
            return $current
        }
        $canonicalRoot = & $resolveRealPath (Resolve-Path -LiteralPath $repoRoot -ErrorAction Stop).Path
        $canonicalPath = & $resolveRealPath (Resolve-Path -LiteralPath $resolvedPath -ErrorAction Stop).Path
        if ([IO.Path]::GetExtension($canonicalPath) -ine '.ps1') {
            throw "Path '$inputPath' resolves to a non-PowerShell target and cannot be invoked."
        }
        if (-not (Test-Path -LiteralPath $canonicalPath -PathType Leaf)) {
            throw "Script not found: '$inputPath' — not found"
        }
        $rootPrefix = $canonicalRoot.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
        $comparison = if ($IsWindows) { [System.StringComparison]::OrdinalIgnoreCase } else { [System.StringComparison]::Ordinal }
        if (-not $canonicalPath.StartsWith($rootPrefix, $comparison)) {
            throw "Path '$inputPath' resolves outside the repository root and cannot be invoked."
        }
        $resolvedPath = $canonicalPath

        # Validate parse
        $tokens = $null
        $parseErrors = $null
        $ast = [System.Management.Automation.Language.Parser]::ParseFile($resolvedPath, [ref]$tokens, [ref]$parseErrors)
        if ($parseErrors -and $parseErrors.Count -gt 0) {
            throw "Parse errors in '$resolvedPath': $($parseErrors[0].Message)"
        }
        # Build forward hashtable
        $forward = @{}
        if ($ArgumentList) {
            foreach ($k in $ArgumentList.Keys) { $forward[$k] = $ArgumentList[$k] }
        }
        # Inspect target for ShouldProcess support via AST
        $hasShouldProcess = $false
        try {
            if ($ast.ParamBlock -and $ast.ParamBlock.Attributes) {
                foreach ($attr in $ast.ParamBlock.Attributes) {
                    if ($attr.TypeName.Name -eq 'CmdletBinding') {
                        foreach ($named in $attr.NamedArguments) {
                            if ($named.ArgumentName -eq 'SupportsShouldProcess') { $hasShouldProcess = $true }
                        }
                    }
                }
            }
            if (-not $hasShouldProcess -and $ast.Extent.Text -match '\$PSCmdlet\.ShouldProcess') {
                $hasShouldProcess = $true
            }
        } catch { Write-Verbose "ShouldProcess probe failed: $($_.Exception.Message)" }

        $isWhatIf = [bool]$WhatIfPreference
        if ($isWhatIf) {
            if ($hasShouldProcess) {
                # Let the target script render its own -WhatIf preview instead of swallowing it.
                $output = if ($forward.Count -gt 0) { & $resolvedPath @forward -WhatIf } else { & $resolvedPath -WhatIf }
                if ($PassThru -and $null -ne $output) { return $output }
                return
            }
            [void]$PSCmdlet.ShouldProcess($resolvedPath, 'Invoke script')
            Write-Warning "Target script does not support -WhatIf; showing ShouldProcess message instead."
            return
        }
        if ($PSCmdlet.ShouldProcess($resolvedPath, 'Invoke script')) {
            $output = if ($forward.Count -gt 0) { & $resolvedPath @forward } else { & $resolvedPath }
            if ($PassThru -and $null -ne $output) { return $output }
        }
    }
}

function Register-BUCompleter {
    <#
    .SYNOPSIS
        Registers tab completers for -Category and -Name using metadata.json.

    .DESCRIPTION
        Calls Register-ArgumentCompleter for Get-BUScript, Invoke-BUScript, and
        Invoke-Umbrella.ps1 (when present). Completers are sourced from the
        catalog cache (Get-BUCatalog) and refresh on catalog mtime change.
        Safe to call multiple times — re-registration overwrites the prior block.

    .EXAMPLE
        Register-BUCompleter

        Registers completers for 8 top-level domains.

    .NOTES
        File Name  : Invoke-BUScript.ps1
        Prerequisite: PowerShell 7.0+
    #>
    [CmdletBinding()]
    param()
    $domains = @('automation', 'cloud', 'collaboration', 'data', 'endpoints', 'infrastructure', 'security', 'utilities')
    $catalog = $null
    try { $catalog = Get-BUCatalog } catch { Write-Verbose "Completer catalog load failed: $($_.Exception.Message)" }
    $categories = @()
    $catalogEntries = @()
    if ($catalog) {
        $catalogEntries = @($catalog.scripts)
        $categories = @($catalogEntries | ForEach-Object { ($_.category -split '/')[0] } | Sort-Object -Unique)
    }
    if (-not $categories) { $categories = $domains }
    $categoryCompleter = {
        param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
        $cats = $categories
        if (-not $cats) { $cats = $domains }
        $cats | Where-Object { $_ -like "$wordToComplete*" } | ForEach-Object {
            [System.Management.Automation.CompletionResult]::new($_, $_, 'ParameterValue', $_)
        }
    }.GetNewClosure()
    Register-ArgumentCompleter -CommandName Get-BUScript -ParameterName Category -ScriptBlock $categoryCompleter -ErrorAction SilentlyContinue
    Register-ArgumentCompleter -CommandName Invoke-BUScript -ParameterName Category -ScriptBlock $categoryCompleter -ErrorAction SilentlyContinue
    # Capture catalog strings at registration time: argument completers execute outside
    # the module scope, so calling the private Get-BUCatalog from the closure silently
    # finds no matches.
    $pathCandidates = @($catalogEntries | ForEach-Object {
            [pscustomobject]@{ Candidate = "scripts/$($_.path)"; Name = $_.name; Synopsis = $_.synopsis }
        } | Sort-Object Candidate)
    $pathCompleter = {
        param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
        if (-not $pathCandidates) { return }
        $prefix = if ($null -ne $wordToComplete) { $wordToComplete.ToLowerInvariant() } else { '' }
        $pathCandidates |
            Where-Object { $_.Candidate.ToLowerInvariant().StartsWith($prefix) } |
            Select-Object -First 100 |
            ForEach-Object {
                $tip = "$($_.Name) - $($_.Synopsis)"
                [System.Management.Automation.CompletionResult]::new($_.Candidate, $_.Candidate, 'ParameterValue', $tip)
            }
    }.GetNewClosure()
    Register-ArgumentCompleter -CommandName Invoke-BUScript -ParameterName Path -ScriptBlock $pathCompleter -ErrorAction SilentlyContinue
    $nameCandidates = @($catalogEntries | ForEach-Object { $_.name } | Sort-Object -Unique)
    $nameCompleter = {
        param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
        if (-not $nameCandidates) { return }
        $nameCandidates | Where-Object { $_ -like "$wordToComplete*" } | ForEach-Object {
            [System.Management.Automation.CompletionResult]::new($_, $_, 'ParameterValue', $_)
        }
    }.GetNewClosure()
    Register-ArgumentCompleter -CommandName Get-BUScript -ParameterName Name -ScriptBlock $nameCompleter -ErrorAction SilentlyContinue
    Register-ArgumentCompleter -CommandName Get-BUScript -ParameterName Search -ScriptBlock $nameCompleter -ErrorAction SilentlyContinue
    Write-Verbose "Registered BU completers for $($categories.Count) domains"
}

# Auto-register on import
try { Register-BUCompleter -ErrorAction SilentlyContinue } catch { Write-Verbose "Completer auto-registration failed: $($_.Exception.Message)" }
