# Repository Systemization

Last reviewed: 2026-06-14 KST

## Current Git State

- Mode: `STATUS`; no commit, rebase, reset, push, or staging was performed.
- Branch: `main`
- Upstream: `origin/main`
- HEAD: `9099a27` (`docs: add official source freshness log`)
- HEAD relation: `HEAD` is at the merge-base with `origin/main`; committed history is not ahead of upstream.
- Staged changes: none.
- Working tree: dirty.

## Repository Surfaces

| Surface | Purpose | Primary files |
| --- | --- | --- |
| Root BabyGear plugin | Public Ralphthon submission package | `.codex-plugin/plugin.json`, `skills/babygear-risk-radar/SKILL.md`, `README.md` |
| ParentPick companion plugin | Required nested plugin and deterministic HTML generator | `plugins/parentpick-guard/`, `plugins/parentpick-guard/tools/Invoke-ParentPickGuard.ps1` |
| Repo-local marketplace | Local installation entry points for both plugins | `.agents/plugins/marketplace.json` |
| Korean demo handoff | Judge-facing Korean demo, prompt, MAS, and source-freshness flow | `docs/KOREAN_QUICKSTART.md`, `examples/korean-demo-prompt.md`, `docs/KOREAN_MAS_ROUNDS.md`, `docs/SOURCE_FRESHNESS_LOG.md` |
| Codex CLI usage handoff | One-command path from validation to Codex CLI use | `docs/CODEX_CLI_USAGE.md`, `scripts/Show-CodexPluginUse.ps1` |
| Verification | Repeatable local checks | `scripts/validate-plugin.ps1`, `scripts/Test-ContentSafety.ps1`, `scripts/Assert-WorktreePolicy.ps1`, `plugins/parentpick-guard/scripts/Test-ParentPickGuard.ps1` |
| Research and execution ledger | Audit trail, not runtime surface | `research/`, tracked `.omo/ulw-loop/evidence/`, tracked `.omo/ulw-loop/fixtures/` |
| Local agent runtime state | Per-run OMO state that should not become submission surface | `.omo/boulder.json`, `.omo/plans/`, `.omo/start-work/`, `.omo/ultraresearch/`, `.omo/ulw-loop/*/` |

## Current Working-Tree Groups

These are atomic commit candidates if a commit is explicitly requested later. Keep unrelated optional material out of the plugin commits.

| Group | Suggested message | Files |
| --- | --- | --- |
| ParentPick marketplace hardening | `test: enforce parentpick marketplace entry` | `.agents/plugins/marketplace.json`, `plugins/parentpick-guard/scripts/Test-ParentPickGuard.ps1`, `PLANS.md`, `docs/DECISIONS.md`, `docs/RUN_LOG.md`, `research/experiments/2026-06-07-parentpick-guard.md` |
| Codex CLI handoff | `docs: add codex cli usage handoff` | `docs/CODEX_CLI_USAGE.md`, `scripts/Show-CodexPluginUse.ps1`, `scripts/Show-SubmissionSummary.ps1`, `scripts/validate-plugin.ps1`, `README.md`, `docs/FINAL_REPORT.md`, `reports/FINAL_REPORT.md`, `docs/KOREAN_QUICKSTART.md`, `docs/SUBMISSION_CHECKLIST.md` |
| ParentPick demo docs | Usually fold into the hardening or handoff commit depending on staged hunks | `docs/DEMO_SCRIPT.md`, relevant README/report hunks |
| Worktree hygiene gate | `chore: add worktree policy gate` | `.gitignore`, `scripts/Assert-WorktreePolicy.ps1`, `docs/REPO_SYSTEMIZATION.md`, `docs/DECISIONS.md`, `docs/RUN_LOG.md` |
| Ultraresearch audit | Local-only by default; copy durable findings into `research/` before committing | `.omo/ultraresearch/` |
| ULW process state | Usually local-only process state; the worktree policy allows these tracked changes in strict mode | `.omo/ulw-loop/*/goals.json`, `.omo/ulw-loop/*/ledger.jsonl` |
| Retrospective note | Keep separate from plugin delivery | `linkedin-retrospective.txt` |
| This systemization note | `docs: add repository systemization note` or fold into handoff docs | `docs/REPO_SYSTEMIZATION.md` |

## Verification Matrix

Run from the repository root in PowerShell 7.

| Command | Purpose | Expected result |
| --- | --- | --- |
| `pwsh -NoProfile -File .\scripts\validate-plugin.ps1` | Root BabyGear package, docs, prompt parity, handoff script | `Status : PASS` |
| `pwsh -NoProfile -File .\plugins\parentpick-guard\scripts\Test-ParentPickGuard.ps1` | Nested ParentPick package, generator, screenshot, marketplace entry, malformed inputs | `Status : PASS` |
| `pwsh -NoProfile -File .\scripts\Test-ContentSafety.ps1` | Static safety scan for prohibited content patterns | `Status : PASS` |
| `pwsh -NoProfile -File .\scripts\Show-SubmissionSummary.ps1` | Submission summary and current git metadata | `Status : READY` |
| `pwsh -NoProfile -File .\scripts\Show-CodexPluginUse.ps1` | One-command Codex CLI usage handoff | `Status : READY` |
| `pwsh -NoProfile -File .\scripts\Assert-WorktreePolicy.ps1 -RequireTrackedClean` | Submission-facing dirty-worktree gate | `Status: PASS` only when no unexpected tracked or untracked paths remain; `.omo/ulw-loop/*/goals.json` and `ledger.jsonl` are classified as allowed process-state changes |

## Commit Discipline

- Do not commit from this document alone; follow the current user instruction.
- If committing later, stage by path or hunk and keep each group independently revertible.
- Run `scripts\Assert-WorktreePolicy.ps1 -RequireTrackedClean` before the final commit set; a BLOCKED result is expected while commit groups remain unresolved.
- Recent history uses Conventional Commit style: `docs:`, `feat:`, `test:`, `chore:`.
- Do not include `linkedin-retrospective.txt` in plugin-delivery commits unless the user explicitly wants the retrospective tracked.
- Do not rewrite `main`; it tracks `origin/main` and the current request did not ask for rebase.

## Known Open Items

- The working tree contains validated but uncommitted Codex CLI handoff and ParentPick marketplace-hardening changes.
- `.omo/ulw-loop/.../goals.json` still records G022 criteria as pending even though the handoff files validate locally.
- The worktree policy gate currently blocks unclassified untracked files until they are committed, ignored, or removed: `docs/CODEX_CLI_USAGE.md`, `docs/REPO_SYSTEMIZATION.md`, `linkedin-retrospective.txt`, `scripts/Assert-WorktreePolicy.ps1`, and `scripts/Show-CodexPluginUse.ps1`.
- `.omo/ultraresearch/` is now local-only by default; durable research findings should be promoted into `research/` before commit.
