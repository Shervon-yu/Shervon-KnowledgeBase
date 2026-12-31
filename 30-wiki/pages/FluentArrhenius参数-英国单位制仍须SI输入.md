---
type: concept
title: FluentArrhenius参数-英国单位制仍须SI输入
question: Fluent 的 Arrhenius 反应参数在 SI 与国际单位制（British units）下应使用什么单位输入？
description: 依据 §19.1.2，Arrhenius 速率参数的所有量均按 kgmol、m3、s 输入；即使计算采用 British units，仍须以 SI 输入指前因子 A_r（换算因子为 1.0）。
aliases: [Arrhenius units British, pre-exponential factor SI, Fluent rate constant units]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70023-#L70047"
related: ["[[Fluent反应速率指数-正反应产物指数为零]]", "[[Fluent可逆反应-反向速率与禁用模型]]", "[[Fluent化学更新参数-默认值速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentArrhenius参数-英国单位制仍须SI输入

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Fluent Arrhenius 参数使用 **kgmol、m³、s** 单位制；即使模拟采用 British units，指前因子 $A_r$ 仍必须用 **SI 单位**输入，手册注明换算因子为 **1.0**（`#L70023-#L70047`）。

## 依据

- 所有量必须以 kgmol、m³、s 输入（`#L70023-#L70027`）。
- $A_r$ 的单位须使 molar rate 为 mol/(volume·time)，且 volumetric mass rate 为 mass/(volume·time)（`#L70029-#L70033`）。
- 若改用 British units，手册说仍以 SI 输入，因为换算因子是 1.0；应在机理文件中注意单位（`#L70035-#L70047`）。

## 边界

- 这是 Fluent Chemistry Reaction 对话框中 Arrhenius 参数的输入口径，并非全软件所有单位制开关的说明。
- 反向反应自定义 Arrhenius 参数另见 [[Fluent可逆反应-反向速率与禁用模型]]。

## 相关

- [[Fluent反应速率指数-正反应产物指数为零]]：同一反应定义中的速率指数。
- [[Fluent可逆反应-反向速率与禁用模型]]：反向速率输入条件。
- [[Ansys Fluent User's Guide]]：原书来源。
