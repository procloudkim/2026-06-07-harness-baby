# Ranking Channel Decision Artifact

## Purpose

This artifact defines when ranking/recommendation channels should influence a purchase discussion in ParentPick Guard.
It is a decision-support artifact, not a safety verdict.

## Hard Rule

- Platform ranking, sales order, review aggregates, and influencer content are demand/context signals only.
- They are not direct evidence of:
  - safety, recall, or defect status;
  - child-model fit;
  - certification validity;
  - legal/seller authenticity for the specific unit.

## Minimum gates before using ranking channels

Before ranking channels can be used for shortlisting, the parent action must have evidence for:

1. Exact model/SKU and age/stage fit.
2. Lot/batch/date code or equivalent traceability boundary.
3. Purchase jurisdiction and seller channel.
4. Official check status (`SafetyKorea/KATS/KC`, `KIPS`, `MFDS`, `CPSC`, manufacturer lane) for the matched unit scope.
5. Return/AS policy and packaging authenticity review.

If any gate is missing, ranking channels are treated as **deprioritized context only**.

## Feasibility decision (do this in output)

- **Feasible now**: all gates passed and two or more candidates remain after official checks.
- **Feasible later**: one or more gates missing; defer ranking and return to evidence capture.
- **Do not use**: if official status conflicts with the ranking/media narrative; require lane confirmation first.

## Practical rule examples

- `판매량순` and `추천순` can be used to find candidate variants after safety gates, especially for:
  - logistics convenience,
  - comparable price band,
  - faster replacement flow.
- `개별 네이버 스토어` or direct seller paths should not be excluded by default, but they must pass channel reliability checks before purchase.
- Influencer experiments help generate inspection questions (e.g., cleaning workflow, age fit), not substitute for batch or official checks.

## Required output phrase

Include the phrase below in parent-facing outputs whenever channel inputs are used:

> "Ranking/media channels are used only as a constrained candidate shortlist signal; official identity and safety gates remain the decision condition."
