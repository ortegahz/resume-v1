# Latest resume source · HuangZhe_Resume_2026_EN（v8 · English / Upwork 版）

> **来源**：`/run/media/manu/3061aec8-10bf-45ee-abd2-03ec85b7f084/resume/v8/English/HuangZhe_Resume_2026_EN.docx`
> （2 页 · 42,414 B · sha256 `a41a67b72878ed673a62c4288ad7ddf571487d36f6e0f0a48e395e33a68dc465` · 清单标注来自 v7）
> **抽取**：`python3 scripts/extract_resume_text.py <docx> -o /tmp/…`（2026-12-09）
> **纪律**：`memory/rules.md` §八
> 🔴 源文件不入库；联系方式写成 `{{占位符}}`（真实值见 `memory/private/contact.md`，未跟踪）
> **定位**：中文最新基线是 `memory/resume_source_huangzhe_2026_v8_cn.md`；本文件是它的英文对应版（数字同源，措辞为英文投递口径）

---

## 抬头

**Huang Zhe**

Computer Vision Engineer | Head of Algorithm Engineering

{{手机号}}  |  {{邮箱}}  |  Currently employed, open to select remote contracts

Target roles: computer vision algorithms / edge AI engineering / algorithm team leadership

## PROFILE

- 18 years of R&D and engineering experience (since 2006), 13+ years focused on computer vision: detection, tracking, segmentation, temporal modelling, metric learning and multimodal fusion, with zero-to-production delivery.
- Edge AI performance engineering on RK3588 / RV1126 / Hi3519 / Sigmastar / TI DaVinci / Jetson: NPU + ARM + DSP + GPU pipelines in parallel, operator rewrites, zero-copy and shared memory.
- Algorithm engineering systems and team leadership: former algorithm team lead and head of algorithm engineering; built the data → training → evaluation → delivery → iteration loop, with team building and technology roadmapping.
- Currently leading infrared small-target drone detection for low-altitude security: from algorithm base to an RK3588 on-device SDK in 3 months, plus 4 invention-patent disclosure drafts.

## WORK EXPERIENCE

### Chengdu Haofu Technology (low-altitude security / infrared vision) — Computer Vision Algorithm Engineer · 2026.09 – present

- Own the full chain for infrared small-target drone detection (1–3 px point targets): data and feature pipeline, model architecture and NAS, mixed fine-tuning and hyper-parameter search, evaluation gates, spatio-temporal post-processing, RK3588 NPU deployment and SDK delivery.
- Delivered a versioned on-device SDK from algorithm base within 3 months (10-week probation) and passed the probation review.

### Qingniao Fire Safety Co., Ltd. — Smart visualisation, Head of Algorithm Engineering · 2023.11 – 2026.04

- Led architecture design and deep fine-tuning for visual detection, object tracking and LLM / RAG algorithms.
- Built the algorithm engineering system end to end: data flow, model training, effect evaluation and continuous iteration.
- Led cross-platform edge porting and extreme optimisation: operator rewrites, multi-pipeline concurrency and inference acceleration.
- Aligned algorithm, software and hardware teams; controlled core milestones and delivery quality.

### Hanboer Information Technology Co., Ltd. — Algorithm Team Lead · 2015.06 – 2023.11

- Led top-level design for large-depth-of-field image localisation, high-concurrency multi-object tracking, frictionless face recognition and multimodal classroom behaviour analysis.
- Drove compute down-migration of large-scale algorithms onto DSP / ARM / RK embedded platforms, with assembly-level and multi-threaded pipeline refactoring.
- Managed the algorithm team, team building and technology roadmap; owned the R&D lifecycle and delivery quality.

### Boweikang Technology Co., Ltd. — R&D, Algorithm Engineer / R&D Manager · 2013.09 – 2015.06

- Infrared camera algorithm development and porting; day-to-day R&D team management.

### Dietuo Information Technology (Beijing) Co., Ltd. — Embedded Software Engineer · 2012.07 – 2013.09

