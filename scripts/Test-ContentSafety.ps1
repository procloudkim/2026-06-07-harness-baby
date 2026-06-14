[CmdletBinding()]
param(
    [string] $RootPath = '.'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Resolve-LocalPath {
    param([Parameter(Mandatory)][string] $Path)

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }

    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

function Get-CoreTextFiles {
    param([Parameter(Mandatory)][string] $Root)

    $relativeFiles = [System.Collections.Generic.List[string]]::new()
    foreach ($path in @(
        'README.md',
        '.codex-plugin\plugin.json',
        '.agents\plugins\marketplace.json',
        'assets\demo-screenshot.svg',
        'skills\babygear-risk-radar\SKILL.md',
        'plugins\parentpick-guard\README.md',
        'plugins\parentpick-guard\skills\parentpick-guard\SKILL.md',
        'plugins\parentpick-guard\examples\avent-pacifier-case.json',
        'plugins\parentpick-guard\templates\report-template.html',
        'plugins\parentpick-guard\generated\sample-report.html',
        'reports\MAS_QA_REPORT.md',
        'reports\FINAL_REPORT.md'
    )) {
        $relativeFiles.Add($path) | Out-Null
    }

    foreach ($directory in @('docs', 'examples', 'templates', 'mockups')) {
        $fullDirectory = Join-Path $Root $directory
        if (Test-Path -LiteralPath $fullDirectory) {
            Get-ChildItem -LiteralPath $fullDirectory -File -Recurse |
                Where-Object { $_.Extension -in @('.md', '.html', '.json', '.svg', '.txt') } |
                ForEach-Object {
                    $relativeFiles.Add([System.IO.Path]::GetRelativePath($Root, $_.FullName)) | Out-Null
                }
        }
    }

    return $relativeFiles | Sort-Object -Unique
}

$root = Resolve-LocalPath $RootPath
if (-not (Test-Path -LiteralPath $root)) {
    throw "Root path not found: $RootPath"
}

$checks = @(
    [PSCustomObject]@{
        Kind = 'affiliate link'
        Pattern = 'https?://[^\s\)]+amazon\.[^\s\)]*[?&]tag='
        Fixture = 'https://www.amazon.com/example?tag=parentpick-20'
    },
    [PSCustomObject]@{
        Kind = 'affiliate marker'
        Pattern = '(?i)\b(rewardstyle|shopstyle|rstyle\.me|affiliate\s+link)\b'
        Fixture = 'This includes an affiliate link.'
    },
    [PSCustomObject]@{
        Kind = 'tracking campaign parameter'
        Pattern = '(?i)[?&](utm_source|utm_medium|utm_campaign|affid|affiliate)='
        Fixture = 'https://example.com/item?utm_source=newsletter'
    },
    [PSCustomObject]@{
        Kind = 'unsupported specific-brand danger/safety claim'
        Pattern = '(?i)\b(?:Philips(?:\s+Avent)?|Avent)\b(?:[\w\s''"()/.-]{0,80})\b(?:is|are|was|were|proven|confirmed|certified|guaranteed)\s+(?:definitively\s+|definitely\s+)?(?:dangerous|unsafe|safe|harmful)\b'
        Fixture = 'Philips Avent is safe.'
    },
    [PSCustomObject]@{
        Kind = 'numeric safety score'
        Pattern = '(?i)\bsafety\s+score\s*(?:[:=]|\bis\b|\bof\b)?\s*(?:\d+(?:\.\d+)?\s*(?:/|out\s+of|percent|%)?|[A-F]\b|high\b|medium\b|low\b)'
        Fixture = 'safety score: 9/10'
    },
    [PSCustomObject]@{
        Kind = 'frontend runtime drift'
        Pattern = '(?i)\b(npm\s+run|localhost:\d+|vite|next\s+dev|docker\s+run)\b'
        Fixture = 'Run npm run dev on localhost:5173.'
    }
)

foreach ($check in $checks) {
    if (-not [regex]::IsMatch($check.Fixture, $check.Pattern)) {
        throw "Content safety negative fixture did not trigger: $($check.Kind)"
    }
}

$files = Get-CoreTextFiles -Root $root
$scanned = 0
foreach ($relativeFile in $files) {
    $path = Join-Path $root $relativeFile
    if (-not (Test-Path -LiteralPath $path)) {
        continue
    }

    $text = Get-Content -LiteralPath $path -Raw
    $scanned += 1
    foreach ($check in $checks) {
        if ([regex]::IsMatch($text, $check.Pattern)) {
            throw "Content safety violation: $($check.Kind) in $relativeFile"
        }
    }
}

[PSCustomObject]@{
    Status = 'PASS'
    RootPath = $root
    FilesScanned = $scanned
    Checks = @($checks.Kind)
}
