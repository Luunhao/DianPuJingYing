# Godot 项目骨架说明

步骤：
1. 在仓库根目录创建 Godot 项目：`godot --path game_project` 或在 Godot 编辑器中新建。
2. 创建基础场景：
   - `scenes/Main.tscn`：主流程控制器，加载 UI 与 Kitchen 场景
   - `scenes/Kitchen.tscn`：游戏主界面，包含制作台与顾客队列
3. 在 `scripts/` 添加骨架脚本：`game_manager.gd`, `customer.gd`, `order.gd`, `station.gd`
4. 添加 `assets/placeholder/` 作为占位资源，便于开发逻辑。

快速运行（开发模式）：
```bash
cd game_project
godot -d
```

注意：当前仓库不含完整 Godot 项目，后续任务会把初始场景与脚本提交为 PR。
