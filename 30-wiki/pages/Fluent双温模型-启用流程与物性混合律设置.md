---
type: concept
title: Fluent双温模型-启用流程与物性混合律设置
question: Fluent 双温模型对求解器、许可证、材料物性、组分输运与求解控制有哪些设置要求与化学限制？
description: §17.5.1：双温模型在 Density-Based 的 Energy 中启用且需额外 license；两温混合气须用 Volumetric 反应，化学求解器推荐 None-Direct Source，Stiff 仅支持 Direct integration，不支持 ISAT 或动态机理约简。
aliases: [Two-Temperature Model, 双温模型, Thermal Non-Equilibrium, Boltzmann-kinetic-theory, gupta-mixing-law]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.5 Modeling Hypersonic Flows Using the Two-Temperature Model
  lines: "#L68139-#L68378"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent高超声速预定义混合气-大气类型与物种清单]]", "[[Fluent双温模型-后处理变量清单与总温口径]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Fluent分段线性与多项式物性-点数范围与越界取值]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent双温模型-启用流程与物性混合律设置

## 适用范围与许可证

双温模型（Two-Temperature Model）在**密度基求解器**下用于模拟高超声速流动的热非平衡，描述流动中的能量松弛，流场预测优于单温模型；启用需要**额外 feature license**（§17.5 #L68141-#L68145）。

## 启用与材料设置步骤

1. `Setup → General`：Type 选 **Density-Based**（#L68153）。
2. `Setup → Models → Energy`：勾选 Energy Equation，并在 Energy Modes 选 **Two-Temperature Model**（#L68157）。
3. `Setup → Materials → Create/Edit...` 定义流体（#L68171-#L68175）。启用双温后，Density、Specific Heat (Cp)、Thermal Conductivity、Viscosity 会自动选择适配模型；物性理论详见 Theory Guide。

### 比热与单组分物性

| 项目 | 规则 |
|---|---|
| Specific Heat (Cp) | 可用 **nasa-9-piecewise-polynomial（默认）** 与 **Boltzmann-kinetic-theory**（#L68173） |
| Viscosity（未从库复制材料时） | 点 Edit...，在 **Blottner Curve Fit** 对话框填入合适值（#L68183-#L68185） |
| Characteristic Vibrational Temperature（原子/双原子） | 选 **constant**，输入合适值（#L68193） |
| Characteristic Vibrational Temperature（三原子） | 选 **vibrational-modes**，在 Multiple Vibrational Modes 对话框逐个模式输入振动温度与简并度（#L68195） |
| 混合物材料 | 建议先分别定义各分子的材料，再用 Species Transport 创建 mixture material（#L68205） |

## 组分输运与混合律

若模拟混合物流动，在 Species Model 启用 Species Transport（#L68207-#L68215）：

1. 导入适合模拟的 mixture；Reactions 选 **Volumetric**；Chemistry Solver 选 **None - Direct Source（推荐）** 或 **Stiff Chemistry Solver**（#L68211-#L68215）。
2. 可在 mixture 的 Reactions 对话框为每个反应指定 **Control Exponent**（#L68223）。
3. mixture 材料方法（#L68231）：

| 物性 | 可选方法 | 默认 |
|---|---|---|
| Thermal Conductivity、Viscosity | `ideal-gas-mixing-law`、`gupta-mixing-law` | `ideal-gas-mixing-law` |
| Mass Diffusivity | `constant-lewis-number`（常数 1.4）、`gupta-mixing-law` | `constant-lewis-number`，常数 1.4 |

选择 `gupta-mixing-law` 时，碰撞截面系数已为 air-2species-nitrogen、air-5species-park93、air-11species-park93、air-11species-gupta 提供；Change/Create 后可通过编辑 `cross-section-multicomponent` 查看（#L68239）。

### 双温 + 组分模型的能力与限制

- 用 Stiff Chemistry solver 时仅支持 **Direct integration**（#L68253）。
- 用 Stiff Chemistry solver 时 **不支持 ISAT、Dynamic Mechanism Reduction、Chemistry Agglomeration**（#L68255）。
- 推荐使用 **None - Direct Source** 化学求解器（#L68257）。

## 边界、求解与后处理开关

1. 在 Fluid 对话框为 cell zone 选流体材料（#L68259-#L68263）。
2. 混合物流动时在边界 Species 页指定各分子质量分数（#L68267）。
3. 边界热条件默认假定局部热力学平衡并可指定温度；**Pressure Far-Field 与 Velocity-Inlet** 可勾 Thermodynamic Non-Equilibrium Boundary，输入不同于平动-转动温度的 **Vibrational-Electronic Temperature**（#L68269-#L68281）。
4. 两侧耦合壁（two-sided / coupled walls）的 Thermal Conditions 可选 **Coupled**，内外侧假定局部热力学平衡（#L68283-#L68289）。
5. Solution Methods：在 Two-Temperature Model 下拉选合适的空间离散格式（#L68293）。
6. Solution Controls：为 **Two Temperature Model** 场输入合适的欠松弛因子（#L68301）。
7. 运行前可在 Solution → Controls → Equations... 取消 **Two Temperature Model** 来关闭振动-电子能量方程求解（#L68311-#L68315）。
8. Residual Monitors 可监测并据 **vib-ele-energy** 检查收敛（#L68319）。

## 相关

- [[Fluent双温模型-后处理变量清单与总温口径]]
- [[Fluent高超声速预定义混合气-大气类型与物种清单]]
- [[Fluent化学求解器-可用条件与选型]]
- [[Fluent分段线性与多项式物性-点数范围与越界取值]]
- [[Ansys Fluent User's Guide]]
