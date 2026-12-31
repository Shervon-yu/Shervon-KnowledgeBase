---
type: concept
title: FluentPEMFC模型选项-默认状态与适用条件速查
question: Fluent 的 PEM Fuel Cell Model 的 Model 选项卡各开关分别控制什么，哪些默认开启或关闭，启用时有哪些前提？
description: 依据 §32.1.6.1：逐项列出 PEMFC Model 选项卡的焦耳热、反应热、电化学源项、Butler-Volmer、Liquid Phase、有效质子电导率、半电池电势、流道液相、N2 穿透、冰相、水扩散与 F-cycle 等开关的作用、默认与条件。
aliases: [PEMFC Model tab options, PEMFC模型选项卡, PEM Fuel Cell Model options]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.1
    lines: "#L98844-#L99012"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率]]", "[[FluentPEMFC电气系统设置-三种方式速查]]", "[[FluentPEMFC附加模块-三维双精度与不兼容项]]", "[[FluentPEMFC入口条件计算器-输出用途与多入口拆分]]", "[[FluentPEMFC模块-UDF自动挂接与源项恢复]]", "[[Fluent燃料电池模型-收敛困难时的F循环与初始热源关闭]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC模型选项-默认状态与适用条件速查

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.1（#L98844-#L99012）

## 查询对象与口径

本表查 **PEM Fuel Cell Model → Model 选项卡**的开关与默认状态，用于确认某选项控制什么、启用后还依赖哪些其他输入。`默认`只按原文明确写出的“default / enabled by default / disabled by default”记录；原文未写默认值者标为“未注明”，不推断。参数数值和分区设置不在本表。

## 键值表

| 选项（键） | 作用、默认与适用条件 | 出处 |
|:--|:--|:--|
| Joule Heating | 计入欧姆加热，把 $i^2/\sigma$ 项纳入能量方程源项（另见原文 Table 20.1 的体积热源） | `#L98858-#L98860` |
| Reaction Heating | 计入电化学反应产生的热量 | `#L98862-#L98864` |
| Electrochemistry Sources | 计入电化学效应；只关心流动场时可关闭以抑制 PEMFC 的大部分影响 | `#L98866-#L98868` |
| Butler-Volmer Rate | **默认**；在催化剂层用 Butler-Volmer 计算传递电流；关闭则用 Tafel 近似（Eq. 20.7–20.8） | `#L98872-#L98874` |
| Liquid Phase | **默认启用**；在计算中启用液态水输运方程 | `#L98876-#L98878`、`#L98916-#L98918` |
| Multicomponent Diffusion | 用完整多组分扩散（Eq. 20.47）计算气体组分质量扩散率；默认采用 Eq. 20.45 | `#L98880-#L98882` |
| Anisotropic E-cond. in GDL/MPL | 仅用于多孔电极（GDL/MPL）的各向异性电导率；启用后该固体材料 Electrical Conductivity 被忽略，改用 UDS-0 的 UDS Diffusivity（anisotropic/orthotropic/cyl-orthotropic） | `#L98884-#L98900` |
| Effective P-Cond. in MEA | 启用时按 Eq. 20.48 计入离聚物体积分数与迂曲度计算电解质相电导率；禁用时离聚物体积分数/迂曲度之比取 1，阳极、阴极、膜的质子传导系数相等 | `#L98902-#L98904` |
| Use Half-Cell Potentials | 启用时用 Nernst 方程（Eq. 20.13–20.14）计算阳极/阴极半电池电势；禁用时用常数开路电压，阳极半电池电势为 0、阴极半电池电势取 V_Open（Parameters 选项卡） | `#L98908-#L98910` |
| Cathode Particle Model | 启用阴极颗粒模型 | `#L98912-#L98914` |
| Compute Liquid in Channels | **默认禁用**；启用后求解气体流道中的液饱和度方程，并把流道黏性阻力作为源项直接加入动量方程 | `#L98920-#L98922` |
| Include Dynamic Head | 启用时在流道 Eq. 20.35 中计入动压 | `#L98924-#L98926` |
| Knudsen Diffusion | 启用时在有效气体扩散率计算（Eq. 20.47）中计入 Knudsen 扩散 | `#L98928-#L98930` |
| Temperature Dependent Jref | **默认启用**；计入参考交换电流密度的温度依赖（Eq. 20.9–20.10），并在阳极/阴极催化剂层指定 Activation Energy for J_ref 与 Reference Temperature for J_ref | `#L98932-#L98934` |
| N2 Crossover | **默认禁用**；计入穿膜氮气通量（Eq. 20.10）；启用时必须在 Parameters → Other Parameters 指定 N2 Crossover Factor | `#L98936-#L98938` |
| Ice Phase | 仅**瞬态**可用，**默认禁用**；计入冰相（Eq. 20.41），启用时须指定 Desublimation Rate 与 Sublimation Rate | `#L98940-#L98942` |
| W-Diff Model | 水扩散函数可选 **Wu**（Eq. 20.51）或 **Wang**（Eq. 20.52） | `#L98946-#L98956` |
| Electrical System Setup | 外端子电势 UDS-0 边界三选一：Set Up in B.C. Panels、Specify Total Voltage、Specify Total Current | `#L98958-#L98976` |
| Under-Relaxation Factors | 可调源项欠松弛：Liquid-Vapor、Disv’d-Vapor/Liquid、Osmotic Drag Source、GDL Liquid Removal；原文未列出数值默认值 | `#L98978-#L99000` |
| Automatic Settings → F-cycle for All Equations | 把所有方程的并行多重网格循环设为 F-cycle，覆盖 Advanced Solution Controls 中逐方程设置；原文称 F-cycle 是 PEMFC 计算最佳实践 | `#L99002-#L99012` |

## 未定项与边界

- `Liquid Phase` 在原文选项说明中出现两次（`#L98876`、`#L98916`）；后一处明确“默认启用”。
- 原文没有在 §32.1.6.1 给出各欠松弛因子的数值默认值；具体数值不应从本页推断。
- 本表是 Model 选项卡查表，不包含 Parameters、Anode、Electrolyte、Cathode、Advanced、Reports 等选项卡的参数取值；电导率替代规则与电气系统三种方式各有专页。

## 相关

- [[FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率]]：Anisotropic E-cond. 的 UDS 设置步骤。
- [[FluentPEMFC电气系统设置-三种方式速查]]：电气系统设置三方式对外端子边界的影响。
- [[FluentPEMFC附加模块-三维双精度与不兼容项]]：模块总体限制。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.1。
