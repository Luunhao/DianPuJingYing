## ADDED Requirements

### Requirement: 订单超时必须显示紧急反馈
系统 SHALL 根据剩余耐心值在 UI 中显示至少三档状态：正常、警告和紧急。接近超时时，订单与状态文案 SHALL 明确提示玩家当前订单处于危险状态；当耐心耗尽时，系统 SHALL 显示超时离开提示并生成下一单。

#### Scenario: 订单进入警告状态
- **WHEN** 当前订单剩余耐心降到警告阈值以下
- **THEN** 订单展示 SHALL 切换为警告样式
- **AND** 状态文案 SHALL 提示玩家尽快处理

#### Scenario: 订单超时离开
- **WHEN** 当前订单剩余耐心降到 0
- **THEN** 状态文案 SHALL 显示超时离开提示
- **AND** 系统 SHALL 自动生成下一单

### Requirement: 顾客满意度必须被跟踪并展示
系统 SHALL 维护一个 0 到 100 的顾客满意度数值，并在 UI 中持续显示。成功出餐时，满意度 SHALL 上升；订单超时离开时，满意度 SHALL 下降。

#### Scenario: 成功出餐提升满意度
- **WHEN** 玩家在订单超时前成功出餐
- **THEN** 顾客满意度 SHALL 上升
- **AND** UI SHALL 显示更新后的满意度值

#### Scenario: 订单超时降低满意度
- **WHEN** 当前订单超时离开
- **THEN** 顾客满意度 SHALL 下降
- **AND** UI SHALL 显示更新后的满意度值

### Requirement: 顾客满意度必须影响出餐结算
系统 SHALL 在出餐时根据当前顾客满意度档位追加收益奖励。满意度 0-39 SHALL 不加成，40-69 SHALL 额外 +1，70-89 SHALL 额外 +2，90-100 SHALL 额外 +3。

#### Scenario: 高满意度获得额外收益
- **WHEN** 当前顾客满意度处于 70-89 区间且玩家完成出餐
- **THEN** 结算金钱 SHALL 包含 +2 的满意度奖励

#### Scenario: 低满意度不获得加成
- **WHEN** 当前顾客满意度处于 0-39 区间且玩家完成出餐
- **THEN** 结算金钱 SHALL 不包含满意度奖励
