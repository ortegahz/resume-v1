---
name: resume-memory-curator
description: |
  把零散经历 / 成果 / 反馈 / JD / 旧简历**抽成 md 文本**沉淀进 memory 记忆库：分类落位、命名、数字出处、占位符与敏感信息、索引登记、归档纪律。
  覆盖：口述素材入库、旧简历（pdf/docx/图片）转 md、story_bank 维护、缺口清单、活章与专题档分工、归档卷规则。
  When the user says "把这段经历记下来" / "素材整理一下" / "这个数字哪来的" / "更新记忆库" /
  "把这份旧简历拆成素材" / "归档" / "memory 里加一条"，load this skill。
  Near-misses（这些不要用本 skill）：按 JD 选材改写成简历草稿 → resume-tailor；
  要 PPT 版简历 / 作品集 deck → resume-deck；
  改 skill 本身或部署 → skills/REGISTRY.md。
  Do NOT use it to write resume bullets into memory as if they were facts, to store real phone numbers / emails /
  addresses in tracked files, or to keep binary resume files (pdf/docx/图片) inside the repo.
---

# resume-memory-curator —— 素材沉淀进记忆库

> **定位**：本 skill 讲「**怎么把素材变成可 git 管理的事实**」。
> 「这次投了谁 / 改了什么」属事实层，写 `memory/memory.md` 活章；**方法不写进 memory**。
> 不可协商约束见 `memory/rules.md`（本文件只引用条目号）。

---

## 0. 硬约束

1. **一切落成 md 文本**（铁律 〇之二）：图片 / pdf / docx 里的信息**抽成文字**进 memory；图片本身、版式、装饰**不入库**（丢了没关系，原则是方便 git 管理）。
2. **敏感信息不进被跟踪文件**（铁律 五）：真实手机号 / 邮箱 / 身份证 / 住址 / 薪资 ⇒ `memory/private/`（已 gitignore）或只在 `out/` 草稿里临时用。
3. **不编造**（铁律 一）：用户口述也要记出处（`用户口述 YYYY-MM-DD`）；模糊数字记成区间并注明「约」。
4. **事实 vs 方法**（铁律 二）：SOP / 判据写 `skills/`，不写 memory。

## 1. 素材分类与落位

| 素材类型 | 落到哪 | 写法 |
|:--|:--|:--|
| 基础信息（姓名 / 学历 / 技能 / 证书） | `memory/profile_base.md` | 只写 `{{占位符}}`；真实联系方式进 `memory/private/` |
| 经历 / 成果（可量化的） | `memory/story_bank.md` | 一条 STAR 一行；**数字必须写出处** |
| 目标岗位 / JD 要点 | `memory/target_roles.md` | 用 `skills/resume-tailor/templates/jd_intake.md` 拆解后落表；**不贴整篇原文** |
| 一次具体动作（今天做了什么 / 这次定制怎么定的） | `memory/memory.md` **BODY 区活章** | `bash scripts/new_memory.sh section "标题"`；同时在 §6.1 索引加行 |
| 单一主题深挖 | `memory/<主题>.md` | `bash scripts/new_memory.sh topic <slug> "标题"`；在 §7 专题档清单登记 |
| 铁律 / 口径变更 | `memory/rules.md` | 追加到对应小节；同步 `memory.md` §0 速览 |
| 简历产物（pdf/docx/图片/草稿） | `out/`（**gitignore**） | ⛔ 永不进 git；网盘归档由用户自己管 |
| **外部简历产物 / 交付目录**（pdf / docx / pptx / 图片） | `memory/resume_source_*.md` · `memory/deck_source_*.md` · `memory/resume_deliverables_*.md` | 先 `python3 scripts/extract_resume_text.py <文件> [--md] -o /tmp/…` 抽文字，再按 `memory/rules.md` **§八** 写头部（来源 / sha256 / 抽取方式 / 差异 / 缺口）并登记；**源文件不入库** |

## 2. 流程

1. **收集**：用户口述 / 旧简历（pdf · docx · 图片）/ 交付目录 / 项目仓库 / JD。**先抽文本**：`python3 scripts/extract_resume_text.py`（图片与版式信息可丢，只保留事实与数字）；外部产物的完整纪律见 `memory/rules.md` **§八**。
2. **去重**：与 `story_bank.md` 已有条目比对；重复的**合并**（保留更准的数字与出处），不要复制两份。
3. **落位**：按 §1 表分类；不确定归哪类 ⇒ 问一句，不要乱放。
4. **写出处**：每个数字写清来源（`memory.md §NNN` / `用户口述 YYYY-MM-DD` / 某项目记录）；拿不到就写「无量化」。
5. **登记索引**：专题档在 `memory.md` §7 登记；活章在 §6.1 加行。
6. **过闸门**：`bash scripts/check_repo.sh`（必需文件 / 产物未入库 / skill md5 / 敏感信息扫描）。

## 3. 命名与格式

- 专题档：`memory/<snake_case_主题>.md`；带日期用 `<主题>_<YYYYMMDD>.md`。
- 活章：`## §N（YYYY-MM-DD）· 标题`，N 连续递增**不复用**。
- 引用：写「§编号」或 `` `memory/archive/<卷>:<卷内行号>` ``；⛔ 不写 `memory.md` 裸全局行号。
- 占位符：`{{字段名}}`（`{{姓名}}` `{{目标岗位}}` `{{手机号}}` …）。

## 4. 归档（活章超窗时）

- 活区约 1500 行才切；切分点**只落在 `## §N` 标题行之前**。
- 新卷 `memory/archive/NN_主题_§a-b_<起>-<止>.md`，卷首写 5 行 HTML 注释（§ 区间 / 日期区间 / 切出前行号区间）；规则见 `memory/archive/README.md`。
- **归档卷只增不改**；补充请新开一卷。

## 5. 自检清单

- [ ] 新增内容全部是 md 文本，仓库里没有多出任何二进制文件
- [ ] 每个数字都有出处；没有出处的不写进简历素材
- [ ] 被跟踪文件里没有真实手机号 / 邮箱 / 身份证 / 住址 / 薪资
- [ ] 专题档已在 §7 登记、活章已在 §6.1 加行
- [ ] `bash scripts/check_repo.sh` 全绿
