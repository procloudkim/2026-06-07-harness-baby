# BabyGear Risk Radar Codex Plugin

BabyGear Risk Radar is a Codex plugin that helps parents and builders evaluate baby-product safety claims using MECE evidence mapping, risk reasoning, brand-claim skepticism, alternative criteria, and MAS-QA. It was built for a 90-minute mini-Ralphthon after the Philips Avent pacifier BPA controversy showed that trusted-brand claims, consumer-test reports, manufacturer responses, and regulatory context can conflict in a real purchase decision.

![Demo screenshot](./assets/demo-screenshot.svg)

The screenshot is a static demo of the plugin workflow, not an app UI. It shows how Codex should separate evidence, risk, alternatives, parent action, official source hierarchy, and MAS-QA.

## What Problem It Solves

Parents often have to decide before evidence is perfectly resolved. A famous brand, a "BPA-free" claim, a public article, a manufacturer response, and regulator guidance may all point in different directions. This plugin makes Codex separate those claims instead of collapsing them into fear or false certainty.

Korean quickstart for handoff and judging: `docs/KOREAN_QUICKSTART.md`.

Korean mock page generated from the plugin workflow: `mockups/korean-parent-risk-radar.html`.

Korean plugin-run output example: `examples/korean-plugin-run-output.md`.

Korean MAS debate guide and official-source guardrails: `docs/KOREAN_MAS_ROUNDS.md`.

Official source freshness log for Korean demo cases: `docs/SOURCE_FRESHNESS_LOG.md`.

Codex CLI usage handoff: `docs/CODEX_CLI_USAGE.md`.

## Plugin Structure

```text
.
├── .codex-plugin/plugin.json
├── skills/babygear-risk-radar/SKILL.md
├── .agents/plugins/marketplace.json
├── assets/demo-screenshot.svg
├── examples/avent-pacifier-risk-brief.md
├── examples/korean-demo-prompt.md
├── examples/korean-plugin-run-output.md
├── examples/sample-output.md
├── scripts/validate-plugin.ps1
├── docs/AUTHORITY_SOURCE_MAP.md
├── docs/MAS_ROUNDS.md
├── docs/KOREAN_MAS_ROUNDS.md
├── docs/SOURCE_FRESHNESS_LOG.md
├── docs/CODEX_CLI_USAGE.md
├── docs/OPERATION_NOTES.md
├── docs/SUBMISSION_CHECKLIST.md
├── docs/KOREAN_QUICKSTART.md
├── mockups/korean-parent-risk-radar.html
├── templates/babygear-mece-report-template.md
├── templates/parent-action-card-template.md
├── scripts/New-BabyGearDemoPrompt.ps1
├── scripts/Show-SubmissionSummary.ps1
├── reports/MAS_QA_REPORT.md
└── reports/FINAL_REPORT.md
```

## Install From Local Marketplace

The repository-scoped marketplace points to the installable plugin folder:

```json
{
  "name": "babygear-risk-radar",
  "source": {
    "source": "local",
    "path": "./plugins/babygear-risk-radar"
  }
}
```

In a Codex environment that supports repo marketplaces, install or enable the plugin from `.agents/plugins/marketplace.json`.

## Usage Prompt Examples

```text
Use BabyGear Risk Radar to evaluate this pacifier safety concern.
```

```text
Create a MECE evidence map and parent action card for this baby product.
```

```text
Run MAS-QA on these baby-product safety claims and separate manufacturer claims from regulator guidance.
```

Generate the Korean demo prompt packet:

```powershell
pwsh -NoProfile -File .\scripts\New-BabyGearDemoPrompt.ps1
```

## Authority Source Map

The skill now uses a documented source ladder in `docs/AUTHORITY_SOURCE_MAP.md`. It prioritizes official product-safety and health sources such as CPSC/eCFR for pacifier physical requirements, CPSC recalls and SaferProducts.gov for product-specific signals, AAP/HealthyChildren for parent-use cautions, and FDA/NIEHS for BPA context. Manufacturer claims, consumer tests, journalism, and anecdotes are handled as lower or more limited evidence tiers.

`docs/MAS_ROUNDS.md` records the MAS debate discipline: odd rounds are visionary and parent-value oriented; even rounds are critical and check for overclaiming, source gaps, medical boundaries, and false certainty.

`docs/KOREAN_MAS_ROUNDS.md` applies the same odd/even MAS discipline in Korean and adds official-source guardrails for Philips Avent, user-provided YouTube input, Philips monitor replacement context, Fisher-Price CPSC recall context, AAP Safe Sleep, CDC Safe Sleep, and CPSC infant sleep product guidance.