- Contracted to ST-Ericsson: phone platform calibration module development and maintenance.

### Weitusheng Technology Co., Ltd. (Chengdu) — Software Group, Embedded Software Engineer · 2006.09 – 2010.10

- Embedded software development; digital filter algorithm development and porting.

## PROJECTS

### Infrared small-target drone detection (low-altitude security) — Algorithm + edge engineering lead · 2026.09 – present

- Scope: infrared gimbal and fixed-site drone detection for low-altitude security, targeting 1–3 px distant point targets. The core difficulty is extremely low SNR and almost no texture, which causes missed detections at range and background false alarms. Owns the full chain from data and algorithms to evaluation and board delivery.
  - Representation: bounding-box regression collapses on tiny targets (F1 0.7631). Switched to high-resolution heatmap point regression + global motion compensation (GMC) + 21-frame temporal median 3-channel features; official Anti-UAV domain single-frame F1 rose from 0.6565 to 0.9064 (+25.0 pp, 24 sequences / 31,613 frames); system-level F1 with bidirectional spatio-temporal post-processing reaches 0.9209.
  - Domain transfer and delivery: frozen backbone + full-frame equal-mix fine-tuning + layer-wise learning rates; 103 Optuna trials and a three-track gate (source / business / blind) selected the delivery recipe. Longquan Mountain business domain (24 sequences) F1 rose from 90.61% to 94.75% (+4.14 pp); false alarm rate from 0.0298 to 0.0208 (−30.2%); 1,479 fewer false-alarm boxes; 21 of 24 sequences meet the bar.
  - Edge porting and performance: PyTorch → ONNX → RKNN int8 on RK3588 with zero NPU operator fallback; single-frame NPU latency 55.5 ms → 19.6 ms (2.8×); on-device end-to-end throughput 5.74 → 14.04 fps; board and server results bit-identical (ΔF1 = 0).
  - Quantization: root-caused the int8 heatmap output being clipped at 0.3607; after rebuilding the calibration set the three-track mean loss converged from −0.1424 to −0.0085 (95% recovered) with zero change in NPU latency; passed the 92,223-frame full replay gate (FAR ≤ 0.030).
  - Real-time pipeline: OpenCL fused kernels + RGA single-canvas multi-scale tiling + zero-drop async flow control anchored on physical frame numbers; GMC fitting 18.46 ms → 3.94 ms (4.7×); post-processing 45.72 → 0.68 ms/frame with byte-identical output; dual NPU contexts 1.84× throughput.
  - SDK productisation: self-contained C ABI shared library plus two demo modes; public API append-only (34 → 35) with no growth in exported symbols; a new tracking callback fixes "one target, many boxes" (171 → 60 boxes); on-board contract tests all pass; version numbers sourced from a single place.
  - Data and tooling: in-house point-labelling tool (automated self-check 101/101) and VLM three-vote arbitration auto-labelling; 58 infrared videos produced 585 tracks and 88,334 labels; a GT-free quality metric (local-ROI tracking-loss prediction AUC 0.797 vs 0.583 on the full frame) screens footage before ingestion.
  - Engineering methodology: controlled A/B, theoretical upper-bound probes and a multi-track gate form a three-level funnel, plus a falsification log (75+ prior conclusions falsified); evaluation infrastructure 49× faster and 1.5 pp of inflated metric corrected; 4 invention-patent disclosure drafts.

### Flame detection (Qingniao Fire Safety) · 2023.11 – 2026.04

- Co-DETR base fine-tuned on few shots, with a 40% supervised / 60% unsupervised semi-supervised data engine; Mean-Teacher, 3 iterations targeting sunlight reflection and colourless alcohol flames.
- Spatio-temporal cascade: single-frame early-warning detector + NAS-distilled lightweight YOLO11 features, 8 frames tokenised asynchronously with a single attention layer for video-level verification.
- Edge: multi-input / multi-image tiling saturates RK and Sigmastar NPUs, MPP and OS memory zero-copy with double buffering; mAP > 60% on the dedicated test set, stable alarm within 10 s, compliant with national fire-safety certification.

