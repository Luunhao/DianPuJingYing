## ADDED Requirements

### Requirement: 汉堡店项目具有默认工作流编排入口
系统 SHALL 将 Burger Shop Development Flow 作为本仓库的默认工作流编排入口，并 SHALL 让用户能够从 AGENTS、Copilot 指令或团队文档中找到它。

#### Scenario: 用户开始一轮工作时可以找到入口
- **WHEN** 用户在本仓库提出一个需要协作执行的任务
- **THEN** 系统 SHALL 将该任务导向 Burger Shop Development Flow
- **AND THEN** 用户 SHALL 能从项目入口文档中定位到该流程

### Requirement: 每轮对话都使用固定的角色编排顺序
系统 SHALL 在每轮工作中按固定顺序考虑 OpenSpec、产品、编排、设计、实现、验证、复盘、Git、发布和 CI 角色。

#### Scenario: 启动一轮协作时角色顺序固定
- **WHEN** 一轮 burger shop 工作开始
- **THEN** 系统 SHALL 按预定义顺序编排活跃角色
- **AND THEN** 系统 SHALL 保持 Workflow Optimizer 在每轮参与

### Requirement: 每轮报告必须列出所有活跃角色结果
系统 SHALL 要求每轮输出中列出所有活跃角色的结果，包括只做确认或复盘的角色。

#### Scenario: 一轮结束时生成完整报告
- **WHEN** 一轮协作结束
- **THEN** 报告 SHALL 包含每个活跃角色的结果
- **AND THEN** 报告 SHALL 包含提交规范检查结果

### Requirement: 工作流编排必须保持显式触发
系统 SHALL 明确说明这套工作流是显式触发的编排规则，而不是后台自动调度器。

#### Scenario: 用户查看流程说明
- **WHEN** 用户阅读工作流说明
- **THEN** 文档 SHALL 说明需要显式调用该流程
- **AND THEN** 文档 SHALL 不暗示存在未实现的后台自动执行器