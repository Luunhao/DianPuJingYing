## ADDED Requirements

### Requirement: 玩家可以看到订单优先级
系统 SHALL 在订单面板中显示当前订单的优先级标签，并 SHALL 让玩家能够区分普通订单与优先订单。

#### Scenario: 订单出现时显示优先级
- **WHEN** 玩家进入营业状态
- **THEN** 系统 SHALL 显示一条可处理的订单
- **AND THEN** 该订单 SHALL 明确显示优先级标签

#### Scenario: 不同订单类型可区分
- **WHEN** 玩家连续处理多笔订单
- **THEN** 系统 SHALL 继续显示不同优先级的订单
- **AND THEN** 玩家 SHALL 能从订单文案中识别普通订单与优先订单

### Requirement: 订单优先级会影响出餐收益
系统 SHALL 在出餐时根据当前订单的优先级结算额外收益。

#### Scenario: 优先订单获得额外收益
- **WHEN** 玩家完成一个优先订单并执行出餐
- **THEN** 系统 SHALL 在基础收益之外增加优先级带来的额外收益
- **AND THEN** 结算结果 SHALL 与订单面板中的优先级说明一致

### Requirement: 订单优先级生成顺序可预测
系统 SHALL 按固定顺序循环生成普通订单与优先订单，以便开发和验证过程中能够稳定复现相同的序列。

#### Scenario: 连续生成订单时按顺序轮换
- **WHEN** 玩家连续生成多笔订单
- **THEN** 系统 SHALL 按预定义顺序轮换订单优先级
- **AND THEN** 当到达池尾时 SHALL 从池首重新开始循环