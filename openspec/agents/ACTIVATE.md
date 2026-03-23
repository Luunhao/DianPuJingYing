# 激活 AI 员工（快速指南）

这些 AI 员工以 agent 文件形式存在于仓库的 `.github/agents` 与 `openspec/agents` 中。要让本地开发环境或协作工具直接使用它们，请按照下面步骤操作：

1) 本地一键安装（推荐）

在仓库根目录运行：

```bash
./scripts/install_agents_auto.sh
```

该脚本会把 `.github/agents` 的内容复制到常见 agent 目录（例如 `~/.copilot/agents`、`~/.claude/agents`、`.cursor/rules` 等）。不同工具可能需要重启或重新加载。

2) 使用 agency-agents 的安装脚本（可选）

若你已安装了 agency-agents 的转换/安装脚本（仓库参考：https://github.com/msitarzewski/agency-agents），可运行：

```bash
./scripts/convert.sh
./scripts/install.sh --tool copilot
```

3) 在 CI / GitHub Actions 中使用

- 我们已在 `.github/workflows/` 中加入了 agents 检查与 OpenSpec 自动化工作流；为了安全，仓库中的自动安装 workflow 默认仅在 self-hosted runner 上运行或当你显式允许时运行。

- 若要在受托管 runner（如 GitHub-hosted）上强制运行，请在仓库 Secrets 中添加 `INSTALL_AGENTS` 并设置为 `true`。在需要自动合并时，还需添加 `MERGE_PAT`（有 repo 权限的 PAT）并把 `AUTO_MERGE` 设为 `true`（注意权限风险）。

- 如果需要在 CI 作业中使用这些 agents，请把 CI runner设置为能访问这些路径，或在 CI 作业中先执行 `scripts/install_agents_auto.sh`（并仅在你信任的 runner 上执行）。

4) 关于权限与自动合并

- 我们提供了可选的自动合并功能（基于 `secrets.MERGE_PAT`），请仅在你信任的环境与令牌权限下启用。

5) 运行与调试

- 激活后，按需在对应工具（Copilot/Claude/其他）中调用 agent 名称或通过 agent 的描述触发。若 agent 未出现，重启工具并验证目标目录已包含 `.md` 文件。

如需我替你把 `.github/agents` 复制到某个具体路径（例如服务器或特定用户目录），把目标路径告诉我，我可以替你生成精确的复制命令或修改脚本以自动对接。
