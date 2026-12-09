# resume — 简历迭代工程（只跟踪 memory / skills / 模板源）

> **一句话**：这个仓库存「**改简历需要的素材与方法**」，**不存简历本体**。
> 简历成品（pdf / docx / 图片）导出到 `out/`（已 gitignore），**归档到网盘由你自己管**，本仓库不关心。

## 1. 放什么 / 不放什么

| ✅ 进 git（纯文本资产） | ⛔ 永不入库（产物 / 私密 / 副本） |
|:--|:--|
| `memory/` 经历素材、目标岗位、JD 摘要、反馈、决策留痕 | `*.pdf *.docx *.doc *.odt *.rtf *.pages` |
| `skills/` 改简历 / 沉淀素材的 SOP（**唯一编辑源**） | `*.png *.jpg *.jpeg *.webp *.gif *.svg *.heic` 等图片 |
| `skills/<name>/templates/` 该 skill 自带的模板源（md，全 `{{占位符}}`） | `*.zip *.7z *.rar *.tar.gz` 等压缩包、字体 `*.ttf *.otf *.woff*`、音视频 `*.mp4 *.wav` |
| `skills/SOURCES.md` 上游 pin（如 `ppt-master` v6.7.3） | 上游 `ppt-master` **整包**（86 MB 含二进制）⇒ 只 pin，不入库 |
| `scripts/` 记账 / 闸门脚本 | `out/` `build/` `dist/` `export/` 里的任何导出物 |
| `AGENTS.md` `README.md` `CMDS.md` | `.codex/skills/`（skill 部署副本，脚本生成） |
| | `memory/private/`（真实手机号 / 邮箱 / 住址 / 薪资） |

## 2. 快速上手

```bash
cd resume
bash scripts/check_repo.sh                 # 闸门：产物没入库 / skill md5 一致 / 必需文件齐
bash scripts/new_memory.sh topic story_bank "STAR 素材库"   # 新建专题档骨架
bash scripts/new_memory.sh section "投 XX 岗位 · 定制 v1"     # 往 memory.md 活章追加一节
bash skills/install_project_skills.sh      # 部署 skill 到 .codex/skills（repo 级）
bash skills/install_project_skills.sh --check
```

改简历的完整流程见 `skills/resume-tailor/SKILL.md`；把零散经历沉淀进记忆库见 `skills/resume-memory-curator/SKILL.md`。

## 3. 目录树

```
resume/
├── AGENTS.md                  # 工程铁律（产物不入库 / 不编造 / 事实 vs 方法 / skill 纪律）
├── README.md                  # 本文件
├── CMDS.md                    # 可执行命令清单
├── .gitignore                 # 🔴 挡住 pdf/docx/图片/压缩包/字体/out/部署副本/私密信息
├── memory/                    # 事实层
│   ├── README.md              #   入口说明（有什么 / 新条目写哪 / 怎么找 / 怎么验）
│   ├── memory.md              #   索引头 + 活章（BODY 区）
│   ├── memory_compact.md      #   5 分钟上手卡
│   ├── rules.md               #   铁律正文
│   ├── archive/               #   归档卷（只增不改）
│   ├── profile_base.md        #   基础信息（占位符）
│   ├── target_roles.md        #   目标岗位 / JD 库
│   └── story_bank.md          #   STAR 素材库（数字必须带出处）
├── skills/                    # 方法层（唯一编辑源）
│   ├── REGISTRY.md            #   索引 + 触发入口
│   ├── SOURCES.md             #   上游 pin（ppt-master 路径/版本/md5/许可/使用证据）
│   ├── install_project_skills.sh   # 部署 + md5 校验（--check / --user / --with-upstream）
│   ├── resume-tailor/SKILL.md      # 按 JD 定制简历草稿
│   │   └── templates/              #   resume_base.md / jd_intake.md（占位符）
│   ├── resume-memory-curator/SKILL.md  # 经历/反馈/旧简历抽成 md 沉淀进 memory
│   └── resume-deck/SKILL.md        # PPT 版简历 → 路由到上游 ppt-master
├── .codex/skills/             # 部署副本（gitignore，脚本生成，⛔ 不手改）
├── scripts/
│   ├── new_memory.sh          # 建专题档 / 追加活章骨架
│   └── check_repo.sh          # 闸门（产物不入库 + skill md5 + 必需文件 + 敏感信息扫描）
└── out/                       # 导出区（gitignore；只有 .gitkeep 入库）
```

## 4. 常用命令

见 `CMDS.md`（workspace 约定：命令清单统一放这里，别猜）。

## 5. 设计来源（参考 qlib / yolo / gimbal 三个工程的配置）

| 取自 | 借鉴的约定 |
|:--|:--|
| `gimbal-sot` | 扁平 `memory/` + `skills/` 布局；`AGENTS.md` 铁律表 + 目录约定表 + 「动手前必读」；`memory/README.md` 四问结构；`memory.md` 索引头 + 活章 + BODY 标记；`archive/` 只增不改；`.codex/skills/` 部署副本 gitignore |
| `qlib` | `skills/REGISTRY.md`「事实进 memory、方法进 skill」分工；`install_project_skills.sh` 的 `--check` md5 全绿才算改完、退出码 0/1/2、覆盖前 `.bak_<ts>` 备份；SKILL.md frontmatter 只 `name` + `description`（触发语 + 近义触发语 + 禁止项写进 description） |
| `ultralytics`（yolo） | `memory_compact.md` 5 分钟上手卡；专题档 + 归档卷 + 导航表（§6）三件套；skill 部署后「新会话才生效」的提醒与发现验证命令 |

差异（有意为之）：本仓库**不需要**服务器 / 板卡 / 训练相关铁律；产物不是「跑出来的指标」而是**简历文件**，所以铁律第一条就是**产物不入库**。
