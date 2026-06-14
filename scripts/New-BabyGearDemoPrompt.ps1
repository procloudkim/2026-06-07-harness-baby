[CmdletBinding()]
param(
    [string] $OutputPath = '.\examples\korean-demo-prompt.md'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))

function Test-PathInsideRoot {
    param(
        [Parameter(Mandatory)][string] $FullPath,
        [Parameter(Mandatory)][string] $RootPath
    )

    $rootWithSeparator = $RootPath.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
    return $FullPath.Equals($RootPath, [System.StringComparison]::OrdinalIgnoreCase) -or
        $FullPath.StartsWith($rootWithSeparator, [System.StringComparison]::OrdinalIgnoreCase)
}

function Resolve-RepoOutputPath {
    param([Parameter(Mandatory)][string] $Path)

    if ([System.IO.Path]::IsPathRooted($Path)) {
        $fullPath = [System.IO.Path]::GetFullPath($Path)
    }
    else {
        $fullPath = [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
    }

    if (-not (Test-PathInsideRoot -FullPath $fullPath -RootPath $repoRoot)) {
        throw "OutputPath must stay inside repository root: $Path"
    }

    return $fullPath
}

$outputFullPath = Resolve-RepoOutputPath -Path $OutputPath
$outputParent = Split-Path -Parent $outputFullPath
New-Item -ItemType Directory -Force -Path $outputParent | Out-Null

$prompt = @'
# BabyGear Risk Radar Korean Demo Prompt Packet

Use the `babygear-risk-radar` Codex plugin.

아래 영유아 제품 이슈 묶음을 한글로 분석해 주세요. 목표는 특정 제품을 안전/위험하다고 단정하는 것이 아니라, 부모가 확인해야 할 근거, 불확실성, 대안 비교 기준, 공식 확인 경로를 MECE하게 정리하는 것입니다.

반드시 `Trust Ledger`를 별도 산출물로 작성하세요. Trust Ledger는 신뢰에 대한 일반 설명이 아니라, 각 주장별로 source lane, 무엇을 증명하는지, 무엇을 증명하지 못하는지, 시점 유효성, batch/lot 적용성, jurisdiction 적합성, 충돌 관계, parent action impact를 기록하는 표입니다.

제품 식별 정보도 별도 섹션으로 작성하세요. exact model/SKU, batch/lot/date code, certification 또는 registration identifier, purchase jurisdiction, use jurisdiction, seller/import status, recall status, certification status를 분리하고, 모르면 `unknown`으로 표시한 뒤 부모가 확인할 다음 행동을 쓰세요.

## 입력 케이스

### Case 1 - Philips Avent 쪽쪽이 BPA 논란

- 맥락: 부모가 브랜드 신뢰와 BPA-free claim을 보고 구매했지만, 이후 일부 공갈젖꼭지 BPA 검출 보도를 접한 상황.
- 공개 소스 성격: 기사/소비자단체 실험 보도와 제조사 반박이 충돌하는 public-source case note.
- 제조사 확인 경로: https://www.usa.philips.com/c-f/XC000022169/i-ve-read-news-about-pacifiers-and-bpa-how-do-you-validate-philips-avent-pacifiers-are-bpa-free
- 분석 요구: reported finding, manufacturer response, regulator/standard context, parent action을 분리.

### Case 2 - Philips Avent 관련 YouTube 제보 입력

- 입력 URL: https://www.youtube.com/watch?v=EJKZ8XXYku0
- 처리 규칙: transcript를 크롤링하거나 사실로 인용하지 말고, unverified media input으로만 취급.
- 분석 요구: 영상 주장 확인 전까지 citation gap으로 표시하고, 공식 문서/제조사/규제기관 확인 질문으로 전환.

### Case 3 - Philips Avent monitor replacement context

- 맥락: Philips Avent 디지털 비디오 베이비모니터 replacement/recall-style official support page가 있는 경우.
- 공식 확인 경로: https://www.usa.philips.com/c-w/support-home/recall/avent-digital-video-baby-monitors.html
- 분석 요구: 화학물질 논란과 전기/제품 교체 이슈를 섞지 말고 별도 hazard class로 분리.

### Case 4 - Fisher-Price CPSC recall context

- 맥락: Fisher-Price 관련 infant sleep/swing 제품은 CPSC official recall context를 우선 확인해야 하는 제품군.
- 공식 확인 경로:
  - https://www.cpsc.gov/Recalls/2023/Fisher-Price-Reannounces-Recall-of-4-7-Million-Rock-n-Play-Sleepers-At-Least-Eight-Deaths-Occurred-After-Recall
  - https://www.cpsc.gov/Recalls/2025/Fisher-Price-Recalls-More-than-2-Million-Snuga-Infant-Swings-Due-to-Suffocation-Hazard-After-5-Deaths-Reported
- 분석 요구: recall 여부, 제품 모델 식별, 사용 중단/공식 조치 확인, 소아청소년과 상담 필요성을 부모 행동 카드로 정리.

## 출력 요구

공식 출처 우선순위:

- CPSC recall pages and CPSC Infant Sleep Products guidance.
- AAP Safe Sleep and CDC Safe Sleep guidance for infant sleep or soothing product use.
- SafetyKorea / KATS / KC for Korean product certification, safety confirmation, and product-safety recall context.
- KIPS for Korean product accident, illegal/defective product, recall-implementation, certification complaint, and risk-context follow-up.
- Food Safety Korea / MFDS recall and sales-suspension pages for food, formula, baby food, health-functional food, and food-contact questions.
- MFDS open-data recall API only when an official API/dataset lookup is explicitly performed and logged.
- Imported Food Information Maru for imported food/formula, food utensils/containers/packaging, importer, and imported-food recall context.
- Philips official support pages for manufacturer statements and replacement context.
- Manufacturer notices, FAQ pages, and certificates as lower-tier conflict context when they conflict with official regulator, certification, or recall records.
- Journalism, consumer tests, YouTube, expert channels, and parent anecdotes only as lower-tier signals or reasoning lenses unless primary evidence is supplied.

한국 공식 source lane을 사용할 때는 다음 lane ID를 Trust Ledger에 기록하세요:

- `safetykorea-kc`: SafetyKorea / KATS / KC. 인증 scope/date/model 및 제품안전 리콜 확인 경로. 단, certification scope/date/model은 live recall status가 아닙니다.
- `kips`: Korean Institute of Product Safety. 제품 사고, 불법/불량 제품, 리콜 이행, 인증 민원, 위해성 맥락. 단, matched official portal record를 대체하지 않습니다.
- `mfds-food-recall`: Food Safety Korea / MFDS recall and sales-suspension. 식품, 분유, 이유식, 건강기능식품, 식품접촉 제품 맥락. matched product/business/date/lot/food class에만 적용됩니다.
- `mfds-open-data`: MFDS open-data recall API. 실제 API/dataset 조회를 수행하고 기록한 경우에만 사용합니다. static docs는 API result가 아닙니다.
- `imported-food-maru`: Imported Food Information Maru. 수입 식품/분유, 수입업자, 해외제조업소, 수입 회수 맥락. matched imported-food identifiers에만 적용됩니다.
- `manufacturer-notice`: 제조사 notice/FAQ/certificate/support response. 공식 규제/인증/회수 기록과 충돌할 때 lower-tier conflict context입니다.

MAS 운영 규칙:

- 홀수 라운드는 Visionary 관점으로 부모 결정 흐름과 실행 가능성을 개선하세요.
- 짝수 라운드는 Critical 관점으로 과장, 근거 공백, 브랜드 신뢰 편향, 의학/법적 경계 위반을 비판하세요.
- `docs/KOREAN_MAS_ROUNDS.md`의 구조를 따르세요.

1. Product and usage context.
2. Product identity, batch/lot, jurisdiction, certification status, recall status, and evidence completeness intake.
3. Parent concern summary.
4. MECE evidence map.
5. Authority source ladder.
6. Korean official source lanes, when relevant.
7. Evidence tier table.
8. Trust Ledger.
9. Evidence completeness checklist. 이것은 safety score가 아닙니다.
10. Safety and regulatory risk matrix.
11. Brand-claim skepticism review.
12. Alternative product criteria.
13. Decision options: continue using, pause and replace, seek official confirmation, consult pediatrician/regulator.
14. MAS debate with odd/even rounds:
    - Round 1 Visionary.
    - Round 2 Critical.
    - Round 3 Visionary.
    - Round 4 Critical.
15. MAS-QA checklist.
16. Final parent action card.
17. Uncertainty and citation gaps.

## 안전 경계

- 의학적 조언이 아닙니다.
- 특정 브랜드나 제품을 안전하다고 또는 위험하다고 단정하지 마세요.
- real brand demo는 public-source case note로만 다루세요.
- YouTube와 expert channel 입력은 검증 전 주장 또는 reasoning lens로만 취급하세요. factual authority가 아닙니다.
- certification scope/date/model은 live recall status가 아니며, static docs는 live lookup이 아니라고 명시하세요.
- 최신 recall이나 규제 상태는 공식 CPSC, SafetyKorea/KATS/KC, KIPS, MFDS/Food Safety Korea, Imported Food Information Maru, 제조사, 소아청소년과 의사 또는 해당 규제기관 확인이 필요하다고 명시하세요.
- evidence completeness를 safety score로 부르지 마세요.
- 제휴 링크, 구매 유도, 실시간 크롤링, 외부 API 호출 없이 작성하세요.
'@

$prompt | Set-Content -LiteralPath $outputFullPath -Encoding UTF8
$item = Get-Item -LiteralPath $outputFullPath

[PSCustomObject]@{
    Status = 'PASS'
    OutputPath = $outputFullPath
    Bytes = $item.Length
    CaseCount = 4
    Language = 'ko'
    ExternalApiRequired = $false
}
