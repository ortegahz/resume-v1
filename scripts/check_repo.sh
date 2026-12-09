#!/usr/bin/env bash
# resume 仓库闸门：① 必需文件齐 ② memory 结构标记 ③ 产物/二进制未入库 ④ skill 部署副本 md5 ⑤ 敏感信息扫描
# 用法：bash scripts/check_repo.sh [--strict]
# 退出码：0 全绿（含 WARN 也算 PASS）/ 1 有 FAIL / 2 用法错误
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT" || exit 2

STRICT=0
case "${1:-}" in
  --strict) STRICT=1 ;;
  "") ;;
  -h|--help) sed -n '2,5p' "$0"; exit 0 ;;
  *) echo "用法：bash $0 [--strict]" >&2; exit 2 ;;
esac

fail=0; warn=0
ok()  { printf '  OK    %s\n' "$1"; }
bad() { printf '  FAIL  %s\n' "$1"; fail=1; }
wrn() { printf '  WARN  %s\n' "$1"; warn=1; }

echo "== check_repo (resume) =="
echo "仓库根：$REPO_ROOT"
echo

echo "[1/5] 必需文件"
REQ=(
  AGENTS.md README.md CMDS.md .gitignore
  memory/README.md memory/memory.md memory/memory_compact.md memory/rules.md
  memory/archive/README.md memory/profile_base.md memory/target_roles.md memory/story_bank.md
  skills/REGISTRY.md skills/SOURCES.md skills/install_project_skills.sh
  skills/resume-tailor/SKILL.md skills/resume-memory-curator/SKILL.md skills/resume-deck/SKILL.md
  scripts/new_memory.sh scripts/check_repo.sh
  scripts/extract_resume_text.py
)
for f in "${REQ[@]}"; do
  if [ -f "$f" ]; then ok "$f"; else bad "缺文件：$f"; fi
done
echo

echo "[2/5] memory.md 结构标记"
for m in "MEMORY HEAD START" "MEMORY HEAD END" "MEMORY BODY START" "MEMORY BODY END"; do
  if grep -q "===== $m =====" memory/memory.md 2>/dev/null; then ok "标记 $m"; else bad "memory/memory.md 缺标记：$m"; fi
done
echo

echo "[3/5] 产物 / 二进制未入库"
if git rev-parse --git-dir >/dev/null 2>&1; then
  BIN_RE='\.(pdf|docx?|odt|rtf|pages|pptx?|odp|key|png|jpe?g|webp|gif|bmp|tiff?|heic|svg|zip|7z|rar|tar|gz|tgz|ttf|otf|woff2?|mp4|mov|wav|mp3)$'
  hits="$(git ls-files | grep -Ei "$BIN_RE" || true)"
  if [ -n "$hits" ]; then
    bad "以下产物被 git 跟踪（违反铁律 〇）："
    printf '%s\n' "$hits" | sed 's/^/        /'
  else
    ok "git ls-files 无 pdf/docx/pptx/图片/压缩包/字体/音视频"
  fi
  echo "        （当前被跟踪文件数：$(git ls-files | wc -l | tr -d ' ')）"

  for p in '^\.codex/' '^\.agents/' '^memory/private/'; do
    n="$(git ls-files | grep -cE "$p" || true)"
    if [ "${n:-0}" -gt 0 ]; then bad "$p 有 $n 个文件被跟踪（应保持未跟踪）"; else ok "$p 未被跟踪"; fi
  done
  extra="$(git ls-files | grep -E '^out/' | grep -v '^out/\.gitkeep$' || true)"
  if [ -n "$extra" ]; then
    bad "out/ 下有非 .gitkeep 文件被跟踪："
    printf '%s\n' "$extra" | sed 's/^/        /'
  else
    ok "out/ 只有 .gitkeep 被跟踪"
  fi
  up="$(git ls-files | grep -E '(^|/)ppt-master/' || true)"
  if [ -n "$up" ]; then bad "上游 ppt-master 被拷进仓库（应只 pin，见 skills/SOURCES.md）"; else ok "上游 ppt-master 未入库"; fi
else
  wrn "尚未 git init，跳过 git 相关检查"
fi
echo

echo "[4/5] skill 部署副本 md5"
if [ -d .codex/skills ]; then
  tmp="$(mktemp)"
  if bash skills/install_project_skills.sh --check >"$tmp" 2>&1; then
    ok "skills/install_project_skills.sh --check 全绿"
  else
    bad "skill 部署副本与源不一致（跑 bash skills/install_project_skills.sh）"
    tail -n 20 "$tmp" | sed 's/^/        /'
  fi
  rm -f "$tmp"
else
  wrn ".codex/skills 未部署（跑 bash skills/install_project_skills.sh）"
fi
echo

echo "[5/5] 敏感信息扫描（被跟踪文件）"
if git rev-parse --git-dir >/dev/null 2>&1; then
  files="$(git ls-files)"
  phone_hits="$(printf '%s\n' "$files" | xargs -r grep -nE '(^|[^0-9])1[3-9][0-9]{9}([^0-9]|$)' 2>/dev/null | grep -v '{{' || true)"
  id_hits="$(printf '%s\n' "$files" | xargs -r grep -nE '(^|[^0-9])[0-9]{17}[0-9Xx]([^0-9A-Za-z]|$)' 2>/dev/null | grep -v '{{' || true)"
  if [ -n "$phone_hits" ] || [ -n "$id_hits" ]; then
    msg="疑似真实手机号 / 身份证出现在被跟踪文件里"
    if [ "$STRICT" -eq 1 ]; then bad "$msg"; else wrn "$msg（--strict 升为 FAIL）"; fi
    [ -n "$phone_hits" ] && printf '%s\n' "$phone_hits" | head -5 | sed 's/^/        /'
    [ -n "$id_hits" ] && printf '%s\n' "$id_hits" | head -5 | sed 's/^/        /'
  else
    ok "未发现手机号 / 身份证样式"
  fi
else
  wrn "尚未 git init，跳过"
fi
echo

echo "== 汇总 =="
if [ "$fail" -ne 0 ]; then
  if [ "$warn" -ne 0 ]; then echo "❌ FAIL（含 WARN）"; else echo "❌ FAIL"; fi
  exit 1
fi
if [ "$warn" -ne 0 ]; then echo "✅ PASS（含 WARN，见上）"; exit 0; fi
echo "✅ PASS"
exit 0
