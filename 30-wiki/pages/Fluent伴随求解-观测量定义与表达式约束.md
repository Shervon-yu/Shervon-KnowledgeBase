---
type: concept
title: Fluent伴随求解-观测量定义与表达式约束
question: Fluent 伴随求解的观测量有哪些类型、各需指定哪些输入，表达式可用哪些类别的变量？
description: 依据用户指南 §48.2.2，以键值表列出直接物理量、面积分/体积分、组合与一元操作的输入项，以及表达式可用的变量类别清单。
aliases: [adjoint observables, 伴随观测量类型, adjoint expression variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.2
    lines: "#L129214-#L129645"
related: ["[[Fluent伴随求解-表达式约束]]", "[[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]", "[[Fluent湍流模型优化-目标观测量定义流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-观测量定义与表达式约束

> 覆盖：《Ansys Fluent User's Guide》§48.2.2 Defining Observables（`#L129214-#L129645`）；表达式约束另见 [[Fluent伴随求解-表达式约束]]。

## 查询对象与口径

入口：Design → Gradient-Based → Observable...（Manage Adjoint Observables 对话框 Create/编辑）；定义不完整的观测量不出现在可用列表（`#L129242-#L129252`）。可定义多个观测量，但每次伴随计算只使用高亮选中的一个（`#L129214-#L129224`、`#L129586-#L129604`）。

## 键值表：观测量类型与输入

| 类别 | 类型（键） | 需要指定的输入（值） |
|:--|:--|:--|
| 直接物理量 | Force | 壁面区域、X/Y/Z 方向 |
| | Moment of force | 力矩中心、力矩轴、壁面区域 |
| | Swirl（涡流数，本质为角动量的体积分/归一化） | 中心、轴、流体区域 |
| | Pressure-drop | 入口/出口边界，按面积加权总压差 |
| | Fixed value | 常数（求导时视为常量） |
| 积分 | Surface integral | 积分类型（面积加权平均/方差、质量加权平均/积分等）、表面、场变量 |
| | Volume integral | 积分类型（Volume、Sum、Volume/Mass Integral、加权平均/方差、Target-volume-integral 等）、场变量（矢量量另需方向）、Target-volume-integral 另需目标 UDM 位置；积分域可选 Zones、Box Region（2D 矩形/3D 六面体）或 Cell Register |
| 组合 | Ratio / Product | 分子与分母 / 两个观测量 |
| | Linear combination | 常数项（偏移）、分量数、组合类型、每个分量的系数/观测量/幂次 |
| | Arithmetic average / Mean-variance | 分量数与各观测量 |
| 一元操作 | Unary operation | 操作类型与观测量：1/q、|q|、开方、sin/cos/tan、反三角、ln、log10 |

依据：`#L129254-#L129362`、`#L128383-#L128639`。

## 键值表：表达式可用变量类别

| 类别（键） | 可用变量（示例，值） |
|:--|:--|
| Pressure | 静压、压力系数、动压、绝对压力、总压 |
| Sensitivities | Adjoint GEKO CSEP/CNW/CMIX/BF |
| Mesh | 面面积大小与分量、单元体积、X/Y/Z 坐标、位置大小 |
| Turbulence | k、湍流黏度、有效黏度、ε、ω、湍流强度、黏度比、k 生成项、$Re_y$、GEKO blending function、曲率修正函数 fr |
| Density / Properties | 密度；声速、导热系数、Cp |
| Species | 有效/层流扩散系数、焓、质量分数、摩尔浓度、摩尔分数 |
| Velocity | 速度大小与 X/Y/Z 分量、轴向/径向/切向速度、速度角、涡量大小与分量、马赫数、单元雷诺数、Q 准则、λ2 准则 |
| Derivatives / Temperature | 应变率、速度/压力梯度各分量及模；静温、总温、熵 |

依据：`#L129404-#L129584`。变量随物理模型与求解状态变化，例如未求解能量伴随时温度类变量不可用（`#L129674-#L129752`）。

## 未定项与例外

- 观测量可定义的物理量受伴随模型支持范围约束，见 [[Fluent伴随求解-模型适用范围]]。
- Target-volume-integral 的数学含义见 [[Fluent伴随后处理-形灵敏度正方向与最优位移]] 之外的流场变量口径一节（参见 [[Fluent伴随求解-观测导数后处理与场变量]]）。
- 表达式禁用项、角度单位与不连续函数见 [[Fluent伴随求解-表达式约束]]。

## 相关

- [[Fluent伴随求解-表达式约束]]：哪些表达式不能作为观测量。
- [[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]：Evaluate/Write 与 Sensitivity Orientation。
- [[Fluent湍流模型优化-目标观测量定义流程]]：以目标场或目标常数定义优化观测量。
