---
type: concept
title: FluentPDF查表-表参数与完全制表流程
question: 在 Species Model 的 Table 选项卡中如何设置 PDF 查表参数并执行 Calculate PDF Table，自动网格加密、双混合分数完全制表与保存分别要注意什么？
description: PDF 查表流程：按自动网格加密是否启用填写网格点数、方差/次要流/焓点数、最大物种数与焓温度范围，点 Calculate PDF Table；双混合分数可用双分数完全制表提至 4D 或 5D。
aliases: [PDF表计算, Calculate PDF Table, 查表参数, Full Tabulation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.7
    lines: "#L73557-#L73672"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent稳态扩散小火焰-计算与自动网格加密流程]]", "[[Fluent非预混-次要流启用条件与开销]]", "[[Fluent非预混后处理-变量类别与名称速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPDF查表-表参数与完全制表流程

> 覆盖：§20.1.7–§20.1.7.4（#L73557-#L73758）

## 前提

已选择化学模型（Equilibrium / Steady 或 Unsteady Diffusion Flamelet）并完成边界流组成与温度输入；若选择小火焰类模型，已完成小火焰计算或导入（§20.1.3–§20.1.6）。打开 **Species Model → Table** 选项卡（图 20.22 启用自动加密 / 图 20.23 未启用）#L73557-#L73560。

## 操作步骤

1. **确认自动网格加密状态**：Automated Grid Refinement 在双混合分数（次要流）情形不可用（#L73561-#L73563）。
2. **填写表参数**（二选一口径）：
   - 自动网格加密启用时：Initial Number of Grid Points、Maximum Number of Grid Points、Maximum Change in Value Ratio、Maximum Change in Slope Ratio、Maximum Number of Species #L73569-#L73589。
   - 未启用时：Number of Mean Mixture Fraction Points、Number of Mixture Fraction Variance Points（仅无次要流）、Number of Secondary Mixture Fraction Points（仅有次要流）、Maximum Number of Species、Number of Mean Enthalpy Points（非绝热且非非稳态小火焰）、Minimum Temperature（非绝热且非非稳态小火焰）、Include Equilibrium Flamelet（仅稳态扩散小火焰）#L73595-#L73625。
3. 点击 **Calculate PDF Table** 生成查表；控制台报告计算进度与完成信息；非绝热情形会报告温度限与焓切片已计算 #L73627-#L73641。
4. （推荐）用 **Display PDF Table...**（或 Postprocessing → Model Specific → PDF Table...）查看温度与物种表的分辨率：分辨率不足致误差，过高则运行过慢 #L73629-#L73643、#L73673-#L73679。
5. **保存查表**：在退出前用 File → Write → PDF...（或 Write/PDF...）保存；默认存为 ASCII 文本，如需二进制（unformatted）在 Select File 对话框勾选 Write Binary Files #L73665-#L73670。
6. （仅双混合分数）如需避免运行时积分：在 TUI 输入 `define/models/species/full-tabulation?` 启用双混合分数完全制表，预计算绝热 4D 或非绝热 5D 查表；建表昂贵且需大内存/磁盘，但可显著提升运行速度 #L73647-#L73657。

## 参数口径速查

| 参数 | 默认/约束与说明 |
|:---|:---|
| Number of Mean Mixture Fraction Points | 离散平均混合物分数点数；自动在化学计量混合物分数附近加密；双混合分数时同时决定 β PDF 的瞬时状态离散 #L73597-#L73599 |
| Number of Mixture Fraction Variance Points | 方差方向离散点数；变化较慢可较低；仅有次要流时不可用、改用 Secondary 点数 #L73601-#L73607 |
| Number of Secondary Mixture Fraction Points | 仅定义次要流时出现；p_sec 离散点数，β PDF 时用于算平衡状态关系；越大越准越慢 #L73605-#L73607 |
| Maximum Number of Species | **上限 200**；Fluent 自动选摩尔分数最大的物种入库；密度与比热用全部物种预计算，故不影响收敛，只影响后处理可见物种与表大小 #L73611-#L73613 |
| Number of Mean Enthalpy Points | 仅非绝热；焓离散点数，强放热系统（如氢氧焰）需更多；非稳态小火焰不可用 #L73615-#L73617 |
| Minimum Temperature | 仅非绝热；应设为预期最低温度（入口/壁面）下方 **10–20 K**；非稳态小火焰不可用 #L73619-#L73621 |
| Include Equilibrium Flamelet | 仅稳态扩散小火焰；计算/导入前自动生成 χ=0 的平衡小火焰并追加到库；单小火焰时 PDF 表含平衡切片与该小火焰切片两个标量耗散切片 #L73623-#L73625 |

## 稳定性与报错处理

- 复杂化学与非绝热效应使平衡查表更耗时甚至失败：可先按绝热系统试算，以获得非绝热计算的较优输入设置 #L73659-#L73662。
- 固体或重液体经验燃料在富燃区可能出现极低温度并导致平衡计算失败，提示强吸热反应无法自持：可提高燃料热值直到得到可接受结果，再把“期望热值−调整后热值”的差值作为潜热（固体）或热解热（液体）加回，使仿真保持原目标热值 #L73663-#L73664。
- 双混合分数完全制表与污染物模型 Turbulence Interaction 的 PDF Mode=mixture-fraction 不兼容；若要模拟污染物形成须改用其他相容设置 #L73657。

## 运行成本提示

- 单混合分数：PDF 表中直接存平均密度、温度与比热（绝热为 2D，非绝热平衡为 3D），每个流动迭代更新物性；双混合分数：只存瞬时状态关系，每个单元每次做多维 PDF 积分，昂贵，故 Fluent 允许每隔指定迭代更新一次物性（#L73629-#L73643）。
- 计算耗时：绝热单混合分数平衡最短；非绝热且多小火焰最长（#L73629）。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent稳态扩散小火焰-计算与自动网格加密流程]]
- [[Fluent非预混-次要流启用条件与开销]]
- [[Fluent非预混后处理-变量类别与名称速查]]
