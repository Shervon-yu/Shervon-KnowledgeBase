---
type: concept
title: Fluent统计监控与求解量速查
question: Fluent 中有哪些可监控的统计量（flow-time、delta-time、iters-per-timestep、周期压力梯度/体平均温度比）与解量历史（力/力矩系数、面/体积积分），分别怎么建立、能合并到哪些报告文件或报告图？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.15.2–§36.15.3，可对 flow-time、delta-time、iterations-per-timestep、periodic-pressure-gradient、periodic-bulk-temperature-ratio 建立报告文件/报告图（全可入同一报告文件；
aliases: [Monitoring Statistics, Monitoring Solution Quantities, flow-time, delta-time, report definitions, 报告文件, 报告图]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.15.2
    lines: "#L106658-#L106679"
  - book: Ansys Fluent User's Guide
    section: §36.15.3
    lines: "#L106680-#L106689"
related: ["[[Fluent残差监控参数速查]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent稳态统计采样-向量幅值的两种口径]]", "[[Fluent瞬态统计与通量报告口径]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent统计监控与求解量速查

## 查询对象与口径

适用：需要监控"随迭代/时间步变化的统计量"或"由 Report Definitions 定义的解量历史"以辅助判断收敛时。入口：Solution → Monitors → Report Files / Report Plots（`#L106686-#L106689`）与 Solution → Monitors → Report File New...（`#L106678`）。

## 键值表

| 监控量 / 对象 | 何时用 | 放置规则 / 说明 | 出处 |
|---|---|---|---|
| flow-time（流场物理时间） | 非稳态（尤其显式时间步进）监控已耗时间 | 物理时间在初始化时从零起算 | `#L106660-#L106662` |
| delta-time（时间步长 $\Delta t$） | 使用自适应时间步时 | 与 flow-time 可放入同一报告图 | `#L106664`、`#L106674-#L106676` |
| iterations-per-timestep | 非稳态每时间步迭代数统计 | 与 flow-time、delta-time 可入同一报告文件（Figure 36.39） | `#L106674-#L106678` |
| periodic-pressure-gradient | 充分发展周期流 | 与 periodic-bulk-temperature-ratio 可同图 | `#L106660`、`#L106676` |
| periodic-bulk-temperature-ratio | 充分发展周期流 | 体平均温度比 | `#L106660` |
| report file | 把上述统计量写入报告文件 | **全部可放入同一个报告文件**；新建路径 Solution → Monitors → Report File New... | `#L106674`、`#L106678` |
| report plot | 把统计量画成历史曲线 | flow-time 与 delta-time 可同图；两周期量可同图 | `#L106674-#L106676` |
| Report Definition 类解量（force/moment coefficients、surface integrals、volume integrals 等） | 稳态/瞬态判断收敛 | 每个迭代（稳态）或每个时间步（瞬态）末自动计算并存储 → 形成收敛历史；可打印、绘图、保存到外部报告文件 | `#L106682-#L106688` |
| 多步平均 | 解振荡/不规则时判断收敛 | 可选择对若干迭代/时间步求平均（running averages） | `#L106684` |
| 外部报告文件 | 保存收敛历史 | 报告文件格式见 Report Files and Report Plots（§ report 定义章）；可从 Monitors 节点下访问 Report Files / Report Plots | `#L106688` |

## 未定项与例外

- 原文未列出这些统计量的默认频率数值；报告文件/图的具体字段由 Report Files and Report Plots 流程定义（本页不展开）。
- 监控量名称在 GUI 下拉中的大小写/连字符按原文给出（如 iterations-per-timestep 原文亦拼为 `iters-per-timestep` 于图 36.39 标题，正文列名为 iterations-pertimestep）。
- 残差本身的监控（Monitors/Residual）不属本表，见 [[Fluent残差监控参数速查]]。

## 相关

- [[Fluent残差监控参数速查]]
- [[Fluent残差定义与收敛判据]]
- [[Fluent稳态统计采样-向量幅值的两种口径]]
- [[Fluent瞬态统计与通量报告口径]]
