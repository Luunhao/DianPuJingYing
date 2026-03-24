## ADDED Requirements

### Requirement: Game Designer must provide a constructive design recommendation every substantive round
系统 SHALL 要求 Game Designer 在每轮 substantive 对话中至少提供一条可执行的建设性设计建议，且该建议 SHALL 关联到玩法循环、节奏、经济、留存或表现中的至少一项。

#### Scenario: Game Designer identifies a next design priority
- **WHEN** 当前轮次进入总结或决策阶段
- **THEN** Game Designer SHALL 给出至少一条具体设计建议
- **AND THEN** 该建议 SHALL 指向当前项目的下一步迭代重点

#### Scenario: Game Designer avoids empty confirmation
- **WHEN** Game Designer 仅输出“已检查，保持一致”之类的空泛内容
- **THEN** 该轮报告 SHALL 被视为不合格
- **AND THEN** 需要补充具体的设计判断或下一步建议

### Requirement: Game Designer must report role coverage gaps
系统 SHALL 要求 Game Designer 在每轮检查当前团队或流程是否存在角色缺口；如果存在缺口，Game Designer SHALL 明确上报并说明应补充的角色或职责。

#### Scenario: Missing role is detected
- **WHEN** 当前轮次中存在缺失的关键角色或职责覆盖不足
- **THEN** Game Designer SHALL 在报告中明确指出缺口
- **AND THEN** Game Designer SHALL 建议补充的角色或职责方向

#### Scenario: No role gaps are found
- **WHEN** 当前轮次没有发现角色缺口
- **THEN** Game Designer SHALL 明确说明“无角色缺口”或等价结论
- **AND THEN** 该结论 SHALL 与具体审查结果一致

### Requirement: Game Designer outputs must include a decision-oriented summary
系统 SHALL 要求 Game Designer 的每轮输出至少包含以下三项中的两项：设计判断、下一步建议、角色缺口检查。

#### Scenario: Decision-oriented output is present
- **WHEN** Game Designer 完成当轮输出
- **THEN** 输出 SHALL 至少包含两项决策型内容
- **AND THEN** 内容 SHALL 指向后续可执行动作
