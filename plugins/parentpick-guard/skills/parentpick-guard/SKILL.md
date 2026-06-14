---
name: parentpick-guard
description: Use when newborn parents need to organize baby-product trust, safety-risk, source-conflict, and replacement-criteria information into a structured MECE report without making medical diagnoses or unsupported danger claims.
---

# ParentPick Guard

ParentPick Guard turns baby-product trust and safety-risk notes into a parent-facing MECE report. Use it when the user is comparing public claims, official product statements, regulatory notes, or expert/persona perspectives for newborn or infant products.

## Safety Boundary

- Do not make medical diagnoses.
- Do not state that a real product is safe or dangerous unless the claim is directly supported by cited official product-specific evidence.
- For real brands, frame the output as a public-source case note.
- Separate verified facts, source-reported claims, inferences, assumptions, unknowns, and parent actions.
- Do not add affiliate links or purchase endorsements.
- Prefer official product pages, regulator pages, standards, and primary test reports over secondary summaries.
- Do not create a numeric safety score. Evidence completeness is a checklist/status, not a safety rating.
- Static examples and generated reports are not live recall lookups.

## Required Product Identity Intake

Before generating or writing a report, collect or mark `unknown` for:

- Exact product name and category.
- Exact model, SKU, certification number, registration number, or support-page scope.
- Batch, lot, date code, manufacturing date, expiration date, or packaging photo reference.
- Purchase jurisdiction, use jurisdiction, seller channel, import status, and purchase date.
- Intended infant age/stage and actual usage context.
- Certification status and recall status as separate fields.
- Evidence completeness status, with missing checks listed as parent actions.

Do not merge certification status and recall status. A certification scope/date/model record is not proof of current live recall status, and a recall page for one model or lot does not decide another model or lot.

## Trust Ledger

Make `Trust Ledger` a first-class workflow and report artifact. It must appear as its own section, not only as prose about trust.

Use a table or structured list with:

- `claim type`: `verified-fact`, `source-reported-claim`, `inference`, `unknown`, or `parent-action`.
- `evidence item`.
- `source tier`.
- `source lane`.
- `what it proves`.
- `what it cannot prove`.
- `time validity`.
- `batch applicability`.
- `jurisdiction fit`.
- `conflict edges`.
- `parent action impact`.

Every report must include at least one Trust Ledger row. Unknowns are acceptable only when they are explicit and paired with the source or parent action that would resolve them.

## Korean Official Source Lanes

Use these lanes when a Korean purchase, Korean recall question, imported-food question, or Korean-language parent report is in scope:

| Lane ID | Source Lane | Use | Boundary |
| --- | --- | --- | --- |
| `safetykorea-kc` | SafetyKorea / KATS / KC | Certification, safety confirmation, certification-number, category, and product-safety recall checks. | Certification scope/date/model is not live recall status. Static docs only identify where to check. |
| `kips` | Korean Institute of Product Safety (KIPS) | Product accident reporting, illegal/defective product reports, recall implementation, certification complaints, and product-risk context. | KIPS context supports follow-up but does not replace matched official portal records. |
| `mfds-food-recall` | Food Safety Korea / MFDS recall and sales-suspension pages | Food, formula, baby food, health-functional food, and food-contact recall/sales-suspension checks. | Applies only to matched product, business, date, lot, and food classification. |
| `mfds-open-data` | MFDS open-data recall APIs | Machine-checkable recall or sales-suspension records when an official API query is explicitly performed. | API records prove only returned fields at query time. This plugin's static docs are not API results. |
| `imported-food-maru` | Imported Food Information Maru | Imported food, formula, food utensils, containers, packaging, importer, and imported-product recall context. | Applies only to imported-food records and matched identifiers. |
| `manufacturer-notice` | Manufacturer notice, FAQ, support page, certificate, or support response. | Brand response, remedy, batch explanation, or conflict context. | Lower-tier context when it conflicts with official regulator, certification, or recall records. |

## MAS Persona Lens

When the user provides persona channels or experts, use them as analysis lenses rather than as uncited factual authorities unless a specific cited statement is available.

Default lenses:

1. Practical parent operator: What should be checked, photographed, stored, replaced, or asked of support?
2. Pediatric evidence caution: What should not be overclaimed, and when should a clinician or regulator be consulted?
3. Family logistics explainer: How can caregivers share the decision consistently?

YouTube and expert channels can shape questions, communication, and parent checklists. They cannot prove recall status, certification status, product defect, chemical finding, or medical risk unless the underlying authoritative source is supplied.

## Required Output Shape

Produce these MECE sections:

1. Decision need
2. Product identity, batch, jurisdiction, and usage context
3. Evidence grade
4. Source map
5. Korean official source lanes, when applicable
6. Purchase Decision Board (need/timing, price fairness, channel reliability, ranking signals, influencer/test signal interpretation)
7. Source conflicts
8. Trust Ledger
9. Evidence completeness checklist
10. Risk signals
11. Unknowns
12. Replacement or monitoring criteria
13. Next smallest safe actions

The Trust Ledger, product identity/batch/jurisdiction intake, and evidence completeness checklist are required report artifacts. If evidence is missing, show the gap rather than weakening the requirement.

## Ranking Channel Rule

Treat platform and social signals as demand/proxy context only:

- `판매량순`, `추천순`, 검색 상위, 베스트셀러 페이지, 크리에이터/인플루언서 영상은 정량적 수요 신호이지 안전성, 리콜 적합성, 모델/배치 일치성의 증거가 아니다.
- Do not use these channels to conclude "safe/unsafe", "must replace", or "must purchase".
- A ranking or influencer input can be used only after official/product-id gates are satisfied:
  - exact model/lot/jurisdiction are identified,
  - official recall or safety-status lane checks are logged,
  - seller authenticity and return/AS path are captured.
- If any gate is unknown, route the parent to evidence capture first (photos, lot, seller page, recall lane check), and defer channel ranking as a candidate-prioritization step only.
- If two candidates remain comparable after gate pass-through, channel-ranking can be used as a tie-break for price/availability convenience, never as a deciding safety condition.

## Local PowerShell Tool

Use the local tool wrapper from the repository root:

```powershell
pwsh -NoProfile -File .\plugins\parentpick-guard\tools\Invoke-ParentPickGuard.ps1 `
  -InputPath .\plugins\parentpick-guard\examples\avent-pacifier-case.json `
  -OutputPath .\plugins\parentpick-guard\generated\sample-report.html
```

The report generator under `scripts\New-ParentPickReport.ps1` is the implementation detail behind `tools\Invoke-ParentPickGuard.ps1`.

Verify the plugin demo:

```powershell
pwsh -NoProfile -File .\plugins\parentpick-guard\scripts\Test-ParentPickGuard.ps1
```

## Case Framing Rule

The included Avent pacifier sample is demo data based on public-source notes. It must not be treated as a fresh investigation or as a product-danger verdict. The generated report explicitly records source conflict between secondary reports and the manufacturer response.

For any static sample, state that the report is a public-source case note, not medical advice, not a live recall lookup, and not a claim that a real product is safe or dangerous.
