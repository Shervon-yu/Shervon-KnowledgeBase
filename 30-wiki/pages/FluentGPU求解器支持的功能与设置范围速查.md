---
type: concept
title: FluentGPU求解器支持的功能与设置范围速查
question: Fluent GPU 求解器支持哪些模型、材料属性、求解器设置、边界条件、网格接口以及监视器和报告定义？
description: 汇总 §37.9：仅 3D，支持 poly/hex/tet/pyramid/prism 与悬挂节点网格；模型含 CHT（含各向异性固体）、DO 辐射、组分输运（体积反应/无反应）、可压缩流、Laminar/k-ε/k-ω/GEKO/SST/LES/SBES、Sponge layers（仅一个）；
aliases: [Features Supported by the Fluent GPU Solver, GPU求解器支持特性, Fluent GPU支持的模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §37.9
    lines: "#L108439-#L108786"
related: ["[[FluentGPU求解器定义与驱动要求]]", "[[FluentGPU求解器限制与口径偏差速查]]", "[[FluentGPU求解器基本分析流程]]", "[[FluentGPU求解器读入Case的自动转换与禁用规则]]", "[[Ansys Fluent User's Guide]]", "[[FluentGPU求解器GPU显存用量估算与降存]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGPU求解器支持的功能与设置范围速查

> 覆盖：《Ansys Fluent User's Guide》§37.9（#L108439-#L108786）。页型：P-04 查表页。

## 定义 / 总则

本节列出 CPU 驱动 Solution 模式下可在 Fluent GPU Solver 中使用的特性。这些特性可在读入预先定义的 Fluent case 后或读入 mesh 文件后定义；**仅涉及 case setup 的设置**，计算活动、求解与后处理在 GPU 求解器中的设置和流程与 CPU 驱动 Fluent 相同；本节所列支持特性可能还带有限制，详见 §37.10（#L108441-#L108447，[[FluentGPU求解器限制与口径偏差速查]]）。说明：本节将能力标记为“支持”，不代表无附加限制。

| 总则项 | 原文口径 | 行号 |
|:---|:---|:---|
| GPU 形态 | 仅单个 NVIDIA GPU 或共享/分布式内存的多个 NVIDIA GPU（与 §37.2 的 AMD 口径差异见 [[FluentGPU求解器定义与驱动要求]]） | #L108451 |
| 精度 | 单精度或双精度 | #L108453 |
| CPU 进程 | 可指定多个 CPU 进程用于 case setup 与后处理 | #L108455 |
| 几何 | 仅支持 **3D** | #L108457 |
| 网格拓扑 | polyhedral、hexahedral、tetrahedral、pyramid、prism cells，以及带 hanging nodes 的网格 | #L108459 |

## §37.9.1 支持的模型

| 类别 | 支持范围（原文，保留英文模型名） | 行号 |
|:---|:---|:---|
| 传热 | Conjugate Heat Transfer（CHT），含各向异性固体（anisotropic solids） | #L108481 |
| 辐射 | Discrete Ordinates（DO）辐射模型 | #L108483 |
| 组分 | Species transport，含 volumetric reactions 或不含反应；湍流-化学相互作用：Finite-Rate/No TCI、Eddy-Dissipation；化学求解器：Stiff Chemistry Solver、None - Direct Source | #L108485-#L108491 |
| 可压缩流 | Compressible flows | #L108493 |
| 湍流（RANS） | Laminar；Standard k-epsilon、Realizable k-epsilon；k-omega、GEKO、k-omega SST | #L108495-#L108501 |
| LES 子网格 | Smagorinsky-Lilly、WALE | #L108503-#L108509 |
| LES 选项 | Near-Wall-RANS-Layer（WMLES）：启用后激活 Generic WMLES，主体用 LES、边界层薄近壁区用代数 RANS；Optimized LES Numerics：启用后自动施加最优解控以增强稳定性 | #L108511-#L108519 |
| SBES | Stress-Blended Eddy Simulation（SBES）：**仅与任一 k-omega 模型同用** | #L108521-#L108523 |
| 声学 | Sponge layers 声学模型；**不支持多个 sponge layers**：Manage Sponge Layers 对话框只能激活一个，若激活多个 GPU 求解器只模拟列出的第一个，其余被忽略 | #L108527-#L108529 |

## §37.9.2 支持的材料属性

| 物性 | 支持的形式 | 行号 |
|:---|:---|:---|
| Density | piecewise-linear、piecewise-polynomial、polynomial、ideal-gas、incompressible-ideal-gas、boussinesq、constant | #L108535-#L108551 |
| Cp | constant、piecewise-linear、piecewise-polynomial、polynomial、kinetic-theory | #L108553-#L108563 |
| Thermal Conductivity | constant、piecewise-linear、piecewise-polynomial、polynomial、kinetic-theory、cyl-orthotropic、orthotropic、anisotropic（后三者为 CHT 中各向异性/正交各向异性导热固体的选项） | #L108565-#L108583 |
| Viscosity | constant、piecewise-linear、piecewise-polynomial、polynomial、kinetic-theory、sutherland | #L108585-#L108599 |
| Molecular Weight、Standard State Enthalpy、Standard State Entropy、Reference Temperature | constant | #L108601-#L108603 |

## §37.9.3 支持的求解器设置

| 设置项 | 支持范围 | 行号 |
|:---|:---|:---|
| 求解器框架 | 压力基（pressure-based），绝对速度格式（absolute velocity formulation），瞬态与稳态 | #L108609 |
| 压力-速度耦合 | Coupled（仅稳态）；分离式 SIMPLE、SIMPLEC | #L108609 |
| 梯度 | Least Squares Cell Based | #L108609 |
| 流动方程离散 | 二阶和一阶离散格式 | #L108609 |
| 有界中心差分 | 启用 LES 或 SBES 时可用 Bounded Central Differencing | #L108609 |
| 瞬态格式 | 不可压缩瞬态计算：Transient Formulation 支持一阶、二阶隐式 | #L108609 |
| 流动库朗数 | Coupled 求解器且 Pseudo Time Method 设为 Off 时支持 Flow Courant Number | #L108609 |
| 差网格鲁棒性 | TUI `/solve/set/poor-mesh-robustness/poor-mesh-removal yes`：删除含 left-handed faces 的单元 | #L108611-#L108613 |
| 稳态统计 | 稳态算例在 Run Calculation 任务页支持 Data sampling for Steady Statistics | #L108615 |

**参数化研究（§37.9.4）**：支持对受支持参数做 **顺序（sequentially）** 更新的 parametric studies（#L108621）。

## §37.9.5 单元区与边界条件

总则：下列边界条件可定义为常数或 input parameters；部分边界条件设置还可用 steady-state profile 定义。**Input parameters 与 steady-state profiles 不支持用于旋转壁面运动的 Mass Flow Rate 和 Speed**（#L108627）。

| 类别 | 支持的边界/条件 | 行号 |
|:---|:---|:---|
| Wall | Stationary Wall、Moving Wall（含 Rotational wall motion）；热边界条件（Thermal conditions） | #L108633-#L108637 |
| 对称与周期 | Symmetry；Rotational Periodic；Translational Periodic（带或不带 non-conformal mesh interface） | #L108639-#L108643 |
| Inlet | Velocity-inlet、Pressure-inlet、Mass-flow-inlet | #L108645-#L108651 |
| 其他入口/边界 | Intake Fan | #L108653 |
| Outlet | Pressure-outlet、Mass-flow-outlet | #L108655-#L108659 |
| 其他边界 | Pressure-far-field、Outlet Vent、Porous Jump | #L108661-#L108665 |
| 可压缩/不可压缩 | Velocity-inlet、Mass-flow-inlet、Mass-flow-outlet 对不可压缩与可压缩流均可定义 | #L108667-#L108673 |

| fluid cell zone 条件 | 支持内容 | 行号 |
|:---|:---|:---|
| 运动 | Frame Motion（MRF 移动参考系）；Mesh Motion | #L108675-#L108679 |
| 多孔 | Porous Zone | #L108681 |
| 源项 | heat、momentum、species 的 Source Terms；可定义为常数或使用 steady-state profile | #L108685 |
| 反应机理 | 带反应的组分输运可用反应机理（Reaction mechanisms） | #L108687 |

**网格接口（§37.9.6）**：支持滑动网格（sliding meshes），含 conformal 与 non-conformal mesh interfaces（#L108691）。

## §37.9.7 监视器与报告定义

**监视器表面限制（Note）**：Solution monitors **不能**创建在以下用户自定义表面上：Iso-surfaces、Iso-clips、Zone surfaces、Quadric-surfaces（#L108697-#L108707）。报告定义可创建在已存在的 surface（边界条件）或 **Point...、Plane...、Line...** 表面上（#L108709）。

| 报告类别 | 可创建的报告定义 | 行号 |
|:---|:---|:---|
| Force | Drag...、Lift...、Moment...、Force... | #L108711-#L108721 |
| Flux | Mass Flow Rate...、Total Heat Transfer Rate... | #L108723-#L108729 |
| Surface | Area...、Area-Weighted Average...、Facet Average...、Facet Maximum...、Facet Minimum...、Integral...、Mass Flow Rate...、Volume Flow Rate...、Mass-Weighted Average...、Sum...、Standard Deviation...、Uniformity Index - Mass Weighted...、Uniformity Index - Area Weighted... | #L108733-#L108761 |
| Volume | Mass-Average...、Mass Integral...、Mass...、Max...、Min...、Volume...、Volume-Average...、Volume Integral...、Sum... | #L108763-#L108783 |

## 适用范围与边界

- 本页是 §37.9 支持清单的查表整理；每项功能的限制、与 CPU 求解器的数值口径差异见 §37.10（#L108787 起，[[FluentGPU求解器限制与口径偏差速查]]）。
- 原文 §37.9.7 的 Note 只限制 **Solution monitors** 的用户自定义表面类型；报告定义可用表面见上表（#L108697-#L108709）。
- §37.9 总则中 GPU 仅写 NVIDIA（#L108451），而 §37.2 同时给出 AMD ROCm 要求（#L108303），两处口径不同，原文未进一步解释（OCR 待核）。

## 相关

- [[FluentGPU求解器定义与驱动要求]]
- [[FluentGPU求解器限制与口径偏差速查]]
- [[FluentGPU求解器基本分析流程]]
- [[FluentGPU求解器读入Case的自动转换与禁用规则]]
- [[Ansys Fluent User's Guide]]
