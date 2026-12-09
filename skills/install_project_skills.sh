#!/usr/bin/env bash
# 把**本工程专属**的 skill 部署到 Codex 能发现的根（默认只 repo 级；--user 才写用户级）。
#
# 唯一真值：<repo>/skills/<name>/   （本脚本只复制 + md5 校验，不改源）
#
# 🔴 Codex 只认这些根：
#     ✅ <cwd>/.codex/skills/<name>/     （cwd = 本 repo 根时生效）
#     ✅ $CODEX_HOME/skills/<name>/      （任意 cwd 生效）
#     ❌ <repo>/skills/                  （源目录本身不生效）
#
# 用法：
#   bash skills/install_project_skills.sh                  # 部署本仓库 skill 到 .codex/skills
#   bash skills/install_project_skills.sh --user           # 额外部署到 ~/.codex/skills（+ ~/.minimax/skills 若存在）
#   bash skills/install_project_skills.sh --with-upstream  # 额外把上游 ppt-master 整包复制到 .codex/skills（未跟踪）
#   bash skills/install_project_skills.sh --check          # 只比对不改；任何不一致 ⇒ exit 1
# 退出码：0 全绿 / 1 有不一致 / 2 用法错误
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_ROOT="$REPO_ROOT/skills"
REPO_SKILLS="$REPO_ROOT/.codex/skills"
CODEX_SKILLS="${CODEX_HOME:-$HOME/.codex}/skills"
MINIMAX_SKILLS="${MINIMAX_DATA_DIR:-$HOME/.minimax}/skills"

# 🔴 白名单：只有本工程自己的 skill（第三方大包走 UPSTREAM_*，默认不动）
SKILLS=(resume-tailor resume-memory-curator resume-deck)

# 上游 ppt-master（pin 唯一记录在 skills/SOURCES.md；改 pin 必须同步改这里）
UPSTREAM_NAME="ppt-master"
UPSTREAM_SRC="${PPT_MASTER_SRC:-$REPO_ROOT/../ppt-master/skills/ppt-master}"
UPSTREAM_SKILL_MD5="0bfde5895c9e161d672cd07130406805"

MODE=sync
USER_LEVEL=0
WITH_UPSTREAM=0
for arg in "$@"; do
  case "$arg" in
    --check) MODE=check ;;
    --user) USER_LEVEL=1 ;;
    --with-upstream) WITH_UPSTREAM=1 ;;
    -h|--help) sed -n '2,22p' "$0"; exit 0 ;;
    *) echo "用法：bash $0 [--check] [--user] [--with-upstream]" >&2; exit 2 ;;
  esac
done

TS="$(date +%Y%m%d_%H%M%S)"
md5() { md5sum "$1" | cut -d' ' -f1; }
src_files() {
  ( cd "$1" && find . -type f \
      -not -path '*/__pycache__/*' -not -name '*.pyc' -not -name '*.bak_*' \
      | sed 's|^\./||' | sort )
}
copy_tree() {  # $1 src  $2 dst
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --exclude '__pycache__/' --exclude '*.pyc' --exclude '*.bak_*' "$1/" "$2/"
  else
    mkdir -p "$2"
    ( cd "$1" && find . -type f -not -path '*/__pycache__/*' -not -name '*.pyc' -not -name '*.bak_*' -print0 ) \
      | while IFS= read -r -d '' rel; do
          mkdir -p "$2/$(dirname "$rel")"
          cp -p "$1/$rel" "$2/$rel"
        done
  fi
}

roots=("$REPO_SKILLS")
if [ "$USER_LEVEL" -eq 1 ]; then
  roots+=("$CODEX_SKILLS")
  [ -d "$MINIMAX_SKILLS" ] && roots+=("$MINIMAX_SKILLS")
fi

echo "== install_project_skills (resume) =="
echo "源        : $SRC_ROOT"
echo "模式      : $MODE"
echo "白名单    : ${SKILLS[*]}"
echo "目标根    : ${roots[*]}"
[ "$WITH_UPSTREAM" -eq 1 ] && echo "上游      : $UPSTREAM_NAME <- $UPSTREAM_SRC"
echo

