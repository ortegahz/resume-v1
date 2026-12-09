# resume · 5 分钟上手卡

> 新会话先读这张卡，再读 `memory/rules.md`，再看 `memory/memory.md`。

## 30 秒摘要

- 本仓库 = **改简历的素材 + 方法**，**不含简历本体**。
- 简历成品（pdf / docx / 图片）导出到 `out/`（gitignore），**网盘归档由用户自己管**。
- 事实进 `memory/`，方法进 `skills/`；**不编造**任何经历与数字。

## 三条工作线

| 线 | 入口 | 现在到哪 |
|:--|:--|:--|
| 素材沉淀 | `memory/story_bank.md` · `memory/profile_base.md` | 骨架，待填 |
| 岗位对齐 | `memory/target_roles.md` · `skills/resume-tailor/templates/jd_intake.md` | 骨架，待贴 JD |
| 定制产出 | `skills/resume-tailor/SKILL.md` → `out/` | 流程就绪，未产出 |

## 关键事实

- 目标岗位：`{{目标岗位}}`（未指定）
- 基线模板：`skills/resume-tailor/templates/resume_base.md`（占位符版）
- PPT 版简历：走上游 `ppt-master`（pin 见 `skills/SOURCES.md`，`--with-upstream` 部署）
- 真实联系方式：`memory/private/`（**不入库**）

## 动手前必跑

```bash
bash scripts/check_repo.sh
```

## 下一步（按顺序）

1. 填 `memory/profile_base.md`（教育 / 技能 / 证书）。
2. 往 `memory/story_bank.md` 灌 5~10 条 STAR，**每条数字写出处**。
3. 把目标 JD 拆解进 `memory/target_roles.md`（模板 `skills/resume-tailor/templates/jd_intake.md`）。
4. 按 `skills/resume-tailor/SKILL.md` 出草稿到 `out/`，人工通读后再导出 pdf/docx。
