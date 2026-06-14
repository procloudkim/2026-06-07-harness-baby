# BabyGear Risk Radar MECE Report Template

Use this template when Codex needs a consistent parent-facing report. Replace bracketed placeholders before presenting the final output.

## Product and Usage Context

- Product: `[product name]`
- Category: `[pacifier / bottle / sterilizer / carrier / other]`
- Child age or stage: `[age/stage if supplied]`
- Usage context: `[how the product is used]`
- Decision deadline: `[keep using / pause / replace / seek confirmation]`

## Product Identity and Batch / Jurisdiction Intake

| Field | Value | Evidence Status | Parent Action |
| --- | --- | --- | --- |
| Exact model / SKU | `[model/SKU or unknown]` | `[complete/partial/insufficient]` | `[photo label / ask support / check portal]` |
| Batch / lot / date code | `[batch/lot/date or unknown]` | `[complete/partial/insufficient]` | `[find packaging / receipt / product label]` |
| Certification / registration identifier | `[KC/CPSC/other identifier or unknown]` | `[complete/partial/insufficient]` | `[check official portal]` |
| Purchase jurisdiction | `[country/marketplace/store or unknown]` | `[complete/partial/insufficient]` | `[confirm receipt and seller]` |
| Use jurisdiction | `[where child uses product]` | `[complete/partial/insufficient]` | `[match guidance to jurisdiction]` |
| Import status | `[domestic/imported/unknown]` | `[complete/partial/insufficient]` | `[check importer or Imported Food Information Maru if relevant]` |
| Certification status | `[matched/not matched/unknown]` | `[complete/partial/insufficient]` | `[record source/date/model]` |
| Recall status | `[matched/not matched/unknown]` | `[complete/partial/insufficient]` | `[perform active-session official lookup]` |

Proof boundary: certification scope/date/model is not live recall status. Static docs and templates are not live lookups.

## Parent Concern Summary

`[Plain-language summary of what the parent is worried about and what decision is needed now.]`

## Authority Source Ladder

| Question | Preferred Source | Supplied? | Decision Impact |
| --- | --- | --- | --- |
| Exact recall or warning? | Official recall portal or regulator | `[yes/no]` | `[impact]` |
| Physical safety requirements? | Regulator / standard | `[yes/no]` | `[impact]` |
| Parent-use safety guidance? | Pediatric or clinician society | `[yes/no]` | `[impact]` |
| Chemical exposure context? | FDA / NIEHS / equivalent official source | `[yes/no]` | `[impact]` |
| Brand claim evidence? | Manufacturer primary source | `[yes/no]` | `[impact]` |
| Independent test evidence? | Primary lab or consumer-test report | `[yes/no]` | `[impact]` |
| Korean certification or product recall context? | SafetyKorea / KATS / KC / KIPS | `[yes/no/not applicable]` | `[impact]` |
| Korean food, formula, baby food, or imported-food context? | Food Safety Korea / MFDS / MFDS open-data recall API / Imported Food Information Maru | `[yes/no/not applicable]` | `[impact]` |

## Korean Official Source Lanes

Use this section when the product, purchase, recall question, or parent context involves Korea. If not applicable, write `not applicable` and why.

| Lane ID | Source Lane | Relevance | Proof Boundary | Parent Action |
| --- | --- | --- | --- | --- |
| `safetykorea-kc` | SafetyKorea / KATS / KC | `[certification / product safety / recall context]` | `[scope/date/model only; not live recall status unless checked now]` | `[check exact model/certification number]` |
| `kips` | Korean Institute of Product Safety | `[accident / illegal-defective product / recall implementation / certification complaint context]` | `[follow-up and conflict context; not a substitute for matched records]` | `[report or cross-check if relevant]` |
| `mfds-food-recall` | Food Safety Korea / MFDS recall | `[food/formula/baby food/food-contact recall context]` | `[matched product, business, date, lot, and food class only]` | `[check product name, barcode, lot/date]` |
| `mfds-open-data` | MFDS open-data recall API | `[machine-checkable recall context]` | `[returned fields at query time only; static docs are not API results]` | `[log query time and fields if used]` |
| `imported-food-maru` | Imported Food Information Maru | `[imported food/formula/importer context]` | `[matched imported-food records only]` | `[check importer and import identifiers]` |
| `manufacturer-notice` | Manufacturer notice / FAQ / certificate | `[brand response / remedy / batch support]` | `[lower-tier conflict context against official sources]` | `[ask for batch-specific support]` |

## MECE Evidence Map

| Bucket | Source | Claim | Relevance | Limitation |
| --- | --- | --- | --- | --- |
| Regulator / standard | `[source]` | `[claim]` | `[relevance]` | `[limitation]` |
| Medical / pediatric guidance | `[source]` | `[claim]` | `[relevance]` | `[limitation]` |
| Manufacturer | `[source]` | `[claim]` | `[relevance]` | `[limitation]` |
| Independent test / report | `[source]` | `[claim]` | `[relevance]` | `[limitation]` |
| Journalism / public note | `[source]` | `[claim]` | `[relevance]` | `[limitation]` |
| Unknowns | `[missing source]` | `[unknown]` | `[why it matters]` | `[how to resolve]` |

## Evidence Tier Table

