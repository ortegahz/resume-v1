# AGENTS.md — resume（简历迭代工程）

> 本文件与 workspace 级 `../AGENTS.md` **合并生效**（workspace 管跨项目通用约定，本文件管本工程；本工程规则优先）。
> **完整铁律正文**：`memory/rules.md`（**动手前必读**）｜**记忆库入口**：`memory/README.md`｜**方法层**：`skills/REGISTRY.md`｜**命令清单**：`CMDS.md`。

## 0. 不可协商约束（违反即事故）

| # | 铁律 | 落地动作 |
|:--|:--|:--|
| 〇 | **产物不入库** | 简历成品与中间产物（`*.pdf/*.docx/*.odt/*.png/*.jpg/*.svg/*.zip` 等）**一律不进 git**；导出只落 `out/`（已 gitignore），**归档到网盘由用户自己管，本仓库不关心** |
| 〇之二 | **只跟踪文本资产** | **核心文件 = `memory/`（事实）+ `skills/`（方法）**；素材一律**抽成 md 文本**（图片 / 版式信息丢了没关系，原则是方便 git 管理）；另允许 `scripts/` 与文档；任何二进制文件要入库，**必须先问用户** |
| 〇之三 | **任务边界** | 只做用户当轮交代的事；不擅自改写经历事实、不编造数字、不生成用户没要求的投递版本 |
| 〇之四 | **提交边界** | `git add/commit/push` **需用户当轮明确要求**；交付 = 改动清单 + 验证命令 + 明说是否已提交；**不 push**、不加 remote（除非用户要求） |
| 一 | **不编造** | 简历里的每条经历 / 数字 / 头衔必须能在 `memory/` 找到出处；缺素材就写 `TODO(缺素材)` 并向用户要，**不要脑补** |
| 二 | **事实 vs 方法** | 事实（经历、成果、JD、反馈、决策）进 `memory/`；方法（SOP、判据、模板流程）进 `skills/`；**互不复制** |
| 三 | **记忆库纪律** | 新条目按 `memory/README.md` §2 写；活章只写 `memory.md` 的 BODY 区；归档卷**只增不改**；改完跑 `bash scripts/check_repo.sh` |
| 四 | **skill 纪律** | 唯一编辑源 = `skills/<name>/`；⛔ 禁止直接编辑 `.codex/skills/` 与 `~/.codex/skills/`；改完 `bash skills/install_project_skills.sh` 部署 + `--check` ⇒ exit 0；**skill 只在新会话启动时载入** |
| 五 | **敏感信息** | 手机号 / 邮箱 / 身份证 / 住址 / 薪资等真实值**不写进被跟踪文件**；正文用 `{{占位符}}`，真实值放 `memory/private/`（已 gitignore）或网盘 |
| 六 | **可复现留痕** | 每次定制在 `memory/` 留一条：目标岗位 / JD 摘要 / 选材依据 / 改写要点（**不写产物本体**） |
| 七 | **产物去向** | 生成物只写 `out/`；用户自行上传网盘；**仓库不记录网盘路径、账号与凭据** |

## 1. 目录约定（什么放哪）

