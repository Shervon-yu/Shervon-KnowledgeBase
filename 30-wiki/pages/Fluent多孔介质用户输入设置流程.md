---
type: concept
title: Fluent多孔介质用户输入设置流程
question: 在 Fluent 把流体区设为多孔介质并按顺序要设置哪些输入项，哪些必做、哪些可选？
description: 多孔介质区在 Fluid 对话框 Porous Zone 中设置，共 14 个输入环节：定义多孔区及速度格式、流体材料、反应、相对速度阻力格式、阻力系数/方向或幂律系数、孔隙率，再按需设非平衡热、相对粘度、相对渗透率、源项、固定值、湍流抑制与旋转轴/区域运动。
aliases: [Fluent多孔介质设置步骤, Fluent porous media user inputs, Fluent多孔区输入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8
    lines: "#L42079-#L42917"
related: ["[[Fluent多孔介质阻力系数与方向输入速查]]", "[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent多孔介质非平衡热模型设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质用户输入设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8（#L42079-#L42917）。页型：P-02 操作流程页。

## 目标与前提

把流体区建为多孔介质：多孔区是特殊类型 fluid zone，在 Fluid 对话框勾 **Porous Zone** 后展开多孔输入；全部参数在该对话框（由 Cell Zone Conditions 任务页打开）设定（《Ansys Fluent User's Guide》§7.2.3.8 #L42079-#L42083、#L42117）。若用幂律近似多孔动量源项，则输入式7.3 的系数 $C_0$、$C_1$ 代替阻力系数与流动方向（#L42111-#L42115）。图7.22 为 GUI 截图，仅指路不转述。

## 有序步骤

| 步 | 操作 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | 定义多孔区 | Fluid 对话框勾 Porous Zone；耦合分析可在多孔区旁用零厚度 porous jump 传数据 | #L42083、#L42125-#L42131 |
| 2 | （可选）选多孔速度格式 | Cell Zone Conditions 任务页 Porous Formulation：Superficial Velocity（默认）或 Physical Velocity | #L42085、#L42133-#L42135 |
| 3 | 指定流过介质流体 | Fluid 对话框 Material Name 下拉；组分/多相时该列表不出现（材料由模型/相指定） | #L42087、#L42137-#L42143 |
| 4 | （适当时）启反应并选机理 | Fluid 对话框启 Reaction 选 Reaction Mechanism；含壁面表面反应须给 Surface-to-Volume Ratio $A/V$ | #L42089、#L42145-#L42153 |
| 5 | 启用相对速度阻力格式 | 默认已启用，计入移动多孔介质；面移动网格/动网格/MRF 时更准 | #L42091、#L42155-#L42169 |
| 6 | 设黏性/惯性阻力系数与方向，或幂律系数 | 方向向量 + 各方向系数；或 $C_0$、$C_1$ | #L42093、#L42171-#L42289 |
| 7 | 指定孔隙率 | Fluid 对话框 Porosity | #L42095、#L42446-#L42452 |
| 8 | （可选）传热设置 | 平衡/非平衡热模型与相关输入 | #L42097、#L42454-#L42512 |
| 9 | （可选）相对粘度模型 | 见 §7.2.3.8.15 | #L42099、#L42514-#L42518 |
| 10 | （可选，仅 Eulerian 多相）相对渗透率 | 见 §7.2.3.8.16 | #L42101、#L42520-#L42662 |
| 11 | （可选）体积热源或其他源项 | 质量/动量等源项 | #L42103、#L42903-#L42905 |
| 12 | （可选）固定求解变量值 | fluid 区 Fixed Values | #L42105、#L42907-#L42909 |
| 13 | （适当时）抑制多孔区湍流粘度 | Laminar Zone 关湍流产生 | #L42107、#L42911-#L42913 |
| 14 | （相关时）旋转轴/区域运动 | 同普通 fluid zone | #L42109、#L42915-#L42917 |

## 完成判据与注意

- 步骤 4 孔隙壁面反应面积：Fluent 用 $(A/V)\times\text{cell 体积}\times\text{孔隙率}$ 算每个 cell 内反应总表面积；壁面表面反应仅压力基可用（#L42149-#L42153）。
- 步骤 5 限制：轴对称旋流且切向阻力非零时不支持 Relative Velocity Resistance Formulation（#L42163-#L42165）。
- 步骤 6 阻力系数一般基于多孔介质表观速度（#L42193）；幂律模型直接输 $C_0,C_1$ 不输方向（#L42115）。
- 可选步骤省略后的默认行为见各子页；孔壁与能量源项口径见 [[Fluent多孔介质能量源项不按孔隙率折算]]。

## 相关

- [[Fluent多孔介质阻力系数与方向输入速查]]
- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent多孔介质非平衡热模型设置流程]]
- [[Fluent多孔介质收敛困难排查树]]
- [[Ansys Fluent User's Guide]]
