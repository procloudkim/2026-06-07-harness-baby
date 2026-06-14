# Demo Script

## Goal

Show that BabyGear Risk Radar is a Codex CLI plugin package, not an app, and that it helps Codex turn an uncertain baby-product safety controversy into a structured parent decision report.

The demo surface is the static README screenshot and sample prompt. No app server, deployment, browser automation, or external API is required.

The current demo must also show the Trust Ledger workflow: Product Identity Intake, Korean Official Source Lanes, Evidence Completeness, and the boundary that expert channels are lens-only. Real-brand examples are framed only as public-source case notes, not safe/dangerous product verdicts.
Ranking-channel feasibility is documented in `docs/RANKING_CHANNEL_DECISION_ARTIFACT.md`.

## Local Validation

```powershell
pwsh -NoProfile -File .\scripts\validate-plugin.ps1
```

Expected result:

```text
Status          : PASS
PluginName      : babygear-risk-radar
MarketplacePath : ./plugins/babygear-risk-radar
Screenshot      : ./assets/demo-screenshot.svg
SkillPath       : skills/babygear-risk-radar/SKILL.md
```

## Demo Prompt

```text
Use the babygear-risk-radar skill.

Evaluate this public-source case note:
A parent trusted a well-known pacifier brand because the product was marketed as BPA-free. Later reporting described a consumer-test finding that allegedly detected BPA in some pacifiers, while the manufacturer disputed the finding and cited additional testing. Produce a parent-friendly MECE report with evidence tiers, risk matrix, alternatives, MAS debate, MAS-QA, and a final parent action card.
```

## Expected Output Shape

- Product and usage context.
- Parent concern summary.
- MECE evidence map.
- Product Identity Intake.
- Trust Ledger.
- Korean Official Source Lanes, including SafetyKorea/KATS/KC and Food Safety Korea/MFDS.
- Evidence tier table.
- Evidence Completeness checklist/status, not a numeric safety score.
- Purchase Decision Board for need/timing, price fairness, channel reliability, ranking signal, and influencer/test signal interpretation.
- Safety and regulatory risk matrix.
- Ranking-channel feasibility decision (gating for 판매량순/추천순/리뷰/인플루언서 signals).
- Brand-claim skepticism review.
- Alternative selection criteria.
- MAS debate and MAS-QA checklist.
- Final parent action card.
- Uncertainty and citation gaps.
- Expert channel boundary: expert channels are lens-only and can shape questions, not factual claims.

Optional reusable scaffolds:

- `templates/babygear-mece-report-template.md`
- `templates/parent-action-card-template.md`

Korean plugin-run example:

- `examples/korean-plugin-run-output.md`

## Screenshot

![Demo screenshot](../assets/demo-screenshot.svg)

The screenshot should show the same core flow the skill produces: evidence, risk, alternatives, parent action, authority ladder, and MAS-QA PASS with uncertainty noted.

## ParentPick Guard Companion Demo

The required ParentPick Guard plugin package lives at `plugins/parentpick-guard/` and is listed in `.agents/plugins/marketplace.json` as `./plugins/parentpick-guard`.

```powershell
pwsh -NoProfile -File .\plugins\parentpick-guard\tools\Invoke-ParentPickGuard.ps1 `
  -InputPath .\plugins\parentpick-guard\examples\avent-pacifier-case.json `
  -OutputPath .\plugins\parentpick-guard\generated\sample-report.html
pwsh -NoProfile -File .\plugins\parentpick-guard\scripts\Test-ParentPickGuard.ps1
```

Expected result: `Status = PASS`, with `plugins/parentpick-guard/generated/sample-report.html` and `plugins/parentpick-guard/assets/demo-screenshot.png` present.
