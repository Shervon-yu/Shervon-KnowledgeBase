---
type: concept
title: Fluent重叠网格-自适应参数与调试速查
question: 重叠网格自适应控制 TUI 的 automatic?、maximum-refinement-level、length-ratio-max、buffer-layers、gap-resolution、adaption-sweeps、prismatic?、mark-coarsening? 等选项默认值是什么，打洞调试的 mark0/mark1 与 verbosity 如何取值？
description: 依据 §6.7.4–§6.7.5：诊断 TUI 有 intersect、clear、debug-hole-cut、display-cells；自适应默认最大细化级别4、R_l=3、buffer=1、gap-resolution=4、sweeps=2、最多5 cycles、粗化启用；失配判据 3D 为 V_d/V_r>R_l^3。
aliases: [overset adaption controls, length-ratio-max, gap-resolution, adaption-sweeps, debug-hole-cut]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.4–§6.7.5
    lines: "#L38662-#L38851"
related: ["[[Fluent重叠网格-初始化故障诊断与自适应]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-自适应参数与调试速查

## 查询对象与口径

- 对象：§6.7.4 的打洞/供体搜索诊断命令与 §6.7.5 重叠网格自适应控制项。TUI 前缀 `define/overset-interfaces/...`；`expert?` 启用后才可用专家工具；verbosity 取 0/1/2 控制控制台输出详细度（`#L38670`、`#L38694`、`#L38766`）。

## 调试命令速查

| 命令/寄存器 | 作用/取值 |
|:---|:---|
| `define/overset-interfaces/intersect` | 执行打洞/初始化连通性而不初始化流场（须专家工具） |
| `define/overset-interfaces/clear` | 清除上述连通性 |
| `options/expert?` | 启用专家级 TUI（含 debug-hole-cut、mark-adaption 等） |
| `options/verbosity` | 0/1/2；1 时 list 按 zone 报各 cell type 数、控制台报 dead→solve；2 时自适应打印被细化单元数 |
| `debug-hole-cut`（flood fill 关） | 生成 dead 与 seed 寄存器；候选种子在 **mark0** |
| `debug-hole-cut`（flood fill 开） | 另生成实际起始种子寄存器 **mark1**；flood fill 失败时看 mark1 最有效 |
| `display-cells` | 显示 dead/seed 寄存器单元 |
| `adapt/mark-adaption` | 仅标记：orphan/size/gap 记入 **mark0**，coarsening 记入 **mark1** |
| `adapt/adapt-mesh` | 一步完成标记与自适应（手动） |

## 自适应控制项与默认值

| 控制项 | 默认 | 说明 |
|:---|:---|:---|
| `automatic?` | 禁用 | 计算中每时间步自动自适应；每步单轮；与常规自动自适应兼容 |
| `maximum-refinement-level` | 4 | 与 `mesh/adapt/set/maximum-refinement-level` **取二者较大值** |
| `mark-size?` | —（开关） | 按 donor–receptor 尺寸差异标记 |
| `length-ratio-max` | 3 | 长度尺度比阈值 $R_l$；仅 `mark-size?` 启用时可用 |
| `mark-orphans?` | —（开关） | 为减少孤儿标记；含孤儿的 mesh zone 不标，只标包围供体区 |
| `buffer-layers` | 1 | 孤儿标记外额外层数 |
| `mark-fixed-orphans?` | —（开关） | 把已被相邻供体修复的非真正孤儿也纳入；依赖 mark-orphans? |
| `mark-gaps?` | 禁用 | 对解析不足狭缝标记 |
| `gap-resolution` | 4 | 目标最小狭缝分辨率；仅 mark-gaps? 启用时可用 |
| `prismatic?` | —（开关） | 棱柱各向异性细化：孤儿→更低纵横比；狭缝→边界层分辨率 |
| `mark-coarsening?` | 启用 | 不再需要细化时粗化 |
| `adaption-sweeps` | 2 | 每个 adaption cycle 内 sweeps 数；总 cycles 最多 5 |

## 判据

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{V_d}{V_r}>R_l^{3}\ (\text{3D}),\quad\dfrac{V_d}{V_r}>R_l^{2}\ (\text{2D})$ | （6.7-1） |
| **文字式** | $\dfrac{\text{供体单元体积}}{\text{最小受体单元体积}}>\text{最大长度尺度比}^{3}\ (\text{3维}),\quad\dfrac{\text{供体单元体积}}{\text{最小受体单元体积}}>\text{最大长度尺度比}^{2}\ (\text{2维})$ |  |

$V_d$：供体单元体积；$V_r$：该供体对应最小受体单元体积；二者同量纲，比值无量纲；$R_l$：最大长度尺度比，无量纲，默认 3。原文无 2D 专用符号，本页沿用同一符号并标注维数。初始化后可查 `Overset Donor Size Ratio`（`#L38740-#L38742`）。

## 未定项

- 原文 `mark-size?`、`mark-orphans?`、`mark-fixed-orphans?`、`prismatic?` 只说明开关语义未给默认值；自动自适应启用 TUI 原文只写“following text command”未列出具体命令（`#L38772`）。

## 相关

- [[Fluent重叠网格-初始化故障诊断与自适应]]
- [[Fluent重叠网格-拓扑约束与域连通性]]
- [[Ansys Fluent User's Guide]]
