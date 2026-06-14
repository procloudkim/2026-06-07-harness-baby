# Codex CLI Usage Handoff

## Purpose

This repository ships a Codex CLI plugin package, not an app. Use this handoff to validate the package, locate the repo-local marketplace entry, generate the Korean demo prompt packet, and run the BabyGear Risk Radar workflow in a Codex CLI session with the plugin enabled.

## One-Command Handoff

From the repository root in PowerShell 7:

```powershell
pwsh -NoProfile -File .\scripts\Show-CodexPluginUse.ps1
```

Expected fields include:

- `Status`: `READY`
- `PluginName`: `babygear-risk-radar`
- `MarketplaceFile`: `.agents/plugins/marketplace.json`
- `PluginManifest`: `.codex-plugin/plugin.json`
- `SkillFile`: `skills/babygear-risk-radar/SKILL.md`
- `PromptPacket`: `examples/korean-demo-prompt.md`
- `KoreanMASRounds`: `docs/KOREAN_MAS_ROUNDS.md`
- `SourceFreshnessLog`: `docs/SOURCE_FRESHNESS_LOG.md`

## Validation

Run:

```powershell
pwsh -NoProfile -File .\scripts\validate-plugin.ps1
pwsh -NoProfile -File .\scripts\Test-ContentSafety.ps1
pwsh -NoProfile -File .\scripts\Show-SubmissionSummary.ps1
```

Expected status:

```text
PASS / READY
```

## Generate The Korean Prompt Packet

Run:

```powershell
pwsh -NoProfile -File .\scripts\New-BabyGearDemoPrompt.ps1
```

This regenerates:

```text
examples/korean-demo-prompt.md
```

The root validator compares the generated prompt with the checked-in prompt packet, so drift is caught.

## Use In Codex CLI

1. Enable or install `babygear-risk-radar` from the repo-local marketplace:

```text
.agents/plugins/marketplace.json
```

2. Confirm the plugin manifest and skill are present:

```text
.codex-plugin/plugin.json
skills/babygear-risk-radar/SKILL.md
```

3. Paste the prompt packet into Codex CLI:

```text
examples/korean-demo-prompt.md
```

4. The expected answer shape is:

- Product and usage context.
- Parent concern summary.
- MECE evidence map.
- Authority source ladder.
- Evidence tier table.
- Safety and regulatory risk matrix.
- Brand-claim skepticism review.
- Alternative product criteria.
- Decision options.
- Odd/even MAS debate rounds.
- MAS-QA checklist.
- Final parent action card.
- Uncertainty and citation gaps.

## Korean Demo Assets

| Asset | Path |
| --- | --- |
| Korean prompt packet | `examples/korean-demo-prompt.md` |
| Korean plugin-run output example | `examples/korean-plugin-run-output.md` |
| Korean mock page | `mockups/korean-parent-risk-radar.html` |
| Korean MAS rounds | `docs/KOREAN_MAS_ROUNDS.md` |
| Source freshness log | `docs/SOURCE_FRESHNESS_LOG.md` |

## Safety Boundary

- No app server is required.
- No browser automation is required.
- No crawler is included.
- No external API call is required.
- No affiliate recommendation is included.
- This is decision support, not medical advice.
- Do not claim a real baby product is medically safe or unsafe without current authoritative evidence.
