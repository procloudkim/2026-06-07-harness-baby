# Decisions

## 2026-06-07

### Static local generator

ParentPick Guard will use a PowerShell report generator and structured JSON examples. This avoids crawling, browser automation, paid APIs, and login requirements while still producing a runnable Codex Plugin artifact.

### Evidence wording

The sample uses real brand names only as public-source case notes. The generated report separates reported test findings, manufacturer responses, regulator guidance, and parent action options.

### Repository marketplace

The required repository-local `.agents/plugins/marketplace.json` remains the source of the plugin entry for the submission package.

### Validator fallback

The Codex plugin validator first exposed a missing `PyYAML` dependency in the base Python environment. To avoid mutating the user environment, validation used a temporary in-repo `.tmp-validator-deps` dependency path via `PYTHONPATH`, then removed that temporary path after `quick_validate.py` and `validate_plugin.py` passed. The PowerShell verifier remains the repeatable local check for required files, manifest URLs, skill metadata, marketplace entry, PowerShell syntax, generated HTML, PNG assets, malformed input handling, and documentation consistency.

### Report input hardening

Generated reports now allow only empty, `http`, or `https` source URLs. Unsupported schemes are rejected before HTML output is written so source rows cannot create unsafe links. Required list fields also must contain at least one usable non-null item, which prevents structurally present but empty evidence arrays from producing misleading reports.

Each non-null source row must also provide non-empty string `name`, `type`, `claim`, and `use` fields. `tier`, `date`, and `url` stay optional so the source map can represent incomplete citation metadata without falling back to anonymous or empty evidence rows.

### Evidence replay scope

The evidence replay verifier checks canonical PASS evidence across the initial delivery, evidence-harness hardening, URL/list hardening, and G005 wrapper hardening cycles. RED/diagnostic transcripts remain in `.omo` for audit history, but they are intentionally excluded from the replay PASS list.

### Wrapper-first local tool

The local tool entry point is `tools\Invoke-ParentPickGuard.ps1`. It delegates to `scripts\New-ParentPickReport.ps1`, which remains the generator implementation detail, and the main verifier now checks the wrapper output directly so documentation and executable behavior stay aligned.

### One-command Korean demo discoverability

`scripts\Show-SubmissionSummary.ps1` now reports both `KoreanMockPage` and `KoreanPluginOutput`. This keeps the Korean mock page and actual plugin-run example discoverable from the same PowerShell summary command judges can use for commit count, branch, GitHub URL, validator command, and core plugin paths.

### Prompt packet generator for actual plugin use

`scripts\New-BabyGearDemoPrompt.ps1` generates a Korean prompt packet that can be pasted into Codex CLI with the BabyGear Risk Radar plugin enabled. The tool is intentionally local, deterministic, and output-path bounded to the repository so it does not become an app, crawler, API client, or publisher. The validator executes it against a temporary repo-local path and removes `.codex-temp` when validation finishes.

### Prompt packet parity validation

The root validator now compares normalized output from `scripts\New-BabyGearDemoPrompt.ps1` with the checked-in `examples\korean-demo-prompt.md`. This prevents the static example from drifting away from the actual local PowerShell tool and gives judges one deterministic prompt packet for Korean plugin-use demonstrations.

### Korean MAS source guardrails

The BabyGear skill now points Korean outputs to `docs\KOREAN_MAS_ROUNDS.md` for odd/even MAS debate discipline and official-source hierarchy. The Korean guide treats Philips official pages, CPSC recall/infant-sleep guidance, AAP Safe Sleep, and CDC Safe Sleep as higher-tier sources, while user-provided YouTube input stays an unverified media signal until official or primary evidence is supplied.

### Source freshness log

`docs\SOURCE_FRESHNESS_LOG.md` records the 2026-06-07 KST current-session official-source checks that informed the Korean demo guardrails. It is deliberately a static audit trail, not a live recall lookup or crawler, so the plugin remains safe to install locally while still showing which official URLs and date boundaries shaped the demo cases.

## 2026-06-10

### ParentPick marketplace drift hardening

The repository-local marketplace now includes `parentpick-guard` with source path `./plugins/parentpick-guard`, while `babygear-risk-radar` is exposed through the installable mirror at `./plugins/babygear-risk-radar`. The ParentPick verifier now fails when that marketplace entry is missing, so future drift is caught by the documented PowerShell validation command.

## 2026-06-14

### T3 root validation contract

The root validator now checks the new trust workflow across the repository instead of relying only on ParentPick's plugin-local regression. It asserts ParentPick sample JSON fields for product identity, Trust Ledger rows, Korean source lanes, and evidence completeness checks; generated HTML sections for Product Identity Intake, Trust Ledger, Korean Official Source Lanes, static not-live-lookup wording, Food Safety Korea/MFDS, SafetyKorea/KATS/KC, MFDS open-data, Evidence Completeness, and lens-only persona evidence; and README/Korean quickstart/checklist discoverability.

### Static source lanes, not live lookup

Korean official source lanes are accepted as workflow routing metadata unless an active session performs and logs an official lookup. SafetyKorea/KATS/KC, KIPS, Food Safety Korea/MFDS, MFDS open-data, Imported Food Information Maru, and manufacturer notices each keep their own proof boundary so certification scope, recall status, food recall records, and manufacturer responses are not merged into a product verdict.

### Content safety remains verdict-averse

