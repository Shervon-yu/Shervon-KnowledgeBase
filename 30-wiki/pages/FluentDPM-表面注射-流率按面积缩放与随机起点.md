---
type: concept
title: FluentDPM-表面注射-流率按面积缩放与随机起点
question: Fluent DPM 的 Surface 注射如何定义初始位置与总流率，Scale Flow Rate By Face Area 与 Randomize Starting Points 为何互斥，Inject Using Face Normal Direction 与壁膜颗粒注射有什么限制？
description: 依据 Fluent 2024 R2 用户指南 §24.3.6，说明表面注射用面上数据点作初始位置、给总流率、可按面面积缩放单流束流率；Randomize Starting Points 仅限边界面且与 Scale Flow Rate 互斥；Inject Using Face Normal Direction 只需给速度大小；仅边界面注射随滑移/动网格移动；
aliases: [surface injection, Scale Flow Rate By Face Area, Randomize Starting Points, Inject Using Face Normal Direction, Inject Wallfilm Particles]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-体积注射-释放区域与包裹规格]]", "[[FluentDPM-RosinRammler分布公式与参数拟合]]", "[[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-表面注射-流率按面积缩放与随机起点

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义与基本规则

Surface 注射把面上数据点位置作为颗粒初始位置，其余属性同单注射；应设置从该表面释放的**总流率**（Total Flow Rate，仅耦合计算需要）；可勾 **Scale Flow Rate By Face Area** 按各面片面积与总面积之比缩放单流束质量流量；Massless 无需输入，速度取注射点连续相速度（§24.3.6，`#L79419-#L79423`）。

- 默认从面心注射；面上点分布常不均匀，3D 可用有界平面（Bounded Plane）生成均匀分布，2D 可用 rake（`#L79423-#L79425`、`#L80183`）。
- **Randomize Starting Points**（Surface Options 组）：在所选边界面上随机分布起点；**只能选边界面**——Fluent 中创建的 iso-surface、rake 等面不可用（`#L79425`、`#L80181`、`#L80185`）。
- **Inject Using Face Normal Direction**（Point Properties）：用面法向作注射方向，此时只需给速度大小、无需分别给速度分量（`#L79427`）。

## 互斥与限制

- **Randomize Starting Points 与 Scale Flow Rate By Face Area 不兼容**：随机分布时并非每个面都恰好分配一条起始流束；选中其一时另一个不可用（`#L80191-#L80197`）。
- **移动网格**：只有来自**边界面**的表面注射才会随滑移网格或运动/变形网格移动；涉及动网格、滑移网格或自动自适应的模拟只能选 zone 面（`#L79429-#L79433`、`#L80173`）。

## Rosin-Rammler 用于表面注射

选 rosin-rammler 或 rosin-rammler-logarithmic 时，除速度、温度、总流率外须给 Min./Max. Diameter、Mean Diameter、Spread Parameter、Number of Diameters（每个面释放的不同直径数）；**被跟踪的注射流束总数 = Number of Diameters × 表面面片数**（§24.3.6.1，`#L79437-#L79465`）。

## 壁膜颗粒注射（§24.3.6.2）

1. 对释放壁膜颗粒的壁面在 Wall 对话框 DPM 页设 **wall-film** 边界条件；2. Injection Type 选 surface；3. Point Properties 页 Wallfilm 组勾 **Inject Wallfilm Particles**（Injection Surfaces 列表只显示带 wall-film 边界条件的面）；4. 选释放壁膜颗粒的面；5. 设其他属性。X/Y/Z 速度分量会投影到平行各壁面的方向（`#L79467-#L79483`）。**不支持** Stagger Positions（壁膜颗粒必须留在壁面，不得悬浮于其上或其下）与 Inject Using Face Normal Direction（壁膜颗粒速度不应等于释放面速度）（`#L79485-#L79495`）。

## 相关

- [[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]：Stagger 与随机起点。
- [[FluentDPM-注射类型与初始条件概述]]：注射类型总览。
- [[FluentDPM-表面注射-流率按面积缩放与随机起点]]（本页）。
