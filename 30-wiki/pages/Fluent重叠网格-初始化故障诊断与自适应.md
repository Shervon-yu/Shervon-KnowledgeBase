---
type: concept
title: Fluent重叠网格-初始化故障诊断与自适应
question: 重叠网格初始化打洞失败和供体搜索失败（孤儿单元）如何诊断与补救，重叠网格自适应如何通过三类标记、迭代轮次与 TUI 控制参数去除孤儿、减小尺寸失配和加密狭缝？
description: 依据 §6.7.4–§6.7.5：先判打洞还是供体搜索失败；错误种子用 debug-hole-cut 的 mark0/mark1 定位，重叠边界容差为壁法向至多一单元；孤儿多因重叠不足或分辨率失配，狭缝至少四单元；自适应分孤儿/尺寸/狭缝三类标记，最多 5 轮、默认每轮 2 sweeps、R_l=3、gap=4、自动自适应默认关闭。
aliases: [Overset diagnosis, debug-hole-cut, orphan cells, overset adaption, donor size ratio, gap adaption, prismatic adaption]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.4–§6.7.5
    lines: "#L38662-#L38851"
related: ["[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-自适应参数与调试速查]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Fluent重叠网格-设置后处理与文件读写]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-初始化故障诊断与自适应

## 入口症状

初始化/读入含 overset interfaces 的网格后出现**整个区域或整个 cell zone 被标 dead**、**大量 orphan cells**、或供体搜索报错（`#L38662-#L38678`）。诊断先分清故障属于打洞时的 flood filling 失败（§6.7.4.1）还是供体搜索失败（§6.7.4.2）。多数初始化问题靠改网格/加密才能恢复；后处理与诊断只用于定位（`#L38668`）。专家工具下可用 `define/overset-interfaces/intersect` 与 `define/overset-interfaces/clear` 执行/清除打洞而无需初始化流场（`#L38670`）。

## 分诊表

| 症状 | 最可能根因 | 诊断动作 | 处方/停止边界 |
|:---|:---|:---|:---|
| 整区被标 dead、flood fill 失败 | **错误种子单元**：种子被识别为在流体区内，常因边界拓扑/几何复杂或分辨率不足（`#L38688-#L38700`） | verbosity=1 后 list；专家工具 `define/overset-interfaces/debug-hole-cut`：flood fill 关时看 **mark0** 候选种子，开时看 **mark1** 实际起始种子；用 `display-cells` 显示（`#L38694-#L38698`） | 所有种子必须在物体内部或域外；流体区内一个种子即失败，**不改模型不可恢复**（`#L38700`） |
| 有重叠边界、无坏种子，但 dead cells 从物体内部泄漏到外部、zone 消失 | **重叠边界匹配不够好**（§6.7.4.1.2） | 检查重叠边界间隙 | 允许容差为**壁法向至多一个单元尺寸**，高纵横比棱柱层很苛刻；须改进重叠边界匹配（`#L38702-#L38704`） |
| 供体搜索出现 orphan cells | receptor 无有效 donor：两网格重叠不足或分辨率不匹配；壁面间隙不足 4 单元；receptor 叠 receptor（`#L38708-#L38722`） | 标记 orphan cells（后处理见 [[Fluent重叠网格-设置后处理与文件读写]]） | 优先加密“本应提供供体的网格区”而非含孤儿单元的 zone；用重叠自适应或局部加密（`#L38720`） |

**继续计算的边界**：孤儿单元无法避免时，默认求解器会施加数值处理尝试给孤儿合理值，某些情形可防发散，但**不能先验保证解质量或鲁棒性**，成功与否依算例且难由孤儿数量预测；仍应尽一切努力改网格/加密消除孤儿（`#L38722`）。

## 自适应处方

目标：去除孤儿、减小 donor–receptor 尺寸失配、按需提高狭缝分辨率（`#L38728`）。**不是所有孤儿都能靠局部细化去除**；自适应最多 5 个 cycles，每轮默认 2 次 sweeps，每轮后必须重建 overset interface（代价高）；自动模式每时间步只做单轮（single cycle），所以单次自动步效果可能弱于手动一次（`#L38730-#L38732`）。

| 标记类型 | 标记对象 | 关键参数/默认 | 行号 |
|:---|:---|:---|:---|
| Orphan adaption | 包围每个孤儿单元质心的所有单元，再加额外 buffer 层；**含孤儿的 mesh zone 不被标记** | `buffer-layers` 默认 1；`mark-fixed-orphans?` 可含“已被相邻供体修复的非真正孤儿” | `#L38734-#L38736` |
| Size mismatch | 供体体积相对最小受体体积超过 $R_l^3$（3D）或 $R_l^2$（2D）的**供体**单元 | $R_l$ 默认 3；`mark-size?`；可用 `Overset Donor Size Ratio` 查看 | `#L38738-#L38742` |
| Gap adaption | 壁面间狭缝分辨率不足目标值的单元 | 目标 `gap-resolution` 默认 4；`mark-gaps?` 默认禁用 | `#L38744-#L38746` |

- **手动**：`define → overset-interfaces → adapt → adapt-mesh` 一步标记+自适应；`adapt/mark-adaption` 只标记供核对（orphan/size/gap 记入 mark0，coarsening 记入 mark1）；verbosity 2 打印被细化单元数（`#L38758-#L38766`）。
- **自动**：Automatic Mesh Adaption 对话框（或对应 TUI）启用；与常规自动网格自适应（如 VOF 界面追踪）完全兼容，可同时启用（`#L38770-#L38776`）。

## 停止边界

- 改参数仍打洞失败或种子单元落在流体区：停止迭代，回到网格生成改边界匹配/分辨率，不要靠继续计算掩盖（`#L38700-#L38704`）。
- 自动自适应每步只一轮、孤儿仍存在时每个时间步都会继续执行，注意计算成本；达到最大 cycles/细化级别仍不消除孤儿时需人工改网格。

## 相关

- [[Fluent重叠网格-自适应参数与调试速查]]：全部 TUI 控制项默认值查表。
- [[Fluent重叠网格-拓扑约束与域连通性]]：打洞、重叠最小化、供体搜索三步。
- [[Fluent重叠网格-设置后处理与文件读写]]：Overset Cell Type 显示、标记单元与列表。
- [[Ansys Fluent User's Guide]]
