---
type: concept
title: FluentFMG初始化-对话框默认值与密度基附加选项速查
question: Fluent FMG Initialization 对话框有哪些默认参数，Viscous Terms 与 Species Reactions 属什么选项，Default 按钮做什么？
description: 依据 §51.14.4，查表给出 FMG 初始化 Number of Levels 默认 5、每层 Number of Cycles 默认 100/200/400/800/800、Courant Number 默认 0.75，以及密度基附加选项 Viscous Terms、Species Reactions 与 Default 复位。
aliases: [FMG Initialization Dialog Box, FMG默认值, Viscous Terms, Species Reactions, FMG Courant Number]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.14 Solution Initialization Task Page
    lines: "#L152207-#L152476"
  - book: Ansys Fluent User's Guide
    section: §51.14.4 FMG Initialization Dialog Box
    lines: "#L152425-#L152476"
related:
  - "[[FluentHybrid初始化-默认值与选项速查]]"
  - "[[FluentFMG初始化-默认参数与调参判据]]"
  - "[[Fluent混合初始化-默认适用与多孔介质限制]]"
  - "[[Fluent标准初始化-初值来源与重置口径]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFMG初始化-对话框默认值与密度基附加选项速查

> 覆盖《Ansys Fluent User's Guide》§51.14.4 FMG Initialization 对话框（`#L152425-#L152476`）。调参判据与 §36.10 的对照见 [[FluentFMG初始化-默认参数与调参判据]]。

## 查询对象与口径

FMG 初始化对话框由 Standard 初始化页的 **FMG...** 按钮进入（`#L152259-#L152261`）。下表“默认值”只指对话框原文明确写出的值；“密度基附加选项”是原文对 Viscous Terms / Species Reactions 的归类，不要混入 Hybrid 初始化选项。

## 键值表：FMG 默认参数

| 控件 | 默认值 | 口径 | 出处 |
|:---|:---|:---|:---|
| Number of Levels | **5** | FMG 初始化的多重网格层数 | `#L152395-#L152397` |
| Number of Cycles | **100、200、400、800、800**（按层依次） | 每层 FAS 循环次数 | `#L152401-#L152403` |
| Courant Number | **0.75** | FMG 初始化中 FAS 多重网格使用的 CFL 数 | `#L152405-#L152407` |
| Default（按钮） | — | 把 FMG controls 复位为默认值 | `#L152421-#L152423` |

## 键值表：FMG Options（密度基求解器支持的附加定制）

| 选项 | 可选性 | 作用 | 出处 |
|:---|:---|:---|:---|
| Viscous Terms | 可选 | 把 Navier–Stokes 方程的粘性项加入 FMG 初始化 | `#L152409-#L152415` |
| Species Reactions | 可选 | 把组分反应项加入 FMG 初始化 | `#L152417-#L152419` |

## 未定项与边界

- Viscous Terms 与 Species Reactions 属于 FMG Options，原文注明是密度基求解器支持的附加定制（`#L152409-#L152419`）；不要把这两项写成 Hybrid 通用选项或所有求解器默认开启。
- Number of Cycles 按“第 0 层最细”的层次顺序列出 5 个值（`#L152401-#L152403`）；§36.10 的默认表写法（含 800 的重复项）与调参补救见 [[FluentFMG初始化-默认参数与调参判据]]，两处不合并改写。
- 本页只记 §51.14.4 对话框默认值与选项；何时该用 FMG、FAS 不收敛/发散如何调参不在本页断言范围。

## 相关

- [[FluentHybrid初始化-默认值与选项速查]]
- [[FluentFMG初始化-默认参数与调参判据]]
- [[Fluent混合初始化-默认适用与多孔介质限制]]
- [[Fluent标准初始化-初值来源与重置口径]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Ansys Fluent User's Guide]]
