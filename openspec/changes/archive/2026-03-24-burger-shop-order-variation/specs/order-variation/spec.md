## ADDED Requirements

### Requirement: 玩家可以看到不同的订单变体
系统 SHALL 从至少 3 个预定义订单变体中生成当前订单，并 SHALL 在订单面板中显示该变体对应的汉堡名称与基础收益。

#### Scenario: 首次进入营业时显示订单变体
- **WHEN** 玩家进入营业状态
- **THEN** 系统 SHALL 显示一条可处理的订单
- **AND THEN** 该订单 SHALL 明确显示汉堡名称和基础收益

#### Scenario: 后续订单保持可区分
- **WHEN** 玩家连续完成并结算多笔订单
- **THEN** 系统 SHALL 继续生成可区分的订单变体
- **AND THEN** 新订单 SHALL 与前一订单在显示内容上存在差异

### Requirement: 不同订单变体会影响出餐收益
系统 SHALL 在出餐时按照当前订单变体的基础收益结算金钱。

#### Scenario: 出餐时按变体结算
- **WHEN** 玩家完成当前订单并执行出餐
- **THEN** 系统 SHALL 依据该订单变体的基础收益增加玩家金钱
- **AND THEN** 结算结果 SHALL 与订单面板中显示的收益一致

### Requirement: 订单变体生成顺序可预测
系统 SHALL 按固定顺序循环生成订单变体，以便开发和验证过程中能够稳定复现相同的订单序列。

#### Scenario: 连续生成订单时按顺序轮换
- **WHEN** 玩家连续生成多笔订单
- **THEN** 系统 SHALL 按预定义顺序轮换订单变体
- **AND THEN** 当到达池尾时 SHALL 从池首重新开始循环