---
type: concept
title: FluentMHD外加磁场-正弦与方波磁场定义式
question: Fluent MHD 中时变外加磁场的正弦与方波形式如何定义，传播矢量里的方向余弦、波长和相位各代表什么？
description: §33.5 式(33.1)(33.2)：时变磁场 = 平均矢量 + 幅值矢量余弦项（或余弦除以其绝对值成方波）；传播矢量由波长与 x/y/z 方向余弦构成，非移动场为零，正弦/方波共用其定义。
aliases: [MHD正弦磁场, MHD方波磁场, MHD时变外场, 传播矢量]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.5 Definitions of the Magnetic Field
  lines: "#L101972-#L101985"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]", "[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD外加磁场-正弦与方波磁场定义式

## 断言

Fluent MHD 把时变外加磁场写成“**平均矢量 + 幅值矢量 × 归一化振荡项**”：正弦场用余弦项（式33.1），方波场用余弦项除以其余弦项的绝对值（式33.2）；两者共用同一传播矢量定义，且对非移动磁场传播矢量为零（§33.5 #L101972-#L101984）。

## 符号式与文字式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $B_0=\overline{B}_0+A_0\cos\!\left(2\pi f t-K\cdot R+\phi\right)$ | （33.5-1） |
| **文字式** | $\text{磁感应强度矢量}_{\text{【T】}}=\text{平均磁场矢量}_{\text{【T】}}+\text{幅值矢量}_{\text{【T】}}\times\cos\!\left(2\pi\times\text{频率}_{\text{【Hz】}}\times\text{时间}_{\text{【s】}}-\text{传播矢量}_{\text{【m}^{-1}\text{】}}\cdot\text{位置矢量}_{\text{【m】}}+\text{相位偏移}_{\text{【rad】}}\right)$ |  |
| **符号式** | $K=\dfrac{1}{\lambda}\left(\dfrac{1}{\cos\alpha}i+\dfrac{1}{\cos\beta}j+\dfrac{1}{\cos\gamma}k\right)$ | （33.5-2） |
| **文字式** | $\text{传播矢量}_{\text{【m}^{-1}\text{】}}=\dfrac{1}{\text{波长}_{\text{【m】}}}\left(\dfrac{1}{\cos\text{方向余弦}_{\alpha}}i+\dfrac{1}{\cos\text{方向余弦}_{\beta}}j+\dfrac{1}{\cos\text{方向余弦}_{\gamma}}k\right)$ |  |
| **符号式** | $B_0=\overline{B}_0+\dfrac{A_0\cos\!\left(2\pi f t-K\cdot R+\phi\right)}{\left|\cos\!\left(2\pi f t-K\cdot R+\phi\right)\right|}$ | （33.5-3） |
| **文字式** | $\text{磁感应强度矢量}_{\text{【T】}}=\text{平均磁场矢量}_{\text{【T】}}+\dfrac{\text{幅值矢量}_{\text{【T】}}\times\cos\!\left(2\pi\times\text{频率}_{\text{【Hz】}}\times\text{时间}_{\text{【s】}}-\text{传播矢量}_{\text{【m}^{-1}\text{】}}\cdot\text{位置矢量}_{\text{【m】}}+\text{相位偏移}_{\text{【rad】}}\right)}{\left|\cos\!\left(2\pi\times\text{频率}_{\text{【Hz】}}\times\text{时间}_{\text{【s】}}-\text{传播矢量}_{\text{【m}^{-1}\text{】}}\cdot\text{位置矢量}_{\text{【m】}}+\text{相位偏移}_{\text{【rad】}}\right)\right|}$ |  |

## 解释与口径

- **式（33.5-1）**：$\overline{B}_0$ 为平均磁场矢量；$A_0$ 为幅值矢量；$f$ 为磁场频率【Hz】；$t$ 为时间【s】；$K$ 为传播矢量【m⁻¹】；$R$ 为任意点位置矢量【m】；$\phi$ 为相位偏移【rad】（#L101976）。正弦场即带传播项的余弦行波（#L101978）。
- **式（33.5-2）**：$\lambda$ 为波长【m】；$\alpha,\beta,\gamma$ 分别为传播方向与 **x、y、z 轴**的方向余弦；$i,j,k$ 为 x、y、z 方向单位矢量。手册原文以 “direction cosines the x, y, and z axes” 表述（#L101978）。当磁场不移动（non-moving magnetic field）时传播矢量为零，式（33.5-1）退化为时间—相位振荡。
- **式（33.5-3）**：方波由余弦项除以其绝对值 $\left|\cos(\cdot)\right|$ 得到，使归一化振荡项只取 ±1；传播矢量 $K$ 的定义与正弦场相同（#L101984）。

## 待核对（OCR）

- 抽取文本中式（33.1）的公式排版有缺字、式（33.2）等号左侧印作 `B_0`（平均线上划线疑丢失）；本页按 §33.5.1 正文对 $B_0$、$\overline{B}_0$、$A_0$ 的定义整理为式（33.5-1）～（33.5-3），应用前请对照原书 PDF 第 33 章核对公式排版（#L101976-#L101984）。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]
- [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]
- [[Ansys Fluent User's Guide]]
