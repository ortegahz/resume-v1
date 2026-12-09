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

## 八 外部简历 / 交付物提炼纪律（「老规矩」）

> 适用：任何**外部**简历产物 —— 单个 pdf / docx / pptx / 图片，或一整个交付目录（如 `…/resume/v8`）。
> 目标：**只把「方便 git 管理」的信息提炼成 md 入库**；产物本体永远留在原处，仓库里只有 md。

### 八.1 只提炼什么 / 丢什么

| ✅ 提炼（进 git） | ⛔ 丢弃（永不进 git） |
|:--|:--|
| 文字事实：简介、个人优势、工作经历、项目描述与业绩 | 图片、截图、逐页 PNG、配图、图标 |
| 数字与口径：F1 / mAP / ms / fps / FAR / AUC / pp 等，**原样保留、不换算** | 版式、配色、字体、动画、页脚 |
| 结构：章节层级、时间线、技能分类 | 二进制源文件本体：pdf / docx / pptx / png / jpg / zip |
| 产物索引：路径 / 语言 / 页数 / 大小 / md5 / 来源版本 | 网盘路径、账号、凭据 |
| 口径纪律与待用户确认项（如「单帧 F1 ≠ 系统级 F1 ≠ 业务域 F1」「作废数字清单」） | — |

### 八.2 落位与命名

| 内容 | 文件 | 说明 |
|:--|:--|:--|
| 简历正文（每语言一份） | `memory/resume_source_<人>_<年>_<版本>_<语言>.md` | 例：`resume_source_huangzhe_2026_v8_cn.md` |
| 讲解 deck 文字 | `memory/deck_source_<人>_<年>_<版本>_<语言>.md` | 同内容多风格 / 多语言**只留一份代表**，并注明其余同源 |
| 交付目录索引 | `memory/resume_deliverables_<版本>.md` | 记 md5 / 页数 / 来源版本，便于核对；**产物本体不入库** |
| 真实联系方式 | `memory/private/contact.md`（**未跟踪**） | 入库文件里只写 `{{手机号}}` / `{{邮箱}}` |

### 八.3 每个提炼文件必须写的头部

1. 来源绝对路径 + 大小 + **sha256**；
2. 抽取工具与命令（`scripts/extract_resume_text.py`；pdf 用 `pdftotext -layout`）+ 抽取日期；
3. 归一处理说明（合并断词 / 去页脚 / 拉开字距归一）＋ **未改动任何数字与结论**；
4. 与旧版的差异（新增岗位 / 项目重组 / 状态变化）；
5. **已知缺口**（原文没写的，**不许脑补**）；
6. 🔴 源文件不拷进仓库；联系方式脱敏。

### 八.4 流程

1. `python3 scripts/extract_resume_text.py <源文件> [--md] -o /tmp/…`（docx / pptx 纯标准库；pdf 需 `pdftotext`）；
2. 归一成 md（章节层级 / 列表 / 表格），**数字逐个与抽取文本对账**（grep 抽查）；
3. 写头部（八.3）＋ **关键数字索引**（每条标原文位置，供 `story_bank.md` 引用）；
4. 在 `memory/memory.md` 登记：§3 素材清单 / §6.1 活章索引 / §7 专题档清单，并追加一节活章（来源、sha256、脱敏、缺口、**待用户确认项**）；
5. `bash scripts/check_repo.sh` 必须 **PASS**（产物未入库 + 敏感扫描 + skill md5）；
6. `git commit`（**需用户当轮明确要求**；不 push、不加 remote）。

### 八.5 口径纪律（从交付物继承，改写 / 汇报时必须遵守）

- 不同口径**不可混称**（例：单帧 F1 ≠ 系统级 F1 ≠ 业务域 F1；板端时延必须写清「RK3588 int8 板卡实测」）。
- **作废数字零出现**（例：`17.51 fps` / `13.131 ms` / 「QAT 更准」）；数字只来自事实池，不凭记忆改写。
- 提炼时发现的**待用户确认项**（入职时间、专利数量、公司全称、毕业年份等）**原样记进 `memory/`**，⛔ 不要私自统一口径。