| Tier | Source | Claim | Action Impact |
| --- | --- | --- | --- |
| Tier 1 | `[official regulator / recall / standard]` | `[claim]` | `[action]` |
| Tier 2 | `[pediatric / clinician society]` | `[claim]` | `[action]` |
| Tier 3 | `[official chemical or environmental source]` | `[claim]` | `[action]` |
| Tier 4 | `[manufacturer primary source]` | `[claim]` | `[action]` |
| Tier 5 | `[test / journalism / anecdote]` | `[claim]` | `[action]` |

## Ranking and Channel Feasibility Gate

- Use platform ranking (판매량순/추천순), storefront ranking metadata, and influencer content only as **demand/context input**.
- Required before using these signals for shortlisting:
  - Exact model/SKU and batch/lot boundary.
  - Jurisdiction, recall/safety lane status, and certification status checks.
  - Seller channel authenticity and support/return path.
- If any required gate is unknown, state: "defer ranking-channel-based purchase prioritization until official checks are complete."

## Trust Ledger

| Claim Type | Evidence Item | Source Tier | Source Lane | What It Proves | What It Cannot Prove | Time Validity | Batch Applicability | Jurisdiction Fit | Conflict Edges | Parent Action Impact |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `[verified-fact / source-reported-claim / inference / unknown / parent-action]` | `[source or missing evidence]` | `[tier]` | `[lane ID]` | `[proof]` | `[proof boundary]` | `[date/currentness]` | `[exact batch / unknown / not applicable]` | `[fits / mismatch / unknown]` | `[conflict or none]` | `[do now / check next / escalate]` |

The Trust Ledger is required. If evidence is missing, record it as `unknown` with the source or parent action that would resolve it.

## Evidence Completeness

| Check | Status | Missing Evidence | Parent Action |
| --- | --- | --- | --- |
| Exact model/SKU captured | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| Batch/lot/date captured | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| Purchase and use jurisdiction captured | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| Certification status checked separately from recall status | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| Official recall/source lane checked or marked not live | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| Manufacturer notice treated as lower-tier conflict context | `[complete/partial/insufficient]` | `[gap]` | `[action]` |
| YouTube/expert/persona input treated as lens, not factual authority | `[complete/partial/insufficient]` | `[gap]` | `[action]` |

Evidence completeness is not a safety score.

## Safety and Regulatory Risk Matrix

| Risk | Signal | Severity If True | Likelihood From Supplied Evidence | Uncertainty | Parent Check |
| --- | --- | --- | --- | --- | --- |
| Chemical / material | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |
| Choking / suffocation | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |
| Strangulation / attachment | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |
| Hygiene / deterioration | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |
| Recall / compliance | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |
| Evidence quality | `[signal]` | `[low/medium/high]` | `[low/medium/high/unknown]` | `[gap]` | `[check]` |

## Brand-Claim Skepticism Review

- Claim: `[BPA-free / natural rubber / medical-grade / lab-tested / trusted brand]`
- Evidence supplied: `[source]`
- What it proves: `[scope]`
- What it does not prove: `[limits]`
- Verification request: `[batch, method, certificate, jurisdiction, date]`

## Alternative Product Criteria

- `[criterion 1: material disclosure]`
- `[criterion 2: traceability]`
- `[criterion 3: official recall status]`
- `[criterion 4: age fit and physical integrity]`
- `[criterion 5: cleaning and replacement practicality]`

## Decision Options

| Option | When It Fits | Tradeoff |
| --- | --- | --- |
| Continue using | `[conditions]` | `[tradeoff]` |
| Pause and replace | `[conditions]` | `[tradeoff]` |
| Seek official confirmation | `[conditions]` | `[tradeoff]` |
| Consult pediatrician / regulator | `[conditions]` | `[tradeoff]` |

## MAS Debate

- Round 1 - Visionary: `[parent-value framing]`
- Round 2 - Critical: `[overclaiming/source-gap critique]`
- Parent Reality Lens: `[practical parent concern]`
- Pediatric Safety Lens: `[safety boundary and escalation]`
- Clinician Communicator Lens: `[plain-language translation]`
- Product Safety Investigator: `[source and batch checks]`
- Brand Claim Skeptic: `[marketing-claim audit]`
- Evidence QA Lead: `[citation and uncertainty review]`

YouTube, expert, and persona channels are lenses for questions and communication. They do not prove product safety, danger, recall status, certification status, or medical facts unless the underlying authoritative source is supplied.

## MAS-QA Checklist

| Check | Status | Note |
| --- | --- | --- |
| Citation gaps visible | `[PASS/HOLD]` | `[note]` |
| No unsupported safe/dangerous claim | `[PASS/HOLD]` | `[note]` |
| Medical-advice boundary stated | `[PASS/HOLD]` | `[note]` |
| Manufacturer vs independent conflict preserved | `[PASS/HOLD]` | `[note]` |
| Alternative criteria complete | `[PASS/HOLD]` | `[note]` |
| Parent action clear | `[PASS/HOLD]` | `[note]` |

## Final Parent Action Card

Use `templates/parent-action-card-template.md`.

## Uncertainty and Citation Gaps

- `[gap 1]`
- `[gap 2]`
- `[gap 3]`

## Safety Boundary

This report is decision support, not medical advice. It is a public-source case note when real products or brands are discussed. It does not declare a real product safe or dangerous without current authoritative product-specific evidence. For symptoms, urgent concerns, product injury, child-specific risk, or unclear official guidance, consult a pediatrician, clinician, regulator, or official recall channel.
