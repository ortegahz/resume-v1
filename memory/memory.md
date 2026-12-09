<!-- ===== MEMORY HEAD START ===== -->
# resume 记忆库 · 入口 + 活章

> 找历史走 **§6 导航表**（不要线性读归档）；写方法去 `skills/`，不要写进 memory。
> 本文件 = **索引头（本区）+ 活章（BODY 区）**；历史正文在 `memory/archive/`。

## §0 铁律速览（正文在 `memory/rules.md`）

| # | 一句话 |
|:--|:--|
| 〇 | **产物不入库**：pdf/docx/图片/压缩包/字体永不进 git，导出只落 `out/`，网盘由用户自己管 |
| 〇之二 | 只跟踪文本资产；**核心 = memory + skills**，素材一律抽成 md（图片信息可丢） |
| 〇之三 | 任务边界：只做当轮交代的事 |
| 〇之四 | 提交边界：`git add/commit/push` 需当轮明确要求；不 push、不加 remote |
| 一 | **不编造**：每条经历 / 数字 / 头衔都要在 memory 里有出处 |
| 二 | 事实进 `memory/`，方法进 `skills/`，互不复制 |
| 三 | 记忆库纪律：活章只写 BODY 区；归档卷只增不改；改完跑 `scripts/check_repo.sh` |
| 四 | skill 纪律：只改 `skills/` 源 → `install_project_skills.sh` → `--check` exit 0；新会话才生效 |
| 五 | 敏感信息：真实手机号 / 邮箱 / 身份证 / 住址 / 薪资不进被跟踪文件，用 `{{占位符}}` |
| 六 | 可复现留痕：每次定制留「岗位 / JD 摘要 / 选材依据 / 改写要点」，不写产物本体 |
| 七 | 产物去向：只写 `out/`；仓库不记录网盘路径与凭据 |
| 八 | **外部简历 / 交付物提炼**：只提炼文字事实 / 数字 / 口径 / 产物索引成 md；源文件不入库；一版本一文件 + sha256 + 缺口；口径不混称、作废数字零出现、待确认项原样记 |

## §1 状态快照

| 项 | 值 |
|:--|:--|
| 当前目标岗位 | 计算机视觉算法 / 端侧算法工程化 / 算法团队负责人（v8 求职意向） |
| 简历基线版本 | `skills/resume-tailor/templates/resume_base.md`（**模板源**；成品在 `out/`，不入库） |
| PPT 版简历 | 走上游 `ppt-master` v6.7.3（pin 见 `skills/SOURCES.md`；`--with-upstream` 按需部署，**不入库**） |
| 原始简历 | `memory/resume_source_huangzhe_2026.md`（v0 PDF 抽取，7 页；**源 PDF 不入库**） |
| **最新简历（v8，2026-12-08）** | `memory/resume_source_huangzhe_2026_v8_cn.md`（中文 2 页）· `…_v8_en.md`（英文 / Upwork）· `memory/deck_source_huangzhe_2026_v8_cn.md`（28 页讲解 deck 文字）· `memory/resume_deliverables_v8.md`（73 条产物索引 + 口径纪律） |
| 素材齐备度 | v0 + v8 两版简历、讲解 deck、交付物索引均已入库；`story_bank.md` / `profile_base.md` 仍待从它们拆条 |
| 待用户确认（v8 遗留） | ① 入职时间（转正申请书写 2026-08-26，简历写 2026.09–至今）② 专利数量（实际 8 份交底书，简历写 4 项）③ 公司全称（中文「成都浩孚科技」/ 英文简称）④ 教育毕业年份、是否保留求职意向与状态两行 |
| 最近一次定制 | 无（仓库初始化） |
| 下一步 | ① 把 **v8** 的 §2/§3 拆成 `story_bank.md` 的 STAR 条目（出处回指 `resume_source_huangzhe_2026_v8_cn.md` 的小节）；② 贴一份 JD 到 `target_roles.md`；③ 按 `skills/resume-tailor/SKILL.md` 出草稿到 `out/`；④ 上面 4 项待确认事项定了再回填 |

