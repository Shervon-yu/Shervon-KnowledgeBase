---
type: concept
title: FluentDPM-动态相互作用范围-大颗粒粗网格与限制
question: Fluent DPM 的 Dynamic Interaction Range 解决什么失真、何时才被施加，对 DDPM 与双面壁各有什么限制？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.6，说明 Dynamic Interaction Range 用于颗粒直径相对局部网格过大导致解不准确的场合：改用更粗（团聚）网格单元的来流条件计算曳力、温度等相间作用并在此粗网格上分布 DPM 源项，仅在颗粒相对局部单元过大时动态施加；不支持 DDPM；忽略两侧均为流体区的 wall/wall-shadow 双面壁。
aliases: [Dynamic Interaction Range, agglomerated mesh elements, 动态相互作用范围]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78882-#L78895"
related: ["[[FluentDPM-节点基平均-核函数与默认项]]", "[[FluentDPM-适用边界-体积分数与Knudsen数限制]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-动态相互作用范围-大颗粒粗网格与限制

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义与机理

当颗粒直径相对局部网格单元过大时，DPM 解可能不准确。启用 **Dynamic Interaction Range**（Interaction Range 组）后，此类大颗粒的物理模型与相间作用律（曳力、流体温度等）改按**更粗（或团聚的）网格单元**的来流条件计算，DPM 源项也分布到这些较粗网格单元上，从而给出更真实的流体条件（§24.2.7.6，`#L78884-#L78886`）。

## 单点判据：动态施加

这种粗网格交互是**动态的**——仅当颗粒在其位置处相对局部单元尺寸过大时才采用该法（`#L78888`）。

## 使用限制

- **不支持 DDPM**（`#L78892`）。
- **双面壁被忽略**：两侧均为流体区的 wall/wall-shadow 对，粗网格单元会跨越双面壁两侧、忽略其存在（`#L78894`）。

## 相关

- [[FluentDPM-节点基平均-核函数与默认项]]：另一种降低网格依赖性的手段。
- [[FluentDPM-适用边界-体积分数与Knudsen数限制]]：DPM 适用边界。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：DPM 源项概念。
