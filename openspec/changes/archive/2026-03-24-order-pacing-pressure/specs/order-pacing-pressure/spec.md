## ADDED Requirements

### Requirement: 玩家可以识别高峰订单
系统 SHALL 在订单面板和状态文案中明确显示当前订单是否属于高峰订单，并 SHALL 让玩家能够从文案中区分普通订单与高峰订单。

#### Scenario: 高峰订单出现时可见
- **WHEN** 玩家生成一笔新订单
- **THEN** 系统 SHALL 标记该订单是否为高峰订单
- **AND THEN** 订单面板 SHALL 显示该订单的高峰状态

#### Scenario: 普通订单与高峰订单可区分
- **WHEN** 玩家连续处理多笔订单
- **THEN** 系统 SHALL 持续展示订单是否处于高峰状态
- **AND THEN** 玩家 SHALL 能从状态文案中判断当前订单压力

### Requirement: 高峰订单必须改变节奏压力
系统 SHALL 让高峰订单在处理节奏上比普通订单更紧迫，并 SHALL 提供更高的结算回报以补偿额外压力。

#### Scenario: 高峰订单更紧迫
- **WHEN** 玩家收到一笔高峰订单
- **THEN** 该订单 SHALL 具有更短的可处理时间或更高的压力提示
- **AND THEN** 玩家 SHALL 被明确提示优先处理该订单

#### Scenario: 高峰订单回报更高
- **WHEN** 玩家成功完成一笔高峰订单并出餐
- **THEN** 系统 SHALL 提供高于普通订单的结算回报
- **AND THEN** 结算结果 SHALL 与高峰状态提示一致

### Requirement: 高峰订单生成顺序必须可预测
系统 SHALL 按固定且可重复的规则生成高峰订单，以便开发和验证过程中稳定复现相同的节奏序列。

#### Scenario: 连续生成订单时可复现
- **WHEN** 玩家连续生成多笔订单
- **THEN** 系统 SHALL 按预定义规则决定哪些订单为高峰订单
- **AND THEN** 到达序列末尾时 SHALL 从头重新开始或按固定规则循环
