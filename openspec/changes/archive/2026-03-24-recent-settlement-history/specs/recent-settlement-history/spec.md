## ADDED Requirements

### Requirement: 玩家可以查看最近结算记录
系统 SHALL 在主界面中显示最近几次出餐结算记录，并 SHALL 让玩家能够快速回看刚刚完成的订单结果。

#### Scenario: 完成出餐后更新记录
- **WHEN** 玩家成功完成一笔订单并出餐
- **THEN** 系统 SHALL 将该次结算写入最近记录
- **AND THEN** 记录区域 SHALL 显示最新的结算结果

#### Scenario: 玩家可以看到最近几条记录
- **WHEN** 玩家完成多笔订单
- **THEN** 系统 SHALL 持续保留最近的若干条结算记录
- **AND THEN** 玩家 SHALL 能在界面中看到这些记录

### Requirement: 最近结算记录必须包含关键收益信息
系统 SHALL 在每条最近结算记录中显示订单名称、节奏状态、基础收益、额外奖励和最终结算结果。

#### Scenario: 记录中显示关键字段
- **WHEN** 系统写入一条新的结算记录
- **THEN** 该记录 SHALL 包含订单名称、节奏状态、基础收益、额外奖励和最终结算结果
- **AND THEN** 记录内容 SHALL 与实际出餐结算保持一致

### Requirement: 最近结算记录的顺序必须可预测
系统 SHALL 按时间顺序展示最近结算记录，最新记录 SHALL 排在最前，并 SHALL 在达到记录上限时移除最旧的记录。

#### Scenario: 新记录追加到最前
- **WHEN** 玩家完成一笔新的出餐结算
- **THEN** 系统 SHALL 将新记录放在记录列表最前面

#### Scenario: 达到上限时移除最旧记录
- **WHEN** 记录数量达到上限并且又生成新记录
- **THEN** 系统 SHALL 移除最旧的一条记录
- **AND THEN** 记录列表 SHALL 保持固定长度
