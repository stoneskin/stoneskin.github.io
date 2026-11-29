#!/usr/bin/env bash
# install.sh — 一键安装 Stone 的改编版 AI Skills + AGENTS.md
#
# 来源：https://stoneskin.github.io/writings/ai-toolbox/skills-adapted.html
# 13 个改编版 skill（热门 skill 按“参考不直装，吸收重写自维护”的规矩改写）
# + AGENTS.md（Stone 的 agent 操作原则，作参考文件）。
#
# 用法：
#   curl -fsSL https://raw.githubusercontent.com/stoneskin/stoneskin.github.io/master/writings/ai-toolbox/adapted-skills/install.sh | bash
#   bash install.sh [--dir <路径>] [--dry-run] [--force]
#
#   --dir <路径>  指定 skills 目录（默认自动识别，见下）
#   --dry-run     只列出要做的事，不写任何文件
#   --force       覆盖已有的同名 skill 目录；不加时已有的跳过并打印提醒
#
# 安装位置自动识别（按顺序找第一个已存在的）：
#   Claude Code  ~/.claude/skills
#   Copilot      ~/.copilot/skills
#   Codex        ~/.codex/skills
# 三个都不存在时默认 Claude Code 的 ~/.claude/skills，并打印说明。
#
# 本脚本绝不用 sudo。每个 skill 目录下的文件清单在运行时从 GitHub API
# 现取（不写死文件名），文件本体从 raw.githubusercontent.com 拉取。
#
# 仅供测试的环境变量（不影响默认行为）：
#   SKILLS_RAW_BASE / SKILLS_API_BASE — 覆盖拉取与 API 的根地址。

set -euo pipefail

REPO="stoneskin/stoneskin.github.io"
BRANCH="master"
BASE_PATH="writings/ai-toolbox/adapted-skills"
RAW_BASE="${SKILLS_RAW_BASE:-https://raw.githubusercontent.com/${REPO}/${BRANCH}/${BASE_PATH}}"
API_BASE="${SKILLS_API_BASE:-https://api.github.com/repos/${REPO}/contents/${BASE_PATH}}"

# 13 个改编版 skill（新名字：doc-probe、skill-discovery-first）
SKILLS="deep-research doc-probe dune-init grokbot-governance handoff improve-codebase-architecture ponytail ponytail-debt ponytail-review requesting-code-review skill-discovery-first test-driven-development verification-before-completion"

DEST=""
DRY_RUN=0
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --dir)
      [ $# -ge 2 ] || { echo "error: --dir 需要一个路径" >&2; exit 1; }
      DEST="$2"; shift 2 ;;
    --dir=*)
      DEST="${1#--dir=}"; shift ;;
    --dry-run)
      DRY_RUN=1; shift ;;
    --force)
      FORCE=1; shift ;;
    -h|--help)
      sed -n '2,30p' "$0"; exit 0 ;;
    *)
      echo "error: 未知参数 $1（可用 --dir / --dry-run / --force）" >&2; exit 1 ;;
  esac
done

# "~" 开头的路径手动展开（"$1" 里 bash 不展开 ~）
case "$DEST" in
  "~") DEST="$HOME" ;;
  "~"/*) DEST="$HOME${DEST#\~}" ;;
esac

if [ -z "$DEST" ]; then
  if [ -d "$HOME/.claude/skills" ]; then
    DEST="$HOME/.claude/skills"; echo "找到 Claude Code skills 目录：$DEST"
  elif [ -d "$HOME/.copilot/skills" ]; then
    DEST="$HOME/.copilot/skills"; echo "找到 Copilot skills 目录：$DEST"
  elif [ -d "$HOME/.codex/skills" ]; then
    DEST="$HOME/.codex/skills"; echo "找到 Codex skills 目录：$DEST"
  else
    DEST="$HOME/.claude/skills"
    echo "没找到已有的 skills 目录，默认用 Claude Code 的位置：$DEST"
    echo "（想装到别处：bash install.sh --dir <路径>）"
  fi
fi

command -v curl >/dev/null 2>&1 || { echo "error: 需要 curl" >&2; exit 1; }
if command -v python3 >/dev/null 2>&1; then
  PARSE='import json,sys; [print(e["name"]) for e in json.load(sys.stdin) if e.get("type") == "file"]'
  parse_names() { python3 -c "$PARSE"; }
elif command -v jq >/dev/null 2>&1; then
  parse_names() { jq -r '.[] | select(.type == "file") | .name'; }
else
  echo "error: 需要 python3 或 jq（用来解析 GitHub API 的文件清单）" >&2; exit 1
fi

# 列出某 skill 目录下的文件名（GitHub API contents 端点现取，不写死）
list_files() {
  curl -fsSL "${API_BASE}/$1?ref=${BRANCH}" | parse_names
}

installed=0
skipped=0

install_one() { # $1 = skill 名；$2 = 目标目录（已存在时不处理）
  local name="$1" target="$2"
  if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
    echo "跳过 $name：已存在 $target（想覆盖加 --force）"
    skipped=$((skipped + 1)); return 0
  fi
  echo "装 $name："
  local files
  files="$(list_files "$name")"
  [ -n "$files" ] || { echo "error: $name 在 API 上没有文件" >&2; exit 1; }
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '%s\n' "$files" | while read -r f; do echo "  会下载 $name/$f -> $target/$f"; done
    installed=$((installed + 1)); return 0
  fi
  [ "$FORCE" -eq 1 ] && [ -e "$target" ] && rm -rf "$target"
  mkdir -p "$target"
  printf '%s\n' "$files" | while read -r f; do
    curl -fsSL "${RAW_BASE}/${name}/${f}" -o "$target/$f"
    echo "  已下载 $name/$f"
  done
  installed=$((installed + 1))
}

install_agents() { # AGENTS.md 是参考文件，放在 skills 目录顶层
  local target="$DEST/AGENTS.md"
  if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
    echo "跳过 AGENTS.md：已存在 $target（想覆盖加 --force）"
    skipped=$((skipped + 1)); return 0
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "会下载 AGENTS.md -> $target"
    installed=$((installed + 1)); return 0
  fi
  curl -fsSL "${RAW_BASE}/AGENTS.md" -o "$target"
  echo "已下载 AGENTS.md -> $target"
  installed=$((installed + 1))
}

[ "$DRY_RUN" -eq 1 ] && echo "dry-run：只列出，不写文件。目标目录：$DEST"
[ "$DRY_RUN" -eq 0 ] && mkdir -p "$DEST"

for s in $SKILLS; do
  install_one "$s" "$DEST/$s"
done
install_agents

echo
if [ "$DRY_RUN" -eq 1 ]; then
  echo "dry-run 完成：将装 $installed 项、跳过 $skipped 项（已存在）。"
else
  echo "完成：装了 $installed 项，跳过 $skipped 项（已存在，未覆盖）。"
  echo "位置：$DEST"
fi
