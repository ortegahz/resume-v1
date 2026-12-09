# v8 交付物索引（全量保留版）

> **来源目录**：`/run/media/manu/3061aec8-10bf-45ee-abd2-03ec85b7f084/resume/v8`（2026-12-08 生成；本索引整理于 2026-12-09）
> **来源文件**：`v8/README.md`（v8 自述）＋ `v8/文档清单.md`（构建脚本生成的 73 条 md5 清单）＋ `../README.md`（v0~v8 版本一览）
> 🔴 **产物本体不入库**（28 pptx / 7 docx / 36 pdf / 2 张总览 png 全部留在原目录）；本文件只记「**有什么、在哪、多大、md5 前 8 位、来自哪个版本**」，方便 git 追踪与核对。
> **复算**：`cd /run/media/manu/3061aec8-10bf-45ee-abd2-03ec85b7f084/resume/v8 && md5sum <路径>`（清单里记的是前 8 位）。

---

## 1. 目录结构

| 目录 | 文件数 | 类型分布 |
|:--|--:|:--|
| `中文/` | 153 | .png×141、.pdf×6、.pptx×5、.docx×1 |
| `English/` | 155 | .png×143、.pdf×6、.pptx×5、.docx×1 |
| `历史版本文档/` | 47 | .pdf×24、.pptx×18、.docx×5 |
| `src/` | 3435 | .png×3370、.jpg×40、.js×16、.py×9 |

> `src/` 是生成 deck 用的脚本与自制配图（3,370 张 png + 40 张 jpg），**同样不入库**。

## 2. 版本一览（v0~v8，摘自 `../README.md`）

| 版本 | 简历 | 项目介绍 | 这一版做了什么 |
|---|---|---|---|
| **v0** | `黄喆简历_2026.pdf` | — | 你提供的原始简历（输入基线） |
| **v1** | docx + 预览 PDF | 18 页 PPT + 预览 PDF + 18 张 PNG | 首版：浅色矢量风格 |
| **v2** | docx + 预览 PDF | 24 页 PPT + 预览 PDF + 24 张 PNG | 浅色页 + 6 张深色实测图 |
| **v3** | docx + 预览 PDF | 24 页 PPT + 预览 PDF + 24 张 PNG + src | 整篇统一**深色科技风**重制 |
| **v4** | docx + 预览 PDF | **27 页 PPT × 5 套风格** + 各自预览 + `风格对比总览.png` + src | 新增 3 页亮点项目深潜；同一内容 5 套风格任选 |
| **v5** | docx + 预览 PDF（沿用 v2 定稿） | **10 份 PPT（共 142 页）** + 各自预览 + `内容架构对比总览.png` + src | **每份内容重新设计**（不是同内容换皮），10 套主题，套内风格统一；40 张配图全部自己生成 |
| **v6** | docx + 预览 PDF（沿用 v2 定稿） | **5 份 PPT（每份 28 页）** + 各自预览 + `风格对比总览.png` + src | **内容完整相同（大同小异）、5 套风格任选**；按你的澄清重做：内容不拆，20 张配图全部自己生成 |
| **v7** | **英文简历**（docx + 预览 PDF，2 页） | **5 份英文 PPT（每份 28 页）** + 各自预览 + `Style_Comparison_Overview.png` + src | **纯英文版（Upwork 用）**：内容完整、彼此大同小异、5 套风格；全英文无中文残留，数字与中文版同源 |
| **v8** | 中文简历 + 英文简历（各 2 页） | **中文 5 套 + 英文 5 套 PPT（各 28 页）** + 全部预览 + 两张风格对比总览 + 历史版本文档 + src | **全量保留版**：中文 / 英文 / v0~v5 历史文档全部汇总进同一目录，73 个文档逐个 md5 可核对 |

## 3. v8 自述要点（摘自 `v8/README.md`）

### 3.1 当前主用文档（面试 / 投递直接用）

| 语言 | 简历 | 项目介绍 PPT | 风格对比 |
|---|---|---|---|
| 中文 | 黄喆简历_2026_修订版.docx（2 页） | 5 套风格 × 28 页 | 风格对比总览.png |
| English | HuangZhe_Resume_2026_EN.docx（2 页） | 5 套风格 × 28 页 | Style_Comparison_Overview.png |

