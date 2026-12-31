---
type: concept
title: FluentDPM-离散相材料类型与注射先行规则
question: Fluent 离散相材料分哪四类，为什么必须先定义某类颗粒的注射才能在 Create/Edit Materials 里看到并定义该类材料，Massless 颗粒与 particle-mixture 物种又如何处理？
description: 依据 Fluent 2024 R2 用户指南 §24.7.2.1（P-01 单点断言）：离散相材料分 inert-particle、droplet-particle、combusting-particle、multicomponent-particle（particle-mixture）四类；
aliases: [discrete-phase material types, inert-particle, droplet-particle, combusting-particle, multicomponent-particle, Mixture Species, Components tab]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L81981-#L82037"
related: ["[[FluentDPM-各颗粒类型物性输入对照表]]", "[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-Tabulated粒径分布-文件格式与分配规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-离散相材料类型与注射先行规则

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-01 断言页。

## 单点断言

离散相材料按颗粒类型分四类，**材料类型随对应注射的创建而出现**：在 Create/Edit Materials 对话框的 Material Type 列表里，某类离散相材料在用户**已定义该类型颗粒的注射之前不会出现**，因此也不能在此之前定义或修改该类材料（§24.7.2.1，`#L81983-#L82009`）。

## 依据

- **选择时机**：创建颗粒注射并定义离散相初始条件时，为颗粒选一种材料；同一材料的所有颗粒流股共享相同物性（`#L81983`）。**Massless 颗粒类型在 Set Injection Properties 中不选 Material**（`#L81987`）。
- **四类材料**（`#L81989-#L81997`）：`inert-particle`、`droplet-particle`、`combusting-particle`、`multicomponent-particle`。
- **出现条件与默认值**：每类材料类型在该类颗粒注射被定义后加入 Material Type 列表；首次创建某类注射时从数据库选材料并成为该类的默认材料，之后再建同类注射沿用该材料（`#L81999-#L82003`）；因此只需每类一套物性时可直接复用同一材料，无须新建（`#L82003`）。
- **找不到合适材料**：可先选相近材料再修改物性并改名（`#L82007`）。
- **多组分（particle-mixture）材料选物种**（`#L82011-#L82019`）：① 在 Create/Edit Materials 的 Properties 组点 Mixture Species 旁 **Edit...**；② 在 Species 对话框把组分加入 Selected Species 列表；③ 在 Set Injection Properties 的 Particle Type 组选 **Multicomponent**，所选组分随后在 **Components** 页可用。原文图 24.55 为 Components 页整页截图（`#L82023-#L82025`，不引）。
- **定义额外同类材料**（§24.7.2.1.1，`#L82029-#L82035`）：一个模型含两种以上惰性、液滴、燃烧或含多组分颗粒时，须为不同颗粒分配不同物性，可定义两个或更多同类材料、分配到对应注射；可从数据库复制或从零创建，但**须先有至少一条含该类型颗粒的注射**才能为该类型增加材料（`#L82035`）。

## 边界

- 材料类型列表的可见性只取决于是否已有该类型注射，与是否正在使用其他类型的材料无关（`#L82009`）。
- 物性列表中各输入的完整清单见 [[FluentDPM-各颗粒类型物性输入对照表]]。

## 相关

- [[FluentDPM-各颗粒类型物性输入对照表]]：五张物性输入表。
- [[FluentDPM-颗粒类型与激活的定律]]：五类颗粒与对应的传热传质定律。
- [[FluentDPM-Tabulated粒径分布-文件格式与分配规则]]：多组分相关注射选项。
