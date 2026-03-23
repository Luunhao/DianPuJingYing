# 构建与 CI 说明

目标平台：Windows（首要），后续扩展至 Web/Mobile

CI 建议：
- 使用 GitHub Actions 安装 Godot Headless 或使用导出模板
- 在 CI 中运行简单的 Godot 场景启动测试，确保主流程不崩溃

注意：资源体积与构建缓存策略需要在 repo 增长后优化（图集、压缩）。
