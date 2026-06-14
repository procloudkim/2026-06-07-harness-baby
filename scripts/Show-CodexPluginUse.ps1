[CmdletBinding()]
param(
    [string] $RootPath = (Join-Path $PSScriptRoot '..')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Resolve-RepoRoot {
    param([Parameter(Mandatory)][string] $Path)

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }
    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

$repoRoot = Resolve-RepoRoot -Path $RootPath
if (-not (Test-Path -LiteralPath $repoRoot)) {
    throw "Repo root not found: $RootPath"
}

$expectedRepoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
if ($repoRoot -ne $expectedRepoRoot) {
    Write-Verbose "Show-CodexPluginUse operating against alternate root: $repoRoot"
}

function Assert-LocalFile {
    param(
        [Parameter(Mandatory)][string] $RelativePath
    )

    $path = Join-Path $repoRoot $RelativePath
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required handoff file missing: $RelativePath"
    }

    return $path
}

$manifestPath = Assert-LocalFile -RelativePath '.codex-plugin\plugin.json'
$marketplacePath = Assert-LocalFile -RelativePath '.agents\plugins\marketplace.json'
[void](Assert-LocalFile -RelativePath 'skills\babygear-risk-radar\SKILL.md')
$promptPath = Assert-LocalFile -RelativePath 'examples\korean-demo-prompt.md'
$koreanMasPath = Assert-LocalFile -RelativePath 'docs\KOREAN_MAS_ROUNDS.md'
$freshnessPath = Assert-LocalFile -RelativePath 'docs\SOURCE_FRESHNESS_LOG.md'
$mockPath = Assert-LocalFile -RelativePath 'mockups\korean-parent-risk-radar.html'
$cliUsagePath = Assert-LocalFile -RelativePath 'docs\CODEX_CLI_USAGE.md'

$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json -Depth 32
$marketplace = Get-Content -LiteralPath $marketplacePath -Raw | ConvertFrom-Json -Depth 32
$marketplaceEntry = @($marketplace.plugins) | Where-Object { $_.name -eq $manifest.name } | Select-Object -First 1
if ($null -eq $marketplaceEntry) {
    throw "Marketplace entry missing for plugin: $($manifest.name)"
}

$promptPreview = Get-Content -LiteralPath $promptPath -TotalCount 12

[PSCustomObject]@{
    Status = 'READY'
    PluginName = $manifest.name
    Repository = $manifest.repository
    MarketplaceFile = '.agents/plugins/marketplace.json'
    MarketplacePath = $marketplaceEntry.source.path
    PluginManifest = '.codex-plugin/plugin.json'
    SkillFile = 'skills/babygear-risk-radar/SKILL.md'
    ValidationCommand = 'pwsh -NoProfile -File .\scripts\validate-plugin.ps1'
    UsageHandoffCommand = 'pwsh -NoProfile -File .\scripts\Show-CodexPluginUse.ps1'
    CodexCliUsagePath = [System.IO.Path]::GetRelativePath($repoRoot, $cliUsagePath)
    CodexWorkflowCommands = @(
        'pwsh -NoProfile -File .\scripts\validate-plugin.ps1',
        'pwsh -NoProfile -File .\scripts\Test-ContentSafety.ps1',
        'pwsh -NoProfile -File .\scripts\Show-SubmissionSummary.ps1',
        'pwsh -NoProfile -File .\scripts\New-BabyGearDemoPrompt.ps1'
    )
    CodexPromptPasteHint = 'Enable babygear-risk-radar from .agents/plugins/marketplace.json, then paste examples\korean-demo-prompt.md into Codex CLI with plugin context active.'
    PromptGeneratorCommand = 'pwsh -NoProfile -File .\scripts\New-BabyGearDemoPrompt.ps1'
    PromptPacket = 'examples/korean-demo-prompt.md'
    CodexCliAction = 'Enable babygear-risk-radar from the repo-local marketplace, then paste examples/korean-demo-prompt.md into Codex CLI.'
    KoreanMASRounds = [System.IO.Path]::GetRelativePath($repoRoot, $koreanMasPath)
    SourceFreshnessLog = [System.IO.Path]::GetRelativePath($repoRoot, $freshnessPath)
    KoreanMockPage = [System.IO.Path]::GetRelativePath($repoRoot, $mockPath)
    NoAppServerRequired = $true
    NoCrawlerRequired = $true
    NoExternalApiRequired = $true
    SafetyBoundary = 'Decision support only; do not claim a real baby product is medically safe or unsafe without current authoritative evidence.'
    PromptPreview = $promptPreview
}