5 套风格（中文与英文一一对应）：
1 红外暗夜 Infrared Midnight ｜ 2 极简浅色 Minimal Light ｜ 3 工程蓝图 Blueprint ｜
4 暖调杂志 Warm Editorial ｜ 5 霓虹渐变 Neon Gradient

内容口径：5 份 PPT 内容完整相同（大同小异），28 页结构一致 ——
封面 → 四个数字 → 个人优势 → 职业轨迹（6 段工作经历 + 三次跃迁）→ 现项目全链路（背景 / 全链路 /
表征 / 精度 / 业务域迁移与结果 / 板端性能 / 实时流水线 / 量化 / SDK / 数据工具链 / 方法论）→
过往项目（火焰·烟雾·电弧 / 消防 RAG / 智慧课堂 / 考勤·定位·影院）→ 技能矩阵 → 教育·知识产权·求职意向 → 结尾。

### 3.2 文档统计

- 文档本体（pptx / docx / pdf）：**71 个** = 28 个 pptx + 7 个 docx + 36 个 pdf
  - 中文当前：12 个（5 pptx + 1 docx + 6 pdf）
  - 英文当前：12 个（5 pptx + 1 docx + 6 pdf）
  - 历史版本：47 个（v0 1 / v1 4 / v2 4 / v3 4 / v4 12 / v5 22）
- 另有 2 张风格对比总览图（中文 1 + 英文 1）；文档清单.md 共 **73 条记录**（71 个文档 + 2 张总览图）
- 逐页 PNG 预览：10 套 PPT × 28 页 + 英文简历 2 页（每个预览目录的 PNG 数 = 对应 PDF 页数，已逐个核对）
- 每一份文档都与来源版本 **md5 逐字节一致**（见 文档清单.md）

### 3.3 口径与纪律（所有版本共用）

- 单帧 F1 0.9064 ≠ 系统级 0.9209 ≠ 业务域 94.75%，三者不混称；
- 板端时延一律写「RK3588 int8 板卡实测」；契约测试写「全部通过」；
- 作废数字（17.51 fps / 13.131 ms / QAT 更准）与脱敏词零出现；
- 数字只来自事实池（src/cn/facts.js 与 src/en/facts_en.js 同源），审计用数字白名单校验。

### 3.4 仍需用户确认（内容层面，沿用未改）

1. 入职时间：转正申请书写 2026-08-26 入职，简历与 PPT 仍写 2026.09–至今。
2. 专利数量：实际已有 8 份交底书，简历与 PPT 仍写 4 项。
3. 公司全称：中文写「成都浩孚科技」，英文写 Chengdu Haofu Technology 等简称。
4. 教育经历毕业年份、是否保留求职意向 / 状态两行。

## 4. 文档清单（73 条，摘自 `v8/文档清单.md`；md5 为前 8 位）

