---
type: concept
title: Fluent多孔跃迁边界压降公式与使用要点
question: Fluent 多孔跃迁（porous jump）边界怎么算压降，需要输入哪些参数，什么时候该用它而不是多孔介质 cell zone？
description: 多孔跃迁为无限薄内部面边界，压降 Δp=−(μ/α·v+C₂·½ρv²)Δm（Darcy 粘性项+惯性项）；输入 Face Permeability α、Porous Medium Thickness Δm、Pressure-Jump Coefficient C₂（1/length）等；只计动量阻力、不计扩散；比完整多孔介质模型更稳健、收敛更好；压力基耦合求解器不稳时改用分离式。
aliases: [porous jump, 多孔跃迁, 多孔跳跃边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.22
    lines: "#L47360-#L47426"
related: ["[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent流动入口出口边界条件选型]]", "[[Fluent单元区与边界区类型分类及改型规则速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔跃迁边界压降公式与使用要点

> 覆盖：《Ansys Fluent User's Guide》§7.4（#L43575-#L47427）中的 §7.4.22（#L47360-#L47426）

## 定义

多孔跃迁条件用于模拟具有已知速度（压降）特性的薄“膜”，本质上是 cell zone 多孔介质模型的一维简化；可模拟筛网、过滤器压降，或不关心传热时的散热器（《Ansys Fluent User's Guide》§7.4.22 #L47362）。该模型只考虑动量阻力，不考虑扩散过程（#L47374）。只要已知速度-压降关系，应尽量用它替代完整多孔介质模型——更稳健、收敛更好（#L47362）。

## 判据/计算

有限厚度的薄多孔介质，压降由 Darcy 定律加惯性损失项给出（#L47364）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta p=-\left(\dfrac{\mu}{\alpha}v+C_{2}\dfrac{1}{2}\rho v^{2}\right)\Delta m$ | （7-152） |
| **文字式** | $\text{压降}_{\text{【Pa】}}=-\left(\dfrac{\text{层流粘度}_{\text{【Pa·s】}}}{\text{渗透率}_{\text{【m²】}}}\times\text{法向速度}_{\text{【m/s】}}+\text{压跃系数}_{\text{【1/m】}}\times\dfrac{1}{2}\times\text{密度}_{\text{【kg/m³】}}\times\text{法向速度}_{\text{【m/s】}}^{2}\right)\times\text{介质厚度}_{\text{【m】}}$ |  |

符号：$\mu$ 层流流体粘度，$\alpha$ 介质渗透率（Face Permeability），$C_2$ 压力跃升系数（Pressure-Jump Coefficient），$v$ 多孔面法向速度，$\Delta m$ 多孔介质厚度（#L47368）。$\alpha$ 与 $C_2$ 的取值可用多孔介质 User Inputs 的方法（§7.2.3.8，p.1343）计算（#L47368）。

## 适用范围与边界

- 多孔跃迁必须建为 cell 之间的内部面（internal face zone：2D 为线段，3D 为三角形/四边形），不是 cell zone；读入网格时若被识别为别的内部面类型，右键 zone → Type 子菜单改为 porous-jump（§7.4.22.1.1 #L47412-#L47416）。
- 只有动量阻力，不含扩散（#L47374）。
- 压力基耦合求解器遇 porous jump 可能收敛不稳且调耦合设置无效；出现该现象时建议把压力-速度耦合改为一种分离式格式（#L47376）。
- 求解 Fluent–System Coupling 耦合时，数据可进出 porous jump 边界（#L47370）。

## 输入项清单（§7.4.22.1 #L47390-#L47408）

| 序号 | 输入 | 说明/单位 |
|:---:|:---|:---|
| 1 | 识别 porous-jump zone | 内部面类型（#L47392） |
| 2 | Face Permeability | 即式7.152 的 $\alpha$（#L47394） |
| 3 | Porous Medium Thickness | 即 $\Delta m$（#L47396） |
| 4 | Pressure-Jump Coefficient | 即 $C_2$；单位为长度倒数，可在 Units 对话框把量纲切到 length-inverse 另选单位（#L47398-#L47402） |
| 5 | Thermal Contact Resistance | 热接触阻力（#L47404） |
| 6 | Discrete Phase BC | 离散相计算时定义颗粒在 porous jump 的归宿（#L47406） |
| 7 | Solar Boundary Conditions | 仅在启用 solar load 模型时，可令其只对太阳辐射为半透明表面（#L47408） |

后处理建议与多孔介质问题相同（§7.4.22.2 #L47424-#L47426）。

## 相关

- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent流动入口出口边界条件选型]]
- [[Fluent单元区与边界区类型分类及改型规则速查]]
- [[Ansys Fluent User's Guide]]
