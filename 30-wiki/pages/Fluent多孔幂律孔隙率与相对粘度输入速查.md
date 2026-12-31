---
type: concept
title: Fluent多孔幂律孔隙率与相对粘度输入速查
question: Fluent 多孔区幂律模型 C0/C1、孔隙率 Porosity 与相对粘度各在何处输入，取值与默认值是什么，多孔区并存时相对粘度如何处理？
description: 幂律模型在 Fluid 对话框 Power Law Model 输 C0、C1（C0 须 SI 且与 C1 一致，可与 Darcy/惯性模型联用）；孔隙率 0–1、默认 1.0、非平衡热不允许 0/1、可用 DEFINE_PROFILE UDF；相对粘度默认常数 1，多孔区多个时最后输入值套用到全部，需分区不同须用 DEFINE_PROPERTY 改材料 Viscosity。
aliases: [Fluent多孔幂律模型, Fluent多孔孔隙率, Fluent相对粘度, Fluent porosity relative viscosity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.12–§7.2.3.8.13
    lines: "#L42440-#L42452"
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.15
    lines: "#L42514-#L42518"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔介质非平衡热模型设置流程]]", "[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔幂律孔隙率与相对粘度输入速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.12–§7.2.3.8.13（#L42440-#L42452）、§7.2.3.8.15（#L42514-#L42518）。页型：P-04 查表页。

## 查询对象与口径

多孔 Fluid 对话框中幂律模型系数、孔隙率与相对粘度三个输入项的入口、取值、默认与例外（《Ansys Fluent User's Guide》#L42440-#L42452、#L42514-#L42518）。

## 键值表

| 键/控件 | 取值、含义与行为 | 出处 |
|:---|:---|:---|
| Power Law Model（C0、C1） | 选幂律近似式7.3 时 Fluid 对话框 Power Law Model 下仅需输 $C_0$、$C_1$；可与 Darcy、inertia 模型联用；$C_0$ 须 SI 单位并与 $C_1$ 取值一致 | #L42442-#L42444 |
| Porosity（Fluid Porosity） | 阻力输入下方滚动；取值须在 0–1；非平衡热模型不允许两端值 0 与 1；可用 UDF，须 DEFINE_PROFILE 宏，创建加载后出现于对应下拉 | #L42448-#L42450 |
| Porosity 物理含义 $\gamma$ | 多孔区内流体体积份额（介质开放体积分数）；用于传热预测与瞬态标量输运方程时间导数项；影响反应源项与体积力（源项∝介质内流体体积） | #L42452 |
| Porosity 默认 1.0 | 代表介质完全敞开：固体部分对传热及热/反应源项均无影响 | #L42452 |
| Relative Viscosity 默认 | 常数 1：有效黏度=分子黏度；用于计多孔介质对动量方程扩散项影响；可选 §7.2.3.4.3 模型或 DEFINE_PROPERTY 宏 UDF | #L42516 |
| 多孔区多个时相对粘度 | 最后输入的相对粘度值套用于全部多孔区有效黏度；若各区要不同有效黏度，须在 Create/Edit Materials 对话框用 DEFINE_PROPERTY 宏直接指定多孔材料 Viscosity 属性 | #L42518 |

## 例外与未定项

- 非平衡热模型中孔隙率上下限 0、1 禁用（#L42448）。
- 相对粘度与孔隙率 UDF 宏不同：孔隙率须 DEFINE_PROFILE，相对粘度可用 DEFINE_PROPERTY（#L42450、#L42516）。
- 幂律模型系数 $C_0,C_1$ 的物理解释见 [[Fluent多孔介质动量源项公式与阻力系数定义]] 式7.3。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔介质非平衡热模型设置流程]]
- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Ansys Fluent User's Guide]]
