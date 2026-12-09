# resume 铁律正文

> 本文件是**不可协商约束**的正文；`AGENTS.md` §0 与 `memory/memory.md` §0 只是速览。
> 动手前必读。违反任何一条 = 事故。

## 〇 产物与提交边界

### 〇 产物不入库（**第一铁律**）

- 简历成品与中间产物（`*.pdf *.docx *.doc *.odt *.rtf *.pages`、`*.png *.jpg *.jpeg *.webp *.gif *.bmp *.tif *.tiff *.heic *.svg`、`*.zip *.7z *.rar *.tar *.gz`、字体 `*.ttf *.otf *.woff *.woff2`）**一律不进 git**。
- 导出只落 `out/`（`.gitignore` 已挡，仅 `out/.gitkeep` 入库）。**归档到网盘由用户自己管，本仓库不关心**。
- ⛔ 禁止 `git add -f out/...`；⛔ 禁止把产物改名成 `.md/.txt` 绕过检查。
- 需要在仓库里留「这次简历长什么样」的记录 ⇒ 写**文字留痕**（岗位 / JD 摘要 / 选材 / 改写要点），**不贴产物本体**。

### 〇之二 只跟踪文本资产

- 允许入库：`memory/`、`skills/`（含 `skills/<name>/templates/` 模板源）、`scripts/`、`AGENTS.md`、`README.md`、`CMDS.md`、`.gitignore`。
- **核心文件 = `memory/` + `skills/`**；素材一律**抽成 md 文本**（图片 / 版式信息可丢，原则是方便 git 管理）。
- 任何二进制文件要入库 ⇒ **必须先问用户**。

### 〇之三 任务边界

- 只做用户当轮交代的事；不擅自改写经历事实、不编造数字、不生成用户没要求的投递版本。

### 〇之四 提交边界

- `git add / commit / push` **需用户当轮明确要求**；交付 = 改动清单 + 验证命令 + **明说是否已提交**。
- 默认**不 push、不加 remote**。

## 一 不编造

- 简历里的每条经历 / 数字 / 头衔 / 时间，**必须能在 `memory/` 找到出处**（`story_bank.md` 的「出处」列 → `memory.md` 的 §N）。
- 缺素材 ⇒ 写 `TODO(缺素材)` 并向用户要，**不要脑补**；宁可留空，不可虚构。
- 用户口述的数字也要落一条出处（写明「用户口述，YYYY-MM-DD」）。

## 二 事实 vs 方法

| 层 | 目录 | 写什么 | 不写什么 |
|:--|:--|:--|:--|
| 事实 | `memory/` | 经历、成果、JD、反馈、决策、状态 | 操作步骤 / SOP |
| 方法 | `skills/` | SOP、判据、模板流程、验收清单 | 实验历史 / 当前状态 |

**互不复制**：skill 里不写「上次投了哪几家」，memory 里不写「改简历的七步法」。

## 三 记忆库纪律

- 活章只写 `memory/memory.md` 的 `<!-- ===== MEMORY BODY START/END ===== -->` 之间，格式 `## §N（YYYY-MM-DD）· 标题`；**同时在 §6.1 索引加一行**。
- 专题深挖走 `memory/<主题>.md`，并在 §7 专题档清单登记。
- 归档卷**只增不改**；`NAV AUTO-GENERATED` 块不要手工编辑；切卷只落在 `## §N` 标题行之前。
- 引用写「§编号」或 `` `memory/archive/<卷>:<卷内行号>` ``；⛔ 不写 `memory.md` 裸全局行号。
- 改完必跑 `bash scripts/check_repo.sh` ⇒ 闸门全绿。

## 四 skill 纪律

- **唯一编辑源 = `skills/<name>/`**；⛔ 禁止直接编辑 `.codex/skills/`、`~/.codex/skills/`、`~/.agents/skills/`。
- 命名 kebab-case 且与目录同名；frontmatter 只允许 `name / description / license / allowed-tools / metadata`；触发语 + 近义触发语 + 禁止项写进 `description`。
- 改完：`quick_validate.py skills/<name>` ⇒ `Skill is valid!`；`bash skills/install_project_skills.sh` 部署；`--check` ⇒ exit 0。
- 🔴 skill 只在**新会话启动**时载入；本会话看不到新 skill 属预期。

## 五 敏感信息

- 真实手机号 / 邮箱 / 身份证 / 住址 / 薪资 / 生日**不写进被跟踪文件**；正文用 `{{占位符}}`。
- 真实值放 `memory/private/`（**已 gitignore**）或网盘；仓库不记录网盘路径、账号、凭据。
- `scripts/check_repo.sh` 会扫被跟踪文件里的手机号 / 身份证样式（默认 WARN，`--strict` 升为 FAIL）。

## 六 可复现留痕

每次定制在 `memory/memory.md` 留一节，至少写清：

1. 目标岗位 + JD 摘要（关键词 / 必备项 / 加分项）；
2. 选材依据（用了 `story_bank.md` 哪几条、为什么）；
3. 改写要点（哪些 bullet 重写、哪些删掉、为什么）；
4. 缺口（还缺什么素材 / 哪个数字没出处）；
5. 产物去向（`out/` 里的文件名，**不贴内容**）。

## 七 工具与环境

- 依赖：`bash` / `git` / `python3`（`rsync` 可选）。**无第三方 Python 依赖、不联网、不存凭据。**
- 命令清单统一在 `CMDS.md`，别猜。
