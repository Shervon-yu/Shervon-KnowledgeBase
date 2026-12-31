---
type: concept
title: Fluent多孔介质毛细压力模型选型与设置流程
question: 在 Fluent Eulerian 多相多孔区启用毛细压力模型要按什么顺序设置，表格文件格式是什么，各模型参数在哪个对话框输入，后处理与扩散式有哪些注意？
description: 毛细压力设置：mixture 相 Porous Zone 启 Corey Model，Capillary Pressure 选五模型之一；表格须先读表并设最大毛细压力；Brooks-Corey/Van-Genuchten 在次相输 Pe/Pg 与孔尺寸指数；Skjaeveland 主次相各输 c、a；Leverett J 输接触角并设表面张力系数；次相须为润湿相，可改扩散式。
aliases: [Fluent毛细压力设置, Fluent毛细压力表格, Fluent capillary pressure usage, Capillary-Pressure 后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.17.5–§7.2.3.8.17.7
    lines: "#L42767-#L42901"
related: ["[[Fluent多孔介质毛细压力模型公式]]", "[[Fluent多孔介质相对渗透率Corey模型公式]]", "[[Fluent多孔介质用户输入设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质毛细压力模型选型与设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.17.5–§7.2.3.8.17.7（#L42767-#L42901）。页型：P-02 操作流程页。

## 目标与前提

在 Eulerian 多相模型的多孔区启用毛细压力子模型、输入参数并后处理。前提：孔隙介质存在两相及以上，润湿相必须选为次相（secondary phase）（《Ansys Fluent User's Guide》#L42873）；模型公式与适用过程见 [[Fluent多孔介质毛细压力模型公式]]。

## 有序步骤

| 步 | 操作 | 说明/入口 | 出处 |
|:---:|:---|:---|:---|
| 1 | （仅表格法）先加载含毛细压力数据的文本文件 | 格式同 Reading Files in Tabular Format（p.969）；可在 Fluid 对话框选 tabular 时弹出的 Table Input 选 Table List 与 Saturation (VOF)、Capillary Pressure 列；也可用 TUI `define/boundary-conditions/set/fluid` 输 mixture 后选 capillary-pressure 选项设 tabular 及参数 | #L42771、#L42811-#L42825 |
| 2 | Fluid 对话框（混合物相）→Porous Zone 标签→Model Options→选 Corey Model | 毛细压力选项在 Relative Permeability 下 | #L42797 |
| 3 | 在 Capillary Pressure 下拉选模型 | 选项：brooks-corey、van-genuchten、leverett-j-function、skjaeveland、tabular | #L42799-#L42811 |
| 4 | 指定 Maximum Capillary Pressure | 毛细压力图在残余饱和度处渐近 ±∞，须限幅避免数值问题 | #L42827-#L42829 |
| 5 | （仅 Brooks-Corey）次相 Fluid 对话框→Porous Zone 标签→Brooks-Corey Model Inputs：Entry pressure $P_e$、Pore size exponent（式7.47 参数） | 次相对话框 | #L42831-#L42839 |
| 6 | （仅 Van-Genuchten）次相 Fluid 对话框→Porous Zone 标签→Van-Genuchten Model Inputs：Entry pressure $P_g$、Pore size exponent $n_g$ | 式7.49 | #L42841-#L42851 |
| 7 | （仅 Skjaeveland）主相与次相 Fluid 对话框→Porous Zone 标签→Skjaeveland Model Inputs：Entry pressure（润湿相填 $c_w$、非润湿相填 $c_{nw}$）；Pore size exponent（润湿相 $a_w$、非润湿相 $a_{nw}$） | 式7.54 | #L42853-#L42861 |
| 8 | （仅 Leverett J）次相 Fluid 对话框→Porous Zone 标签→Leverett J-Function Model Inputs 输 Contact Angle $\theta_q$ | 式7.51 | #L42865 |
| 9 | （仅 Leverett J）Multiphase Model 对话框→Phase Interaction>Forces→Global Options 选 Surface Tension Force Modeling，Force Setup 输 Surface Tension Coefficient $\sigma$ | 式7.51 | #L42867 |
| 10 | 替代：用 DEFINE_EXCHANGE_PROPERTY 宏自定义计算毛细压力的 UDF | 可替代上述模型参数输入 | #L42869 |
| 11 | 后处理：次相可用场变量 Capillary-Pressure | 两相均可显示但仅润湿相有物理意义 | #L42875-#L42881 |

## 完成判据与注意

- 毛细压力默认作为润湿相动量方程源项（式7.22）；两相情形可改为润湿相连续方程中的扩散项以提高某些算例数值鲁棒性与稳定性（#L42885）。
- 扩散式：毛细压力梯度按润湿相饱和度函数展开 $\nabla p_c=\frac{\partial p_c}{\partial\alpha_w}\nabla\alpha_w$（式7.55），对润湿相体积分数的导数可解析求得；用相应 TUI 命令启用（原文命令缺失，OCR 待核）；Note 此时次相必须是润湿相；无论层流/湍流，Fluent 计算毛细压力梯度只用黏性阻力（#L42889-#L42901）。
- 表格文件行定义：Row 1 表名（≤128 字符、不含空格，例 Default-Skjaevland-Model、Default_Skjaevland_Model 均可）；Row 2 列名（示例 Sw、Pc）；Row 3 及以后为饱和度与对应毛细压力数据点（#L42785-#L42789）。示例数据（Sw→Pc）：0.2367→134012.8962、0.249→117936.4991、0.2612→105469.0929、0.2735→95079.83957、0.2857→86245.04955、0.298→78405.02466（#L42777-#L42783）。
- 表格法可多文件给不同 zone 指定各自毛细压力模型/数据（#L42769）。
- 图7.28 为 Table Input GUI 截图不引；原文第4步引用的“Figure 6.99”疑为笔误（#L42829）。
- Skjaeveland 默认值、Leverett 式7.53 与 Brooks-Corey 默认 $P_e$ 见 [[Fluent多孔介质毛细压力模型公式]]。

## 相关

- [[Fluent多孔介质毛细压力模型公式]]
- [[Fluent多孔介质相对渗透率Corey模型公式]]
- [[Fluent多孔介质用户输入设置流程]]
- [[Ansys Fluent User's Guide]]
