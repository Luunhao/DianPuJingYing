#!/usr/bin/env bash
set -euo pipefail

echo "自动安装代理：把仓库中的 .github/agents 复制到常见的本地 agent 目录（Copilot/Claude/OpenClaw/Cursor）。"

# Determine home directory
if [ -n "${HOME-}" ]; then
  HOME_DIR="$HOME"
elif [ -n "${HOMEDRIVE-}" ] && [ -n "${HOMEPATH-}" ]; then
  HOME_DIR="${HOMEDRIVE}${HOMEPATH}"
else
  HOME_DIR="$(pwd)"
fi

echo "目标用户主目录: $HOME_DIR"

SRC_DIR=".github/agents"
if [ ! -d "$SRC_DIR" ]; then
  echo "未找到 $SRC_DIR，确保在仓库根目录运行此脚本。" >&2
  exit 1
fi

declare -a targets=(
  "$HOME_DIR/.copilot/agents"
  "$HOME_DIR/.claude/agents"
  "$HOME_DIR/.opencode/agents"
  "$HOME_DIR/.openclaw/agents"
  "$HOME_DIR/.qwen/agents"
  "$PWD/.cursor/rules"
)

for t in "${targets[@]}"; do
  echo "尝试安装到: $t"
  mkdir -p "$t"
  # Copy, preserve attributes where possible
  if cp -r "$SRC_DIR/"* "$t/" 2>/dev/null; then
    echo "已复制到 $t"
  else
    echo "无可复制项或复制失败（忽略）: $t"
  fi
done

echo "安装完成。不同工具可能需要重启或手动加载 agents（例如重启 Copilot/Claude 客户端）。"
echo "如需把 agents 安装到其他路径，请手动复制或修改此脚本。"
