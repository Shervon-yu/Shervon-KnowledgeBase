---
type: concept
title: Fluent水密工作流-边界名称自动类型映射速查
question: Fluent 水密工作流 Generate Surface Mesh 的 Auto Assign Zone Types 按边界名称子串各映射为哪种边界类型？
description: 依据 Fluent 2024 R2 用户指南 §3.5，列出 Auto Assign Zone Types 的命名通配符到边界类型的逐项映射，并说明仅外边界生效、外边界限定与例外。
aliases: [Auto Assign Zone Types, 边界名称自动类型, boundary name mapping, 水密工作流边界自动类型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.5
    lines: "#L12580-#L12612"
related: ["[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-边界类型更新与添加流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-边界名称自动类型映射速查

> 覆盖：《Ansys Fluent User's Guide》§3.5 Generate the Surface Mesh → Auto Assign Zone Types?（#L12580-#L12612）

## 查询对象与口径

查询键为边界名称中包含的字符串模式（原书表格中的通配形式），查询值为 Auto Assign Zone Types? 开启时在表面网格创建阶段自动赋予的 boundary type（#L12580-#L12612）。适用口径：Fluent 2024 R2 Watertight Geometry 工作流。

## 键值表（边界名称包含 → 自动赋边界类型）

| 边界名称包含（原文模式） | 自动赋 Boundary Type |
|:---|:---|
| `*mass*inlet*` | mass flow inlet |
| `*inlet*vent*` | inlet vent |
| `*press*inlet*` | pressure inlet |
| `*inlet*` | velocity inlet |
| `*mass*outlet*` | mass flow outlet |
| `*outlet*vent*` | outlet vent |
| `*outlet*` | pressure outlet |
| `*intake*fan` | intake fan |
| `exh*fan*` | exhaust fan |
| `*fan` / `*fan.*` / `*fan:*` / `*fan_` | fan |
| `*symmetry*` | symmetry |
| `*far*field*` | pressure far field |
| `*outflow*` | outflow |
| `*porous*jump*` | porous jump |
| `*radiator*` | radiator |
| `*overset*` | overset |
| `*internal*` 或 `*interior*` | internal |
| `*interface*` | interface |

依据：原表 #L12582-#L12608。

## 例外与边界

- 只对外部边界区（exterior boundary zones）赋予对应的外边界类型；例如名为 `inlet` 的内部区不会自动赋为 velocity-inlet（#L12612）。
- 规则按名称包含匹配；若名称同时命中多个模式，原文只给表，未规定冲突优先级，本页不推断先后（未定项，留原文口径）。
- 本页只覆盖自动映射；手动改名/改类型与新增边界请见 [[Fluent水密工作流-边界类型更新与添加流程]]。

## 相关

- [[Fluent水密工作流-表面网格生成流程]]：Auto Assign Zone Types 所在的表面网格创建步骤。
- [[Fluent水密工作流-边界类型更新与添加流程]]：Update Boundaries 与 Add Boundary Type 的手动操作。
- [[Fluent水密工作流-任务限制速查]]：其他边界相关限制。
