---
type: concept
title: FluentMHD导入磁场-复矢量表示与AC幅相换算公式
question: Fluent MHD 如何从导入磁场数据的实部/虚部分量得到 DC 平均分量、AC 幅值与相位角，复矢量公式中各符号和单位是什么？
description: §33.6.2 式(33.4)–(33.7)：复磁场矢量 = 平均矢量 + 幅值矢量 exp[i(2πft+φ)]；DC 平均分量取实部，AC 幅值 = √(实部²+虚部²)，相位 = arctan(虚部/实部)，逐分量计算。
aliases: [MHD复矢量磁场, MHD AC幅值相位, 导入磁场换算, B_re B_im]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.6 External Magnetic Field Data Format
  lines: "#L102004-#L102020"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]", "[[FluentMHD外加磁场-正弦与方波磁场定义式]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD导入磁场-复矢量表示与AC幅相换算公式

## 断言

导入 Fluent MHD 的磁场数据被视为**某一时刻施加磁场的快照**，用复数形式容纳振荡场或移动场（§33.6 #L102004）。对每个笛卡尔分量 i∈{x,y,z}：DC 平均分量 $B_{0,i}$ 直接取复分量的实部；AC 幅值 $A_{0,i}$ 取实部与虚部的平方和开方；相位 $\phi_i$ 取虚部/实部的反正切（#L102004-#L102018）。

## 符号式与文字式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $B_{re}+iB_{im}=\overline{B}_0+A_0\exp\!\left[i\left(2\pi ft+\phi\right)\right]$ | （33.6-1） |
| **文字式** | $\text{磁场实部分量矢量}_{\text{【T】}}+i\text{磁场虚部分量矢量}_{\text{【T】}}=\text{平均磁场矢量}_{\text{【T】}}+\text{幅值矢量}_{\text{【T】}}\times\exp\!\left[i\left(2\pi\times\text{频率}_{\text{【Hz】}}\times\text{时间}_{\text{【s】}}+\text{相位偏移}_{\text{【rad】}}\right)\right]$ |  |
| **符号式** | $\overline{B}_{0,i}=B_{re,i},\quad i=x,y,z$ | （33.6-2） |
| **文字式** | $\text{平均磁场分量}_{i,\text{【T】}}=\text{实部分量}_{i,\text{【T】}},\quad i=x,y,z$ |  |
| **符号式** | $A_{0,i}=\sqrt{B_{re,i}^{2}+B_{im,i}^{2}},\quad i=x,y,z$ | （33.6-3） |
| **文字式** | $\text{幅值分量}_{i,\text{【T】}}=\sqrt{\left(\text{实部分量}_{i,\text{【T】}}\right)^{2}+\left(\text{虚部分量}_{i,\text{【T】}}\right)^{2}},\quad i=x,y,z$ |  |
| **符号式** | $\phi_i=\operatorname{tg}^{-1}\dfrac{B_{im,i}}{B_{re,i}},\quad i=x,y,z$ | （33.6-4） |
| **文字式** | $\text{相位角分量}_{i,\text{【rad】}}=\operatorname{tg}^{-1}\dfrac{\text{虚部分量}_{i,\text{【T】}}}{\text{实部分量}_{i,\text{【T】}}},\quad i=x,y,z$ |  |

## 解释与口径

- $B_{re}$、$B_{im}$ 分别是导入数据点磁场矢量（实部、虚部）的三维矢量，单位 T；$\overline{B}_0$ 是与时间无关的平均磁场矢量【T】；$A_0$ 为幅值矢量【T】；$f$ 为频率【Hz】（来自磁场数据文件，覆盖 GUI 指定值）；$t$ 为时间【s】；$\phi$ 为相位偏移【rad】（#L102004-#L102006）。
- 式（33.6-1）是复矢量形式的综合表达式：复矢量 = 平均矢量 + 幅值矢量·e^{i(2πft+φ)}；其实部对应的物理磁场是平均项与余弦振荡项的叠加（参考 [[FluentMHD外加磁场-正弦与方波磁场定义式]] 的式（33.5-1）；手册两式相位符号分别写 `+φ` 与 `−K·R+φ`，本页按 §33.6 原文）。
- 式（33.6-2）～（33.6-4）对 x、y、z 三个分量**逐分量独立**计算（原文下标 i=x,y,z，#L102010-#L102018）。
- `tg⁻¹` 为手册原记号，即反正切（arctan）；相位角单位为 rad。虚部为 0 时该分量相位为 0（比值 0）。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]
- [[FluentMHD外加磁场-正弦与方波磁场定义式]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[Ansys Fluent User's Guide]]