## §2 关键真值（**占位符**；真实值放 `memory/private/`，不入库）

| 字段 | 值 |
|:--|:--|
| 姓名 | 黄喆 |
| 目标岗位方向 | 计算机视觉算法 / 端侧算法工程化 / 算法团队负责人 |
| 当前状态 | 在职（看机会） |
| 当前公司 | 成都浩孚科技（低空安全 / 红外视觉）· 2026.09–至今（简历口径；转正申请书写 2026-08-26 入职，**待确认**） |
| 城市 / 到岗时间 | `{{城市}}` / `{{到岗时间}}` |
| 联系方式 | `{{手机号}}` · `{{邮箱}}` · `{{GitHub/主页}}`（真实值见 `memory/private/contact.md`，该目录已 gitignore） |
| 最高学历 | 北京信息科技大学（原北京机械工业学院）· 自动化 · 全日制本科（起止时间原文未写） |
| 工作年限 | `{{工作年限}}` |

## §3 素材清单（指向专题档）

| 专题档 | 内容 | 状态 |
|:--|:--|:--|
| `memory/profile_base.md` | 基础信息 / 教育 / 技能 / 证书（占位符） | 骨架 |
| `memory/target_roles.md` | 目标岗位与 JD 库 | 骨架 |
| `memory/story_bank.md` | STAR 素材库（数字必带出处） | 骨架 |
| `memory/resume_source_huangzhe_2026.md` | **原始简历 v0 全文抽取**（工作经历 5 段 / 项目 9 个 / 关键数字索引） | ✅ 已入库（联系方式脱敏） |
| `memory/resume_source_huangzhe_2026_v8_cn.md` | **最新简历 v8 中文版**（2 页 docx 抽取；含现岗位「红外弱小无人机检测」+ 关键数字索引 + 与 v0 差异） | ✅ 已入库（联系方式脱敏） |
| `memory/resume_source_huangzhe_2026_v8_en.md` | 最新简历 v8 英文版（Upwork 投递口径） | ✅ 已入库 |
| `memory/deck_source_huangzhe_2026_v8_cn.md` | 28 页项目讲解 deck 逐页文字（风格1 代表；其余 4 套中文 + 5 套英文同源） | ✅ 已入库 |
| `memory/resume_deliverables_v8.md` | v8 交付物索引（73 条 md5 清单 / 版本一览 / **口径与纪律** / 待用户确认 4 项） | ✅ 已入库 |

## §4 目标岗位 / JD 库（摘要，明细在 `memory/target_roles.md`）

| 岗位方向 | 必备项 | 加分项 | 状态 |
|:--|:--|:--|:--|
| `{{岗位方向 A}}` | `{{必备项}}` | `{{加分项}}` | 待填 |

## §5 最新结论

- 仓库初始化：建立 `memory/`（事实）+ `skills/`（方法）+ `scripts/`（记账 / 闸门）骨架；**产物不入库**由 `.gitignore` + `scripts/check_repo.sh` 双重保证。
- 用户拍板（2026-12-09）：**核心文件就是 memory + 项目相关的 skill**；素材一律**抽成 md 文本**方便 git 管理，图片等二进制不入库（丢了图片信息没关系）。
- skill 选型：自建 `resume-tailor` / `resume-memory-curator` / `resume-deck`；PPT 能力复用**已验证**的上游 `ppt-master`（2026-10-29 实测产出 21 页 SVG + 3 个 PPTX），但它 86 MB 含二进制且带 attribution guard（残缺副本 fail-closed）⇒ **只 pin + 按需部署，不拷进仓库**。

## §6 导航表

### 6.1 活章索引（`memory.md` BODY 区）

| § | 标题（简） | 位置 | 起始行 |
|:--|:--|:--|:--|
| §001 | 仓库初始化 | `memory.md` | BODY 区首节 |
| §002 | 范围拍板：核心 = memory + skills | `memory.md` | BODY 区 |
| §003 | 导入原始简历 v0（PDF → md） | `memory.md` | BODY 区 |
| §004 | 导入 v8 最新简历 + deck + 交付物索引；提炼纪律写入 `rules.md` §八 | `memory.md` | BODY 区 |

