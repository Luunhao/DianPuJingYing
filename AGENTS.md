# Burger Shop Agents

This repository uses a burger shop simulator workflow in Godot 4.6.

## Start Here

- Read [.github/copilot-instructions.md](.github/copilot-instructions.md) for the project-wide Copilot rules.
- Read [.github/agents](.github/agents) for role-specific agent definitions.
- Read [.github/prompts](.github/prompts) for the fixed OpenSpec and development flow prompts.
- Read [docs/burger-shop-team.md](docs/burger-shop-team.md) for the human-readable team overview.

## Primary Flow

- For any substantive burger shop task, use [.github/prompts/burger-shop-dev-flow.prompt.md](.github/prompts/burger-shop-dev-flow.prompt.md) as the default orchestration path.
- Do not skip the fixed role order unless the user explicitly requests a different flow.
- Workspace hooks under [.github/hooks](.github/hooks) enforce session-start context and stop-time report checks; keep them aligned with this flow.
- Every round must include a Workflow Optimizer review, Git status, and a commit convention check.
- Every round report must show concrete work from each listed role, not placeholder acknowledgements.
- Every substantive round must begin by checking whether the git worktree is clean; if it is dirty, prioritize cleaning or committing the pending work before new implementation.
- Every substantive round must end by re-checking git status and deciding whether push or release work is needed before closing the round.
- Game Designer must be treated as a design-lead role in every substantive round: give one concrete improvement recommendation, one decision-oriented judgment, and one role-gap check.
- The workflow is explicit and repeatable, not an automatic background process.

## Workflow Rules

- All new feature work should go through OpenSpec first.
- Commit messages should use conventional commits.
- Keep the MVP small, playable, and easy to verify.
- Review workflow quality every round, especially handoffs and validation.
