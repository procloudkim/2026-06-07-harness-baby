[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$RepoRoot = (Get-Location).Path,
    [Parameter(Mandatory = $false)]
    [string[]]$AllowedUntrackedPatterns = @(
        '.omo/boulder.json',
        '.omo/plans/',
        '.omo/start-work/',
        '.omo/ultraresearch/',
        '.omo/ulw-loop/*/',
        '.omo/ulw-loop/evidence/',
        '.omo/ulw-loop/*/evidence/*',
        '.tmp-validator-deps/',
        '.codex-temp/'
    ),
    [Parameter(Mandatory = $false)]
    [string[]]$AllowedTrackedPatterns = @(
        '.omo/ulw-loop/*/goals.json',
        '.omo/ulw-loop/*/ledger.jsonl'
    ),
    [Parameter(Mandatory = $false)]
    [switch]$RequireTrackedClean
)

$originalLocation = Get-Location
$repoRoot = (Resolve-Path $RepoRoot).Path
$exitCode = 1

try {
    Set-Location $repoRoot
    if (-not (Test-Path '.git')) {
        throw "Repository root not found: $repoRoot"
    }

    function Normalize-PolicyPath {
        param([string]$Value)

        $v = $Value -replace '\\', '/'
        return $v.TrimStart('/')
    }

    function Test-PolicyPath {
        param(
            [string]$Path,
            [string[]]$Patterns
        )

        $normalizedPath = Normalize-PolicyPath $Path
        foreach ($pattern in $Patterns) {
            $normalizedPattern = Normalize-PolicyPath $pattern

            if ($normalizedPattern.Contains('*') -or $normalizedPattern.Contains('?')) {
                $wildcard = [System.Management.Automation.WildcardPattern]::new(
                    $normalizedPattern,
                    [System.Management.Automation.WildcardOptions]::IgnoreCase
                )
                if ($wildcard.IsMatch($normalizedPath)) {
                    return $true
                }
                continue
            }

            if ($normalizedPattern.EndsWith('/')) {
                $normalizedPrefix = $normalizedPattern.TrimEnd('/') + '/'
                if ($normalizedPath -eq $normalizedPrefix.TrimEnd('/')) {
                    return $true
                }
                if ($normalizedPath.StartsWith($normalizedPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
                    return $true
                }
                continue
            }

            if ($normalizedPath.Equals($normalizedPattern, [System.StringComparison]::OrdinalIgnoreCase)) {
                return $true
            }
        }
        return $false
    }

    $rawStatus = & git status --porcelain=v1 -z --untracked-files=all
    $tokens = $rawStatus -split '\0'
    $unexpectedUntracked = New-Object System.Collections.Generic.List[string]
    $allowedUntracked = New-Object System.Collections.Generic.List[string]
    $trackedChanges = New-Object System.Collections.Generic.List[string]
    $allowedTrackedChanges = New-Object System.Collections.Generic.List[string]
    $unexpectedTracked = New-Object System.Collections.Generic.List[string]

    foreach ($token in $tokens) {
        if ([string]::IsNullOrWhiteSpace($token)) {
            continue
        }

        if ($token.Length -lt 4) {
            continue
        }

    $x = $token.Substring(0,1)
    $y = $token.Substring(1,1)
    $path = $token.Substring(3)

    if ($x -eq '?' -and $y -eq '?') {
            if (Test-PolicyPath -Path $path -Patterns $AllowedUntrackedPatterns) {
                $allowedUntracked.Add($path)
            }
            else {
                $unexpectedUntracked.Add($path)
            }
            continue
        }

    $line = "$x$y $path"
    $trackedChanges.Add($line)

    if ($RequireTrackedClean) {
            if (Test-PolicyPath -Path $path -Patterns $AllowedTrackedPatterns) {
                $allowedTrackedChanges.Add($line)
            }
            else {
                $unexpectedTracked.Add($line)
            }
    }
}

    Write-Host "Worktree Policy Check"
    Write-Host "Root: $repoRoot"
    Write-Host "Tracked changes: $($trackedChanges.Count)"
    if ($RequireTrackedClean) {
        Write-Host "Allowed tracked process-state changes: $($allowedTrackedChanges.Count)"
        Write-Host "Unexpected tracked changes: $($unexpectedTracked.Count)"
    }
    Write-Host "Allowed untracked artifacts: $($allowedUntracked.Count)"
    Write-Host "Unexpected untracked items: $($unexpectedUntracked.Count)"

    if ($unexpectedUntracked.Count -gt 0) {
        Write-Host "[BLOCKER] Unexpected untracked paths:"
        foreach ($path in $unexpectedUntracked) {
            Write-Host "  - $path"
        }
    }

    if ($RequireTrackedClean) {
        if ($allowedTrackedChanges.Count -gt 0) {
            Write-Host "[INFO] Allowed tracked process-state paths:"
            foreach ($entry in $allowedTrackedChanges) {
                Write-Host "  - $entry"
            }
        }

        if ($unexpectedTracked.Count -gt 0) {
            Write-Host "[BLOCKER] Unexpected tracked paths:"
            foreach ($entry in $unexpectedTracked) {
                Write-Host "  - $entry"
            }
        }
    }

    if ($unexpectedUntracked.Count -eq 0 -and (-not $RequireTrackedClean -or $unexpectedTracked.Count -eq 0)) {
        Write-Host 'Status: PASS'
        $exitCode = 0
    }
    else {
        Write-Host 'Status: BLOCKED'
    }
}
finally {
    Set-Location $originalLocation
}

exit $exitCode
