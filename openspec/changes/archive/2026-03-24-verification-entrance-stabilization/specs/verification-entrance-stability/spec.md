## ADDED Requirements

### Requirement: 验证入口必须先做加载检查
系统 SHALL 在执行交互回归之前先验证主场景能够成功实例化，并 SHALL 验证关键节点可以被解析。

#### Scenario: 主场景可以加载
- **WHEN** 验证入口启动
- **THEN** 系统 SHALL 先实例化主场景
- **AND THEN** 系统 SHALL 确认关键 UI 节点存在

#### Scenario: 主场景加载失败
- **WHEN** 主场景无法实例化或关键节点缺失
- **THEN** 验证入口 SHALL 立即以加载失败结束
- **AND THEN** 验证输出 SHALL 明确标记为加载阶段错误

### Requirement: 验证入口必须将交互检查与加载检查分离
系统 SHALL 仅在加载检查通过后执行交互断言，并 SHALL 将交互回归的失败与加载失败区分开来。

#### Scenario: 加载检查通过后再检查交互
- **WHEN** 主场景和关键节点都可用
- **THEN** 验证入口 SHALL 执行订单、出餐和升级相关断言

#### Scenario: 交互检查失败
- **WHEN** 交互断言未通过
- **THEN** 验证入口 SHALL 以交互阶段错误结束
- **AND THEN** 输出 SHALL 指明具体失败的断言或阶段

### Requirement: 验证输出必须稳定且可诊断
系统 SHALL 使用稳定的阶段标签输出验证过程结果，以便快速区分加载问题和交互回归。

#### Scenario: 阶段标签可区分
- **WHEN** 验证入口输出状态信息
- **THEN** 输出 SHALL 包含加载阶段和交互阶段的明确标记
- **AND THEN** 失败信息 SHALL 直接指向对应阶段