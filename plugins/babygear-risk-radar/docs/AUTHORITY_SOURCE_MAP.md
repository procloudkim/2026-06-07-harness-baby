# Authority Source Map

This file records the official-source hierarchy used by the BabyGear Risk Radar skill. It is a static source map for the plugin package, not a live recall lookup.

## Source Priority

| Tier | Source Type | Use In The Plugin | Example Sources |
| --- | --- | --- | --- |
| 1 | Official product-safety regulator, legal requirement, certification portal, or recall portal | Physical hazard, recall, certification, tracking label, jurisdiction, and reporting checks. | CPSC pacifier guidance, eCFR 16 CFR Part 1511, CPSC recalls, SaferProducts.gov, SafetyKorea/KATS/KC, KIPS, Food Safety Korea/MFDS, MFDS open-data recall APIs, Imported Food Information Maru. |
| 2 | Pediatric or clinician society guidance | Parent-facing use context, safe-use cautions, and clinician escalation boundaries. | American Academy of Pediatrics / HealthyChildren pacifier safety. |
| 3 | U.S. food-contact or environmental health agency | BPA and chemical-exposure context, separated from pacifier-specific proof. | FDA BPA food-contact page, NIEHS BPA page. |
| 4 | Manufacturer primary material | Brand claims, certificates, batch explanations, product support statements. | Manufacturer FAQ, test response, batch-specific documentation. |
| 5 | Independent consumer test or lab report | Signal for further investigation, only as strong as methods and batch traceability. | dTest-style consumer testing, if the primary report is available. |
| 6 | Journalism, retail, forum, influencer, anecdote, ranking metrics, sales order, or social proof | Context and parent concern intake; never enough alone for safety conclusions, channel decisions, or product-level replacement decisions. | News articles, parent observations, ranking snapshots, and channel anecdotes. |

## Trust Ledger Contract

Every BabyGear Risk Radar or ParentPick Guard report should include a `Trust Ledger` artifact. It records what each source proves, what it cannot prove, and how that affects parent action. This is separate from an evidence-tier table because a high-tier source can still have a narrow proof boundary.

Required Trust Ledger fields:

- Claim type: `verified-fact`, `source-reported-claim`, `inference`, `unknown`, or `parent-action`.
- Evidence item.
- Source tier and source lane.
- What it proves.
- What it cannot prove.
- Time validity.
- Batch applicability.
- Jurisdiction fit.
- Conflict edges.
- Parent action impact.

Evidence completeness is a checklist/status gate, not a safety score. A report must not turn missing evidence into a numeric rating or a safe/dangerous verdict.

## Product Identity Requirements

Before applying a source lane to a real product, collect or mark unknown:

- Exact product name, category, model, SKU, certification number, registration number, or support-page scope.
- Batch, lot, date code, manufacturing date, expiration date, and packaging/label reference when available.
- Purchase jurisdiction, use jurisdiction, seller channel, import status, and purchase date.
- Intended infant age/stage and actual usage context.
- Certification status and recall status as separate evidence fields.

Proof boundary: certification scope/date/model is not live recall status. A static certification record does not prove that a product has no later recall, and a recall record for one model or batch does not decide another model or batch.

## Korean Official Source Lanes

Use these lanes for Korean purchases, Korean-language parent reports, KC/KATS certification questions, food/formula/baby-food questions, imported-food questions, or Korea-specific jurisdiction conflicts.

| Lane ID | Source Lane | Use In The Plugin | Proof Boundary |
| --- | --- | --- | --- |
| `safetykorea-kc` | SafetyKorea / KATS / KC | Certification search, KC/safety-confirmation context, Korean product-safety recall checks, and category-level product-safety standards. | Proves only the matched certification or recall record scope/date/model. It is not live recall status unless checked in the active session. |
| `kips` | Korean Institute of Product Safety (KIPS) | Product accident reporting, illegal/defective product reports, recall-implementation context, certification complaints, and product-risk assessment context. | Supports follow-up and conflict context within KIPS portal boundaries; it does not replace official record matching in SafetyKorea/KATS/KC or MFDS lanes. |
| `mfds-food-recall` | Food Safety Korea / MFDS recall and sales-suspension records | Domestic food, formula, baby food, health-functional food, and food-contact recall/sales-suspension checks. | Applies only to the matched product, business, date, lot, barcode, and food classification. |
| `mfds-open-data` | MFDS open-data recall APIs | Machine-checkable recall/sales-suspension records when the workflow explicitly performs an official API or dataset lookup. | API records prove only the returned fields at query time; static docs are not live API results. |
| `imported-food-maru` | Imported Food Information Maru | Imported food/formula, food utensils, containers, packaging, importer, foreign facility, and import recall context. | Applies only to imported-food records and matched product/importer identifiers. |
| `manufacturer-notice` | Manufacturer notice, FAQ, support page, certificate, or support response | Brand response, remedy, batch explanation, and lower-tier conflict context. | Does not outrank official regulator, certification, or recall records. |

Manufacturer notices are useful for remedies and batch-specific support, but they are lower-tier conflict context when an official regulator, certification, or recall record conflicts with them.

## Official Sources Checked In This Session