### 6.2 归档索引（`memory/archive/`，**只增不改**）

<!-- NAV AUTO-GENERATED -->
（暂无归档卷；切卷规则见 `memory/README.md` §2）
<!-- /NAV AUTO-GENERATED -->

## §7 专题档清单

| 文件 | 主题 | 一句话 |
|:--|:--|:--|
| `memory/profile_base.md` | 基础信息 | 姓名 / 教育 / 技能 / 证书，全 `{{占位符}}` |
| `memory/target_roles.md` | 目标岗位 | 岗位方向 + JD 拆解 + 关键词 |
| `memory/story_bank.md` | STAR 素材库 | 经历素材，数字带出处 |
| `memory/resume_source_huangzhe_2026.md` | 原始简历 v0 | 7 页 PDF 抽成的 md 事实源；含 §5 关键数字索引，出处回指 §3.x |
| `memory/resume_source_huangzhe_2026_v8_cn.md` | 最新简历 v8（中文） | **当前基线**；2 页 docx 抽成；含关键数字索引、与 v0 差异、缺口 |
| `memory/resume_source_huangzhe_2026_v8_en.md` | 最新简历 v8（英文） | Upwork 口径；数字与中文版同源 |
| `memory/deck_source_huangzhe_2026_v8_cn.md` | 讲解 deck 文字 | 28 页逐页文字；面试讲解口径与「口径纪律」来源 |
| `memory/resume_deliverables_v8.md` | v8 交付物索引 | 73 条产物路径/页数/大小/md5/来源版本 + 口径纪律 + 待确认项；**产物本体不入库** |
| `memory/private/contact.md`（**未跟踪**） | 私密联系方式 | 真实电话 / 邮箱；永不 `git add` |

## §8 工具

| 命令 | 用途 |
|:--|:--|
| `bash scripts/new_memory.sh topic <slug> "标题"` | 新建专题档骨架 |
| `bash scripts/new_memory.sh section "标题"` | 追加活章（自动下一个 §编号） |
| `bash scripts/check_repo.sh [--strict]` | 闸门 |

<!-- ===== MEMORY HEAD END ===== -->

<!-- ===== MEMORY BODY START ===== -->

## §001（2026-12-09）· 仓库初始化

- 建立骨架：`memory/`（事实）、`skills/`（方法，含各自的 `templates/` 模板源）、`scripts/`（记账 + 闸门）。
- **产物不入库**：`/.gitignore` 挡住 pdf / docx / 图片 / 压缩包 / 字体 / `out/` / `.codex/` / `memory/private/`；`scripts/check_repo.sh` 用 `git ls-files` 复核。
- 部署方式：`skills/install_project_skills.sh`（默认只写 repo 级 `.codex/skills`，`--user` 才写用户级；`--check` 只比对）。
- 待办：填 `profile_base.md` / `story_bank.md` / `target_roles.md`，再按 `skills/resume-tailor/SKILL.md` 出第一版草稿到 `out/`。

## §002（2026-12-09）· 范围拍板：核心 = memory + skills

- 用户明确：**核心文件就是 memory 和项目相关的 skill**；图片等不适合 git 管理的素材不要。
- 素材处理口径：一律**抽成 md 文本**（pdf / docx / 图片里的事实与数字抽出来；版式与图片信息可丢），原则是方便 git 管理。
- skill 落地：自建 3 个（`resume-tailor` / `resume-memory-curator` / `resume-deck`）+ 复用已验证的上游 `ppt-master`（只 pin，见 `skills/SOURCES.md`）。
- 模板归属：模板源跟着 skill 走（`skills/resume-tailor/templates/`），不另起顶层 `templates/`。
- 产物：任何 pdf / docx / pptx / 图片只落 `out/`，**永不进 git**；网盘归档由用户自己管。

## §003（2026-12-09）· 导入原始简历 v0（PDF → md）

