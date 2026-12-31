---
type: concept
title: FluentPEMFC附加模块-三维双精度与不兼容项
question: Fluent 的 PEMFC 附加模块必须在什么维度和精度下运行，又不兼容哪一项组分扩散设置？
description: 依据 §32.1.1、§32.1.5：PEMFC 附加模块仅 3D 可用，须以三维双精度启动；电势、毛细压力、水含量和流道液相等以 UDS 求解，支持并行；各向异性物种扩散率与 PEMFC 不兼容。
aliases: [PEMFC model limitations, PEM fuel cell add-on, PEMFC三维双精度, PEMFC不兼容项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.1
    lines: "#L98682-#L98688"
  - book: Ansys Fluent User's Guide
    section: §32.1.5
    lines: "#L98748-#L98754"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent模型兼容性限制]]", "[[Fluent单精度与双精度求解器的选择]]", "[[FluentPEMFC附加模块-安装与加载入口]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC附加模块-三维双精度与不兼容项

> 覆盖：《Ansys Fluent User's Guide》§32.1（#L98656-#L100102）

## 单点断言

Ansys Fluent 的 PEMFC 附加模块**仅支持三维**，必须用**三维双精度（3D double-precision）**模式启动；**各向异性物种扩散率（anisotropic species diffusivity）**与该模型不兼容（`#L98688`、`#L98754`）。

## 依据

- 该模块由 UDF 与图形界面组成，电势场作为用户自定义标量（UDS）求解；毛细压力、溶解水含量与气体流道中的液相饱和度也作为 UDS 求解，催化剂层电化学反应通过源项建模（`#L98684`）。
- 模型可在并行 Ansys Fluent 中使用（`#L98684`）。
- §32.1.5 工作流第 1 步明确：必须用 3D double-precision 模式启动 Ansys Fluent，并注明该模型仅 3D 可用（`#L98754`）。
- §32.1.1 的限制项只列出：各向异性物种扩散率选项不兼容 PEMFC 模型（`#L98688`）。

## 适用范围与边界

- 仅指 §32.1 的 PEMFC 附加模块；§32.2 的 Fuel Cell and Electrolysis 附加模块与 §32.3 的 SOFC 未解析电解质模型另有自己的限制。
- 本条是维度、精度与所列不兼容项，不代表压力基/密度基、湍流或多相模型均可任意组合；未列组合不据此推定可用。
- 手册在此节只列这一项不兼容，其他兼容性须查对应章节或模型限制页。

## 相关

- [[FluentPEMFC附加模块-安装与加载入口]]：如何加载该模块。
- [[Fluent模型兼容性限制]]：其他模型的明示不兼容组合。
- [[Fluent单精度与双精度求解器的选择]]：三维双精度启动的一般规则。
- [[Ansys Fluent User's Guide]]：原书 §32.1。