### Smoke detection engineering (Qingniao Fire Safety) · 2023.11 – 2026.04

- 6-channel hand-crafted temporal features + YOLO11; feature extraction took 3–5 s on RV1126, so a fully parallel IVE / DMA / CPU / GPU / NPU pipeline was rebuilt and feature arithmetic aligned to native NPU operators, bringing it to the ~100 ms range.
- On-device mAP within 3 points of the full-precision model, supporting RK and Sigmastar mass production.

### Arc-fault detection (Qingniao Fire Safety) · 2023.11 – 2026.04

- Two-stage hybrid: a 1D-CNN U-Net autoencoder (skip bottleneck blocks identity mapping of anomalies) as a pre-filter for data cleaning and hard-case mining.
- ArcFace metric learning plus a Codebook memory dictionary (K-Means cold start) in the frozen latent space widens the margin between confusing waveforms.
- Passed national fire-safety mandatory certification; deployed and long-run validated in 3 real business scenarios.

### Fire-safety customer-service RAG (Qingniao Fire Safety) · 2023.11 – 2026.04

- Vertical-domain RAG from scratch: automated wiki-corpus pipeline, domain embedding fine-tuning and LLM SFT, with intent / retrieval / generation decoupled through dynamic multi-LoRA heads.
- Retrieval: dynamic semantic chunking, hybrid retrieval, multi-path cross scoring and semantic re-ranking; generation: provenance plus Agent Reflection to control hallucination.
- Single-host multi-GPU private deployment; answer accuracy and provenance hit rate both > 95%; live in the customer-service core flow.

### Smart classroom: panoramic tracking and learning analytics (Hanboer) · 2015.06 – 2023.11

- Panoramic tracking: SORT rebuilt on ByteTrack ideas and upgraded to a multi-target feature graph; occlusion re-acquisition reduced to open-set retrieval with success > 98%; master/slave camera cooperation with zero-calibration gimbal control, 30 fps real time on RV1126.
- Learning analytics: class-agnostic action proposals, decoupled multi-task heads and masked-loss learning to cut labelling cost; P2 high-resolution semantics plus a pose-prior rule engine disambiguate confusing behaviours.
- Edge: dynamic inference routing with a fully asynchronous pipeline for low-latency concurrent parsing of multiple streams on RV1126 / Hi3519A.

### Other projects (Hanboer / Boweikang) · 2013.09 – 2023.11

- Frictionless face attendance: 300k-ID private gallery (RetinaFace filtering + HAC / DBSCAN cleaning), AdaFace adaptive margin; 100-person scale feature extraction and 1:N search within 2 s on RV1126, accuracy > 95%.
- High-precision student localisation: YOLOv5 NAS-distilled detector + Kalman prediction with linear approximation; 50+ targets end to end ≤ 30 ms per frame, invalid cut misjudgement < 1%; compute platform downgraded from RK3588 to RV1126.
- Cinema headcount (infrared): near-dark infrared foreground segmentation + multi-frame temporal denoising on TI DaVinci DSP + ARM; > 97% accuracy in the national regulator field test; one edge node replacing a backend server cluster.

## EDUCATION

- Beijing Information Science & Technology University (formerly Beijing Institute of Machinery Industry) — Automation · Full-time bachelor

## SKILLS

- Languages and frameworks: Python, C / C++, Matlab, PyTorch, ONNX
- Computer vision: detection, tracking, segmentation, keypoints, temporal modelling, metric learning, multimodal fusion
- Edge and hardware: RK3588 / RV1126 / Hi3519 / Sigmastar / TI DaVinci / Jetson; NPU, ARM, DSP, GPU (Mali) in parallel
- Engineering: multi-threaded pipelines, zero-copy and shared memory, operator rewrites, int8 quantization (PTQ), Linux / Docker
- Large models: RAG, LoRA / SFT, Agent
- Intellectual property: 4 invention-patent disclosure drafts (infrared small-target detection)
