---
type: concept
title: FluentVOF明渠流边界条件
question: Fluent VOF 明渠流边界条件有哪些，各组参数、自由液面与渠底高程怎么算，有哪些限制？
description: Open Channel Flow 边界参数（Table 26.10 各边界组）、自由液面/渠底/总水头公式、压力密度插值选项、与速度入口兼容条件及限制。
aliases: ["明渠流边界条件", "Open Channel Flow", "明渠流VOF"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.5.1–26.3.5.4
    lines: "#L86730-#L86958"
related: ["[[FluentVOF明渠流启用与设置流程]]", "[[FluentVOF明渠波浪边界条件与数值海滩]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF明渠流边界条件

> 覆盖：《Ansys Fluent User's Guide》（#L86730-#L86958）。页型：P-04 查表页。

## 查询对象与口径
查询键为明渠流边界类型、所属入口/出口组、参数公式与限制条款。

## 键值表


### 定义

VOF 模型中的 **Open Channel Flow** 子模型用于明渠流动：流动的液体是第二相（secondary phase），其上方流体为主相（primary phase）（《Ansys Fluent User's Guide》§26.3.5 `#L86732`）。

### 入口组与出口组（§26.3.5.1–26.3.5.4，`#L86730-#L86780`）

- 两相经不同入口（如 inlet-phase2、inlet-phase1）进入时，二者构成一个 **Inlet Group**，用相同的 **Inlet Group ID** 标识；两相经同一入口进入时，该入口自身就是入口组（`#L86734`、`#L86750`）。
- 同一入口组的一般信息（Free Surface Level、Bottom Level、各相质量流量）对组内各入口应相同；不同入口组用不同 Inlet Group ID（`#L86756-#L86758`）。
- 出口组用 **Outlet Group ID** 同样方式定义；同一出口组各出口的 Free Surface Level、Bottom Level 应相同（`#L86742`、`#L86772-#L86774`）。
- **三相流**：一个入口组只允许一种第二相通过（`#L86738`、`#L86848`）；出口应本身代表出口组，不推荐每相单独出口（`#L86746`）；三相都从同一出口流出时该出口只能由单一 face zone 组成（`#L86780`）。

### 自由液面高程与渠底高程

|  |  |  |
|:---|:---:|---:|
| **符号式** | $y_{local}=-\left(\vec{a}\cdot\hat{g}\right)$ | （26.10） |
| **文字式** | $\text{自由液面高程}=-\left(\text{自由液面上一点的位置向量}\cdot\text{重力方向单位向量}\right)$ |  |

$\vec a$ 为自由液面上任一点的位置向量，$\hat g$ 为重力方向单位向量；假设自由液面水平且垂直于重力方向（`#L86784-#L86788`）。算法：先求液面到原点沿重力方向的绝对高度，再按液面在原点的上方（正）或下方（负）取号（`#L86794-#L86798`）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $y_{bottom}=-\left(\vec{b}\cdot\hat{g}\right)$ | （26.11） |
| **文字式** | $\text{渠底高程}=-\left(\text{渠底上一点的位置向量}\cdot\text{重力方向单位向量}\right)$ |  |

$\vec b$ 为渠底任一点的位置向量（`#L86804-#L86808`）；渠底在原点上方为正、下方为负（`#L86816`）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $y_{tot}=y_{local}+\dfrac{V^{2}}{2g}$ | （26.12） |
| **文字式** | $\text{总水头}=\text{自由液面高程}+\dfrac{\text{速度大小}^{2}}{2\times\text{重力大小}}$ |  |

总水头与速度一起作为描述流动的选项（`#L86828-#L86832`）。**注意**：压力入口输入的 Velocity Magnitude 只用于计算总压中的动压，**并不施加到边界上**（`#L86836-#L86840`）。Free Surface Level 与 Bottom Level 均支持瞬态 profile（`#L86800`、`#L86824`）。

### 多相与压力/密度选项

- **多相入口**：压力入口与质量入口可用 Secondary Phase for Inlet 选择经该入口的第二相；例如主相为空气、油和水为第二相时，“水+空气”入口选 water，“油+空气”入口选 oil（`#L86844-#L86858`）。
- **多相出口**：压力出口选 Free Surface Level 作为 Pressure Specification Method 时，还须选 Secondary Phase for Level Specification 并给 Free Surface Level、Bottom Level；静压分布施加在该第二相上，假定其他第二相不扰动该压力分布（`#L86866-#L86868`）。
- **压力出口的三种压力指定方式**：给定 Free Surface Level（静压分布，仅两相）；给常数压力；取相邻单元压力（`#L86876-#L86882`）。三相流中 Free Surface Level 方式不可用，因边界压力取自相邻单元（`#L86890`）。轴对称明渠可用静压分布（`#L86886`）。
- **密度插值方法**（亚临界流，`#L86894-#L86904`）：
  - `From Neighboring Cell`（默认）：用相邻单元算出的体积分数插值静压分布中的混合密度；上游边界附近可能出现自由液面振荡（边界靠近物体或自由液面处为非结构网格时尤甚），此时改用 `From Free Surface Level`（`#L86896-#L86900`）。
  - `From Free Surface Level`：用自由液面高程算出的体积分数插值混合密度（`#L86902`）。
  - `Hybrid`：按通量方向在两者间选，仅压力出口可用（`#L86904`）。

### 与速度入口的兼容（§26.3.5.13，`#L86912-#L86936`）

需先在 Multiphase Model 启用 **Open Channel Wave BC**；速度入口可选平均或分相速度输入（静压入口/质量入口做不到），可对运动物体、水、空气分别给速度（`#L86920-#L86924`）。稳态时 Velocity Inlet 的 Multiphase 标签须指定第二相和 Free Surface Level（`#L86928-#L86932`）；瞬态时 Wave BC Option 设为 None（`#L86936`）。

### 适用范围与边界（限制 `#L86940-#L86958`）

- 压力边界满足 Bernoulli 积分守恒但不保证质量流量守恒；网格粗时质量流量与实际差别可能显著，细网格才接近实际。恒定质量流量问题应选 mass-flow 边界；以稳态、无振荡阻力为主要目标时选压力边界（`#L86944`）。
- 顶边界设为 pressure outlet 有时会发散（空气区角落奇异性，或空气局部倒灌时无法正确给流向）（`#L86946`）。
- 只能选较重的相作第二相（`#L86948`）；三相流一个入口组只允许一种第二相，不允许不同第二相混合流入（`#L86950`）。
- 轴对称流动：压力入口与质量入口不支持明渠边界（`#L86952`）；速度入口的明渠波浪边界不支持轴对称（`#L86954`）；轴对称明渠仅限两相流且仅压力出口可用（`#L86956`），重力方向必须与轴向一致（`#L86958`）。

## 相关
- [[FluentVOF明渠流启用与设置流程]]
- [[FluentVOF明渠波浪边界条件与数值海滩]]
- [[Ansys Fluent User's Guide]]
