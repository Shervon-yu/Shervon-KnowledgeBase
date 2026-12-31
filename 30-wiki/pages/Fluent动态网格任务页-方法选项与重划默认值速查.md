---
type: concept
title: Fluent动态网格任务页-方法选项与重划默认值速查
question: Fluent 2024 R2 的 Dynamic Mesh 任务页中，网格方法、Options、Layering 与 Remeshing 控件有哪些默认值、含义和适用条件？
description: 依据 §51.9，速查启用前置、Mesh Methods/Options、Layering 的 α_s/α_c、Unified Remeshing 适用网格类型与默认行为、Methods-Based 的 Methods 组条件。
aliases: [Dynamic Mesh Task Page, Mesh Method Settings Dialog Box, Unified Remeshing, Layering Options, Dynamic Mesh Options]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.9 Dynamic Mesh Task Page（至2.5D小标题前）
    lines: "#L149752-#L149985"
related:
  - "[[Fluent2.5D与动态网格选项-默认值与条件速查]]"
  - "[[Fluent单元区条件-多孔介质与工作条件默认值速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[FluentOverset界面-创建与网格优先级设置流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent动态网格任务页-方法选项与重划默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.9 前半（`#L149752-#L149985`，至 `### 2.5D` 之前）。本页查 Dynamic Mesh 任务页、Mesh Methods、Options、Layering 与 Remeshing 的默认值与条件；§51.9 后半 2.5D/Options 对话框另见 [[Fluent2.5D与动态网格选项-默认值与条件速查]]。

## 查询对象与口径

- Dynamic Mesh 任务页开启后才能使用动态网格方法与区域设置；**未勾选 Dynamic Mesh 时其后续控件不激活**（`#L149800-#L149802`）。
- 本页默认值只取原文明确表述；方法/选项名称和条件按原文列出。

## 键值表：任务页开关、方法与选项

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Dynamic Mesh | 总开关 | 勾选后启用 Mesh Methods、Options、Dynamic Mesh Zones 等控件 | `#L149800-#L149802` |
| Mesh Methods → Smoothing | 复选方法 | 网格光顺 | `#L149810-#L149812` |
| Mesh Methods → Layering | 复选方法 | 运动边界相邻棱柱层动态增减 | `#L149814-#L149816` |
| Mesh Methods → Remeshing | 复选方法 | 对畸变/尺度超限单元重划 | `#L149818-#L149820` |
| Mesh Methods → Settings… | 按钮 | 打开 Mesh Method Settings 对话框 | `#L149822-#L149824` |
| Options → In-Cylinder | 开关 | 缸内模型选项；Settings… 打开其参数 | `#L149826-#L149836` |
| Options → Six DOF | 开关 | 六自由度求解器选项 | `#L149838-#L149840` |
| Options → Periodic Displacement | 开关 | 叶片颤振周期性位移 | `#L149842-#L149846` |
| Options → Implicit Update | 开关 | **使网格在时间步内更新，而非仅在时间步开始时更新** | `#L149848-#L149850` |
| Options → Contact Detection | 开关 | 接触检测；Settings… 打开选项对话框 | `#L149852-#L149856` |
| Events… | 按钮 | 打开 Dynamic Mesh Events 对话框 | `#L149858-#L149860` |
| Dynamic Mesh Zones | 列表 + Create/Edit…、Delete、Delete All、Display Zone Motion…、Preview Mesh Motion… | 管理运动/变形区域并预览运动 | `#L149862-#L149882` |

## 键值表：Mesh Method Settings

| 键（选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Smoothing Method | Spring；Laplace；Boundary Layer；Diffusion；Linearly Elastic Solid；Radial Basis Function | Smoothing 页的可选方法；Advanced… 进入平滑参数 | `#L149898-#L149926` |
| Layering Options | Height Based；Ratio Based | 层裂/合并判据；Split Factor α_s 控制分裂，Collapse Factor α_c 控制坍缩 | `#L149930-#L149950` |
| Remeshing 方法 | **Methods-Based Remeshing**；**Unified Remeshing** | 两套重划方法 | `#L149960-#L149962` |
| Unified Remeshing 默认行为 | **默认尝试保持初始网格尺寸分布** | **仅用于 triangular/tetrahedral cells**；3D boundary layer 可产生 wedge cells；Advanced…→Advanced Remeshing Settings 可修改默认 | `#L149960-#L149962`、`#L149970-#L149974` |
| Methods 组（Local Cell、Local Face、Region Face） | 条件项 | **仅选 Methods-Based Remeshing 时可用**；Local Face 仅 3D | `#L149970-#L149984` |

## 未定项与边界

- 原文未在任务页总述中给出 Smoothing、Layering、Remeshing 复选框的默认勾选状态；本页只把它列为可选方法，不写默认勾选。
- Split Factor α_s 与 Collapse Factor α_c 的数值范围/默认数值在后续高级设置对话框（不在本页行段）展开，本页只记其控制含义。
- 2.5D 开关、In-Cylinder Output 轴向量与 Six DOF/事件等后续对话框参数见 [[Fluent2.5D与动态网格选项-默认值与条件速查]]。

## 相关

- [[Fluent2.5D与动态网格选项-默认值与条件速查]]
- [[Fluent单元区条件-多孔介质与工作条件默认值速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[FluentOverset界面-创建与网格优先级设置流程]]
- [[Ansys Fluent User's Guide]]
