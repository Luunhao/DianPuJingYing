#!/usr/bin/env bash
set -e

echo "本脚本输出把仓库内代理（agents）安装到本地工具的建议命令。请在本机上按需执行。"

echo "Repository agent folders:"
ls -1 openspec/agents || true
ls -1 .github/agents || true

echo
echo "Copilot (本地) 建议：将 .github/agents 复制到你的 Copilot 目录（示例）："
echo "  Linux / macOS: mkdir -p ~/.copilot/agents && cp -r .github/agents/* ~/.copilot/agents/"
echo "  Windows (PowerShell): New-Item -ItemType Directory -Force -Path $HOME\\.copilot\\agents; Copy-Item -Recurse .github\\agents\\* $HOME\\.copilot\\agents\\"

echo
echo "Claude Code 建议：cp -r .github/agents/* ~/.claude/agents/"

echo
echo "注意：仓库内的 .github/agents 只是方便版本控制与共享，实际使用时需要复制到各自开发者的 agent 目录或使用 agency-agents 的 scripts/install.sh 进行集中安装。"