- 来源：`/run/media/manu/3061aec8-10bf-45ee-abd2-03ec85b7f084/resume/v0/黄喆简历_2026.pdf`（7 页 A4 · sha256 `87df5a4b6f01f978b7d8875052ba9908ceeb27dccbc6170478dce0f303628aee`）。
- 抽取：`pdftotext -layout`（有文字层，无需 OCR）→ 人工归一断词/字距；**未改动任何数字与结论**；图片 / 版式信息按用户确认丢弃。
- 产物：`memory/resume_source_huangzhe_2026.md`（**入库**）——5 段工作经历（2006.9 起）+ 9 个项目 + §5 关键数字索引。**源 PDF 未拷进仓库**（铁律 〇）。
- 脱敏：电话 / 邮箱在入库文件里写成 `{{手机号}}` / `{{邮箱}}`；真实值落 `memory/private/contact.md`（**未跟踪**，铁律 五）。
- 缺口（原文没有，未脑补）：教育起止时间 / GPA、证书 / 获奖、语言、出生年月、期望薪资、目标岗位方向、各项目团队规模与个人角色边界。
- 下一步：把 §2 / §3 拆成 `story_bank.md` 的 STAR 条目（数字出处回指 `resume_source_*.md §3.x`），并把 §1 / §4 填进 `profile_base.md`。

## §004（2026-12-09）· 导入 v8 最新简历 + deck + 交付物索引；提炼纪律写入 rules §八

- 来源目录：`/run/media/manu/3061aec8-10bf-45ee-abd2-03ec85b7f084/resume/v8`（2026-12-08 生成的「全量保留版」；73 条文档清单）。
- 新增入库 4 个 md（**源 docx / pptx / pdf / png 一律不入库**）：
  - `memory/resume_source_huangzhe_2026_v8_cn.md` ← `中文/黄喆简历_2026_修订版.docx`（sha256 `2c8c3e83…1397`）
  - `memory/resume_source_huangzhe_2026_v8_en.md` ← `English/HuangZhe_Resume_2026_EN.docx`（sha256 `a41a67b7…c465`）
  - `memory/deck_source_huangzhe_2026_v8_cn.md` ← `中文/黄喆简历_2026_项目讲解_风格1-红外暗夜.pptx`（28 slides，sha256 `07e28961…23c6c`；其余 4 套中文 + 5 套英文 deck 同源，未重复提炼）
  - `memory/resume_deliverables_v8.md` ← `v8/README.md` + `v8/文档清单.md` + `../README.md`（版本一览 / 口径与纪律 / 待确认项 / 73 条 md5）
- 抽取工具：新增 `scripts/extract_resume_text.py`（docx/pptx 纯标准库 zip+XML；pdf 走 `pdftotext -layout`），只抽文字，图片 / 版式 / 页脚丢弃。
- **纪律入 rule**：`memory/rules.md` 新增 **§八 外部简历 / 交付物提炼纪律**（提炼什么 / 丢什么、落位与命名、头部必写项、流程、口径纪律）。
- v8 关键事实：新增当前岗位 **成都浩孚科技（低空安全 / 红外视觉）2026.09–至今** + 「红外弱小无人机检测」项目（官方域单帧 F1 0.6565 → 0.9064、系统级 0.9209、业务域 94.75%、NPU 19.6 ms、吞吐 14.04 fps 等）；状态由「已离职」变为「在职（看机会）」。
- 口径纪律（继承自 v8，改写时必须遵守）：单帧 F1 ≠ 系统级 F1 ≠ 业务域 F1；板端时延写「RK3588 int8 板卡实测」；**作废数字零出现**（17.51 fps / 13.131 ms / 「QAT 更准」）。
- **待用户确认 4 项**（原样记录，未私自统一）：入职时间（2026-08-26 vs 2026.09）、专利数量（实际 8 份 vs 简历 4 项）、公司全称中英文、教育毕业年份 + 是否保留求职意向/状态两行。

<!-- ===== MEMORY BODY END ===== -->
