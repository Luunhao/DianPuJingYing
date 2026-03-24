## Why

当前订单超时只通过文字提示体现，玩家很难一眼看出风险；同时出餐收益只有单一升级支撑，经营节奏还不够有层次。需要把超时反馈、顾客满意度和升级成长拆开，让玩家更清楚地感受到“接单 - 制作 - 出餐 - 口碑 - 升级”的经营循环。

## What Changes

- 为订单超时增加更明确的 UI 表现，包括颜色、紧急提示词和状态文案。
- 增加“顾客满意度”经营指标，随成功出餐和超时变化，并影响结算收益。
- 将当前单一升级拆成多个分支，让玩家在不同经营方向上做选择。
- 更新验证脚本，覆盖超时反馈、满意度和升级分支的回归行为。

## Capabilities

### New Capabilities
- `order-feedback-loop`: 订单超时视觉反馈、状态提示和顾客满意度结算规则。
- `upgrade-branches`: 多分支升级购买与效果应用规则。

### Modified Capabilities
- None.

## Impact

- `scripts/main.gd`: 订单状态展示、满意度数值、升级结算逻辑。
- `scripts/upgrade_definition.gd`: 升级数据结构扩展为多分支效果。
- `scenes/main.tscn`: 增加满意度与升级分支相关 UI。
- `resources/`: 新增或调整升级资源定义。
- `tools/cli_smoke_test.gd`: 补充回归断言。