| 路径 | 语言 | 页数 | 大小 | md5 | 来源 |
|---|---|---|---|---|---|
| English/HuangZhe_Resume_2026_Deck_Style1-InfraredMidnight.pptx | English | 28 slides | 6.41 MB | 9715ef84 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style1-InfraredMidnight_preview.pdf | English | 28 pages | 1.26 MB | 8c68db31 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style2-MinimalLight.pptx | English | 28 slides | 3.68 MB | f8f6d592 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style2-MinimalLight_preview.pdf | English | 28 pages | 1.06 MB | 0a01d6e0 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style3-Blueprint.pptx | English | 28 slides | 4.39 MB | 7972330a | v7 |
| English/HuangZhe_Resume_2026_Deck_Style3-Blueprint_preview.pdf | English | 28 pages | 1.51 MB | 6dce6f4d | v7 |
| English/HuangZhe_Resume_2026_Deck_Style4-WarmEditorial.pptx | English | 28 slides | 38.95 MB | 48443317 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style4-WarmEditorial_preview.pdf | English | 28 pages | 1.58 MB | f0fae148 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style5-NeonGradient.pptx | English | 28 slides | 9.46 MB | 1b72f942 | v7 |
| English/HuangZhe_Resume_2026_Deck_Style5-NeonGradient_preview.pdf | English | 28 pages | 1.21 MB | 82dc04d5 | v7 |
| English/HuangZhe_Resume_2026_EN.docx | English | - | 0.04 MB | 556d39e3 | v7 |
| English/HuangZhe_Resume_2026_EN_preview.pdf | English | 2 pages | 0.08 MB | 889943bf | v7 |
| English/Style_Comparison_Overview.png | English | - | 1.34 MB | 3358ad6f | v7 |
| 中文/风格对比总览.png | 中文 | - | 1.26 MB | aa0ecc6b | v6 |
| 中文/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | 8af1f269 | v6 |
| 中文/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 852326b0 | v6 |
| 中文/黄喆简历_2026_项目讲解_风格1-红外暗夜.pptx | 中文 | 28 slides | 6.42 MB | 79afb077 | v6 |
| 中文/黄喆简历_2026_项目讲解_风格1-红外暗夜_预览.pdf | 中文 | 28 pages | 1.76 MB | 6333f235 | v6 |
| 中文/黄喆简历_2026_项目讲解_风格2-极简浅色.pptx | 中文 | 28 slides | 3.70 MB | 8a1cd9c3 | v6 |
| 中文/黄喆简历_2026_项目讲解_风格2-极简浅色_预览.pdf | 中文 | 28 pages | 1.55 MB | f033fe7f | v6 |
| 中文/黄喆简历_2026_项目讲解_风格3-工程蓝图.pptx | 中文 | 28 slides | 4.41 MB | dec81c5a | v6 |
| 中文/黄喆简历_2026_项目讲解_风格3-工程蓝图_预览.pdf | 中文 | 28 pages | 2.00 MB | effe9a0c | v6 |
| 中文/黄喆简历_2026_项目讲解_风格4-暖调杂志.pptx | 中文 | 28 slides | 38.97 MB | da3faead | v6 |
| 中文/黄喆简历_2026_项目讲解_风格4-暖调杂志_预览.pdf | 中文 | 28 pages | 2.06 MB | b405f53d | v6 |
| 中文/黄喆简历_2026_项目讲解_风格5-霓虹渐变.pptx | 中文 | 28 slides | 9.48 MB | d78793b7 | v6 |
| 中文/黄喆简历_2026_项目讲解_风格5-霓虹渐变_预览.pdf | 中文 | 28 pages | 1.70 MB | 8e808bf2 | v6 |
| 历史版本文档/v0/黄喆简历_2026.pdf | 中文 | 7 pages | 1.29 MB | 6c64ace6 | v0 |
| 历史版本文档/v1/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | ca8ee136 | v1 |
| 历史版本文档/v1/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 7af643cd | v1 |
| 历史版本文档/v1/黄喆简历_2026_项目讲解.pptx | 中文 | 18 slides | 0.08 MB | 70792278 | v1 |
| 历史版本文档/v1/黄喆简历_2026_项目讲解_预览.pdf | 中文 | 18 pages | 0.97 MB | 73769a91 | v1 |
| 历史版本文档/v2/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | 8af1f269 | v2 |
| 历史版本文档/v2/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 852326b0 | v2 |
| 历史版本文档/v2/黄喆简历_2026_项目讲解.pptx | 中文 | 24 slides | 6.72 MB | d4cf0798 | v2 |
| 历史版本文档/v2/黄喆简历_2026_项目讲解_预览.pdf | 中文 | 24 pages | 2.12 MB | 2059ced2 | v2 |
| 历史版本文档/v3/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | 8af1f269 | v3 |
| 历史版本文档/v3/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 852326b0 | v3 |
| 历史版本文档/v3/黄喆简历_2026_项目讲解.pptx | 中文 | 24 slides | 9.66 MB | 5e50ea74 | v3 |
| 历史版本文档/v3/黄喆简历_2026_项目讲解_预览.pdf | 中文 | 24 pages | 3.13 MB | d56cae8d | v3 |
| 历史版本文档/v4/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | 8af1f269 | v4 |
| 历史版本文档/v4/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 852326b0 | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解.pptx | 中文 | 27 slides | 10.66 MB | 9fd804d2 | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_预览.pdf | 中文 | 27 pages | 3.29 MB | 6d48d695 | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格2-极简浅色.pptx | 中文 | 27 slides | 6.14 MB | 7a5827b0 | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格2-极简浅色_预览.pdf | 中文 | 27 pages | 2.76 MB | c65f78af | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格3-工程蓝图.pptx | 中文 | 27 slides | 9.90 MB | 24f7b4ac | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格3-工程蓝图_预览.pdf | 中文 | 27 pages | 3.38 MB | 161a8919 | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格4-暖调杂志.pptx | 中文 | 27 slides | 13.21 MB | c9d15f4d | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格4-暖调杂志_预览.pdf | 中文 | 27 pages | 3.68 MB | ff8f783a | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格5-活力渐变.pptx | 中文 | 27 slides | 5.65 MB | 41fc29af | v4 |
| 历史版本文档/v4/黄喆简历_2026_项目讲解_风格5-活力渐变_预览.pdf | 中文 | 27 pages | 2.72 MB | bfe4182a | v4 |
| 历史版本文档/v5/黄喆简历_2026_修订版.docx | 中文 | - | 0.04 MB | 8af1f269 | v5 |
| 历史版本文档/v5/黄喆简历_2026_修订版_预览.pdf | 中文 | 2 pages | 0.35 MB | 852326b0 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_01-问题驱动.pptx | 中文 | 18 slides | 2.81 MB | 8c5ef95f | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_01-问题驱动_预览.pdf | 中文 | 18 pages | 1.42 MB | 93b1dc03 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_02-数据说话.pptx | 中文 | 15 slides | 2.36 MB | 1726f500 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_02-数据说话_预览.pdf | 中文 | 15 pages | 1.18 MB | 5ecde3a2 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_03-端侧工程.pptx | 中文 | 16 slides | 3.32 MB | fd817dba | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_03-端侧工程_预览.pdf | 中文 | 16 pages | 1.37 MB | 0c094e6a | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_04-算法专版.pptx | 中文 | 16 slides | 2.54 MB | 58f4ea74 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_04-算法专版_预览.pdf | 中文 | 16 pages | 1.35 MB | 24b0d902 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_05-职业叙事.pptx | 中文 | 13 slides | 2.85 MB | 772ffb43 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_05-职业叙事_预览.pdf | 中文 | 13 pages | 1.24 MB | e6590f0c | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_06-三分钟自我介绍.pptx | 中文 | 11 slides | 1.35 MB | 61546424 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_06-三分钟自我介绍_预览.pdf | 中文 | 11 pages | 0.70 MB | bc4ac6e7 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_07-案例复盘.pptx | 中文 | 14 slides | 1.99 MB | a4346e3e | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_07-案例复盘_预览.pdf | 中文 | 14 pages | 1.11 MB | f9452bbc | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_08-团队负责人.pptx | 中文 | 13 slides | 2.16 MB | a15745c5 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_08-团队负责人_预览.pdf | 中文 | 13 pages | 1.14 MB | 0401f904 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_09-对外路演.pptx | 中文 | 13 slides | 2.11 MB | 1182ba3c | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_09-对外路演_预览.pdf | 中文 | 13 pages | 1.13 MB | ad8d8b38 | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_10-一页纸加深潜.pptx | 中文 | 13 slides | 1.57 MB | 3055d00b | v5 |
| 历史版本文档/v5/黄喆简历_2026_项目讲解_10-一页纸加深潜_预览.pdf | 中文 | 13 pages | 0.91 MB | fb6a3532 | v5 |

