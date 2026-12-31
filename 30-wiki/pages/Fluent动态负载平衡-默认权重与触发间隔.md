---
type: concept
title: Fluent动态负载平衡-默认权重与触发间隔
question: Fluent 动态负载平衡对话框中 Across Zones、Pre-Test、Faces per Cell、Solid Zones、VOF/DPM、Balance Interval 与 Reporting Verbosity 各自默认值或生效条件是什么？
description: 依据 §52.2.90：Across Zones 默认开；Pre-Test 仅 Principal/Cartesian Axes 可用；Faces per Cell 默认启用（额外权重 2）；Solid Zones 有固体区时默认启用；VOF/DPM 按模型与注入条件可用；Balance Interval 0=自定（初始25次），N=每 N 次；Reporting Verbosity 默认1。
aliases: [Dynamic Load Balancing, Balance Interval, Faces per Cell, Across Zones, Pre-Test, 方向预测试]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.90（Dynamic Load Balancing）
    lines: "#L166024-#L166034"
  - book: Ansys Fluent User's Guide
    section: §52.2.90（权重与方向测试）
    lines: "#L166070-#L166080"
  - book: Ansys Fluent User's Guide
    section: §52.2.90（Balance Interval）
    lines: "#L166104-#L166104"
related:
  - "[[Fluent并行计算与平台MPI限制]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent动态负载平衡-默认权重与触发间隔

《Ansys Fluent User's Guide》§52.2.90（#L166024-#L166104）说明 Dynamic Load Balancing 对话框的跨区、权重、方向预测试、触发间隔与报告详细度选项。本页为 **P-04 查表页**：按控件名（键）查默认值或生效条件。

## 查询对象与口径

- 查询键（控件名）：`Across Zones`、`Pre-Test`、`Faces per Cell`、`Solid Zones`、`VOF`、`DPM`、`Balance Interval`、`Reporting Verbosity`（均属 §52.2.90）。
- 值：各键的默认开关、可用前提、默认权重或行为说明。
- 背景口径：**Dynamic Load Balancing** 在并行求解过程中按计算负载调整分区；**Weighting** 按网格或模型的成本调整单元权重；`Balance Interval` 控制多久尝试一次重平衡（#L166024、#L166070-#L166080、#L166104）。

## 键值表

| 控件（键） | 默认值 / 生效条件 / 行为 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| **Across Zones** | **默认开启**：允许分区跨 zone 边界。关闭后分区限制在各 cell zone 内部 | 仅当不同 zone（例如固体区与流体区）中单元的计算开销差异显著时，手册建议关闭 | §52.2.90 #L166032-#L166034 |
| **Pre-Test** | 指示 Fluent 测试所有坐标方向，选出使最终二分分区界面数量最少的方向 | **仅当所选分区方法为 Principal Axes 或 Cartesian Axes 时可用** | §52.2.90 #L166070-#L166072 |
| **Faces per Cell** | **默认启用**，并带 additional weighting of 2（附加权重 2） | 属 Weighting 设置 | §52.2.90 #L166074-#L166080 |
| **Solid Zones** | 仅当定义了 solid cell zones 时可用，并且在该条件下**默认启用** | 没有固体区时不可声称可用 | §52.2.90 #L166074-#L166080 |
| **VOF** | 仅启用 VOF 多相模型时可用 | 属 Weighting 设置 | §52.2.90 #L166074-#L166080 |
| **DPM** | 仅存在 injections 的离散相模拟可用（可用 Hybrid Optimization） | 属 Weighting 设置 | §52.2.90 #L166074-#L166080 |
| **Balance Interval** | 单位为迭代次数。取 **0**：由 Fluent 内部决定最佳间隔，**初始采用 25 次迭代**；指定非零正整数 $N$：每 $N$ 次迭代尝试一次负载平衡 | `Balance Interval = 0` 不等于固定每 25 次迭代重平衡 | §52.2.90 #L166104 |
| **Reporting Verbosity** | **默认 1**：打印分区数、二分次数、分区耗时及单元/面/界面/face-ratio 变化的最小最大值；**2**：另打印分区方法、分区 ID、各分区单元/面/界面数及界面与面的比；**0**：只打印分区数与分区耗时 | — | §52.2.90 #L166026-#L166030 |

## 未定项与边界

- **`Balance Interval = 0` 不等于固定每 25 次迭代重平衡**：手册说 Fluent 内部决定最佳值，初始使用 25 次迭代间隔（#L166104）；只有指定非零正整数 $N$ 时，才是每 $N$ 次迭代尝试一次。
- `Pre-Test` 只在 Principal Axes 或 Cartesian Axes 分区方法下可选（#L166070-#L166072）。
- `Solid Zones` 的“默认启用”以 case 中定义了 solid cell zones 为前提（#L166074-#L166080）。
- `VOF` 与 `DPM` 各自以“启用 VOF 多相模型”和“存在 injections 的离散相模拟”为可用前提（#L166074-#L166080）；两者与 `Faces per Cell` 都属于 Weighting 设置，不是普适的开关默认值。
- 本页只列默认值与生效条件；权重的具体算法、分区质量评价与并行硬件限制不在此展开，参见 [[Fluent并行计算与平台MPI限制]] 与 [[Fluent求解模式与分析能力范围]]。

## 相关

- [[Fluent并行计算与平台MPI限制]]：并行分区、MPI 与平台限制。
- [[Fluent求解模式与分析能力范围]]：物理模型如何影响可用求解能力。
- [[Ansys Fluent User's Guide]]
