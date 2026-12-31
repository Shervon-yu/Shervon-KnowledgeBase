---
type: concept
title: FluentSystemCoupling耦合-多孔跳跃边界力传递
question: porous jump 边界作为 System Coupling 接口时如何传力，夹在两流体区与夹在多孔区-流体区两种情形、以及非零厚度时各按哪个压力计算？
description: 依据用户指南 §49.4.2，说明 porous jump 夹在两流体区时传净压降力（不含黏性力），夹在多孔区与流体区时按面压转换为指向多孔区的力向量、宜设零厚度，非零厚度时上下游各按什么压力。
aliases: [porous jump force, porous jump system coupling, 多孔跳跃力]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.4.2
    lines: "#L133225-#L133355"
related: ["[[FluentSystemCoupling耦合-力与位移的传递定义]]", "[[FluentSystemCoupling耦合-可传递变量速查]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-多孔跳跃边界力传递

> 覆盖：《Ansys Fluent User's Guide》§49.4.2（`#L133225-#L133355`）。

## 单点断言

porous jump 的传力取决于它夹在何处：**夹在两个流体区之间**（或流体区内的内部区域）时，传递的是跨该跳跃的净力——厚度与系数参数用于算压降，压降转为力矢量，**不含黏性力**；**夹在多孔区与流体区之间**（下游/上游流体-多孔界面被改为 porous jump 时，因多孔区界面区不能直接接入 System Coupling）时，用力面上的面压转换为力矢量，正的面压产生的力矢量始终指向多孔区，**不含黏性力，最好给它设零厚度**（`#L133225-#L133355`）。

## 依据

- 多孔区中的体积力不传给 System Coupling；该用法针对薄多孔区，变形只用上下游多孔界面的流体压力近似（`#L133225-#L133355`）。
- 若给紧邻多孔区的 porous jump 设非零厚度：有压降；传出的力按施加压降前的上游侧面压计算——上游侧力与上游流体压力一致；下游侧力与压降施加前从多孔区流出的压力一致（下游流体压力在压降施加后计算，因此不一致）（`#L133225-#L133355`）。
- 变量表中 porous jump 只开放 force 与 displacement 两输入/输出（见 [[FluentSystemCoupling耦合-可传递变量速查]]）。

## 适用范围与边界

- 本页只讲 porous jump 的传力；壁面力见 [[FluentSystemCoupling耦合-力与位移的传递定义]]。
- 位移只给到开启 System Coupling 的 MDM 边界，见 [[FluentSystemCoupling耦合-增量位移传递口径]]。

## 相关

- [[FluentSystemCoupling耦合-力与位移的传递定义]]：壁面力公式与参考压力。
- [[FluentSystemCoupling耦合-可传递变量速查]]：porous jump 的变量。
- [[FluentSystemCoupling耦合-支持能力与限制]]：整体限制。
