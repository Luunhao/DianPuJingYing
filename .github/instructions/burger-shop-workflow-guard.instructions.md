---
name: burger-shop-workflow-guard
description: Rules for editing burger shop workflow, agent, prompt, instruction, and hook files.
applyTo: ".github/**"
---

# Burger Shop Workflow Guardrails

- Treat `burger-shop-dev-flow.prompt.md` as the canonical default workflow for substantive burger shop tasks.
- Keep `AGENTS.md`, `.github/copilot-instructions.md`, `.github/prompts/burger-shop-dev-flow.prompt.md`, and `.github/hooks/workflow-guard.json` consistent with one another.
- When editing workflow files, preserve the fixed role order and the required round report items, including `Workflow Optimizer` and `Commit convention check`.
- The round report must require concrete work from every listed role, not placeholder acknowledgements; each role entry must name a specific action, artifact, or validation result.
- The final report should make it obvious that each role contributed real work during the round, even when that work was a review, verification, or workflow update instead of a code edit.
- The workflow must require a clean git worktree check at the start of every substantive round, a second git status check at the end, and an explicit push/release decision before closing the round.
- Game Designer must be treated as a design-lead role: the round report should require a decision-oriented judgment, a concrete improvement recommendation, and a role-gap check.
- Hooks are the runtime enforcement layer; instructions describe the policy, and hooks validate session start context and stop-time report completeness.
- Agent-scoped hooks require `chat.useCustomAgentHooks` to be enabled in workspace settings.
- PreToolUse hooks should block obviously dangerous terminal commands and edits to protected `.github/**` workflow files or `AGENTS.md` unless the current session has explicit workflow or OpenSpec context.
- If a hook or workflow change widens scope, update the corresponding OpenSpec artifact first.
