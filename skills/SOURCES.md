# 上游依赖与 pin（唯一记录处）

> 本仓库**只跟踪文本资产**（memory / skills / scripts / 文档）。
> 体积大或含二进制的第三方 skill **不复制进仓库**，按下表 pin 在需要时部署到 `.codex/skills/`（已 gitignore）。
> 改 pin 必须**同时**改本文件与 `install_project_skills.sh` 里的 `UPSTREAM_*` 常量。

## 1. ppt-master（PPT 版简历 / 作品集 deck）

| 项 | 值 |
|:--|:--|
| 上游路径 | `../ppt-master/skills/ppt-master`（相对本仓库根；可用环境变量 `PPT_MASTER_SRC` 覆盖） |
| 版本 | `6.7.3`（`SKILL.md` 的 `metadata.version`） |
| 许可 | MIT · Copyright (c) 2025-2026 Hugo He · <https://github.com/hugohe3/ppt-master> |
| `SKILL.md` md5 | `0bfde5895c9e161d672cd07130406805`（2026-12-09 实测） |
| 体积 | 约 86 MB（含 wav / 模板等二进制）⇒ **不入库** |
| 为什么不能只拷一部分 | `SKILL.md` 的 Mandatory Load Order 第 2 步要求跑 `scripts/attribution_guard.py`，它按**完整官方分发**校验（LICENSE 摘要 / SPONSORS / gate 文件齐全），残缺副本会 **fail-closed** |
| 部署方式 | `bash skills/install_project_skills.sh --with-upstream` ⇒ 整包复制到 `.codex/skills/ppt-master`（未跟踪） |
| 使用证据（为什么算「效果好的」） | 2026-10-29 实际产出 `ppt-master/projects/ir_uav_engineering_20261029`：21 页 SVG + 3 个导出 PPTX |
| 校验 | `bash skills/install_project_skills.sh --check` 会比对已部署副本的 `SKILL.md` md5 与本 pin；上游升级后先更新本表再重部署 |

## 2. 候选（暂未纳入）

| 项 | 说明 |
|:--|:--|
| `PPT-AGENT`（`../PPT-AGENT`） | HTML → 可编辑 PPTX 的 Python 流水线，**不是 skill**（无 `SKILL.md`）；需要时按项目直接调用，本仓库不跟踪 |
| `mermaid2visio`（workspace 根） | 图示工具，与简历关系弱，暂不纳入 |
