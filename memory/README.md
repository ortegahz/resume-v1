# resume 记忆库（入口说明）

> **一句话**：`memory/memory.md` 是**入口 + 活章**，**历史正文**在 `memory/archive/` 分卷里。
> **找历史**走 `memory.md` §6 导航表（不要线性读归档）；**写方法**去 `skills/`，不要写进 memory。
> 本文件回答四件事：**这库有什么 / 新条目写哪 / 怎么找 / 怎么验**。

---

## 1. 体系总览

| 路径 | 是什么 | 写什么 |
|:--|:--|:--|
| `memory/memory.md` | **入口 + 活章** | 索引头：§0 铁律速览 / §1 状态快照 / §2 关键真值 / §3 素材清单 / §4 目标岗位 / §5 最新结论 / **§6 导航表** / §7 专题档 / §8 工具；活章：`## §N（YYYY-MM-DD）· 标题` |
| `memory/archive/` | **历史正文分卷**（`NN_主题_§a-b_<起>-<止>.md`） | **只增不改**；卷首 5 行 HTML 注释 |
| `memory/rules.md` | **铁律正文** | 不可协商约束，动手前必读 |
| `memory/memory_compact.md` | **5 分钟上手卡** | 新会话 5 分钟建立上下文 |
| `memory/<主题>.md` | **专题档**（按需新建） | 单一主题深挖：基础信息 / 目标岗位 / STAR 素材库 / 某次定制复盘 |
| `memory/private/` | **私密区**（**已 gitignore，不入库**） | 真实手机号 / 邮箱 / 住址 / 薪资等**不进 git** 的值 |
| `skills/` | **方法层**（`REGISTRY.md` + 各 `SKILL.md`） | 「怎么做」：SOP、判据、模板流程 |

### 阅读顺序（新人 / 新会话）

1. `memory/memory_compact.md` —— 5 分钟卡
2. `memory/rules.md` —— 铁律正文（尤其 〇 产物与提交边界 / 一 不编造 / 三 记忆库纪律 / 五 敏感信息）
3. `memory/memory.md` —— 状态（§1）+ 关键真值（§2）+ 素材清单（§3）+ 目标岗位（§4）+ 最新结论（§5）+ **§6 导航表**
4. 需要历史 → 按 **§6.2** 跳到 `archive/NN_*.md` 的对应节（**只读那一节**）
5. 需要「怎么做」 → `skills/REGISTRY.md`

## 2. 新增条目写哪里

| 你要写的东西 | 写到哪 | 怎么写 |
|:--|:--|:--|
| **新章节**（今天做了什么 / 这次定制怎么定的） | `memory/memory.md` **BODY 区** | 在 `<!-- ===== MEMORY BODY START ===== -->` 与 `<!-- ===== MEMORY BODY END ===== -->` **之间**追加 `## §N（YYYY-MM-DD）· 标题`；**同时在 §6.2 索引加一行**。可用 `bash scripts/new_memory.sh section "标题"` 自动落盘 |
| **专题深挖**（一个主题） | `memory/<主题>.md` | 独立文件（`bash scripts/new_memory.sh topic <slug> "标题"`），并在 `memory.md` §7 专题档清单登记 |
| **经历素材 / 成果数字** | `memory/story_bank.md` | 一条 STAR 一行；**数字必须写出处**（哪个项目 / 哪份记录 / 用户口述） |
| **目标岗位 / JD** | `memory/target_roles.md` | 岗位方向 / 必备项 / 加分项 / 关键词 / JD 摘要（拆解模板见 `skills/resume-tailor/templates/jd_intake.md`） |
| **基础信息** | `memory/profile_base.md` | 只写 `{{占位符}}`；真实联系方式放 `memory/private/`（不入库） |
| **铁律** | `memory/rules.md` | 追加到对应小节；同步在 `memory.md` §0 速览补一行 |
| **SOP / 方法** | `skills/<name>/SKILL.md` | **不写进 memory**；在 `skills/REGISTRY.md` 登记 |
| **简历产物**（pdf/docx/图片/草稿） | `out/`（**gitignore**） | ⛔ **永不进 git**；归档到网盘由用户自己管 |
| **外部简历产物 / 交付目录**（别人的 pdf/docx/pptx/图片） | `memory/resume_source_*.md` · `memory/deck_source_*.md` · `memory/resume_deliverables_*.md` | **只提炼文字事实 / 数字 / 口径 / 产物索引成 md**；源文件不入库；纪律见 `memory/rules.md` §八 |

### 活章超窗 ⇒ 滚动归档（**不要手改归档卷**）

- 活区上限建议 `LIVE_MAX_LINES = 1500`（本仓库暂无自动滚动脚本，超窗时**手工**按下面规则切卷）。
- 切卷规则：旧节按 `## §N` 边界切进新卷 `archive/NN_主题_§a-b_<起>-<止>.md`，卷首写 5 行 HTML 注释（§ 区间 / 日期区间 / 切出前的 `memory.md` 行号区间）；
  然后在 `memory.md` §6.2 索引把对应行改成指向归档卷。
- **切分点只落在 `## §N` 标题行之前**，绝不把一节劈成两半。
- 归档卷**只增不改**：一律不许原地改写；要补充就新开一卷。

## 3. 怎么找

| 想找 | 走哪 |
|:--|:--|
| 当前状态 / 下一步 | `memory.md` §1 状态快照 |
| 某次定制为什么这么写 | `memory.md` §6.2 导航表 → 对应 §N（活章）或 `archive/NN_*.md`（历史） |
| 某个数字的出处 | `story_bank.md` 的「出处」列 → 顺着写回 `memory.md` 的 §N |
| 目标岗位要什么 | `target_roles.md` + `skills/resume-tailor/templates/jd_intake.md` |
| 怎么改简历 / 怎么记账 | `skills/REGISTRY.md` |

## 4. 怎么验

```bash
bash scripts/check_repo.sh          # 必需文件齐 + 产物没入库 + skill md5 一致 + 敏感信息扫描
```

人工再确认三条：① 活章里每个数字都能在 `story_bank.md` 找到出处；② 被跟踪文件里没有真实手机号 / 邮箱 / 身份证 / 住址；③ `out/` 里没有东西被 `git add -f` 进来。

## 5. 命名与格式约定

- 专题档：`memory/<snake_case_主题>.md`（如 `profile_base.md` / `target_roles.md` / `story_bank.md`）；带日期的用 `<主题>_<YYYYMMDD>.md`。
- 活章：`## §N（YYYY-MM-DD）· 标题`，N 从 `§001` 起连续递增，**不复用**。
- 引用：写「§编号」或 `` `memory/archive/<卷>:<卷内行号>` ``；⛔ 不要写 `memory.md` 裸全局行号。
- 占位符：一律 `{{字段名}}`（如 `{{姓名}}` `{{手机号}}` `{{目标岗位}}`），真实值不进被跟踪文件。
