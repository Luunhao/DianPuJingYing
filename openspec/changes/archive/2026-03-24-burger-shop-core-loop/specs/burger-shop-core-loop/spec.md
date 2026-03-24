## ADDED Requirements

### Requirement: 玩家可以接到订单
系统 SHALL 在店铺运行时生成基础顾客订单，并 SHALL 向玩家展示订单内容与所需汉堡信息。

#### Scenario: 订单出现并可查看
- **WHEN** 玩家进入营业状态
- **THEN** 系统 SHALL 显示至少一条可处理的订单
- **AND THEN** 订单 SHALL 至少包含顾客标识和所需汉堡信息

### Requirement: 玩家可以制作汉堡
系统 SHALL 允许玩家根据订单要求完成汉堡制作流程，并 SHALL 在制作完成后标记订单为可出餐状态。

#### Scenario: 完成汉堡制作
- **WHEN** 玩家按照订单要求完成制作操作
- **THEN** 系统 SHALL 将该订单标记为已完成制作
- **AND THEN** 玩家 SHALL 能继续执行出餐流程

### Requirement: 玩家可以完成出餐并获得金钱
系统 SHALL 在订单成功出餐后增加玩家金钱余额，并 SHALL 反馈本次交易结果。

#### Scenario: 成功出餐后获得收入
- **WHEN** 玩家将已完成制作的汉堡成功出餐
- **THEN** 系统 SHALL 增加玩家金钱余额
- **AND THEN** 系统 SHALL 显示本次获得的收入

### Requirement: 玩家可以购买基础升级
系统 SHALL 提供至少一个基础升级选项，并 SHALL 允许玩家在金钱足够时购买该升级。

#### Scenario: 购买升级成功
- **WHEN** 玩家拥有足够金钱并选择购买基础升级
- **THEN** 系统 SHALL 扣除相应金钱
- **AND THEN** 系统 SHALL 应用该升级效果

### Requirement: 玩家可以看到当前经营状态
系统 SHALL 显示当前营业所需的基础状态信息，包括金钱、当前订单状态和已购买升级状态。

#### Scenario: 状态面板持续可见
- **WHEN** 玩家处于营业流程中
- **THEN** 系统 SHALL 保持基础经营状态可见
- **AND THEN** 玩家 SHALL 能据此判断当前经营进度
