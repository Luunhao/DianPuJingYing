---
---

# Burger Shop Simulator Project

This repository is for a Godot 4.6 simulation and management game about running a burger shop.

## Language Rules

- Default all answers, comments, and documentation to Chinese.
- Commit messages use conventional commits with Chinese descriptions.
- Keep code identifiers in the project's existing style, but explain intent in Chinese.
- If a file already uses English heavily, preserve that file's local style and add Chinese only where it improves clarity.

## Commit Rules

- Use conventional commits for every commit message.
- Format: `type(scope): description`.
- `type` and `scope` use English.
- `scope` is optional, but prefer it when the change clearly belongs to a module such as `gameplay`, `ui`, `openspec`, `workflow`, or `ci`.
- `description` uses concise Chinese, written as an action-oriented summary.
- Use `!` or a `BREAKING CHANGE` footer only when the change truly breaks compatibility.

## Project Rules

- Keep the first playable version small and concrete.
- Prefer simple, testable systems over broad architecture.
- Every feature must improve one of these loops: making burgers, serving customers, managing staff, or upgrading the shop.
- Use Godot scenes, resources, signals, and autoloads only where they reduce complexity.
- If a requirement is unclear, stop and ask before inventing a feature.
- Every new requirement must first be turned into OpenSpec artifacts before implementation begins.

## Default Orchestration

- For any substantive burger shop task in this repository, start from [AGENTS.md](../AGENTS.md) and [burger-shop-dev-flow.prompt.md](prompts/burger-shop-dev-flow.prompt.md) as the default workflow path.
- Treat the fixed flow as mandatory unless the user explicitly asks to skip it or is only asking a trivial factual question.
- Workspace hooks under [.github/hooks](hooks) provide runtime enforcement for the default flow; keep their behavior aligned with the round report requirements.
- Every round must end with a report that lists all active roles, Git status, Workflow Optimizer, and the commit convention check.
- Every listed role must contribute a concrete action, artifact, or validation result in the round report; do not reduce roles to generic acknowledgements.
- Every substantive round must begin with a clean-worktree check; if the tree is dirty, address that before new implementation work.
- Every substantive round must end with a second worktree check, plus a push/release decision so the workflow stays executable across rounds.
- Game Designer is a design-lead role, not a passive reviewer: require a decision-oriented judgment, a concrete improvement recommendation, and a role-gap check every substantive round.
- This is a declarative orchestration rule, not a background auto-runner; the assistant must apply it automatically when handling repository work.

## Workflow Pointer

- Team roles, fixed delivery flow, and workflow quality gates live in [AGENTS.md](../AGENTS.md).
- Keep this file focused on global Copilot rules and project constraints.
