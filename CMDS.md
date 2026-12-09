# CMDS.md — resume 可执行命令清单

> workspace 约定：命令统一登记在这里，别猜。全部命令在仓库根执行（`cd resume`）。
> 依赖：`bash` / `git` / `python3`（`rsync` 可选，缺失时安装脚本退回 `cp -a`）。**无第三方 Python 依赖、不联网。**

## 1. 闸门 / 自检

```bash
# 全量闸门：必需文件齐 + 产物没入库 + skill md5 一致 + 敏感信息扫描
bash scripts/check_repo.sh

# 严格模式：敏感信息扫描命中也算 FAIL（默认只 WARN）
bash scripts/check_repo.sh --strict

# 只看 skill 部署副本是否与源 md5 一致（不改任何文件）
bash skills/install_project_skills.sh --check
```

退出码：`0` 全绿 / `1` 有 FAIL / `2` 用法错误。

## 2. 记忆库记账

```bash
# 新建专题档骨架：memory/<slug>_<YYYYMMDD>.md（已存在则拒绝，不覆盖）
bash scripts/new_memory.sh topic <slug> "标题"

# 往 memory/memory.md 的 BODY 区追加一节活章（自动算下一个 §编号）
bash scripts/new_memory.sh section "投 XX 岗位 · 定制 v1"

# 只打印骨架，不落盘（先看再写）
bash scripts/new_memory.sh section "标题" --dry-run
```

## 3. skill 部署

```bash
# 部署到 repo 级 .codex/skills（默认；覆盖前自动 .bak_<ts> 备份）+ 逐文件 md5 校验
bash skills/install_project_skills.sh

# 额外部署上游 ppt-master 整包到 .codex/skills/ppt-master（未跟踪；PPT 版简历才需要）
bash skills/install_project_skills.sh --with-upstream

# 额外部署到用户级 ~/.codex/skills（+ ~/.minimax/skills 若已存在）—— 想全局生效才用
bash skills/install_project_skills.sh --user

# 只比对不改；任何不一致 ⇒ exit 1
bash skills/install_project_skills.sh --check

# 单个 skill 的 frontmatter / 结构校验（skill-creator 自带）
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/resume-tailor
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/resume-memory-curator
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/resume-deck
```

🔴 skill 只在**新会话启动**时载入；验证发现：

```bash
cd resume && codex debug prompt-input hi | tr ',' '\n' | grep -o 'resume-tailor'
```

## 3.5 外部简历 / 交付物提炼（`memory/rules.md` §八）

```bash
# docx / pptx：纯标准库（zip + XML），只抽文字，图片/版式丢弃
python3 scripts/extract_resume_text.py <文件.docx> -o /tmp/resume.txt
python3 scripts/extract_resume_text.py <deck.pptx> --md -o /tmp/deck.md

# pdf：需要 poppler-utils 的 pdftotext
python3 scripts/extract_resume_text.py <文件.pdf> -o /tmp/resume.txt

# 抽完必须：人工归一 + 数字对账 → 写 memory/resume_source_*.md（含 sha256 / 缺口）→ bash scripts/check_repo.sh
```

## 4. 产物导出（**不入 git**）

```bash
# 草稿 / 成品一律写 out/（已 gitignore，只有 out/.gitkeep 入库）
mkdir -p out
ls -la out

# 提交前确认没有任何产物被 track（应输出 binary_tracked_rc=1）
git ls-files | grep -Ei '\.(pdf|docx?|odt|rtf|pages|png|jpe?g|webp|gif|bmp|tiff?|heic|svg|zip|7z|rar|tar|gz|ttf|otf|woff2?)$'; echo "binary_tracked_rc=$?"
```

## 5. git（**提交需用户当轮明确要求**；不 push、不加 remote）

```bash
git status --porcelain
git ls-files | sed -n '1,200p'
git log --oneline -n 5
```
