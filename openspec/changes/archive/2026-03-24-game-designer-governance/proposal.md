## Why

当前工作流里的 Game Designer 还停留在“写一句保持不变”的被动角色，无法持续为项目提供玩法判断、节奏建议和角色缺口提醒。这会让项目在迭代中失去设计牵引，也会掩盖缺少关键角色的风险。

## What Changes

- 将 Game Designer 从“仅复核玩法是否变化”升级为每轮必出设计判断的角色。
- 要求 Game Designer 每轮给出可执行的玩法建议，覆盖核心循环、节奏、经济、留存或表现层中的至少一项。
- 要求 Game Designer 每轮检查当前团队覆盖是否存在缺口；如果缺少必要角色，必须明确上报并给出补充建议。
- 将 Game Designer 的输出从被动确认改为主动决策支持，帮助当前项目持续向更好的模拟经营体验演进。

## Capabilities

### New Capabilities
- `game-designer-governance`: 让 Game Designer 在每轮都输出建设性玩法建议、角色缺口提醒和下一步设计优先级。

### Modified Capabilities
- None.

## Impact

- `.github/prompts/burger-shop-dev-flow.prompt.md`: 需要明确 Game Designer 的职责升级和每轮建议要求。
- `.github/instructions/burger-shop-round-report.instructions.md`: 需要要求 Game Designer 报告具体设计判断和角色缺口。
- `.github/hooks/workflow-guard.mjs`: 需要把 Game Designer 的建设性输出纳入停止条件。
- `AGENTS.md` 与 `.github/copilot-instructions.md`: 需要同步新工作流职责。
- 这会让每轮对话都带有明确的玩法导向和团队覆盖审查，而不是只做形式上的复核。