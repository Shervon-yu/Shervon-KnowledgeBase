---
type: concept
title: Fluent纤维模型设置-UDM挂钩与源项UDF流程
question: 使用 Fluent 连续纤维模型前，如何分配用户自定义内存、初始化、挂 fm_adjust，并为各流场方程源项选择对应 UDF？
description: §34.3：把 User-Defined Memory 的位置数增至 8，初始化流场以正确分配 UDM，并在 Function Hooks 的 Adjust 选 fm_adjust::fiber；再逐 fluid zone 在 Fluid 对话框勾 Source Terms，为质量、动量、能量与 DO 源项选择对应 fm_src_* UDF。
aliases: [fm_adjust, udf fm_src_mass, 纤维源项UDF, 连续纤维用户自定义内存8]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.3 Getting Started With the Continuous Fiber Module
  lines: "#L102124-#L102181"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维模型-熔融纺干法纺及物理选项选型]]", "[[Fluent纤维UDF-模板定制编译与属性启用流程]]", "[[Fluent纤维模块加载-有效case前提交互应答与重载速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维模型设置-UDM挂钩与源项UDF流程

## 目标与前提

目标：在加载连续纤维模块后，把纤维模型所需的用户自定义内存（UDM）、调平 UDF 钩子（adjust）与各流场方程的源项 UDF 全部配置到位（§34.3 #L102126）。前提：模块已加载且 case 为有效 case（见 [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]）。若 TUI 加载时已选择预置所有 fiber 钩子与源项，则可跳过相应手动步骤；否则按下列步骤配置（#L102108-#L102108、#L102150）。

## 有序步骤

| 步 | 操作 | 入口/取值 | 产出/注意 | 出处 |
|:---|:---|:---|:---|:---|
| 1 | 分配用户自定义内存位置数 | User Defined → User Defined → **Memory...**，把 **Number of User-Defined Memory Locations** 增至 **8** | 纤维模型用 8 个 UDM 位置 | #L102136-#L102138 |
| 2 | 初始化流场 | Solution Initialization | **不初始化 UDM 不会正确分配**；之前已有收敛 case 也须初始化，再 File → Read → Data 重读 data 文件 | #L102140-#L102142 |
| 3 | 挂 adjust UDF | User Defined → User Defined → **Function Hooks...**，Adjust 下拉选 **`fm_adjust::fiber`** | 纤维模型通过该 adjust 钩子更新 | #L102146 |
| 4 | 打开某流体区源项 | Setup → Cell Zone Conditions → 选 fluid zone → Edit → Fluid 对话框 → 勾 **Source Terms** → Source Terms 标签 | 对每个 fluid zone 都要做 | #L102152-#L102158 |
| 5 | 逐方程选 UDF | 在 Source Terms 标签点各项的 Edit...，按表选对应 `udf fm_src_*`；点 OK | 可选项为 none / constant / UDF | #L102158-#L102176 |
| 6 | 对其余 fluid zones 重复 | 重复步骤 4–5 | 所有参与纺丝的流体区都须挂好 | #L102174-#L102176 |
| 7 | 如需纤维-辐射交互 | 在 Fiber Model 对话框选 **Fiber Radiation Interaction** | 自动挂 `udf fm_src_dom`；**须先初始化解为 DO 模型分配内存**后纤维模型才可接受辐射交互数据 | #L102180 |

## 方程 ↔ 源项 UDF 对照（Table 34.1）

| 流场方程（源项项名） | 选择的 UDF 名称 | 出处 |
|:---|:---|:---|
| Mass | `udf fm_src_mass` | #L102164-#L102168 |
| X Momentum 或 Axial Momentum | `udf fm_src_x_mom` | #L102168 |
| Y Momentum 或 Radial Momentum | `udf fm_src_y_mom` | #L102170 |
| Z Momentum | `udf fm_src_z_mom` | #L102170 |
| Energy | `udf fm_src_enthalpy` | #L102172 |
| Discrete Ordinates 模型（DO） | `udf fm_src_dom` | #L102172-#L102174 |

二维 case 的动量源项按 Axial/Radial 名称对应 x/y 源项 UDF；三维 case 用 X/Y/Z 名称（#L102168-#L102170）。

## 完成判据与注意

- 完成判据：User-Defined Memory 位置数=8 且流场已初始化；Adjust 钩子显示 `fm_adjust::fiber`；每个 fluid zone 的 Source Terms 下相应方程都选了正确 `fm_src_*` UDF（#L102136-#L102176）。
- 勾选 Fiber Radiation Interaction 后不要忘记先为 DO 分配内存，否则纤维模型无法接受辐射交互数据（#L102180）。
- 若基于已收敛 case，初始化会覆盖流场数据，所以必须先初始化再读回 data 文件（#L102142）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维模型-熔融纺干法纺及物理选项选型]]
- [[Fluent纤维UDF-模板定制编译与属性启用流程]]
- [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]
- [[Ansys Fluent User's Guide]]
