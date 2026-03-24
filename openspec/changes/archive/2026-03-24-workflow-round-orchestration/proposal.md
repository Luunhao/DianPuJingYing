## Why

当前项目里的工作流入口虽然存在，但需要人工记住并主动选择，导致每轮对话里的角色编排容易走样，某些角色和汇报要求会被跳过。我们需要一个单一、明确、默认可用的编排入口，把“先规格、再实现、再验证、再复盘”的节奏固定下来。

## What Changes

- 将 Burger Shop Development Flow 明确为本仓库的默认工作流编排入口。
- 统一 AGENTS、Copilot 指令和团队说明中的工作流指针，避免用户看到多个互相竞争的入口。
- 强化每轮汇报结构，要求列出所有活跃角色的结果，包括 Workflow Optimizer 和提交规范检查。
- 说明这套配置是“默认编排规则”，不是后台自动调度器，必须通过显式入口触发。

## Capabilities

### New Capabilities
- `workflow-round-orchestration`: 为汉堡店项目提供统一、默认的每轮对话工作流编排入口与汇报规范。

### Modified Capabilities
- 

## Impact

- `.github/copilot-instructions.md`: 需要明确默认编排入口和每轮执行要求。
- `AGENTS.md`: 需要把固定工作流入口写成主入口，而不是可选建议。
- `.github/prompts/burger-shop-dev-flow.prompt.md`: 需要成为默认可复用的编排提示，并强化每轮报告结构。
- `docs/burger-shop-team.md`: 需要与实际工作流职责保持一致，避免文档和配置分叉。