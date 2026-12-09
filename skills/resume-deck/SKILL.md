---
name: resume-deck
description: |
  需要 **PPT 版简历 / 作品集 deck** 时，先按 resume-tailor 出 md 草稿，再路由到**已验证的上游 ppt-master skill**（v6.7.3，MIT）生成可编辑 PPTX；产物只落 out/，永不入库。
  覆盖：前置部署检查、上游 pin 校验、路线选择（Generate PPTX）、产物落位、与 resume-tailor 的分工。
  When the user says "做一版 PPT 简历" / "把简历做成 deck" / "作品集幻灯片" / "ppt 版简历" /
  "把这份简历排成 PPT" / "做个自我介绍 deck"，load this skill。
  Near-misses（这些不要用本 skill）：只要 md / docx / pdf 简历 → resume-tailor；
  只是把素材沉淀进记忆库 → resume-memory-curator；
  与简历无关的通用 PPT 需求 → 直接用上游 ppt-master（不必经本 skill）。
  Do NOT use it to copy the upstream ppt-master package into this repo (86 MB, 含二进制),
  to modify the upstream package, or to commit any pptx / svg / mp4 output.
---

# resume-deck —— PPT 版简历 / 作品集（路由到上游 ppt-master）

> **定位**：本 skill 只做**路由与纪律**；PPT 的生成流程由上游 `ppt-master` skill 拥有。
> 上游 pin（路径 / 版本 / md5 / 许可 / 使用证据）唯一记录在 `skills/SOURCES.md`。
> 不可协商约束见 `memory/rules.md`（本文件只引用条目号）。

---

## 0. 硬约束

1. **上游包不进本仓库**（铁律 〇之二）：`ppt-master` 约 86 MB 且含二进制 ⇒ 只 pin + 按需部署到 `.codex/skills/ppt-master`（**已 gitignore**）。
2. **不改上游包**：上游 `SKILL.md` 的 Mandatory Load Order 第 2 步会跑 `scripts/attribution_guard.py`，它按**完整官方分发**校验；残缺或被改的副本会 **fail-closed**。⛔ 不要「只拷几个文件」。
3. **产物不入库**（铁律 〇）：`*.pptx / *.svg / *.mp4 / *.wav / *.png` 一律落 `out/`；⛔ 不 `git add`、⛔ 不改名绕过。
4. **不编造**（铁律 一）：deck 上的每个数字都要能在 `memory/story_bank.md` 找到出处。

## 1. 前置检查（缺一项就停下来告诉用户）

```bash
# ① 上游是否已部署到本仓库的 .codex/skills（未跟踪）
ls .codex/skills/ppt-master/SKILL.md 2>/dev/null || bash skills/install_project_skills.sh --with-upstream

# ② pin 是否仍一致（SKILL.md md5 必须等于 SOURCES.md 记录值）
bash skills/install_project_skills.sh --check
```

- 上游路径默认 `../ppt-master/skills/ppt-master`，可用 `PPT_MASTER_SRC=/abs/path` 覆盖。
- pin 不一致（上游升级）⇒ **先更新 `skills/SOURCES.md` 再重部署**，不要静默用新版本。

## 2. 流程

1. **先出内容**：按 `resume-tailor` 走完「拆 JD → 选材 → STAR 改写 → 关键词自检」，得到 `out/resume_<方向>_<YYYYMMDD>_v<N>.md`。
2. **再选路线**：加载上游 `ppt-master`，按它的 `workflows/routing.md` 选**一条**顶层路线（简历 / 作品集一般走 **Generate PPTX**；要保留既有 PPTX 原生设计才走 Edit Native PPTX）。
3. **执行上游流程**：严格按上游选中的 runtime authority 串行执行；`⛔ BLOCKING` 闸门要等用户确认，**不要替用户决定**。
4. **产物落位**：所有生成物（SVG / PPTX / 校验产物）放 `out/`（可 `out/deck_<YYYYMMDD>/`）；⛔ 不进 git。
5. **留痕**（铁律 六）：在 `memory/memory.md` 活章记：岗位 / 用了哪些素材 / deck 页数与路线 / 产物文件名（**不贴内容**）。

## 3. 与其它 skill 的分工

| 场景 | 走哪个 |
|:--|:--|
| 只要 md / docx / pdf 简历 | `resume-tailor` |
| 素材沉淀 / 旧简历抽 md | `resume-memory-curator` |
| 通用 PPT（与简历无关） | 直接用上游 `ppt-master`，不必经本 skill |

## 4. 自检清单

- [ ] 上游已部署且 `--check` 全绿（pin 未漂移）
- [ ] deck 上每个数字都能在 `story_bank.md` 找到出处
- [ ] 所有 pptx / svg / 图片 / 音视频只在 `out/`，`git status --porcelain` 干净
- [ ] 上游包**没有**被拷进本仓库（`git ls-files | grep ppt-master` 为空）
- [ ] 留痕已写进 `memory/memory.md`
