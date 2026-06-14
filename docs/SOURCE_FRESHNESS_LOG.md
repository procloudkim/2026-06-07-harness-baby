# Source Freshness Log

## Scope

This log records official-source checks performed during the 2026-06-07 KST Codex session for the Korean BabyGear Risk Radar demo assets. It is not a live recall lookup, crawler, medical opinion, or product-safety certification.

Use it to understand which official URLs the static plugin package was aligned to before submission. For a real parent decision, Codex should re-check the relevant official source in the active session.

The 2026-06-14 KST update adds Korean official source lanes for workflow governance. These entries confirm where the workflow should route a check; they do not certify any specific product, batch, lot, model, or recall status.

## Verification Summary

| Source | Checked in session | Evidence tier | Demo use | Boundary |
| --- | --- | --- | --- | --- |
| Philips Avent pacifier BPA FAQ | 2026-06-07 KST | Manufacturer primary statement | Philips Avent BPA case-1 conflict map | Treat as manufacturer response, not independent proof. |
| Philips Avent BPA/BPS FAQ | 2026-06-07 KST | Manufacturer primary statement | Brand-claim skepticism for BPA/BPS-free wording | Ask for product, model, lot, jurisdiction, and test method when deciding. |
| Philips Avent monitor replacement page | 2026-06-07 KST | Manufacturer recall/support page | Philips Avent monitor case-3 hazard-class separation | Do not mix monitor replacement issues with pacifier chemical concerns. |
| CPSC Rock 'n Play recall page | 2026-06-07 KST | U.S. official recall | Fisher-Price case-4 official recall context | Product-specific recall context, not a universal brand verdict. |
| CPSC Snuga Swing recall page | 2026-06-07 KST | U.S. official recall | Fisher-Price case-4 sleep/swing risk context | Product-specific recall context, not a generic claim about all swings. |
| CPSC Infant Sleep Products FAQ | 2026-06-07 KST | U.S. regulator FAQ | Infant sleep product source ladder | Use for sleep-product classification and regulatory context. |
| AAP Safe Sleep page | 2026-06-07 KST | Pediatric society guidance | Parent-facing sleep safety anchors | Guidance context only; individual care questions go to a clinician. |
| CDC Safe Sleep page | 2026-06-07 KST | U.S. public-health guidance | Parent-facing safe sleep explanation | Supports safe-sleep education, not product certification. |
| SafetyKorea / KATS / KC source lane | 2026-06-14 KST | Korean official product-safety and certification lane | Korean source-lane map, product identity, KC/certification checks | Certification scope/date/model is not live recall status. Static docs are not a live lookup. |
| KIPS source lane | 2026-06-14 KST | Korean product-safety institute lane | Product accident, illegal/defective product, recall-implementation, certification complaint, and risk-context lane | Supports follow-up and conflict context; does not replace official record matching. |
| Food Safety Korea / MFDS recall lane | 2026-06-14 KST | Korean official food recall and sales-suspension lane | Food, formula, baby food, and food-contact recall/sales-suspension checks | Applies only to matched product, business, lot/date, and food classification. |
| MFDS open-data recall API lane | 2026-06-14 KST | Korean official open-data/API lane | Machine-checkable recall/sales-suspension checks when explicitly queried | API fields are evidence only at query time; static docs are not API results. |
| Imported Food Information Maru lane | 2026-06-14 KST | Korean imported-food information lane | Imported food/formula, importer, foreign-facility, and import recall context | Applies only to matched imported-food records and identifiers. |
| Manufacturer notices lane | 2026-06-14 KST | Manufacturer primary or support material | Batch support, remedy, FAQ, certificate, and conflict context | Lower-tier than regulator, certification, or recall records when sources conflict. |

## Source Notes

### Philips Avent BPA FAQ

- URL: https://www.usa.philips.com/c-f/XC000022169/i-ve-read-news-about-pacifiers-and-bpa-how-do-you-validate-philips-avent-pacifiers-are-bpa-free
- Observed page date: Published on 28 May 2026.
- Demo interpretation: manufacturer states its Philips Avent pacifier ranges are BPA-free and says additional DEKRA testing found no detectable BPA across the cited ranges.
- Plugin action: keep this separate from consumer-test reporting and require uncertainty/citation gaps.

### Philips Avent BPA/BPS FAQ

- URL: https://www.usa.philips.com/c-f/XC000001798/is-my-philips-avent-product-bpa-and-bps-free
- Observed page date: Published on 28 May 2026.
- Demo interpretation: manufacturer states Philips Avent food-contact product parts are BPA- and BPS-free and describes quality controls.
- Plugin action: classify as brand/manufacturer claim that needs product-specific confirmation when a parent asks about a concrete item.

### Philips Avent Monitor Replacement

