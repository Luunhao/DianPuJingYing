---
description: Run the fixed development flow for the Godot burger shop simulator team
---

# Burger Shop Development Flow

Use this prompt when you want the team to work through a feature in a fixed order.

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
8. Git Workflow Master
9. GitHub Release Manager
10. GitHub Actions Engineer

## Workflow

1. State the player-facing goal in one sentence.
2. Ask OpenSpec Workflow Architect to write the proposal, design, and tasks.
3. Ask the Simulation Product Manager to confirm scope, loop, and release intent.
4. Define the smallest shippable slice.
5. Ask the Game Designer to write the mechanic and balance intent.
6. Ask the Godot Gameplay Scripter to translate that into scenes, scripts, and data.
7. Ask the UI Designer to make the interaction readable.
8. Ask the Reality Checker to test the result and report pass or fail.
9. Ask Git Workflow Master and GitHub Release Manager whether the branch, commit, PR, tag, and release plan is clean.
10. Ask GitHub Actions Engineer whether the build matrix covers desktop and mobile targets.

## Output Format

Return the result in this structure:

- Goal
- Spec reference
- Selected team role
- Planned tasks
- Implementation notes
- Verification result
- Release and CI notes
- Next step

## Guardrails

- Keep the scope small.
- Do not invent systems that were not requested.
- Prefer one clean playable slice over many unfinished ideas.
- If the goal is unclear, stop and clarify before building.
- Write the result in Chinese by default.
