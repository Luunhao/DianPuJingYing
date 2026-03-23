# 技术规格（MVP）

目标引擎：Godot 4.x（建议使用最新稳定版）

项目结构建议：
- `project.godot` 主工程文件
- `scenes/` 场景：`Main.tscn`, `Kitchen.tscn`, `UI.tscn`, `Customer.tscn`
- `scripts/` GDScript：核心逻辑（顾客管理、订单、制作、收银）
- `assets/` 美术、音频、字体

关键模块：
- 顾客管理：生成队列、订单数据结构、耐心/优先级
- 订单系统：配方定义、检验逻辑、得分/罚分
- 制作交互：制作台状态机（准备→制作→完成→出货）
- 保存/进度：本地 JSON 存档（分数、解锁项）

输入与控制：
- 鼠标/触控优先；支持键盘快捷键（快捷键映射放在 `settings`）

构建目标：
- Desktop（Windows）作为首要目标，Web/移动为后续扩展
