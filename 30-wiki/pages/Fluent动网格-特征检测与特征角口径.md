---
type: concept
title: Fluent动网格-特征检测与特征角口径
question: Fluent 动网格特征检测（Feature Detection）用什么角度阈值决定保留哪些棱角，哪些重网格与光顺方法会保留或不跨特征？
description: 依据 Fluent 2024 R2 §13.6.3，在 Dynamic Mesh Zones 的 Geometry Definition 勾选 Feature Detection 并设 Feature Angle：默认 180° 不保留任何角，0° 保留所有角；仅 face region remeshing 可特征重网格，局部面重网格不跨特征，光顺不让特征边节点被光顺。
aliases: [特征检测, Feature Detection, Feature Angle, 特征角, 倒角保护]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.3
    lines: "#L56409-#L56430"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动态网格重网格-统一重网格与方法型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格-特征检测与特征角口径

## 单点断言

动网格的边界重网格/光顺可能在单元面相交处把棱角倒角；对流动重要的棱角（"features"，可按角度范围识别）可在 3D 中用 **Feature Detection** 保留：在 Dynamic Mesh Zones 对话框 Geometry Definition 选项卡的 Feature Options 下勾选并设 **Feature Angle**——默认 **180° 表示不保留任何角，0° 表示保留所有角**（§13.6.3，`#L56411-#L56415`）。

## 要点

- 特征可位于不同 boundary zone 的交界，也可位于单一非平面 boundary zone 上。
- 角度判据示例：阈值设 40° 时某个角必保留；设 50° 时该角可被倒角（`#L56415`）。
- 适用性（§13.6.3.1，`#L56421-#L56429`）：
  - 特征重网格只能配合 **Face Region Remeshing**；
  - **Local Face Remeshing** 保留特征（不跨特征做局部面重网格）；
  - **光顺方法**保留特征（特征边上的节点不允许被光顺）。
- 对 deforming / user-defined 面 zone 可在 Dynamic Mesh Zones 的 Meshing Options 中启用 Local（3D）并用局部 Maximum Skewness，同时在 Geometry Definition 启用 Feature Detection；相关设置见 §13.6.9.5/§13.6.9.4。

相关：[[Fluent动态网格重网格-统一重网格与方法型]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