The content-safety scan blocks broader real-brand safe/dangerous phrasing and numeric safety score style output. The allowed wording is public-source case-note framing, explicit unknowns, evidence completeness as a checklist, and parent actions that point to official channels or clinicians without diagnosing or claiming a real product is safe or dangerous.

### Korean prompt generator parity repair

Root validation exposed that the Korean prompt generator was older than the checked-in prompt packet. The generator was updated to emit the existing Trust Ledger, product identity, Korean official source-lane, and expert-channel lens-only wording so parity validation preserves the newer workflow instead of weakening it.

### Context-mining drift guard for stale surfaces

The context-mining review found that Korean plugin output, the Korean mock page, Korean MAS guide, demo script, and final report copies lagged the Trust Ledger implementation. The fix keeps those surfaces concise but requires them to carry the same Product Identity Intake, Korean Official Source Lanes, Evidence Completeness, and expert channels are lens-only contract as the newer ParentPick surfaces.

The root validator is the drift guard for this phase. It now fails if any of the three Korean demo surfaces or the demo/final report surfaces omit those workflow terms, so future edits cannot leave the public demo narrative behind the implemented Trust Ledger workflow.

### Worktree hygiene policy

The repository now treats OMO session state as local runtime material unless a specific evidence file is promoted into a tracked audit surface. `.gitignore` uses granular OMO rules instead of ignoring the entire `.omo` directory: committed evidence and fixture paths remain visible, while `.omo/boulder.json`, `.omo/plans/`, `.omo/start-work/`, `.omo/ultraresearch/`, and per-run `.omo/ulw-loop/*/` session directories are ignored by default.

`scripts\Assert-WorktreePolicy.ps1` is the submission-facing dirty-worktree gate. In strict mode it permits tracked `.omo/ulw-loop/*/goals.json` and `ledger.jsonl` process-state changes but blocks other tracked or untracked paths until they are committed, intentionally ignored, or removed. This keeps local agent state from obscuring real submission changes.

A follow-up hygiene adjustment makes the Codex CLI handoff assets (`docs/CODEX_CLI_USAGE.md`, `scripts/Show-CodexPluginUse.ps1`, and `scripts/Assert-WorktreePolicy.ps1`) visible in the tracked worktree, while the local dynamic note `docs/REPO_SYSTEMIZATION.md` is now intentionally ignored. With this split, `Assert-WorktreePolicy.ps1` no longer fails on temporary untracked notes and focuses its blocker signal on actual tracked work deltas.

In the G022 cleanup pass, the strict gate was updated again to allow ULW evidence transcripts as local process artifacts. Added untracked allowlist entries for `.omo/ulw-loop/evidence/` and `.omo/ulw-loop/*/evidence/*` so transient QA evidence for final verification does not block dirty-worktree checks.

### G023 Purchase Decision Board integration

ParentPick Guard reports now include a `purchaseDecisionBoard` JSON object and a corresponding report section that records:

- need/timing fit,
- price fairness,
- channel reliability,
- ranking signal interpretation,
- influencer/test signal interpretation.

The board is treated as a decision-support layer. It must route direct purchase actions only after safety evidence gates (product identity, recall, and official-source checks) are bounded per model, lot, and jurisdiction.

### G024 Purchase Decision Board parity hardening

ParentPick Guard now enforces `purchaseDecisionBoard` end-to-end:

- `New-ParentPickReport.ps1` validates `purchaseDecisionBoard` and all five sub-dimensions (`needTiming`, `priceFairness`, `channelReliability`, `rankingSignals`, `influencerTestSignals`) before generation.
- `Test-ParentPickGuard.ps1` adds missing-field failures for the board (absence and blank mode) and checks sample parity to include the new `Purchase Decision Board` report section.
- `docs/DEMO_SCRIPT.md` includes the board in the ParentPick demo output-shape expectation.

This closes the parity gap where generation accepted board input but test coverage did not explicitly lock the output and malformed-board cases.

### G025 Ranking-channel decision gate for purchase prioritization

ParentPick Guard now defines a separate ranking-channel feasibility gate in `docs/RANKING_CHANNEL_DECISION_ARTIFACT.md`:

- Ranking metrics, sales order, "쿠팡 추천순/판매량순", and influencer/video channels are demand/context signals only.
- A parent may use them for shortlisting **only after** required gates pass:
  - exact model/lot/jurisdiction identified,
  - official recall/safety lane status logged,
  - seller authenticity, return/AS path, and packaging evidence captured.
- If any required gate is missing, ranking-based channel selection is deferred and evidence capture is treated as higher-priority action.
- The source map and generated report must keep ranking/media signals labeled as supporting context, never as safety proof or final purchase authority.

### G026 Codex CLI installable mirror

`babygear-risk-radar` now has an installable mirror under `plugins\babygear-risk-radar`, while the canonical root submission files remain in place. The repo-local marketplace points at `./plugins/babygear-risk-radar` because the current Codex CLI discovers marketplace plugins from plugin folders under the marketplace root. The root package and installable mirror use the same cachebuster version so local reinstall visibly refreshes the TUI/CLI cache.

### G027 Two-plugin review hardening

`babygear-risk-radar` remains the canonical parent-facing reasoning workflow, and `parentpick-guard` remains the structured local report generator/regression companion. Because BabyGear now has both a root package and an installable mirror, `scripts\validate-plugin.ps1` treats the mirror as a content-parity contract against root canonical files after normalizing line endings. ParentPick's screenshot generator also now enforces repository containment for report input, screenshot output, and generated brand assets so demo tooling cannot write outside the repository.