| Source | URL | How BabyGear Risk Radar Should Use It |
| --- | --- | --- |
| CPSC pacifier business guidance | https://www.cpsc.gov/Business--Manufacturing/Business-Education/Business-Guidance/Pacifiers | Treat as high-priority U.S. regulator context for pacifier physical safety, certification, strings/cords/attachments, lead/phthalate/nitrosamine/heavy-element requirements, and tracking labels. |
| eCFR 16 CFR Part 1511 | https://www.ecfr.gov/current/title-16/chapter-II/subchapter-C/part-1511 | Treat as the current online CFR text for pacifier guard/shield, structural integrity, attachment, and labeling requirements. |
| CPSC recalls | https://www.cpsc.gov/Recalls | Use as an official U.S. recall and product-safety warning check when a product name, model, or batch is known. |
| SaferProducts.gov | https://www.saferproducts.gov/ | Use as a public CPSC incident-report search/reporting channel, with caution that public reports may need verification. |
| AAP / HealthyChildren pacifier safety | https://www.healthychildren.org/English/safety-prevention/at-home/Pages/Pacifier-safety.aspx?form=HealthyChildren | Use for parent-facing pacifier safety cautions: one-piece construction, shield size/ventilation, no tying to crib/neck/hand, inspection for deterioration, and pediatrician escalation. |
| FDA BPA food-contact application page | https://www.fda.gov/newsevents/publichealthfocus/ucm064437.htm | Use for U.S. FDA BPA context in food-contact materials; do not treat it as direct proof that a pacifier is safe or unsafe. |
| NIEHS BPA page | https://www.niehs.nih.gov/health/topics/agents/sya-bpa | Use for environmental-health context: exposure routes, why parents may be concerned, and uncertainty around infant/child vulnerability. |
| SafetyKorea / KATS product-safety portal | https://www.safetykorea.kr/ | Use for Korean product certification, safety-confirmation, product-safety recall, and KC context when identifiers and Korean jurisdiction are relevant. |
| KATS product safety policy | https://www.kats.go.kr/en/content.do?cmsid=534 | Use for Korea product-safety certification and control-system context; do not treat policy context as product-specific recall status. |
| KIPS | https://kips.kr/ | Use for Korean product-safety reporting, recall-implementation, illegal/defective product, certification complaint, and follow-up context. |
| Food Safety Korea recall/sales-suspension | https://www.foodsafetykorea.go.kr/portal/fooddanger/suspension.do?menu_grp=MENU_NEW02&menu_no=4408 | Use for Korean food, formula, baby-food, and food-related recall/sales-suspension checks when a product can be matched. |
| MFDS food recall open-data API information | https://www.foodsafetykorea.go.kr/api/openApiInfo.do?menu_grp=MENU_GRP31&menu_no=661&show_cnt=10&start_idx=1&svc_no=I0490&svc_type_cd=API_TYPE06 | Use only when an official API/dataset lookup is explicitly performed and logged; static docs do not count as a returned API record. |
| Imported Food Information Maru | https://impfood.mfds.go.kr/ | Use for imported food/formula, import record, importer, and imported-food recall context. |
| Platform ranking and sales metadata | https://www.coupang.com/np/bestseller · https://join.shopping.naver.com/faq/list.nhn?catgCd=H00015 | Treat as a demand or promotion signal only; ranking and sales order are not safety, recall, or fit proof for this model, batch, and child context. |
| Creator channels and social test narratives | https://www.youtube.com/ | Use creator channels only as communication or practical-method lenses unless linked primary reports and batch-matched methods are provided. |

## Decision Rules

- If an official recall applies to the exact product/model/batch, surface it before brand claims or news coverage.
- If a manufacturer disputes an independent test, show both claims in separate evidence rows and ask what source would resolve the conflict.
- If a chemical concern is not product-specific, label it as context, not proof.
- If a parent asks for medical interpretation, route to pediatrician/clinician escalation instead of diagnosing.
- If a source is public reporting rather than primary evidence, mark it as a signal to investigate, not a verdict.
- If a product has an attachment, cord, chain, clip, lovey, or toy element, separate pacifier rules from accessory or toy requirements.
- If a Korean product has a KC, SafetyKorea, KATS, KIPS, MFDS, or Imported Food Information Maru source lane, record the lane in the Trust Ledger with its proof boundary.
- If the report is based on static repository docs, say it is not a live recall lookup and requires active-session official-source verification for current/latest claims.
- If a YouTube channel, expert channel, or persona is used, treat it as a reasoning lens only and never as factual authority for safety, recall, certification, or medical status.
- If evidence completeness is partial or insufficient, show the missing checks and parent actions instead of assigning a safety score.

## Purchase Decision Signal Ladder

For purchase timing questions, use this order:

1. Need/timing fit: whether the child and household context actually requires this item now.
2. Safety boundary: exact model, batch, recall status, manufacturer/official status checks.
3. Channel reliability: who sold the item, what return/AS path exists, and whether packaging/authenticity can be verified.
4. Price fairness: compare by unit price, replacement cost, and value signals only after steps 1-3 are bounded.
5. Ranking and social signals: treat as optional context to shortlist candidates, not as evidence for safety or correctness.

## Non-Claims

BabyGear Risk Radar must not claim that Philips, Avent, or any other real product is dangerous or safe without current authoritative product-specific evidence. The plugin supports structured reasoning under uncertainty, public-source case notes, and parent action planning. It does not provide medical advice, legal certification, live recall status, or a safety score.