| 路径 | 是什么 | 允许的操作 |
|:--|:--|:--|
| `memory/` | **事实层**：`README.md` 入口说明 / `memory.md` 索引头+活章 / `rules.md` 铁律正文 / `memory_compact.md` 5 分钟卡 / `archive/` 归档卷 / `<主题>.md` 专题档 / `private/`（**未跟踪**，放真实联系方式） | ✅ 编辑（**归档卷只增不改**） |
| `skills/` | **方法层唯一真值**：`<name>/SKILL.md` + `REGISTRY.md` 索引 + `install_project_skills.sh` | ✅ 编辑（改完必部署 + `--check`） |
| `.codex/skills/` | skill **部署副本**（repo 级；**已 gitignore**） | ⛔ **禁止直接编辑**；只能由 `skills/install_project_skills.sh` 写入 |
| `skills/<name>/templates/` | 该 skill 自带的**纯文本模板源**（如 `resume-tailor/templates/resume_base.md`、`jd_intake.md`，全用 `{{占位符}}`） | ✅ 编辑（跟着 skill 走，不另起顶层目录） |
| 上游 `ppt-master` | **不入库**（约 86 MB 含二进制）；pin（路径 / 版本 / md5 / 许可 / 使用证据）记在 `skills/SOURCES.md`，按需 `bash skills/install_project_skills.sh --with-upstream` 部署到**未跟踪**的 `.codex/skills/ppt-master` | ⛔ 不拷进仓库、⛔ 不改上游包（残缺副本会被它的 attribution guard fail-closed） |
| `scripts/` | `new_memory.sh`（建条目骨架）/ `check_repo.sh`（闸门） | ✅ 编辑 |
| `out/` | **导出区**（pdf/docx/图片/草稿），**已 gitignore**，只有 `.gitkeep` 入库 | ✅ 随便写；⛔ **永不 `git add -f`** |
| `AGENTS.md` / `README.md` / `CMDS.md` | 工程规则 / 说明 / 命令清单 | ✅ 编辑 |

## 2. 动手前必读（顺序固定）

1. `memory/memory_compact.md` —— 5 分钟建立上下文（当前目标岗位 / 素材齐不齐 / 下一步）
2. `memory/rules.md` —— 铁律正文（尤其 〇 产物与提交边界 / 一 不编造 / 三 记忆库纪律 / 四 skill 纪律 / 五 敏感信息）
3. `memory/memory.md` —— 状态（§1）+ 关键真值（§2）+ 素材清单（§3）+ 目标岗位（§4）+ 最新结论（§5）+ **§6 导航表**
4. 需要历史 → 按 **§6.2** 跳到 `memory/archive/NN_*.md` 的对应节（**只读那一节**；⛔ 不要线性读归档）
5. 要把改简历流程 SOP 化 → `skills/REGISTRY.md`

🔖 引用一律写「§编号」或 `` `memory/archive/<卷>:<卷内行号>` ``；**不要写 `memory.md` 的裸全局行号**（新增章节会让它整体平移）。

## 3. 记忆库纪律（摘要，正文在 `rules.md` §三）

- 新章节：`memory/memory.md` 的 `<!-- ===== MEMORY BODY START/END ===== -->` **之间**追加 `## §N（YYYY-MM-DD）· 标题`（或 `bash scripts/new_memory.sh section "标题"`）；
  **同时在 §6.2 索引加一行**（`§编号｜标题（简）｜memory.md｜起始行`）。
- 专题深挖：`memory/<主题>.md`（或 `bash scripts/new_memory.sh topic <slug> "标题"`），并在 `memory.md` §7 专题档清单登记。
- **归档卷只增不改**；`NAV AUTO-GENERATED` 块**不要手工编辑**。
- 改完必跑 `bash scripts/check_repo.sh` ⇒ **闸门全绿**。

## 4. skill 纪律（摘要，正文在 `rules.md` §四）

- **唯一编辑源 = `skills/<name>/`**；⛔ 禁止直接编辑 `.codex/skills/`、`~/.codex/skills/`、`~/.agents/skills/`。
- 命名 kebab-case 且与目录同名；frontmatter 只允许 `name / description / license / allowed-tools / metadata`。
- 改完：`python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/<name>` ⇒ `Skill is valid!`；
  再 `bash skills/install_project_skills.sh`（默认只部署 repo 级）+ `bash skills/install_project_skills.sh --check` ⇒ exit 0。
- 🔴 **skill 只在新会话启动时载入**：本会话看不到新 skill 属预期行为。

## 5. 环境与依赖

本机 `bash` / `git` / `python3` / `rsync`（缺失时安装脚本自动退回 `cp -a`）即可，**无第三方 Python 依赖**。
🔴 本仓库**不联网、不存凭据、不记录网盘账号**；导出与上传由用户自己在网盘完成。
