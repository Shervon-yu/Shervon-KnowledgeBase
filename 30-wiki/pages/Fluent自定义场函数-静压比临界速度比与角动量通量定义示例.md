---
type: concept
title: Fluent自定义场函数-静压比临界速度比与角动量通量定义示例
question: 手册给出的自定义场函数示例——静压/进口总压比、临界速度比、旋流角动量流量——分别用什么公式、调用哪些场变量来构造？
description: §42.5.3 三示例：①静压比 R 由 Static Pressure 与 Gauge Total Pressure 加运行压力 p_op 构造，p_op=0 时简化为 PR=p/p_to；②临界速度比按 γ 与 PR 的公式构造，γ 取 Specific Heat Ratio；③角动量流量 ∫ρ r v_θ v·dA，先建 r·v_θ 再用面积分求流量。
aliases: [Sample Custom Field Functions, 自定义场函数示例, 静压比, 临界速度比, 角动量流量, Eq 42.76]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §42.5.3 Sample Custom Field Functions
  lines: "#L122350-#L122380"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent自定义场函数-创建步骤与管理操作]]", "[[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]", "[[Fluent自定义场函数-常数SI单位与上下限]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自定义场函数-静压比临界速度比与角动量通量定义示例

## 示例 1：静压与进口总压之比（§42.5.3 #L122354-#L122360）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $R=\dfrac{p+p_{op}}{p_{to}+p_{op}}$ | （42.5-1） |
| **文字式** | $\text{静压比}_{R}=\dfrac{\text{静压}_{p}+\text{运行压力}_{p_{op}}}{\text{进口总压}_{p_{to}}+\text{运行压力}_{p_{op}}}$ |  |

- $p$：求解器计算的**静压**，在 Field Functions 列表选 **Static Pressure**；$p_{to}$：进口**表压总压**，取 Pressure Inlet 对话框中 **Gauge Total Pressure** 所填数值；$p_{op}$：**运行压力（operating pressure）**，取 Operating Conditions 对话框中的设置（#L122358）。
- 手册强调 Fluent 中所有压力都是相对运行压力的**表压**；三者必须采用一致的压力基准才能在式中相加（#L122358）。
- 当运行压力为 0（可压缩流计算通常如此，#L122358）时，式（42.5-1）的静压/进口总压比简化为式（42.5-2）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $PR=\dfrac{p}{p_{to}}$ | （42.5-2） |
| **文字式** | $\text{压力比}_{PR}=\dfrac{\text{静压}_{p}}{\text{进口总压}_{p_{to}}}$ |  |

## 示例 2：临界速度比（§42.5.3 #L122362-#L122370）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{v}{a_{*}}=\left[\left(\dfrac{\gamma+1}{\gamma-1}\right)\left(1-PR^{(\gamma-1)/\gamma}\right)\right]^{1/2}$ | （42.5-3） |
| **文字式** | $\dfrac{\text{当地速度}_{v}}{\text{临界速度}_{a_{*}}}=\left[\left(\dfrac{\text{比热比}_{\gamma}+1}{\text{比热比}_{\gamma}-1}\right)\left(1-\text{压力比}_{PR}^{(\text{比热比}_{\gamma}-1)/\text{比热比}_{\gamma}}\right)\right]^{1/2}$ |  |

- 符号含义（手册 OCR 此处符号有丢失，以下按式（42.5-3）可见符号与正文对应）：$v$ 为当地速度；$a_{*}$ 为**临界速度**（critical velocity，手册释义为“相同滞止条件下会达到的速度”）；$\gamma$ 为比热比；$PR$ 为式（42.5-2）定义的压力比，即用户在示例 1 中自建的函数（#L122362-#L122366）。
- 构造方法：$\gamma$ 在 Field Functions 列表的 **Properties...** 类别选 **Specific Heat Ratio (gamma)**；$PR$ 在第一个下拉列表选 **Custom Field Functions...**，再在第二个列表选用户给式（42.5-2）函数所起的名字（#L122366-#L122370）。
- 该量为透平机械计算中常用的临界速度比（#L122362）。

## 示例 3：旋流角动量流量（§42.5.3 #L122372-#L122376）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\displaystyle\int \rho\, r\, v_{\theta}\,\vec{v}\cdot d\vec{A}$ | （42.5-4） |
| **文字式** | $\displaystyle\int \text{密度}_{\rho}\,\text{径向坐标}_{r}\,\text{切向速度}_{v_{\theta}}\,\vec{\text{速度}}_{\vec{v}}\cdot d\vec{\text{面积}}_{\vec{A}}$ |  |

- 场景：与轴对齐的圆管内旋流，要计算通过某个横截面的角动量流量（#L122372）。
- 构造方法（#L122376）：先创建一个计算乘积 $r v_{\theta}$ 的自定义场函数，其中 $r$ 取 **Radial Coordinate**（径向坐标），$v_{\theta}$ 取 **Tangential Velocity**（切向速度）；公式的被积式还含密度 $\rho$ 与速度矢量点乘面积矢量 $\vec{v}\cdot d\vec{A}$，手册的做法是把场函数用于 **Surface Integrals（面积分）** 对话框，由面积分计算该量的流量。
- 该示例依赖 §42.2 的柱坐标速度变量；只有在相应维度的旋转轴/柱坐标系有效时，Radial Coordinate 与 Tangential Velocity 才有定义（详见 [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]）。

## 使用前提

- 所有自建函数都通过 **Custom Field Function Calculator** 按 3 步创建（详见 [[Fluent自定义场函数-创建步骤与管理操作]]）；常数必须用 SI 单位，范围与极小量限制见 [[Fluent自定义场函数-常数SI单位与上下限]]。
- 自定义场函数以 **SI 单位**求值；含模型相关函数（如能量方程启用时的温度）仅在相应模型仍激活时计算（§42.5 #L122230；§42.5.3 #L122378-#L122380）。

## 相关

- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]
- [[Fluent自定义场函数-常数SI单位与上下限]]
- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]
