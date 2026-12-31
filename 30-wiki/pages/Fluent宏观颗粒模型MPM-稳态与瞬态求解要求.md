---
type: concept
title: Fluent宏观颗粒模型MPM-稳态与瞬态求解要求
question: Fluent 的宏观颗粒模型（MPM）何时必须用瞬态求解器，稳态模拟对颗粒有什么要求？
description: 除 cemented particles 模拟外 MPM 须选瞬态求解器；稳态模拟中所有颗粒必须设为 Cemented Particle；from-file 中 cemented=1 表示静止颗粒、0 表示运动颗粒。
aliases: [MPM cemented, MPM稳态, MPM瞬态, cemented particles]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.3
    lines: "#L84340-#L84367"
  - book: Ansys Fluent User's Guide
    section: §25.4.5.1
    lines: "#L84628-#L84652"
  - book: Ansys Fluent User's Guide
    section: §25.4.5.5
    lines: "#L84794-#L84807"
related: ["[[Fluent宏观颗粒模型MPM-适用条件与限制]]", "[[Fluent宏观颗粒模型MPM-注入类型与属性]]", "[[Fluent宏观颗粒模型MPM-曳力模型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-稳态与瞬态求解要求

> 覆盖：《Ansys Fluent User's Guide》§25.3（#L84340-#L84807）。页型：P-01 断言页。

## 定义

MPM 求解器的选择由颗粒是否为固定（cemented）颗粒决定：除 cemented particles 模拟外使用瞬态求解器；稳态模拟则要求所有颗粒都是 cemented 颗粒（《Ansys Fluent User's Guide》§25.3 `#L84350`；§25.4.5.1 `#L84646-#L84648`）。

## 判据与依据

- **一般情形**：§25.3 的 MPM 设置流程第 4 步写明，除 cemented particles 模拟外，在 General 页的 Time 列表选 Transient solver（`#L84350`）。
- **稳态情形**：Create/Modify Injection 对话框的 Cemented Particle(s) 选项用于模拟固定颗粒；Important 明确稳态模拟中所有颗粒必须 cemented（`#L84644-#L84648`）。
- **from-file 注入的 cemented 标志**：每行数据末尾的整数标志 cemented 指示颗粒是否运动，cemented=1 为静止颗粒，cemented=0 为运动颗粒（§25.4.5.5，`#L84800`）。
- **导出注入的限制**：含 cemented 颗粒的稳态流动不支持 Write All Injections...（§25.4.5，`#L84624`）。

## 适用范围与边界

- 该规则只约束 MPM 的求解器与颗粒固定属性；移动颗粒必须走瞬态（`#L84350`、`#L84800`）。
- MPM 的整体适用条件（20–30 网格、$Re_p \ll 1$、密度比量级 1 等）见 [[Fluent宏观颗粒模型MPM-适用条件与限制]]。
- cemented 选项位于注入属性中，其余注入类型与输入项见 [[Fluent宏观颗粒模型MPM-注入类型与属性]]。

## 相关

- [[Fluent宏观颗粒模型MPM-适用条件与限制]]：MPM 何时可用、有哪些硬限制。
- [[Fluent宏观颗粒模型MPM-注入类型与属性]]：注入类型、Cemented Particle(s) 与 from-file 字段顺序。
- [[Fluent宏观颗粒模型MPM-曳力模型选择]]：MPM 曳力模型与颗粒子时间步约束。
- [[Ansys Fluent User's Guide]]：原书来源页。
