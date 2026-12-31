---
type: concept
title: FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率
question: PEMFC 模型启用 Anisotropic E-cond. in GDL/MPL 后，固体材料的电导率如何处理，应在哪里指定各向异性电导率？
description: 依据 §32.1.6.1：该选项仅适用于多孔电极 GDL/MPL；启用后固体材料 Electrical Conductivity 被忽略，须把该材料的 UDS Diffusivity 设为 defined-per-uds，并选 UDS-0 的 anisotropic、orthotropic 或 cyl-orthotropic。
aliases: [PEMFC anisotropic electrical conductivity, Anisotropic E-cond GDL MPL, PEMFC各向异性电导率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.1
    lines: "#L98884-#L98900"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[FluentUDS对流项选项-全局适用规则]]", "[[Fluent模型兼容性限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.1（#L98884-#L98900）

## 单点断言

在 PEMFC 模型中启用 **Anisotropic E-cond. in GDL/MPL** 后，用于多孔电极的固体材料原有 **Electrical Conductivity 被忽略**；该材料的电导率必须改由 **UDS-0 的 UDS Diffusivity = defined-per-uds** 指定为 anisotropic、orthotropic 或 cyl-orthotropic 之一（`#L98884-#L98900`）。

## 设置规则

1. 在 `PEM Fuel Cell Model` 对话框的 **Model** 选项卡选择 **Anisotropic E-cond. in GDL/MPL**（`#L98892`）。
2. 打开 `Create/Edit Materials`，对用于多孔电极的固体材料，把 **UDS Diffusivity** 设为 **defined-per-uds**（`#L98894`）。
3. 对 **UDS-0** 选择三种非各向同性选项之一并赋相应值：**anisotropic**、**orthotropic**、**cyl-orthotropic**（`#L98896`）。

## 依据与边界

- 选项针对纤维多孔电极的典型各向异性电导：面外分量比面内分量小数个数量级；原文把它限定为仅适用于多孔电极（气体扩散层与微孔层）（`#L98884-#L98888`）。
- 原文特别警告：在这种情况下，该固体材料的 Electrical Conductivity 不再使用（`#L98900`）。
- 本页只涉及 §32.1 PEMFC 模块的 GDL/MPL 电子电导率设置；UDS-0 同时是固体相电势，其边界与后处理见 PEMFC 边界页和后处理页。
- UDS 扩散率的具体数值未在原文给出，不能从本页推断。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：Model 选项卡其余开关与默认。
- [[FluentUDS对流项选项-全局适用规则]]：用户自定义标量方程的通量选项背景。
- [[Fluent模型兼容性限制]]：模型组合限制查表。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.1。