fail=0
for root in "${roots[@]}"; do
  echo "-- 目标根 $root"
  if [ "$MODE" = sync ]; then
    if ! mkdir -p "$root" 2>/dev/null; then
      echo "    WARN 无法创建目标根（只读？），跳过：$root"; echo; continue
    fi
    probe="$root/.install_probe.$$"
    if ! { echo ok > "$probe"; } 2>/dev/null; then
      echo "    WARN 目标根不可写，跳过：$root"; echo; continue
    fi
    unlink "$probe" 2>/dev/null || true
  fi

  for name in "${SKILLS[@]}"; do
    src="$SRC_ROOT/$name"
    dst="$root/$name"
    echo "  [$name]"
    if [ ! -f "$src/SKILL.md" ]; then
      echo "    MISMATCH 源缺失：$src/SKILL.md"; fail=1; continue
    fi
    if [ "$MODE" = sync ]; then
      mkdir -p "$dst" 2>/dev/null || { echo "    WARN 无法创建 $dst，跳过"; continue; }
      while IFS= read -r rel; do
        [ -n "$rel" ] || continue
        if [ -f "$dst/$rel" ] && [ "$(md5 "$src/$rel")" != "$(md5 "$dst/$rel")" ]; then
          cp -p "$dst/$rel" "$dst/$rel.bak_$TS"
          echo "    备份 $dst/$rel.bak_$TS"
        fi
      done < <(src_files "$src")
      copy_tree "$src" "$dst" || { echo "    MISMATCH 复制失败：$src -> $dst"; fail=1; continue; }
    fi
    while IFS= read -r rel; do
      [ -n "$rel" ] || continue
      s="$src/$rel"; d="$dst/$rel"
      sm="$(md5 "$s")"
      if [ ! -f "$d" ]; then
        printf '    MISMATCH %-40s src=%s dst=<缺失>\n' "$rel" "$sm"; fail=1; continue
      fi
      dm="$(md5 "$d")"
      if [ "$sm" = "$dm" ]; then
        printf '    OK       %-40s %s\n' "$rel" "$sm"
      else
        printf '    MISMATCH %-40s src=%s dst=%s\n' "$rel" "$sm" "$dm"; fail=1
      fi
    done < <(src_files "$src")
  done

  # ---- 上游 ppt-master（可选；整包复制，绝不拷进仓库）----
  if [ "$WITH_UPSTREAM" -eq 1 ] || [ -d "$root/$UPSTREAM_NAME" ]; then
    echo "  [$UPSTREAM_NAME]（上游 pin，未跟踪）"
    if [ ! -d "$UPSTREAM_SRC" ]; then
      echo "    SKIP 上游源不存在：$UPSTREAM_SRC（可用 PPT_MASTER_SRC 指定）"
    elif [ "$MODE" = sync ] && [ "$WITH_UPSTREAM" -eq 1 ]; then
      if mkdir -p "$root/$UPSTREAM_NAME" 2>/dev/null; then
        copy_tree "$UPSTREAM_SRC" "$root/$UPSTREAM_NAME" || { echo "    MISMATCH 上游复制失败"; fail=1; }
      else
        echo "    WARN 无法创建 $root/$UPSTREAM_NAME，跳过"
      fi
    fi
    d="$root/$UPSTREAM_NAME/SKILL.md"
    if [ -f "$d" ]; then
      dm="$(md5 "$d")"
      if [ "$dm" = "$UPSTREAM_SKILL_MD5" ]; then
        printf '    OK       %-40s %s\n' "SKILL.md(pin)" "$dm"
      else
        printf '    MISMATCH %-40s pin=%s dst=%s\n' "SKILL.md(pin)" "$UPSTREAM_SKILL_MD5" "$dm"; fail=1
      fi
    elif [ "$WITH_UPSTREAM" -eq 1 ] && [ "$MODE" = sync ]; then
      echo "    MISMATCH 上游部署后仍缺 SKILL.md"; fail=1
    else
      echo "    SKIP 未部署（需要时跑 --with-upstream）"
    fi
  fi
  echo
done

echo
if [ "$fail" -ne 0 ]; then
  echo "❌ 存在不一致（mode=$MODE）。改 skills/ 源后重跑：bash skills/install_project_skills.sh"
  exit 1
fi
echo "✅ skill 全部 md5 一致（mode=$MODE）。"
echo "🔴 提醒：skill 只在**新会话启动**时载入；验证：cd $REPO_ROOT && codex debug prompt-input hi | tr ',' '\n' | grep -o 'resume-tailor'"