- URL: https://www.usa.philips.com/c-w/support-home/recall/avent-digital-video-baby-monitors.html
- Observed page context: voluntary replacement action for specific Philips Avent digital video baby monitor models produced between January 2016 and January 2020.
- Demo interpretation: monitor replacement is a product support/recall-style hazard class.
- Plugin action: separate from pacifier BPA, choking, hygiene, or infant sleep-surface analysis.

### Fisher-Price Rock 'n Play CPSC Recall

- URL: https://www.cpsc.gov/Recalls/2023/Fisher-Price-Reannounces-Recall-of-4-7-Million-Rock-n-Play-Sleepers-At-Least-Eight-Deaths-Occurred-After-Recall
- Observed recall date: January 09, 2023.
- Observed product scope: all Rock 'n Play Sleeper models, about 4.7 million units.
- Demo interpretation: official recall context outranks brand trust, articles, and anecdotal claims.
- Plugin action: require model matching, remedy check, and official action path.

### Fisher-Price Snuga Swing CPSC Recall

- URL: https://www.cpsc.gov/Recalls/2025/Fisher-Price-Recalls-More-than-2-Million-Snuga-Infant-Swings-Due-to-Suffocation-Hazard-After-5-Deaths-Reported
- Observed recall date: October 10, 2024.
- Observed product scope: all Fisher-Price Snuga Swings listed by CPSC.
- Demo interpretation: official recall context for swing use and sleep-use warnings.
- Plugin action: separate awake-time product use, sleep-use risk, model identification, and remedy.

### CPSC Infant Sleep Products FAQ

- URL: https://www.cpsc.gov/FAQ/Infant-Sleep-Products
- Observed scope: regulation context for products marketed or intended as sleeping accommodation for infants up to 5 months old.
- Demo interpretation: classify sleep product claims and marketing language before comparing alternatives.
- Plugin action: do not treat a swing, rocker, monitor, carrier, or seating product as a safe sleep substitute.

### AAP Safe Sleep

- URL: https://www.aap.org/en/patient-care/safe-sleep/
- Observed page date: Last Updated 07/07/2025.
- Demo interpretation: parent-care context for back sleeping, own sleep space, firm flat mattress, fitted sheet, and removal of soft items.
- Plugin action: convert into parent action checks and escalation wording, not diagnosis.

### CDC Safe Sleep

- URL: https://www.cdc.gov/sudden-infant-death/sleep-safely/
- Observed page date: September 17, 2024.
- Demo interpretation: U.S. public-health support for AAP safe sleep recommendations.
- Plugin action: use as plain-language parent education context and cite uncertainty if the user's product or jurisdiction differs.

### Korean Source-Lane Update

These entries were added on 2026-06-14 KST as source-lane governance for Korean parent reports. They are not product-specific checks.

| Lane | URL | Plugin action |
| --- | --- | --- |
| SafetyKorea / KATS / KC | https://www.safetykorea.kr/ | Route Korean product certification, KC, safety-confirmation, and product-safety recall questions here when the exact model/certification identifiers are available. |
| KATS product safety | https://www.kats.go.kr/en/content.do?cmsid=534 | Use for Korean product-safety control-system context and category-level certification framing, not product-specific recall status. |
| KIPS | https://kips.kr/ | Route product accident, illegal/defective product, recall-implementation, certification complaint, and product-risk context here. |
| Food Safety Korea / MFDS recall | https://www.foodsafetykorea.go.kr/portal/fooddanger/suspension.do?menu_grp=MENU_NEW02&menu_no=4408 | Route Korean food, formula, baby-food, health-functional food, and food-contact recall/sales-suspension checks here. |
| MFDS open-data recall API | https://www.foodsafetykorea.go.kr/api/openApiInfo.do?menu_grp=MENU_GRP31&menu_no=661&show_cnt=10&start_idx=1&svc_no=I0490&svc_type_cd=API_TYPE06 | Use only when the workflow explicitly performs and logs an official API/dataset lookup. |
| Imported Food Information Maru | https://impfood.mfds.go.kr/ | Route imported food/formula, food utensil/container/packaging, importer, foreign-facility, and imported-food recall context here. |

Boundary: a certification record proves only the matched scope/date/model. Static documentation proves only that the lane exists in the workflow. Current/latest recall status requires an active-session official-source check with product identity, batch/lot/date code, and jurisdiction.

## Korean Demo Asset Linkage

This log supports:

- `docs/KOREAN_MAS_ROUNDS.md`
- `examples/korean-demo-prompt.md`
- `examples/korean-plugin-run-output.md`
- `mockups/korean-parent-risk-radar.html`

The plugin must still say:

- The output is decision support, not medical advice.
- YouTube input is unverified media input until corroborated.
- Official recall and manufacturer pages should be re-checked for a real product decision.
- No affiliate links or purchase recommendations are provided.
- Trust Ledger is a first-class report artifact.
- Evidence completeness is a checklist/status, not a safety score.
- Manufacturer notices are lower-tier conflict context when official regulator, certification, or recall records conflict.
