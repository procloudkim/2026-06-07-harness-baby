[CmdletBinding()]
param(
    [string] $InputPath = (Join-Path $PSScriptRoot '..\examples\avent-pacifier-case.json'),
    [string] $OutputPath = (Join-Path $PSScriptRoot '..\generated\sample-report.html'),
    [string] $TemplatePath = (Join-Path $PSScriptRoot '..\templates\report-template.html'),
    [string] $GeneratedAt = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$pluginRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$repoRoot = [System.IO.Path]::GetFullPath((Join-Path $pluginRoot '..\..'))

function Test-PathInsideRoot {
    param(
        [Parameter(Mandatory)]
        [string] $FullPath,
        [Parameter(Mandatory)]
        [string] $RootPath
    )

    $rootWithSeparator = $RootPath.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
    return $FullPath.Equals($RootPath, [System.StringComparison]::OrdinalIgnoreCase) -or
        $FullPath.StartsWith($rootWithSeparator, [System.StringComparison]::OrdinalIgnoreCase)
}

function Resolve-RepoPath {
    param(
        [Parameter(Mandatory)]
        [string] $Path,
        [Parameter(Mandatory)]
        [string] $Label
    )

    if ([System.IO.Path]::IsPathRooted($Path)) {
        $fullPath = [System.IO.Path]::GetFullPath($Path)
    }
    else {
        $fullPath = [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
    }

    if (-not (Test-PathInsideRoot -FullPath $fullPath -RootPath $repoRoot)) {
        throw "$Label must stay inside repository root: $Path"
    }

    return $fullPath
}

function Get-Field {
    param(
        [Parameter(Mandatory)]
        [object] $Object,
        [Parameter(Mandatory)]
        [string] $Name,
        [string] $Default = ''
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property -or $null -eq $property.Value) {
        return $Default
    }

    return [string] $property.Value
}

function ConvertTo-HtmlText {
    param([AllowNull()][object] $Value)

    if ($null -eq $Value) {
        return ''
    }

    return [System.Net.WebUtility]::HtmlEncode([string] $Value)
}

function ConvertTo-HtmlList {
    param([AllowNull()][object] $Items)

    $values = @($Items)
    if ($values.Count -eq 0 -or ($values.Count -eq 1 -and $null -eq $values[0])) {
        return '<p class="muted">None recorded.</p>'
    }

    $listItems = foreach ($item in $values) {
        if ($null -ne $item -and [string] $item -ne '') {
            '<li>{0}</li>' -f (ConvertTo-HtmlText $item)
        }
    }

    if (@($listItems).Count -eq 0) {
        return '<p class="muted">None recorded.</p>'
    }

    return '<ul>{0}</ul>' -f ($listItems -join [Environment]::NewLine)
}

function Assert-RequiredTextField {
    param(
        [Parameter(Mandatory)]
        [object] $Object,
        [Parameter(Mandatory)]
        [string] $Name,
        [string] $Path = $Name
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property -or $null -eq $property.Value) {
        throw "Input JSON is missing required field: $Path"
    }

    if (-not ($property.Value -is [string]) -or [string]::IsNullOrWhiteSpace([string] $property.Value)) {
        throw "Input JSON field must be a non-empty string: $Path"
    }
}

function Assert-RequiredListField {
    param(
        [Parameter(Mandatory)]
        [object] $Object,
        [Parameter(Mandatory)]
        [string] $Name
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property -or $null -eq $property.Value) {
        throw "Input JSON is missing required field: $Name"
    }

    $items = @($property.Value)
    if ($items.Count -eq 0) {
        throw "Input JSON field must contain at least one item: $Name"
    }

    $usableItems = @($items | Where-Object { $null -ne $_ })
    if ($usableItems.Count -eq 0) {
        throw "Input JSON field must contain at least one usable item: $Name"
    }
}

function Assert-ObjectValue {
    param(
        [AllowNull()]
        [object] $Value,
        [Parameter(Mandatory)]
        [string] $Path
    )

    if ($null -eq $Value -or -not ($Value -is [System.Management.Automation.PSCustomObject])) {
        throw "Input JSON field must be an object: $Path"
    }

    return $Value
}

function Assert-RequiredObjectField {
    param(
        [Parameter(Mandatory)]
        [object] $Object,
        [Parameter(Mandatory)]
        [string] $Name,
        [string] $Path = $Name
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property -or $null -eq $property.Value) {
        throw "Input JSON is missing required field: $Path"
    }

    return Assert-ObjectValue -Value $property.Value -Path $Path
}

function Assert-RequiredArrayField {
    param(
        [Parameter(Mandatory)]
        [object] $Object,
        [Parameter(Mandatory)]
        [string] $Name,
        [string] $Path = $Name
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property -or $null -eq $property.Value) {
        throw "Input JSON is missing required field: $Path"
    }

    if (-not ($property.Value -is [array])) {
        throw "Input JSON field must be an array: $Path"
    }

    $items = @($property.Value)
    if ($items.Count -eq 0) {
        throw "Input JSON field must contain at least one item: $Path"
    }

    $usableItems = @($items | Where-Object { $null -ne $_ })
    if ($usableItems.Count -eq 0) {
        throw "Input JSON field must contain at least one usable item: $Path"
    }

    return $items
}

function Assert-ProductIdentity {
    param([Parameter(Mandatory)][object] $Report)

    $identity = Assert-RequiredObjectField -Object $Report -Name 'productIdentity'
    foreach ($field in @('exactModel', 'batchOrLot', 'jurisdiction', 'purchaseContext', 'certificationStatus', 'recallStatus')) {
        Assert-RequiredTextField -Object $identity -Name $field -Path "productIdentity.$field"
    }
}

function Assert-TrustLedger {
    param([Parameter(Mandatory)][object] $Report)

    $claimTypes = @('verified-fact', 'source-reported-claim', 'inference', 'unknown', 'parent-action')
    $rows = @(Assert-RequiredArrayField -Object $Report -Name 'trustLedger')
    for ($index = 0; $index -lt $rows.Count; $index++) {
        $row = Assert-ObjectValue -Value $rows[$index] -Path "trustLedger[$index]"
        foreach ($field in @('claimType', 'evidenceItem', 'sourceTier', 'sourceLane', 'whatItProves', 'whatItCannotProve', 'timeValidity', 'batchApplicability', 'jurisdictionFit', 'conflictEdges', 'parentActionImpact')) {
            Assert-RequiredTextField -Object $row -Name $field -Path "trustLedger[$index].$field"
        }

        $claimType = Get-Field $row 'claimType'
        if ($claimType -notin $claimTypes) {
            throw "Input JSON trustLedger[$index].claimType must be one of: $($claimTypes -join ', ')"
        }
    }
}

function Assert-KoreanSourceLanes {
    param([Parameter(Mandatory)][object] $Report)

    $lanes = @(Assert-RequiredArrayField -Object $Report -Name 'koreanSourceLanes')
    for ($index = 0; $index -lt $lanes.Count; $index++) {
        $lane = Assert-ObjectValue -Value $lanes[$index] -Path "koreanSourceLanes[$index]"
        foreach ($field in @('laneId', 'sourceName', 'jurisdiction', 'productClass', 'proofBoundary', 'freshnessRule', 'parentAction')) {
            Assert-RequiredTextField -Object $lane -Name $field -Path "koreanSourceLanes[$index].$field"
        }
    }
}

function Assert-EvidenceCompleteness {
    param([Parameter(Mandatory)][object] $Report)

    $completeness = Assert-RequiredObjectField -Object $Report -Name 'evidenceCompleteness'
    foreach ($field in @('status', 'checkedAt')) {
        Assert-RequiredTextField -Object $completeness -Name $field -Path "evidenceCompleteness.$field"
    }

    $checks = @(Assert-RequiredArrayField -Object $completeness -Name 'checks' -Path 'evidenceCompleteness.checks')
    for ($index = 0; $index -lt $checks.Count; $index++) {
        $check = Assert-ObjectValue -Value $checks[$index] -Path "evidenceCompleteness.checks[$index]"
        foreach ($field in @('item', 'status', 'parentAction')) {
            Assert-RequiredTextField -Object $check -Name $field -Path "evidenceCompleteness.checks[$index].$field"
        }
    }
}

function Assert-SourceUrls {
    param([AllowNull()][object] $Sources)

    foreach ($source in @($Sources)) {
        if ($null -eq $source) {
            continue
        }

        $property = $source.PSObject.Properties['url']
        if ($null -eq $property -or $null -eq $property.Value) {
            continue
        }

        $url = [string] $property.Value
        if ([string]::IsNullOrWhiteSpace($url)) {
            continue
        }

        [System.Uri] $uri = $null
        if (-not [System.Uri]::TryCreate($url, [System.UriKind]::Absolute, [ref] $uri)) {
            throw "Input JSON source URL must be empty or an absolute http/https URL: $url"
        }

        if ($uri.Scheme -notin @('http', 'https')) {
            throw "Input JSON source URL uses unsupported scheme: $($uri.Scheme)"
        }
    }
}

function Assert-SourceTextFields {
    param([AllowNull()][object] $Sources)

    $items = @($Sources)
    for ($index = 0; $index -lt $items.Count; $index++) {
        $source = $items[$index]
        if ($null -eq $source) {
            continue
        }

        foreach ($field in @('name', 'type', 'claim', 'use')) {
            $property = $source.PSObject.Properties[$field]
            if ($null -eq $property -or $null -eq $property.Value -or -not ($property.Value -is [string]) -or [string]::IsNullOrWhiteSpace($property.Value)) {
                throw "Input JSON source field must be a non-empty string: sources[$index].$field"
            }
        }
    }
}

function New-SourceRows {
    param([AllowNull()][object] $Sources)

    $rows = foreach ($source in @($Sources)) {
        if ($null -eq $source) {
            continue
        }

        $tier = ConvertTo-HtmlText (Get-Field $source 'tier' '?')
        $type = ConvertTo-HtmlText (Get-Field $source 'type' 'Source')
        $name = ConvertTo-HtmlText (Get-Field $source 'name' 'Unnamed source')
        $url = ConvertTo-HtmlText (Get-Field $source 'url' '')
        $date = ConvertTo-HtmlText (Get-Field $source 'date' '')
        $claim = ConvertTo-HtmlText (Get-Field $source 'claim' '')
        $use = ConvertTo-HtmlText (Get-Field $source 'use' '')
        $link = if ($url -ne '') { '<br><a href="{0}">{0}</a>' -f $url } else { '' }

        @"
<tr>
  <td>$tier</td>
  <td><strong>$name</strong><br>$type<br><span class="muted">$date</span>$link</td>
  <td>$claim</td>
  <td>$use</td>
</tr>
"@
    }

    if (@($rows).Count -eq 0) {
        return '<tr><td colspan="4" class="muted">No sources recorded.</td></tr>'
    }

    return $rows -join [Environment]::NewLine
}

function New-ProductIdentityRows {
    param([Parameter(Mandatory)][object] $Identity)

    $labels = [ordered] @{
        'exactModel' = 'Exact model'
        'batchOrLot' = 'Batch or lot'
        'jurisdiction' = 'Jurisdiction'
        'purchaseContext' = 'Purchase context'
        'certificationStatus' = 'Certification status'
        'recallStatus' = 'Recall status'
    }

    $rows = foreach ($field in $labels.Keys) {
        $label = ConvertTo-HtmlText $labels[$field]
        $value = ConvertTo-HtmlText (Get-Field $Identity $field)
        "<tr><th>$label</th><td>$value</td></tr>"
    }

    return $rows -join [Environment]::NewLine
}

function New-TrustLedgerRows {
    param([Parameter(Mandatory)][object] $Ledger)

    $rows = foreach ($row in @($Ledger)) {
        $claimType = ConvertTo-HtmlText (Get-Field $row 'claimType')
        $evidenceItem = ConvertTo-HtmlText (Get-Field $row 'evidenceItem')
        $sourceTier = ConvertTo-HtmlText (Get-Field $row 'sourceTier')
        $sourceLane = ConvertTo-HtmlText (Get-Field $row 'sourceLane')
        $whatItProves = ConvertTo-HtmlText (Get-Field $row 'whatItProves')
        $whatItCannotProve = ConvertTo-HtmlText (Get-Field $row 'whatItCannotProve')
        $timeValidity = ConvertTo-HtmlText (Get-Field $row 'timeValidity')
        $batchApplicability = ConvertTo-HtmlText (Get-Field $row 'batchApplicability')
        $jurisdictionFit = ConvertTo-HtmlText (Get-Field $row 'jurisdictionFit')
        $conflictEdges = ConvertTo-HtmlText (Get-Field $row 'conflictEdges')
        $parentActionImpact = ConvertTo-HtmlText (Get-Field $row 'parentActionImpact')

        @"
<tr>
  <td><span class="badge">$claimType</span><br>$evidenceItem</td>
  <td><strong>$sourceTier</strong><br>$sourceLane</td>
  <td><strong>Proves:</strong> $whatItProves<br><strong>Cannot prove:</strong> $whatItCannotProve</td>
  <td><strong>Time:</strong> $timeValidity<br><strong>Batch:</strong> $batchApplicability<br><strong>Jurisdiction:</strong> $jurisdictionFit</td>
  <td><strong>Conflicts:</strong> $conflictEdges<br><strong>Parent action:</strong> $parentActionImpact</td>
</tr>
"@
    }

    return $rows -join [Environment]::NewLine
}

function Assert-PurchaseDecisionBoard {
    param([Parameter(Mandatory)][object] $Report)

    $board = Assert-RequiredObjectField -Object $Report -Name 'purchaseDecisionBoard'
    Assert-RequiredTextField -Object $board -Name 'decisionMode' -Path 'purchaseDecisionBoard.decisionMode'

    $dimensions = @(
        'needTiming',
        'priceFairness',
        'channelReliability',
        'rankingSignals',
        'influencerTestSignals'
    )

    $requiredDimensionFields = @('status', 'finding', 'evidenceSourceType', 'confidence', 'unknowns', 'parentAction')

    for ($dimensionIndex = 0; $dimensionIndex -lt $dimensions.Count; $dimensionIndex++) {
        $dimensionName = $dimensions[$dimensionIndex]
        $dimension = Assert-ObjectValue -Value $board.$dimensionName -Path "purchaseDecisionBoard.$dimensionName"

        foreach ($field in $requiredDimensionFields) {
            Assert-RequiredTextField -Object $dimension -Name $field -Path "purchaseDecisionBoard.$dimensionName.$field"
        }
    }
}

function New-PurchaseDecisionBoardRows {
    param([Parameter(Mandatory)][object] $Board)

    $labels = [ordered] @{
        'needTiming' = 'Need / timing fit'
        'priceFairness' = 'Price fairness and value'
        'channelReliability' = 'Channel reliability'
        'rankingSignals' = 'Marketplace ranking signals'
        'influencerTestSignals' = 'Influencer / test signals'
    }

    $rows = foreach ($dimension in $labels.Keys) {
        $dimensionData = $Board.$dimension
        $dimensionLabel = ConvertTo-HtmlText $labels[$dimension]
        $status = ConvertTo-HtmlText (Get-Field $dimensionData 'status')
        $finding = ConvertTo-HtmlText (Get-Field $dimensionData 'finding')
        $evidenceSourceType = ConvertTo-HtmlText (Get-Field $dimensionData 'evidenceSourceType')
        $confidence = ConvertTo-HtmlText (Get-Field $dimensionData 'confidence')
        $unknowns = ConvertTo-HtmlText (Get-Field $dimensionData 'unknowns')
        $parentAction = ConvertTo-HtmlText (Get-Field $dimensionData 'parentAction')

        @"
<tr>
  <td><strong>$dimensionLabel</strong></td>
  <td>$status</td>
  <td>$finding</td>
  <td>$evidenceSourceType<br><strong>Confidence:</strong> $confidence</td>
  <td><strong>Unknowns:</strong> $unknowns<br><strong>Parent action:</strong> $parentAction</td>
</tr>
"@
    }

    return $rows -join [Environment]::NewLine
}

function New-KoreanSourceLaneRows {
    param([Parameter(Mandatory)][object] $Lanes)

    $rows = foreach ($lane in @($Lanes)) {
        $laneId = ConvertTo-HtmlText (Get-Field $lane 'laneId')
        $sourceName = ConvertTo-HtmlText (Get-Field $lane 'sourceName')
        $jurisdiction = ConvertTo-HtmlText (Get-Field $lane 'jurisdiction')
        $productClass = ConvertTo-HtmlText (Get-Field $lane 'productClass')
        $proofBoundary = ConvertTo-HtmlText (Get-Field $lane 'proofBoundary')
        $freshnessRule = ConvertTo-HtmlText (Get-Field $lane 'freshnessRule')
        $parentAction = ConvertTo-HtmlText (Get-Field $lane 'parentAction')

        @"
<tr>
  <td><strong>$laneId</strong><br>$sourceName</td>
  <td><strong>$jurisdiction</strong><br>$productClass</td>
  <td><strong>Proof boundary:</strong> $proofBoundary<br><strong>Freshness:</strong> $freshnessRule</td>
  <td>$parentAction</td>
</tr>
"@
    }

    return $rows -join [Environment]::NewLine
}

function New-EvidenceCompletenessBlock {
    param([Parameter(Mandatory)][object] $Completeness)

    $status = ConvertTo-HtmlText (Get-Field $Completeness 'status')
    $checkedAt = ConvertTo-HtmlText (Get-Field $Completeness 'checkedAt')
    $rows = foreach ($check in @($Completeness.checks)) {
        $item = ConvertTo-HtmlText (Get-Field $check 'item')
        $checkStatus = ConvertTo-HtmlText (Get-Field $check 'status')
        $parentAction = ConvertTo-HtmlText (Get-Field $check 'parentAction')

        @"
<tr>
  <td>$item</td>
  <td>$checkStatus</td>
  <td>$parentAction</td>
</tr>
"@
    }

    $checkRows = $rows -join [Environment]::NewLine

    return @"
<div class="panel">
  <p><strong>Status:</strong> $status</p>
  <p><strong>Checked at:</strong> $checkedAt</p>
  <p class="muted">Evidence completeness is a checklist for missing proof, not a numeric safety score or product verdict.</p>
</div>
<table>
  <thead>
    <tr>
      <th>Check</th>
      <th>Status</th>
      <th>Parent action</th>
    </tr>
  </thead>
  <tbody>
    $checkRows
  </tbody>
</table>
"@
}

function New-PersonaCards {
    param([AllowNull()][object] $Personas)

    $cards = foreach ($persona in @($Personas)) {
        if ($null -eq $persona) {
            continue
        }

        $name = ConvertTo-HtmlText (Get-Field $persona 'name' 'Persona')
        $anchor = ConvertTo-HtmlText (Get-Field $persona 'anchor' 'User-provided')
        $focusList = ConvertTo-HtmlList $persona.focus

        @"
<article class="persona">
  <h3>$name</h3>
  <p class="muted">$anchor</p>
  $focusList
</article>
"@
    }

    if (@($cards).Count -eq 0) {
        return '<p class="muted">No persona lenses recorded.</p>'
    }

    return $cards -join [Environment]::NewLine
}

function New-MeceSections {
    param([AllowNull()][object] $Sections)

    $cards = foreach ($section in @($Sections)) {
        if ($null -eq $section) {
            continue
        }

        $name = ConvertTo-HtmlText (Get-Field $section 'name' 'Section')
        $status = ConvertTo-HtmlText (Get-Field $section 'status' 'Review')
        $notes = ConvertTo-HtmlList $section.notes
        $actions = ConvertTo-HtmlList $section.parentActions

        @"
<article class="section-card">
  <h3>$name <span class="badge badge-ok">$status</span></h3>
  <strong>Notes</strong>
  $notes
  <strong>Parent actions</strong>
  $actions
</article>
"@
    }

    if (@($cards).Count -eq 0) {
        return '<p class="muted">No MECE sections recorded.</p>'
    }

    return $cards -join [Environment]::NewLine
}

$inputFullPath = Resolve-RepoPath -Path $InputPath -Label 'InputPath'
$outputFullPath = Resolve-RepoPath -Path $OutputPath -Label 'OutputPath'
$templateFullPath = Resolve-RepoPath -Path $TemplatePath -Label 'TemplatePath'

if (-not (Test-Path -LiteralPath $inputFullPath)) {
    throw "Input file not found: $inputFullPath"
}

if (-not (Test-Path -LiteralPath $templateFullPath)) {
    throw "Template file not found: $templateFullPath"
}

$report = Get-Content -LiteralPath $inputFullPath -Raw | ConvertFrom-Json -Depth 32
$template = Get-Content -LiteralPath $templateFullPath -Raw

foreach ($field in @('reportTitle', 'productName', 'decisionNeed')) {
    Assert-RequiredTextField -Object $report -Name $field
}

foreach ($field in @('sources', 'meceSections')) {
    Assert-RequiredListField -Object $report -Name $field
}

Assert-ProductIdentity -Report $report
Assert-TrustLedger -Report $report
Assert-KoreanSourceLanes -Report $report
Assert-EvidenceCompleteness -Report $report
Assert-PurchaseDecisionBoard -Report $report
Assert-SourceTextFields -Sources $report.sources
Assert-SourceUrls -Sources $report.sources

$generatedAtValue = if ([string]::IsNullOrWhiteSpace($GeneratedAt)) {
    (Get-Date).ToString('yyyy-MM-dd HH:mm:ss K')
}
else {
    $GeneratedAt
}

$tokens = [ordered] @{
    '{{ReportTitle}}' = ConvertTo-HtmlText (Get-Field $report 'reportTitle')
    '{{GeneratedAt}}' = ConvertTo-HtmlText $generatedAtValue
    '{{GeneratedFor}}' = ConvertTo-HtmlText (Get-Field $report 'generatedFor' 'ParentPick Guard')
    '{{EvidenceGrade}}' = ConvertTo-HtmlText (Get-Field $report 'evidenceGrade' 'Not graded')
    '{{ProductName}}' = ConvertTo-HtmlText (Get-Field $report 'productName')
    '{{ProductCategory}}' = ConvertTo-HtmlText (Get-Field $report 'productCategory' 'Baby product')
    '{{InfantStage}}' = ConvertTo-HtmlText (Get-Field $report 'infantStage' 'Infant care')
    '{{DecisionNeed}}' = ConvertTo-HtmlText (Get-Field $report 'decisionNeed')
    '{{DecisionMode}}' = ConvertTo-HtmlText (Get-Field $report.purchaseDecisionBoard 'decisionMode' 'Decision support required')
    '{{ClaimBoundary}}' = ConvertTo-HtmlText (Get-Field $report 'claimBoundary' 'Public-source case note only.')
    '{{SummaryList}}' = ConvertTo-HtmlList $report.summary
    '{{ProductIdentityRows}}' = New-ProductIdentityRows $report.productIdentity
    '{{TrustLedgerRows}}' = New-TrustLedgerRows $report.trustLedger
    '{{PurchaseDecisionBoardRows}}' = New-PurchaseDecisionBoardRows $report.purchaseDecisionBoard
    '{{KoreanSourceLaneRows}}' = New-KoreanSourceLaneRows $report.koreanSourceLanes
    '{{EvidenceCompletenessBlock}}' = New-EvidenceCompletenessBlock $report.evidenceCompleteness
    '{{SourceRows}}' = New-SourceRows $report.sources
    '{{PersonaCards}}' = New-PersonaCards $report.personas
    '{{MeceSections}}' = New-MeceSections $report.meceSections
    '{{Unknowns}}' = ConvertTo-HtmlList $report.unknowns
    '{{DecisionCriteria}}' = ConvertTo-HtmlList $report.decisionCriteria
    '{{NextActions}}' = ConvertTo-HtmlList $report.nextActions
    '{{FooterNote}}' = ConvertTo-HtmlText (Get-Field $report 'footerNote' 'Not medical advice.')
}

$html = $template
foreach ($token in $tokens.Keys) {
    $html = $html.Replace($token, $tokens[$token])
}

$outputDirectory = Split-Path -Parent $outputFullPath
if (-not (Test-Path -LiteralPath $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory | Out-Null
}

Set-Content -LiteralPath $outputFullPath -Value $html -Encoding UTF8

[PSCustomObject] @{
    InputPath = $inputFullPath
    OutputPath = $outputFullPath
    SourceCount = @($report.sources).Count
    SectionCount = @($report.meceSections).Count
    TrustLedgerCount = @($report.trustLedger).Count
    KoreanSourceLaneCount = @($report.koreanSourceLanes).Count
    EvidenceCheckCount = @($report.evidenceCompleteness.checks).Count
}
