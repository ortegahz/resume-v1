---
name: resume-tailor
description: |
  按目标岗位 / JD 从 memory 素材库里选材，改写成 STAR bullet、做完关键词对齐自检，产出**纯文本简历草稿**到 out/（永不进 git）。
  覆盖：JD 拆解、选材与取舍、STAR 改写、关键词覆盖自检、缺口清单、留痕。
  When the user says "按这个 JD 改简历" / "针对这个岗位定制一版" / "把这段经历写成 STAR" /
  "简历里加一条" / "改简历" / "这版简历帮我看看哪里要改" / "换个岗位方向重写一版"，load this skill。
  Near-misses（这些不要用本 skill）：把零散经历 / 旧简历 / 反馈**沉淀进记忆库** → resume-memory-curator；
  要 **PPT 版简历 / 作品集 deck** → resume-deck（走上游 ppt-master）；
  只是导出 docx / pdf 排版 → 等 `resume-export-docx`（暂未落地，先按本 skill 的"导出"一节手工做）。
  Do NOT use it to invent experience or numbers, to edit files under out/ into git, or to record 网盘账号 / 路径。
---

# resume-tailor —— 按 JD 定制简历草稿

> **定位**：本 skill 讲「**怎么把素材变成一版对口的简历**」。
> 「这次投了谁 / 用了哪几条素材 / 为什么这么改」属**事实层** ⇒ 写 `memory/memory.md` 活章，**不写在这里**。
> 不可协商约束见 `memory/rules.md`（本文件只引用条目号，不复制铁律原文）。

---

## 0. 硬约束（先看，违反即作废）

1. **不编造**（铁律 一）：每条经历 / 数字 / 头衔 / 时间必须能在 `memory/` 找到出处；缺素材写 `TODO(缺素材)` 并向用户要。
2. **产物不入库**（铁律 〇）：草稿与成品只写 `out/`；⛔ 不 `git add`、⛔ 不改名绕过 `.gitignore`。
3. **敏感信息**（铁律 五）：被跟踪文件里只放 `{{占位符}}`；真实手机号 / 邮箱 / 住址只在 `out/` 的草稿里临时填（或读 `memory/private/`，该目录未跟踪）。
4. **只做当轮交代的事**（铁律 〇之三）：不擅自生成用户没要求的投递版本。

## 1. 输入

| 输入 | 来源 | 缺了怎么办 |
|:--|:--|:--|
| 目标岗位 / JD | 用户当轮贴的原文，或 `memory/target_roles.md` | 没有 JD ⇒ 先问「投什么岗位 / 有 JD 吗」，不要凭空猜 |
| 经历素材 | `memory/story_bank.md`（STAR + 数字出处） | 素材不够 ⇒ 列缺口清单，向用户要；不要脑补 |
| 基础信息 | `memory/profile_base.md`（占位符） | 缺项用 `{{占位符}}` 留着 |
| 骨架模板 | `skills/resume-tailor/templates/resume_base.md` | 缺失则按 §4 的结构手写 |

## 2. 流程（串行，按序做）

1. **拆 JD**：按 `skills/resume-tailor/templates/jd_intake.md` 拆成「硬门槛 / 必备项 / 加分项 / 关键词 / 隐含要求」；JD 原文要点进 `memory/target_roles.md`，**不要贴整篇原文**。
2. **判匹配度**：逐条关键词对 `story_bank.md`，标 `有 / 部分 / 无`；硬门槛不满足就**先告诉用户**，不要硬凑。
3. **选材**：一页简历只留**最能打**的素材（经验 3~5 条、每条 2~4 个 bullet）；取舍理由写进留痕。
4. **改写**：每条 bullet 用 `动词 + 动作 + 对象 + 结果（数字）`；
   - 动词开头（设计 / 实现 / 主导 / 排查 / 推动 / 优化 …）；
   - 优先写**我的**动作，不写团队泛述；
   - 数字必须来自 `story_bank.md` 的「数字出处」列，**不许改写口径**（如把「峰值」写成「平均」）。
5. **关键词对齐自检**：把 JD 关键词逐个在草稿里 `grep` 一遍；命中不了的，要么补一条真实素材，要么列进缺口清单（**不许硬塞关键词**）。
6. **产出**：草稿写 `out/resume_<岗位方向>_<YYYYMMDD>_v<N>.md`（纯文本 md，方便 git 之外管理）；
   需要 docx / pdf 时在 `out/` 里本地转换（工具见 §5），**产物仍不入库**。
7. **留痕**（铁律 六）：在 `memory/memory.md` 活章追加一节（`bash scripts/new_memory.sh section "投 XX · 定制 vN"`），写清：岗位 / JD 摘要 / 用了哪几条素材 / 改写要点 / 缺口 / 产物文件名（**不贴内容**）。

## 3. 自检清单（交付前逐条过）

- [ ] 每条 bullet 的数字都能在 `story_bank.md` 找到出处
- [ ] JD 硬门槛逐条核过；不满足的已明确告知用户
- [ ] 关键词覆盖表已逐条勾选；未覆盖的进了缺口清单
- [ ] 草稿里没有真实手机号 / 邮箱 / 住址以外的敏感信息；被跟踪文件里只有 `{{占位符}}`
- [ ] 产物只在 `out/`；`git status --porcelain` 里没有任何产物
- [ ] 留痕已写进 `memory/memory.md`，且**没有**贴产物本体

## 4. 草稿结构（默认骨架，模板见 `templates/resume_base.md`）

1. 抬头（姓名 / 目标岗位 / 城市 / 联系方式占位符 / 到岗时间）
2. 一句话定位（3 行以内，必须有素材支撑）
3. 核心技能（按 JD 关键词分组，3~5 组）
4. 工作 / 项目经历（倒序；每条：时间 · 公司/项目 · 角色 · 2~4 个 STAR bullet）
5. 教育背景
6. 证书 / 获奖 / 语言（按需）

## 5. 导出（可选，产物仍不入库）

```bash
mkdir -p out
# md → docx（pandoc 可用时）
command -v pandoc >/dev/null && pandoc out/resume_<...>.md -o out/resume_<...>.docx
# docx → pdf（libreoffice 可用时）
command -v soffice >/dev/null && soffice --headless --convert-to pdf --outdir out out/resume_<...>.docx
```

工具缺失就**直说**，不要假装导出成功；也可以让用户自己在网盘 / 本地工具里排版。
🔴 无论哪种方式，**产物都不进 git**；归档到网盘由用户自己管。

## 6. 与其它 skill 的分工

| 场景 | 走哪个 |
|:--|:--|
| 把经历 / 旧简历 / 反馈沉淀进记忆库 | `resume-memory-curator` |
| 要 PPT 版简历 / 作品集 deck | `resume-deck`（→ 上游 `ppt-master`） |
| 改 skill 本身 / 部署 | `skills/REGISTRY.md` §3 |
