## Why

当前原型已经支持订单轮换、优先级加成和升级收益，但玩家几乎没有时间压力，做单和出餐缺少经营节奏上的取舍。加入订单超时机制后，玩家需要在收益更高和处理速度更快之间做平衡，核心闭环会更像一个真实的汉堡店经营游戏。

## What Changes

- 为订单增加可配置的耐心时长，并在未制作时持续倒计时。
- 当订单耐心耗尽时，系统 SHALL 自动丢弃该订单并生成下一单。
- 已完成制作的订单 SHALL 暂停倒计时，允许玩家继续出餐。
- 订单面板 SHALL 显示剩余耐心或超时状态，帮助玩家判断处理顺序。
- 回归验证 SHALL 覆盖订单超时、自动流转和出餐后的正常恢复。

## Capabilities

### New Capabilities
- `order-deadline`: 订单具有耐心时长、可超时失效，并在失效后自动流转到下一单。

### Modified Capabilities
- 

## Impact

- `scripts/order_definition.gd`: 需要承载订单耐心配置。
- `scripts/main.gd`: 需要处理倒计时、超时失效、自动换单和界面状态展示。
- `resources/order_variants/*.tres` 与 `resources/default_order.tres`: 需要补充订单耐心配置。
- `tools/cli_smoke_test.gd`: 需要增加超时场景的 headless 回归验证。
- 订单交互和状态文案会更强调“先做哪单”的经营判断。