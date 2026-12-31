---
type: concept
title: FluentISAT-容差存储与日志速查
question: Fluent ISAT 的 ODE 绝对/相对误差容限、ISAT Error Tolerance、Max Storage 与 Verbosity 的默认值或取值是什么？
description: 依据 §19.3，ISAT 的 ODE Absolute Error Tolerance 默认 1e-8，Relative 对 Stiff Chemistry 默认 1e-9、对 CHEMKIN-CFD 默认 1e-4；ISAT Error Tolerance 默认 0.001，Max Storage 默认 100 MB，Verbosity 取 1 或 2。
aliases: [ISAT defaults, ISAT Error Tolerance 0.001, ODE tolerance Fluent ISAT, Max Storage 100 MB]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72175-#L72181"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72203-#L72215"
related: ["[[Fluent化学加速方法-候选选型]]", "[[FluentISAT-稳态收敛后必须收紧误差容限]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Ansys Fluent User's Guide]]", "[[Fluent化学聚集-默认容差与温度分箱速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentISAT-容差存储与日志速查

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 查询对象与口径

§19.3 ISAT（In Situ Adaptive Tabulation）在 Integration Parameters 及相关面板中的默认值与可取值；ISAT 不能用于 surface reactions，且不适用于 None-Direct Source（`#L72175`）。

## 键值表

| 参数/控件 | 默认值或取值 | 含义/说明 |
|:--|--:|:--|
| **ODE Absolute Error Tolerance** | **1e-8** | 直接积分 ODE 的绝对误差容限（`#L72177-#L72181`） |
| **ODE Relative Error Tolerance（Stiff Chemistry Solver）** | **1e-9** | 使用 Fluent Stiff Chemistry Solver 时的默认相对容限（`#L72179-#L72181`） |
| **ODE Relative Error Tolerance（CHEMKIN-CFD Solver）** | **1e-4** | 使用 CHEMKIN-CFD Solver 时的默认相对容限（`#L72179-#L72181`） |
| **ISAT Error Tolerance** | **0.001** | 对温度/主要物种可能足够；次要物种、污染物与 unsteady 需更小（`#L72203-#L72207`、`#L72255`） |
| **Max Storage** | **100 MB** | ISAT 表存储上限；一般无需超过 500 MB（`#L72209`） |
| **Verbosity** | **1 或 2**（可选值） | 均写 `case_file_name_stats.out`；1 记录 queries/retrieves/grows/adds/direct integrations、CPU/墙钟时间；2 额外写 ODE accuracy、diagnostic 与 warning（`#L72215`） |

## 例外与未定项

- ODE 容差对精度关键问题应通过 0D/1D 测试调参（`#L72181`）。
- 每个并行 processor 各自建表并写带 node ID 的 stats 文件（`#L72215`）。
- Verbosity 的默认档位手册本段未明确给出，不填默认值。

## 相关

- [[Fluent化学加速方法-候选选型]]：ISAT 与其他加速方法的组合。
- [[FluentISAT-稳态收敛后必须收紧误差容限]]：默认 0.001 在稳态后的强制复检。
- [[Fluent化学求解器-可用条件与选型]]：ODE 相对容差默认随 solver 不同的背景。
- [[Ansys Fluent User's Guide]]：原书来源。
