---
type: concept
title: Fluent动态网格重网格-统一重网格与方法型
question: Fluent 动态网格重网格为何需要、统一重网格与方法型重网格各有哪些方法，何时推荐哪一种，有哪些阈值与文本命令、尺寸/棱柱控制？
description: 依据 Fluent 2024 R2 §13.6.2.3，位移相对网格大时仅光顺会退化，重网格按扭曲/尺寸准则局部重划分，新网格更优才接受；推荐默认 Unified Remeshing，方法型含 Local Cell/Local Face/Cell Zone/Face Region/2.5D，扭曲默认 3D 0.9、2D 0.7，自动 zone 重网格阈值 0.98，2.5D 仅拉普拉斯兼容。
aliases: [Remeshing, 重网格, 统一重网格, Unified Remeshing, Methods-Based Remeshing, 局部重网格, 2.5D Surface Remeshing, 网格重划分]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.3
    lines: "#L55779-#L56374"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-扩散光顺与适用限制]]", "[[Fluent动网格光顺-参考位置光顺]]", "[[Fluent动网格光顺-拉普拉斯光顺]]", "[[Fluent动网格光顺-边界层光顺]]", "[[Fluent动态分层-分裂坍塌判据与适用条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动态网格重网格-统一重网格与方法型

## 单点断言

当边界位移相对局部单元尺寸很大时，仅用光顺会使单元质量退化甚至负体积；重网格把违反扭曲或尺寸准则的单元/面聚集后局部重划分，**只有新单元/面满足扭曲准则时才接受并插值旧解，否则丢弃新网格保留旧单元**。Fluent 推荐默认的 **Unified Remeshing**（统一重网格）：组合多种方法、默认保持初始尺寸分布、设置简化且并行更鲁棒；仅当需要按单元类型选择性启用时用 **Methods-Based Remeshing**（§13.6.2.3，`#L55781-#L55801`）。

## 统一重网格（§13.6.2.3.2，`#L56179-#L56374`）

- 应用于三角/四面体单元，可在 3D 边界层网格中生成楔形单元；与网格自适应不兼容。
- Advanced Remeshing Settings：**Maximum Cell Skewness** 默认 3D 0.9、2D 0.7（超阈值标记重网格）；3D 中变形或用户定义边界上的面按 Maximum Face Skewness 重网格；每个时间步评估，只有质量改善才应用。
- **Retain Size Distribution** 默认开启：算法尽量维持初始尺寸分布；关闭后仅在长度尺度超出 cell zone 初始 min/max 时标记，若仍无效可用 TUI `define → dynamic-mesh → controls → remeshing-parameters → length-min / length-max` 指定。
- **Sizing Controls**（`sizingcontrols → add`，需 Retain Size Distribution）：按边界 zone 与距离影响全网格尺寸；参数 zones、growth-rate、motion（auto 随运动更新/static 不更新）、type（auto 用默认分布+给定 max/min；soft 用所选 zone 的最大尺度+给定 min；meshed 用所选 zone 的 max/min 以尊重其初始尺寸分布；仅多于一个 sizing control 时相关）、max-length、min-length、interval（auto 运动时更新时间步间隔，默认 10）、name；可 edit/delete/list/list-properties。Watertight Geometry 流程在 meshing 模式建的 sizing controls 会自动导入使用。警告：仅经验丰富用户慎用。
- **Prism Controls**（`prismcontrols → add`）：按边界 zone 控制毗邻边界层楔形单元的高度分布与层数；参数 zones、nlayers、growth-method（仅 geometric：逐层高度=前层×rate）、rate、offset-type（uniform：首层节点等距，距离 first-height，默认；aspect-ratio：首层高由 first-aspect-ratio=局部楔形底边节点平均长度/局部层高决定；smooth-transition：用 transitionrate=末层楔形高/相邻四面体高，由 nlayers 与增长率反算首层高）、first-height、first-aspect-ratio、name；可 edit/delete/list/list-properties。警告同 sizing controls。

## 方法型重网格（§13.6.2.3.1，`#L55859-#L56178`）

Remeshing 选项卡选 Methods-Based Remeshing，可勾选；Mesh Scale Info... 可查最小/最大长度尺度与最大单元/面扭曲（`#L55803`）。参数：Minimum/Maximum Length Scale、Maximum Cell Skewness、Maximum Face Skewness、Size Remeshing Interval（`#L55829-#L55837`）。

- **Local Cell Remeshing**（§13.6.2.3.1.1.1，`#L55871-#L55902`）：按扭曲、尺寸与近运动面高度标记（扭曲>Max 每步标记，尺寸/高度按 Size Remeshing Interval 标记）；最大单元扭曲默认 3D 0.9 / 2D 0.7；初始值不太可能合适，先点 Default（按当前网格给合理起点，随后变 Reset 可还原）；默认只有质量改善才替换；不能与自适应同用。**自动 Cell Zone 重网格**：若局部重网格不能把最大单元扭曲降到 **0.98** 以下，自动对整个 cell zone 及相邻变形 face zone 重网格；可用 TUI `define → dynamic-mesh → controls → remeshing-parameter → zone-remeshing` 关闭。Local Face（§13.6.2.3.1.1.2，`#L55903-#L55925`）：仅 3D，对 deforming/user-defined 边界面按面扭曲标记并重网格（可重网格 BL 楔形，自动识别层）；在每 zone 的 Dynamic Mesh Zones→Meshing Options 启用 Local、局部 Maximum Skewness；条件：面为三角形、聚集面不跨多个 zone 或特征边；不能与自适应同用。**Sizing Function** 标记（§13.6.2.3.1.1.3，`#L55927`）：仅 local cell remeshing 与 2.5D 表面重网格可用；按 sizing function 生成尺寸分布而非 min/max 长度标记。
- **Cell Zone Remeshing**（§13.6.2.3.1.2，`#L56035-#L56052`）：把整个 cell zone 全部单元用三角/四面体重划（3D 可产 BL 楔形）；限制见原文。
- **Face Region Remeshing**（§13.6.2.3.1.3，`#L56053-#L56126`）：2D 三角/3D 四面体面区域重划分（3D 可重网格/生成 BL 楔形）；支持带楔形棱柱层的面区域与适用条件见 §13.6.2.3.1.3.1–.2。
- **2.5D Surface Remeshing**（§13.6.2.3.1.4，`#L56127-#L56178`）：仅 3D；网格是 2D 三角面沿动态 zone 法向拉伸（extruded）；一侧三角面重网格+光顺，变形再拉伸到对侧；运动面 zone 用刚体运动、三角拉伸面用 deforming+remeshing+smoothing、对侧 deforming 仅 smoothing（必须给几何信息，Fluent 会把节点投回几何）；并行分区须垂直于拉伸面（如拉伸法向 X→用 Cartesian-Y/Z）；配合 DEFINE_GRID_MOTION UDF 挂在拉伸面并作用于整个 cell zone；用于齿轮泵等可拉伸网格。限制：仅拉伸区（非混合区），不重网格/移动拉伸区周界节点；只兼容拉普拉斯光顺；不能与自适应同用；拉伸须沿直线法向、截面沿拉伸方向不变；拉伸 zone 不支持周期；仅对"运动部件"对应几何做拉伸。

## 局部重网格的标记与适用小结

- 标记四准则：扭曲超过最大扭曲；小于最小长度尺度；大于最大长度尺度；近运动 face zone 高度不满足指定长度尺度（`#L55875-#L55883`）。
- 2.5D 之外，Smoothing 与 Remeshing 必须搭配（仅光顺不够时重网格托底）；重网格会导致该时间步时间精度退回一阶（§13.6.2.5，见 [[Fluent滑移网格-动态网格更新方法与适用选择]]）。

相关：[[Fluent滑移网格-动态网格更新方法与适用选择]]、[[Fluent动网格-特征检测与特征角口径]]、[[Fluent动网格光顺-参考位置光顺]]、[[Fluent动网格光顺-拉普拉斯光顺]]、[[Fluent动网格光顺-边界层光顺]]。
