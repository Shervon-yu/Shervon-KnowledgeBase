---
type: concept
title: FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流
question: Fluent 的 SOFC with Unresolved Electrolyte 模型对电解质壳传导（shell conduction）支持到什么范围，是否也支持横向电流传导？
description: 依据 §32.3.4：该模型支持 shell conduction 以计入电解质内横向导热，但目前不支持电解质内类似的横向电流传导；若考虑 H2/CO 电化学，混合物还须含 CO 与 CO2。
aliases: [SOFC shell conduction, SOFC lateral heat conduction, 壳传导横向电流]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.4
    lines: "#L101127-#L101129"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]", "[[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]", "[[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流

> 覆盖：《Ansys Fluent User's Guide》§32.3.4（#L101127-#L101129）

## 单点断言

在 §32.3 SOFC With Unresolved Electrolyte 模型中，**支持 shell conduction 以计入电解质内的横向导热，但目前不支持电解质内类似的横向电流传导**（`#L101127`）。即“传热横向分辨率可借助壳传导补强，电流横向传导没有对等支持”，两者不能混为一谈。

## 原文要点与适用范围

- 原文 Important 说明该模型目前允许 shell conduction 用于捕获通过电解质的横向热传导，但尚不支持通过电解质的类似横向电流传导（`#L101127`）。
- 紧接着原文说明：若希望考虑 **H2/CO 电化学**，混合物材料还必须含 **CO 与 CO2**（`#L101129`）。这是启用模型的组分前提之一，不是壳传导的替代方案。
- 因此，使用薄电解质壳层传热并不意味着电流可以在壳层内横向传导；电流传导仍受本模型当前能力限制。需要评估横向电流时，不要把传热上的 shell conduction 支持当成电化学支持。

## 边界

- 本页只记录原文显式支持/不支持的范围；不推断哪些网格拓扑下壳传导可用，也不把未解析电解质模型的能力外推到 §32.1 PEMFC 或 §32.2 Fuel Cell and Electrolysis 模型。
- 壳传导的常规建模设置、薄壁/厚壁接触热阻与网格要求属手册其他章节，不在本页展开。
- 启用/加载本模型仍需 3D double-precision 和有效 mesh/case，见 [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]。

## 相关

- [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]：启用时的组分/材料自动创建与 H2/CO 补充要求。
- [[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]：电流密度 UDM 的守恒/非守恒读法。
- [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]：模块能力与运行前提。
- [[Ansys Fluent User's Guide]]：原书 §32.3.4。
