---
type: concept
title: Fluent碳烟后处理变量与入口边界速查
question: Fluent 碳烟模型有哪些可用后处理变量，各变量对应哪些模型，入口边界要填什么？
description: 碳烟变量在 Soot… 类别：Soot 质量/摩尔分数、密度、体积分数、生成率通用；Nuclei 两变量仅非 one-step；Moss-Brookes/Hall 有各生成率；Moments 有表面积、平均直径、归一矩与聚合矩。入口填 Soot Mass Fraction 与（非 one-step）Nuclei mass concentration，默认 0。
aliases: [Soot reporting variables, 碳烟后处理变量, Soot inlet boundary]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.2.1.5
    lines: "#L76502-#L76508"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.6
    lines: "#L76510-#L76552"
related: ["[[Fluent碳烟模型启用与主燃烧耦合条件]]", "[[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent碳烟后处理变量与入口边界速查

> 覆盖：《Ansys Fluent User's Guide》§22.2.1.5、§22.2.1.6（#L76502-#L76552）

## 定义

模型含碳烟生成时，Fluent 在变量选择下拉列表的 `Soot...` 类别提供以下绘图/文字报告变量（《Ansys Fluent User's Guide》§22.2.1.6 #L76512、#L76552）；入口边界在 Setup → Boundary Conditions 中设置（§22.2.1.5 #L76506）。

## 入口边界（§22.2.1.5）

| 边界变量 | 何时需要 | 对应 Theory Guide 符号 | 默认值 | 出处 |
|:---|:---|:---|:---|:---|
| Soot Mass Fraction | 所有 soot 模型的流入口 | $Y_{soot}$（式9.115、式9.129） | 0 | #L76504-#L76508 |
| Nuclei mass concentration | 不使用 one-step 模型时 | $b_{nuc}^{*}$（式9.121、式9.129） | 0 | #L76504-#L76508 |

两量可保留默认 0，也可按燃烧系统输入非零值（#L76508）。

## 后处理变量速查（P-04）

| 变量 | 可用条件 | 出处 |
|:---|:---|:---|
| Mass fraction of Soot | 通用 | #L76514 |
| Mole fraction of Soot | 通用 | #L76516 |
| Soot Density | 通用 | #L76518 |
| Soot Volume fraction | 通用 | #L76520 |
| Rate of Soot | 通用 | #L76522 |
| Normalized Concentration of Nuclei | 非 one-step 模型 | #L76524 |
| Rate of Nuclei | 非 one-step 模型 | #L76526 |
| Rate of Soot Mass Nucleation | 仅 Moss-Brookes 与 Moss-Brookes-Hall | #L76528 |
| Rate of Surface Growth | 仅 Moss-Brookes 与 Moss-Brookes-Hall | #L76532 |
| Rate of Oxidation | 仅 Moss-Brookes 与 Moss-Brookes-Hall | #L76534 |
| Rate of Nucleation | 仅 Moss-Brookes 与 Moss-Brookes-Hall | #L76536 |
| Rate of Coagulation | 仅 Moss-Brookes 与 Moss-Brookes-Hall | #L76538 |
| Soot Surface Area | 仅 Method of Moments | #L76540 |
| Soot Mean Diameter | 仅 Method of Moments | #L76542 |
| Normalized soot moments | 仅 Method of Moments | #L76544 |
| Normalized Soot Aggregation Moments | 仅 Method of Moments 且开启 Aggregation | #L76546 |
| Average Number of Particles in Soot Aggregate | 仅 Method of Moments 且开启 Aggregation | #L76548 |
| Primary Particle Diameter | 仅 Method of Moments 且开启 Aggregation | #L76550 |

## 适用范围与边界

- 开启 Soot-Radiation Interaction 时 soot 方程随燃烧解一起求解、不能作为污染物后处理（§22.2.1 #L76070）；其余污染物方程仍可后处理。
- 收敛判据与欠松弛默认见 [[Fluent碳烟模型启用与主燃烧耦合条件]]；模型选型见 [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]。

## 相关

- [[Fluent碳烟模型启用与主燃烧耦合条件]]
- [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]
- [[Ansys Fluent User's Guide]]
