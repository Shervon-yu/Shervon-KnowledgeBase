---
type: concept
title: Fluent组分增删-边界与求解设置重置
question: 在 Fluent 组分面板中增加或删除一个物种，会对已有组分边界条件、求解参数和浓度数据造成什么影响？
description: 依据 §19.1.1.4，增加或删除物种会把全部组分边界条件、求解器参数和求解数据重置为默认值；其余流场变量不受影响，但旧顺序的 data/patched concentrations 与新顺序不兼容。
aliases: [adding species resets species BC, species reorder incompatible data, delete species reset Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69935-#L69955"
related: ["[[Fluent组分顺序-最后组分不求解输运方程]]", "[[FluentCHEMKIN导入-末位物种必须最丰]]", "[[Ansys Fluent User's Guide]]", "[[Fluent组分入口-首组分显式与末组分闭合]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分增删-边界与求解设置重置

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

在组分列表增加或删除物种时，Fluent 会把**所有组分的边界条件、求解器参数与求解数据重置为默认值**；其余流场变量不受影响，但按旧物种顺序保存的 data/patched concentrations 与新顺序**不兼容**（`#L69935-#L69955`）。

## 依据

- 手册警告：增加或删除物种会使 species boundary conditions、solver parameters、solution data 全部恢复到默认设置（`#L69945-#L69950`）。
- 未被重置的是其他流场变量；完成增删后应重新检查组分边界与求解设置（`#L69945-#L69955`）。
- 若保留旧物种顺序的数据文件或 patch 的浓度，因顺序已经变化而不能直接沿用（`#L69950-#L69955`）。

## 边界

- 本页只说明增删物种的后果；仅修改物种名称（不改 chemical formula）不在此重置结论内（`#L69930-#L69935`）。
- 本页不规定重设的具体数值，需按算例核对。

## 相关

- [[FluentCHEMKIN导入-末位物种必须最丰]]：先确定最丰富物种在末位。
- [[Fluent组分顺序-最后组分不求解输运方程]]：末位物种的含义。
- [[Ansys Fluent User's Guide]]：原书来源。
