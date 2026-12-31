---
type: concept
title: FluentDMR-后处理零查找计数不代表物种消去
question: Fluent 后处理中 DRG Reduced Number of Species 显示 ISAT table lookup cells 为 0 时，是否表示该物种被 DMR 消去？
description: 依据 §19.3，DMR 与 ISAT 联用时后处理的 ISAT table lookup cells 为 0 并不表示该物种被消除；该读数不能作为物种被去掉的证据，相关 DRG 变量也不随 data 文件保存。
aliases: [DRG Reduced Number of Species zero, ISAT table lookup cells 0, DMR postprocessing species 0]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72389-#L72409"
related: ["[[FluentDMR-默认参数与目标物种速查]]", "[[FluentISAT-稳态收敛后必须收紧误差容限]]", "[[Fluent化学加速方法-候选选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDMR-后处理零查找计数不代表物种消去

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 单点断言

当 DMR 与 ISAT 联用时，后处理中 `DRG Reduced Number of Species` 等变量的 **ISAT table lookup cells 显示 0，并不表示该物种在机理缩减中被消除**（`#L72389-#L72405`）。

## 依据

- 手册明确提示：当与 ISAT 一起使用时，ISAT table lookup cells 对 DMR 变量报告为 0，此 0 **不意味着物种被消去**（`#L72401-#L72405`）。
- DMR 的 postprocessing variables 包括 `DRG Reduced Number of Species` 与 `DRG Reduced Number of Reactions`（`#L72389-#L72401`）。
- 这些 DRG 变量不保存在 data 文件中；新会话读入 data 后，需要再运行至少一次迭代/时间步才可获得，DMR 每个迭代/时间步基于起始条件重新缩减（`#L72399-#L72409`）。

## 边界

- 0 的含义仅限“ISAT table lookup cells”这一统计列，不可外推为所有 DMR 报告量恒为 0 或机理未缩减。
- 时间步过大可能降低 DMR 精度；这不是本页 0 读数的替代解释（`#L72409`）。

## 相关

- [[FluentDMR-默认参数与目标物种速查]]：DMR 容差与目标物种。
- [[FluentISAT-稳态收敛后必须收紧误差容限]]：ISAT 收敛后的容差复检。
- [[Fluent化学加速方法-候选选型]]：DMR+ISAT 组合定位。
- [[Ansys Fluent User's Guide]]：原书来源。
