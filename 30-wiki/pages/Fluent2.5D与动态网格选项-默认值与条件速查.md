---
type: concept
title: Fluent2.5D与动态网格选项-默认值与条件速查
question: Fluent 2024 R2 的 Dynamic Mesh 的 2.5D 模型与 Options 对话框中，重划参数、In-Cylinder 输出与轴向量有哪些默认值和出现条件？
description: 依据 §51.9 的 2.5D/Options/In-Cylinder 输出段，速查 2.5D 仅 3D、Methods-Based 参数与 Default/Reset、轴向量默认值与文件后缀、Swirl Center Method 默认 center of gravity。
aliases: [2.5D model, Dynamic Mesh Options Dialog Box, In-Cylinder Output Controls Dialog Box, Swirl Axis, Tumble Axis]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.9 2.5D、Options 与 In-Cylinder Output Controls 段（原文### 2.5D 起）
    lines: "#L149986-#L151381"
related:
  - "[[Fluent动态网格任务页-方法选项与重划默认值速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent单元区条件-多孔介质与工作条件默认值速查]]"
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent2.5D与动态网格选项-默认值与条件速查

> 覆盖《Ansys Fluent User's Guide》§51.9 的 `### 2.5D` 小标题段（B32.json 清单“2.5D”行 L149986–L151381，原书伪三级标题）。本页正文整理其中可查默认值/条件最集中的 2.5D、Options 与 In-Cylinder Output Controls 段（`#L149986-#L150425`）；frontmatter `sources` 覆盖整段 L149986–L151381 供台账主去向校验。

## 查询对象与口径

- 2.5D 参数属于 Dynamic Mesh 任务页的 Methods-Based Remeshing 参数组；**2.5D 开关仅对 3D cases 可用**（`#L149988`）。
- Options 对话框对应任务页 Options 组的参数；In-Cylinder Output Controls 仅在启用 Write In-Cylinder Output 后可打开（`#L150258-#L150262`）。

## 键值表：2.5D 与 Methods-Based Remeshing Parameters

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| 2.5D model | 开关 | **仅 3D cases 可用** | `#L149988` |
| Parameters 组 | 条件区 | **仅选择 Methods-Based Remeshing 时可用** | `#L149992` |
| Minimum Length Scale | 数值 | 低于该单元尺寸的单元被标记重划 | `#L149996` |
| Maximum Length Scale | 数值 | 高于该单元尺寸的单元被标记重划 | `#L150000` |
| Maximum Cell Skewness | 数值 | 目标最大网格偏斜度 | `#L150004` |
| Maximum Face Skewness | 数值 | 目标最大面偏斜度；Methods-Based 时仅在 Methods 中启用 Local Face 后可用 | `#L150008` |
| Size Remeshing Interval | 整数时间步 | 仅按上述尺寸准则重划的间隔；基于 skewness 的标记在 Remeshing 启用时每时间步自动做 | `#L150012` |
| Mesh Scale Info… | 按钮 | 打开对话框查看 min/max length scale 与 max cell/face skewness 统计 | `#L150018` |
| Parameters → Default / Reset | 按钮 | Default 按 Ansys Fluent 对当前网格的建议设初值，随后变 Reset；Reset 恢复到点 Default 那一刻的值，随后变回 Default | `#L150020-#L150026` |
| Sizing Options 组 | 条件区 | 仅 Methods-Based Remeshing 时可用 | `#L150030` |
| Sizing Function | 开关 | 启用/停用尺寸函数 | `#L150034` |
| Resolution、Variation、Rate | 数值 | 尺寸函数设置；经 Default/Reset 按钮同 Parameters 组机制恢复 | `#L150036-#L150054` |

## 键值表：Options 与 In-Cylinder Output Controls 默认值

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| In-Cylinder Output → Write In-Cylinder Output | 开关 | 开启后 Output Controls… 按钮才可用 | `#L150258-#L150260` |
| Output Controls… | 按钮 | 仅启用 Write In-Cylinder Output 后出现/可用 | `#L150262` |
| In-Cylinder Data Write Frequency | 整数时间步 | **必须使用非 0 值**才能完成设置 | `#L150388` |
| Swirl Center Method | **默认 center of gravity**；fixed | center of gravity 由程序按所选单元区重心算；fixed 允许在下方 X/Y/Z 字段指定；也可用编译型 UDF | `#L150390-#L150404` |
| Swirl Axis | **默认 X、Y、Z = 0, 1, 0** | 涡流轴方向分量 | `#L150410-#L150412` |
| Tumble Axis | **默认 X、Y、Z = 0, 0, 1** | 仅 3D 适用 | `#L150416` |
| Cross Tumble Axis | **默认 X、Y、Z = 1, 0, 0** | 仅 3D 适用 | `#L150420` |
| In-Cylinder 输出文件名 | **默认由 case 文件名加 `.txt` 扩展名** | 写出缸内输出数据文件 | `#L150424` |

## 未定项与边界

- 2.5D 的 Minimum/Maximum Length Scale、Maximum Skewness 等具体默认数值由 Ansys Fluent 按当前网格动态确定，原文不给统一数值；只能由界面 Default 按钮读取，页面不伪造固定值。
- B32.json 的“2.5D”行一直延伸到 L151381；其后续 51.9.7–51.9.19（Six DOF、Dynamic Mesh Events、Zones 等）为同节后续子对话框，本页不把它们并入本表的 2.5D 键值口径；主台账仍以本页为“2.5D”行主去向，sources 覆盖至 L150425 的相同节行段，并在报告待决中注明尾段归属。

## 相关

- [[Fluent动态网格任务页-方法选项与重划默认值速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Fluent单元区条件-多孔介质与工作条件默认值速查]]
- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Ansys Fluent User's Guide]]
