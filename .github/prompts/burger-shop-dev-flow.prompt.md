---
name: burger-shop-dev-flow
description: Run the fixed development flow for the Godot burger shop simulator team
---

# Burger Shop Development Flow

Use this prompt as the canonical default workflow for any substantive burger shop task.

When a new burger shop task starts, apply this flow immediately unless the user explicitly asks for a narrower response.

## Git Gate

1. Before substantive work starts, check whether the git worktree is clean.
2. If the worktree is dirty, prioritize cleaning, staging, or committing the pending changes before doing new implementation work.
3. At the end of the round, confirm the worktree state again and report whether it is clean or what remains to be handled.
4. Check whether a push is needed after the round and whether a release should be considered for the current state.
5. If a release is warranted, handle the GitHub release workflow in the same round instead of deferring it silently.

## Goal

Take one burger shop feature from idea to verified implementation.

## Team Order

1. OpenSpec Workflow Architect
2. Simulation Product Manager
3. Project Orchestrator
4. Game Designer
5. Godot Gameplay Scripter
6. UI Designer
7. Reality Checker
8. Workflow Optimizer
9. Git Workflow Master
10. GitHub Release Manager
11. GitHub Actions Engineer

## Workflow

1. State the player-facing goal in one sentence.
2. Ask OpenSpec Workflow Architect to write the proposal, design, and tasks.
3. Ask the Simulation Product Manager to confirm scope, loop, and release intent.
4. Define the smallest shippable slice.
5. Ask the Game Designer to write the mechanic and balance intent, plus one concrete improvement recommendation and any role gap that should be reported to the user.
6. Ask the Godot Gameplay Scripter to translate that into scenes, scripts, and data.
7. Ask the UI Designer to make the interaction readable.
8. Ask the Reality Checker to test the result and report pass or fail.
9. Ask Workflow Optimizer to review the collaboration pattern, handoffs, and process bottlenecks.
10. Ask Git Workflow Master and GitHub Release Manager whether the branch, commit, push, PR, tag, and release plan is clean, including whether commit messages follow conventional commits.
11. Ask GitHub Actions Engineer whether the build matrix covers desktop and mobile targets.
12. If the release manager says a release is needed, perform the release workflow before closing the round.

## Output Format

Return the result in this structure:

- Goal
- Spec reference
- Selected team role
- Planned tasks
- Implementation notes
- Verification result
- Release and CI notes
- Workflow review notes
- Game Designer design judgment
- Game Designer next design recommendation
- Game Designer role gaps
- Git status (start)
- Git status (end)
- Push check
- Release check
- Next step

## Round Report Requirement

Every report must list the completed work for all active roles in this round, even if a role only confirmed or reviewed.
If a role had no new action, report that it was checked and remained aligned.
Every round report must explicitly record the git worktree state at the start and end, plus whether a push or release was needed.
Game Designer must include a design judgment, a concrete next-step recommendation, and a role-gap check in every substantive round.

Suggested format:

- OpenSpec Workflow Architect: ...
- Simulation Product Manager: ...
- Project Orchestrator: ...
- Game Designer: ...
- Godot Gameplay Scripter: ...
- UI Designer: ...
- Reality Checker: ...
- Workflow Optimizer: ...
- Git Workflow Master: ...
- GitHub Release Manager: ...
- GitHub Actions Engineer: ...
- Git status: ...
- Commit convention check: ...

## Guardrails

- Keep the scope small.
- Do not invent systems that were not requested.
- Prefer one clean playable slice over many unfinished ideas.
- If the goal is unclear, stop and clarify before building.
- Write the result in Chinese by default.
- Never skip Workflow Optimizer or the commit convention check in a substantive round.