合计 73 条记录：71 个文档本体（28 pptx / 7 docx / 36 pdf）+ 2 张风格对比总览图。

## 5. 本仓库已提炼的文件（源 → md）

| 源文件（**不入库**） | 大小 | sha256 | 入库 md |
|:--|--:|:--|:--|
| `中文/黄喆简历_2026_修订版.docx` | 44,328 B | `2c8c3e83e5654a3de9e819eaaf3ba9bcb4aac969019c56c055ca1138d7951397` | `memory/resume_source_huangzhe_2026_v8_cn.md` |
| `English/HuangZhe_Resume_2026_EN.docx` | 42,414 B | `a41a67b72878ed673a62c4288ad7ddf571487d36f6e0f0a48e395e33a68dc465` | `memory/resume_source_huangzhe_2026_v8_en.md` |
| `中文/黄喆简历_2026_项目讲解_风格1-红外暗夜.pptx` | 6,735,088 B | `07e28961fdda6e6c39abdf52a4c1e90de46436325dfbcff39a943d2edfa23c6c` | `memory/deck_source_huangzhe_2026_v8_cn.md` |

## 6. 纪律（`memory/rules.md` §八）

- 只提炼**文字事实 / 数字 / 口径 / 结构 / 产物索引**；图片、版式、配色、动画一律丢弃。
- 源文件（docx / pptx / pdf / png / zip）**永不进 git**；本仓库只留 md。
- 同内容多风格 / 多语言只留一份代表（注明其余同源）。
- 联系方式在入库 md 里写 `{{占位符}}`；真实值只进 `memory/private/`（未跟踪）。
