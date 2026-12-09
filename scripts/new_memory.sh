#!/usr/bin/env bash
# 记忆库记账：新建专题档骨架 / 往 memory/memory.md 的 BODY 区追加活章。
# 用法：
#   bash scripts/new_memory.sh topic <slug> "标题" [--dry-run]
#   bash scripts/new_memory.sh section "标题" [--dry-run]
# 退出码：0 成功 / 1 失败（已存在 / 写入失败）/ 2 用法错误
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT" || exit 2
MEM="memory/memory.md"

DRY=0
args=()
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) args+=("$a") ;;
  esac
done

mode="${args[0]:-}"
TODAY="$(date +%Y-%m-%d)"
STAMP="$(date +%Y%m%d)"

case "$mode" in
  topic)
    slug="${args[1]:-}"; title="${args[2]:-}"
    [ -n "$slug" ] && [ -n "$title" ] || { echo "用法：bash $0 topic <slug> \"标题\"" >&2; exit 2; }
    case "$slug" in
      *[!a-z0-9_]*) echo "slug 只允许 [a-z0-9_]：$slug" >&2; exit 2 ;;
    esac
    f="memory/${slug}_${STAMP}.md"
    [ -f "$f" ] && { echo "已存在，拒绝覆盖：$f" >&2; exit 1; }
    body="# ${title}

> 专题档 · 建档 ${TODAY} · **事实层**（方法请写 skills/）
> 登记：记得在 \`memory/memory.md\` §7 专题档清单加一行。

## 1. 背景 / 范围

{{背景}}

## 2. 事实与条目

| # | 条目 | 数字 / 结论 | 出处 |
|:--|:--|:--|:--|
| 1 | {{条目}} | {{数字}} | {{出处}} |

## 3. 结论 / 待办

- {{结论}}
- TODO(缺素材)：{{缺口}}
"
    if [ "$DRY" -eq 1 ]; then
      echo "将创建 $f，内容如下："; printf '%s\n' "$body"; exit 0
    fi
    printf '%s\n' "$body" > "$f" || { echo "写入失败：$f" >&2; exit 1; }
    echo "✅ 已创建 $f"
    echo "🔴 记得在 memory/memory.md §7 专题档清单登记一行"
    ;;

  section)
    title="${args[1]:-}"
    [ -n "$title" ] || { echo "用法：bash $0 section \"标题\"" >&2; exit 2; }
    [ -f "$MEM" ] || { echo "缺 $MEM" >&2; exit 1; }
    # 🔴 只数 **BODY 区**的活章编号：索引头里的 §0~§8 不是活章，不能参与编号
    body_txt="$(awk '/<!-- ===== MEMORY BODY START ===== -->/{f=1;next} /<!-- ===== MEMORY BODY END ===== -->/{f=0} f' "$MEM")"
    last="$(printf '%s\n' "$body_txt" | grep -oE '^## §[0-9]+' | grep -oE '[0-9]+' | sort -n | tail -1)"
    last="${last:-0}"
    next=$((10#$last + 1))
    num="$(printf '%03d' "$next")"
    block="## §${num}（${TODAY}）· ${title}

- 岗位 / 场景：{{}}
- JD 摘要：{{}}
- 选材依据：{{}}
- 改写要点：{{}}
- 缺口：TODO(缺素材) {{}}
- 产物：out/{{文件名}}（**不入库**）
"
    if [ "$DRY" -eq 1 ]; then
      echo "将追加到 $MEM 的 BODY 区："; printf '%s\n' "$block"; exit 0
    fi
    python3 - "$MEM" "$block" <<'PY' || { echo "写入失败：$MEM" >&2; exit 1; }
import pathlib, sys
p = pathlib.Path(sys.argv[1]); block = sys.argv[2]
marker = "<!-- ===== MEMORY BODY END ===== -->"
txt = p.read_text(encoding="utf-8")
if marker not in txt:
    sys.exit("缺 BODY END 标记：" + marker)
txt = txt.replace(marker, block.rstrip("\n") + "\n\n" + marker, 1)
p.write_text(txt, encoding="utf-8")
PY
    echo "✅ 已追加 §${num} 到 $MEM（BODY 区）"
    echo "🔴 记得在 memory/memory.md §6.1 活章索引加一行：| §${num} | ${title} | \`memory.md\` | BODY 区 |"
    ;;

  *)
    echo "用法：bash $0 topic <slug> \"标题\" | section \"标题\" [--dry-run]" >&2
    exit 2
    ;;
esac
