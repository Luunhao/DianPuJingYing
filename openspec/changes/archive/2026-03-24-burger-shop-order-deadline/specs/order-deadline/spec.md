## ADDED Requirements

### Requirement: 订单具有可配置耐心时长
系统 SHALL 为每个订单提供可配置的耐心时长，并 SHALL 在订单生成时开始计时。

#### Scenario: 订单出现时显示耐心信息
- **WHEN** 玩家进入营业流程并生成一笔新订单
- **THEN** 系统 SHALL 为该订单初始化剩余耐心
- **AND THEN** 订单面板 SHALL 显示当前耐心状态或剩余时长

### Requirement: 未制作订单会持续减少耐心
系统 SHALL 在订单处于未制作状态时持续减少其剩余耐心。

#### Scenario: 订单等待时耐心下降
- **WHEN** 玩家让一笔未制作订单保持等待
- **THEN** 系统 SHALL 持续减少该订单的剩余耐心
- **AND THEN** 订单面板 SHALL 反映最新的耐心状态

### Requirement: 订单在耐心耗尽时自动失效
系统 SHALL 在订单剩余耐心耗尽时将其判定为失效，并 SHALL 自动生成下一笔订单。

#### Scenario: 订单超时后自动流转
- **WHEN** 一笔未制作订单的剩余耐心降至零
- **THEN** 系统 SHALL 将该订单标记为失效
- **AND THEN** 系统 SHALL 显示订单超时的状态反馈
- **AND THEN** 系统 SHALL 自动生成下一笔可处理的订单

### Requirement: 已制作订单不会继续倒计时
系统 SHALL 在订单进入已制作状态后暂停该订单的耐心减少。

#### Scenario: 制作完成后耐心停止变化
- **WHEN** 玩家完成一笔订单的制作
- **THEN** 系统 SHALL 保持该订单的剩余耐心不再减少
- **AND THEN** 玩家 SHALL 仍然可以继续执行出餐流程
