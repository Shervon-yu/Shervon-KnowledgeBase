---
type: concept
title: FluentCHEMKIN导入-物性方法自动设置速查
question: 从 CHEMKIN 机理导入后，Fluent 对 Stiff Chemistry Solver 与 CHEMKIN-CFD Solver 的比热、黏度、导热、质量扩散率和热扩散自动采用什么物性方法？
description: 依据 §19.1.1.3，有输运数据时 Stiff 解算器设为 mixing-law、ideal-gas-mixing-law 与 kinetics-theory；CHEMKIN-CFD 全设 chemkin。无输运数据时仅 CHEMKIN-CFD 可用且仅 Specific Heat 设 chemkin。
aliases: [CHEMKIN property methods, kinetics-theory, ideal-gas-mixing-law chemkin]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69782-#L69799"
related: ["[[FluentCHEMKIN导入-末位物种必须最丰]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Ansys Fluent User's Guide]]", "[[Fluent内置CHEMKIN机理-组分与反应数速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCHEMKIN导入-物性方法自动设置速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

查询导入 CHEMKIN 机理后 Fluent 自动采用的输运/热物性方法；以下均指 CHEMKIN 机理导入流程，不是材料面板任意物性方法（`#L69782-#L69799`）。

## 键值表

| 条件 / Chemistry Solver | Specific Heat | Viscosity | Thermal Conductivity | Mass Diffusivity | Thermal Diffusion |
|:--|:--|:--|:--|:--|:--|
| **机理含 transport data，Stiff Chemistry Solver** | mixing-law | ideal-gas-mixing-law | ideal-gas-mixing-law | kinetics-theory | kinetics-theory |
| **机理含 transport data，CHEMKIN-CFD Solver** | chemkin | chemkin | chemkin | chemkin | chemkin |
| **机理不含 transport data，仅 CHEMKIN-CFD Solver 可用** | chemkin | 不受影响（not affected） | 不受影响 | 不受影响 | 不受影响 |

（三行均见 `#L69788-#L69799`。）

## 例外与未定项

- 机理含 transport data 时，Fluent 自动启用 mixture-averaged（multicomponent）diffusion 并按输运数据设置 Lennard-Jones 参数；若再勾选 **Full Multicomponent Diffusion**，Fluent 使用 full multicomponent diffusivities 与 mixture-averaged diffusivities（`#L69782`）。
- 输送物性是否自动设为 chemkin 取决于机理文件是否含 transport data；不含输运数据时除 Specific Heat 外其余输运物性不受影响（`#L69788-#L69799`）。

## 相关

- [[FluentCHEMKIN导入-末位物种必须最丰]]：导入前的机理物种顺序要求。
- [[Fluent化学求解器-可用条件与选型]]：Stiff 与 CHEMKIN-CFD 的可用性。
- [[Ansys Fluent User's Guide]]：原书来源。
