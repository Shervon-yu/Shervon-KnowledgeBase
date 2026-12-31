---
type: concept
title: FluentEulerianMulti-FluidVOF设置与曳力限制速查
question: Fluent Eulerian 的 Multi-Fluid VOF 界面类型有哪些限制，各向异性曳力与 Sharp/Sharp-Dispersed 如何兼容？
description: Multi-Fluid VOF 设置速查：仅 Eulerian、禁 DDPM；界面类型与曳力/表面张力兼容性、Phase Localized Compressive、各向异性曳力 TUI（mpmfluid-aniso-drag Method 0/1）与 Mixture 湍流限制。
aliases: ["Multi-Fluid VOF", "mpmfluid-aniso-drag", "Eulerian界面捕捉"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.11
    lines: "#L90905-#L90950"
related: ["[[FluentEulerian模型DDPM与沸腾模型设置]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerianMulti-FluidVOF设置与曳力限制速查

> 覆盖：《Ansys Fluent User's Guide》（#L90905-#L90950）。页型：P-04 查表页。

## 查询对象与口径
查询键为 Multi-Fluid VOF 界面类型、曳力兼容性与 TUI 开关。

## 键值表


### Multi-Fluid VOF（§26.5.11，`#L90905-#L90950`）

在 Eulerian 多相模型下可启用 Multi-Fluid VOF；**仅 Eulerian 可用**、不能与 DDPM 同用。启用后 Interface Modeling Options 可用（Sharp、Dispersed 或 hybrid Sharp/Dispersed），并可选显式体积分数格式的附加时间推进设置。

**各向异性曳力（anisotropic drag）**：Free surface 建模用（法向曳力高、切向低）；**仅兼容 Mixture 湍流模型**。Phase Interaction > Forces 中 Drag Coefficient 可选范围取决于 Interface Modeling：Sharp 仅支持 **symmetric、anisotropic-drag、user-defined、none**；Sharp/Dispersed 支持 §26.5.2.5.1 全部相关曳力律；Dispersed 不支持 anisotropic-drag，其余均支持。输入参数用文本命令 `solve/set/mpmfluid-aniso-drag`：Anisotropic Drag Method = 0 基于 symmetric 曳力，= 1 另有一组选项（原书此处选项列表缺失，**OCR 待核**）。若启用 Phase Localized Discretization，须在 Discretization 标签勾 **Phase Localized Compressive Scheme** 并 Apply。

## 相关
- [[FluentEulerian模型DDPM与沸腾模型设置]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[Ansys Fluent User's Guide]]
