---
type: concept
title: Fluent速度报告-柱坐标分量与相对速度参考系速查
question: Fluent 速度报告中的柱坐标分量在不同维度下哪些可用，相对速度在单参考系、多参考系与滑移网格中分别相对谁定义？
description: §42.2：速度报告可选 Cartesian X/Y/Z 或 Cylindrical Axial/Radial/Tangential；3D 三者均可用，2D 仅 Radial/Tangential，轴对称可用 Axial/Radial（含旋流时 Tangential 等价切向）。相对速度相对运动参考系定义，多参考系/混合面/滑移网格由 Reference Zone 指定；无运动区时等于绝对速度。
aliases: [Velocity Reporting Options, 相对速度, Relative Velocity, Axial Radial Tangential Velocity, 柱坐标速度分量]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §42.2 Velocity Reporting Options
  lines: "#L118473-#L118514"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent后处理值类型-单元值节点值与面值计算口径速查]]", "[[Fluent自定义场函数-创建步骤与管理操作]]", "[[Fluent自定义场函数-SI单位口径与面值限制]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent场变量定义-字母序条目与命名族速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent速度报告-柱坐标分量与相对速度参考系速查

## 速度变量分组

Fluent 后处理速度变量分为两组（§42.2 #L118473-#L118514）：

| 组别 | 变量 | 参照系/坐标 |
|---|---|---|
| **Cartesian** | X Velocity、Y Velocity、Z Velocity | 笛卡尔坐标分量 |
| **Cylindrical** | Axial Velocity（轴向）、Radial Velocity（径向）、Tangential Velocity（切向） | 绕旋转轴定义的柱坐标分量 |
| **Relative（相对）** | Relative X/Y/Z Velocity 等 | 相对运动参考系的速度分量；可用于计算总压/总温等滞止量 |

## 柱坐标分量的几何约定与可用性

| 维度/模型 | 可用分量 | 旋转轴/原点定义 |
|---|---|---|
| **3D** | Axial、Radial、Tangential 均可用 | 旋转轴与原点在 Fluid/Solid 对话框（单区）或相应旋转轴设置中给定 |
| **2D** | 仅 Radial 与 Tangential；不存在独立轴向分量 | 只需指定轴原点；方向恒为轴向（垂直二维平面）（§42.2） |
| **轴对称（Axisymmetric）** | Axial、Radial 可用；若启用 Axisymmetric Swirl，则含切向分量（此处 Tangential 与 Swirl 方向对应） | 轴为对称轴；原点在 Fluid 对话框中给定 |

- **正方向约定**（§42.2）：径向以**向外为正**；轴向以**旋转轴矢量的正方向为正**；切向按**右手定则**围绕正旋转轴确定正方向。
- 单个 2D cell zone 时，轴对称/2D 的轴原点在 **Fluid 对话框**中指定；3D 单区时旋转轴与原点在 Fluid/Solid 对话框中定义；多 zone（MRF、混合面等）时，由 **Reference Zone 的 Fluid/Solid 对话框**中旋转轴定义坐标系（§42.2；Reference Zone 设置见 [[Fluent参考值-各参考量对应的后处理量速查]]/[[Fluent参考值-边界自动取值不设定参考长度与面积]] 中各页的 §41.13.2 说明）。
- 启用柱坐标变量后，Fluent 还会提供 **Axial Coordinate** 与 **Radial Coordinate** 场变量，可用于自定义场函数与表达式（§42.2 #L118511-#L118513）。

## 相对速度的定义

- **相对速度**基于所选坐标系和**运动参考系（moving reference frame）的运动**定义，用于多参考系（MRF）、混合面（mixing plane）、多运动参考系与滑移网格（sliding mesh）等问题（§42.2 #L118505-#L118509）。
- **单运动参考系**：相对速度相对该运动参考系的速度定义（如旋转机械区用相对 X/Y/Z 速度观察叶轮内流）§42.2。
- **多参考系、混合面或滑移网格**：需要在 **Reference Values 任务页的 Reference Zone** 中指定参考系；每个 cell zone 的旋转轴在 Fluid/Solid 对话框单独定义（§42.2）。
- **没有运动区域**时，相对速度与绝对速度相同（relative = absolute）§42.2。
- 相对速度还可用于计算滞止量（总压、总温等）；这些量相对运动参考系定义，不能与绝对系的总量混用（§42.2 #L118509-#L118513）。

## 相关

- [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]
- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent自定义场函数-SI单位口径与面值限制]]
- [[Fluent参考值-各参考量对应的后处理量速查]]