`docs/SOURCE_FRESHNESS_LOG.md` records the 2026-06-07 KST current-session official source checks behind those Korean demo guardrails.

`docs/CODEX_CLI_USAGE.md` and `scripts/Show-CodexPluginUse.ps1` provide the shortest local path from validation to prompt generation to Codex CLI plugin use.

## Trust And Source-Lane Workflow

The current workflow requires four explicit report surfaces before a parent action is summarized:

- `Product Identity Intake`: exact model, batch or lot, jurisdiction, purchase context, certification status, and recall status stay separate.
- `Trust Ledger`: each claim records its source lane, what it proves, what it cannot prove, time validity, batch applicability, jurisdiction fit, conflicts, and parent action impact.
- `Korean Official Source Lanes`: Korean checks route to SafetyKorea/KATS/KC, KIPS, Food Safety Korea/MFDS, MFDS open-data, Imported Food Information Maru, or manufacturer notices only within each lane's proof boundary.
- `Evidence Completeness`: missing identity, batch, source-lane, and conflict-resolution checks become parent actions. It is not a numeric safety score.

Static examples are public-source case notes, not live recall lookups. YouTube and expert channels are lens-only: they can shape questions and communication, but they do not prove recall status, certification status, product defect, chemical findings, or medical risk without underlying authoritative evidence.

## Templates

Reusable Markdown scaffolds live in `templates/`:

- `templates/babygear-mece-report-template.md`
- `templates/parent-action-card-template.md`

They are optional aids for Codex output consistency and do not add a runtime dependency.

## Validation

Run from the repository root in PowerShell 7:

```powershell
pwsh -NoProfile -File .\scripts\validate-plugin.ps1
```

Adjacent regression check:

```powershell
pwsh -NoProfile -File .\plugins\parentpick-guard\scripts\Test-ParentPickGuard.ps1
```

## ParentPick Guard Companion Plugin

This repository also contains the required ParentPick Guard Codex Plugin package under `plugins/parentpick-guard/`. It includes its own manifest, skill, PowerShell wrapper, JSON-to-HTML generator, templates, example input, generated sample report, PNG screenshot asset, and verifier.

Run the ParentPick Guard sample:

```powershell
pwsh -NoProfile -File .\plugins\parentpick-guard\tools\Invoke-ParentPickGuard.ps1 `
  -InputPath .\plugins\parentpick-guard\examples\avent-pacifier-case.json `
  -OutputPath .\plugins\parentpick-guard\generated\sample-report.html
pwsh -NoProfile -File .\plugins\parentpick-guard\scripts\Test-ParentPickGuard.ps1
```

The repo-local marketplace includes both `babygear-risk-radar` and `parentpick-guard`; BabyGear Risk Radar is exposed from `./plugins/babygear-risk-radar`, and ParentPick Guard is exposed from `./plugins/parentpick-guard`.

Submission summary:

```powershell
pwsh -NoProfile -File .\scripts\Show-SubmissionSummary.ps1
```

Codex CLI usage handoff:

```powershell
pwsh -NoProfile -File .\scripts\Show-CodexPluginUse.ps1
```

Content safety audit:

```powershell
pwsh -NoProfile -File .\scripts\Test-ContentSafety.ps1
```

## GitHub Submission URL

https://github.com/procloudkim/2026-06-07-harness-baby

Preferred target repository name was `babygear-risk-radar-codex-plugin`. The local machine does not have GitHub CLI (`gh`) installed, so a new repository could not be created automatically. The committed submission was pushed to the user-provided public origin above.

## Known Limitations

- This package has no hooks, MCP server, app connector, backend, telemetry, or external API dependency.
- The demo case is a public-source case note, not a live recall lookup.
- It does not scrape YouTube or medical websites.
- It does not recommend affiliate products.
- It cannot determine product safety without current authoritative evidence from the user or official sources.

## Safety Disclaimer

BabyGear Risk Radar is decision support, not medical advice. For symptoms, urgent concerns, recalls, product breakage, or uncertainty involving a newborn or infant, consult a pediatrician, clinician, regulator, or official recall channel.

## Privacy

The plugin package stores no user data and ships no telemetry. Local examples and reports are static repository artifacts.

## Terms

Use this package as a local Codex workflow aid. It does not replace professional medical, legal, regulatory, or product-safety advice.
