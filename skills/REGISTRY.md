# Skill Registry · resume 简历迭代工程

> **定位**：本目录是「**怎么做**」（SOP）的唯一真值；`memory/` 是「**做过什么 / 现在是什么**」（事实）。
> 二者严格分工：事实进 memory，方法进 skill。**不要在 skill 里写投递历史，也不要在 memory 里写操作步骤。**
> 单一真值：每个 skill 的正文在 `skills/<name>/SKILL.md`，本文件只做**索引与触发入口**，不复制正文。

---

## 1. 当前 Skill 速查

| # | Skill | 一句话能力 | 典型触发语 |
|:--|:--|:--|:--|
| 1 | **`resume-tailor`** | 按 JD 从 `memory/` 选材 → STAR 改写 → 关键词对齐自检 → 草稿落 `out/`（**不入库**） | "按这个 JD 改简历" · "针对这个岗位定制一版" · "把这段经历写成 STAR" · "简历里加一条" · "改简历" |
| 2 | **`resume-memory-curator`** | 把零散经历 / 成果 / 反馈 / JD **抽成 md** 沉淀进 `memory/`（命名、出处、占位符、索引登记） | "把这段经历记下来" · "素材整理一下" · "这个数字哪来的" · "更新记忆库" · "归档" |
| 3 | **`resume-deck`** | 要 PPT 版简历 / 作品集 deck 时，路由到**已验证的上游 `ppt-master` skill**（pin 见 `SOURCES.md`） | "做一版 PPT 简历" · "把简历做成 deck" · "作品集幻灯片" · "ppt 版简历" |

> **后续新增 Skill 时**，在本表登记：名称 / 一句话能力 / 典型触发语 / 正文路径。

## 2. 规划中的 Skill（待开题后落地）

| 候选 | 能力 | 依赖 |
|:--|:--|:--|
| `resume-export-docx` | md 草稿 → docx / pdf 排版 | 本机 pandoc / libreoffice 可用性确认后 |
| `resume-review` | 简历评审清单（HR 视角 / 技术面视角） | 素材积累后 |

## 3. 部署与校验

```bash
bash skills/install_project_skills.sh                    # 部署本仓库 3 个 skill 到 .codex/skills（未跟踪）
bash skills/install_project_skills.sh --with-upstream    # 额外把上游 ppt-master 整包复制到 .codex/skills（未跟踪）
bash skills/install_project_skills.sh --check            # 只比对不改；任何不一致 ⇒ exit 1
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/<name>
```

🔴 skill 只在**新会话启动**时载入；发现验证：

```bash
cd resume && codex debug prompt-input hi | tr ',' '\n' | grep -o 'resume-tailor'
```

## 4. 纪律

- **唯一编辑源 = `skills/<name>/`**；⛔ 禁止直接编辑 `.codex/skills/`、`~/.codex/skills/`、`~/.agents/skills/`。
- 命名 kebab-case 且与目录同名；frontmatter 只允许 `name / description / license / allowed-tools / metadata`。
- 第三方 / 大体积 skill **不复制进本仓库**，在 `SOURCES.md` 记 pin，按需部署到未跟踪目录。
