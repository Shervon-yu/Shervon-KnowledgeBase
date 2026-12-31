---
type: concept
title: Fluent周期边界-AxisPivot定义与Shadow前提
question: 周期边界旋转轴与 pivot 如何由所选节点决定？shadow 侧节点分布与 Recover 失败有什么前提？
description: 依据 §7.6.15.6：旋转 pivot/轴随所选节点数取全局 z 或局部 z；shadow 侧与相邻面节点分布须与原 periodic 侧相同，否则 Recover 可能失败，可反转角度改选更复杂 sidezone。
aliases: [周期边界 pivot, 周期边界节点分布, Recover periodic]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.15.6
    lines: "#L24468-#L24522"
related: ["[[Fluent网格模式周期边界的创建规则]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent周期边界-AxisPivot定义与Shadow前提

> 覆盖：《Ansys Fluent User's Guide》§7.6.15.6（`#L24468-#L24522`）

## 单点断言

周期边界两侧必须共享一致的节点分布；旋转 pivot 与轴由所选节点数决定（`#L24468-#L24490`）。

## 依据

| 定义 | 规则（`#L24468-#L24478`） |
|:--|:--|
| 旋转 1 节点 | pivot=该节点，轴=过该点的全局 z |
| 旋转 2 节点 | pivot=中点，轴=全局 z |
| 旋转 3 节点 | pivot=首节点，轴=三点平面法向（局部 z），正向右手定则 |
| 旋转 4/5/6 节点 | pivot=前三点的圆心，轴=圆面法向（局部 z），局部 x（0° 参考）由第 4–6 点定义 |
| 平移 | Define 选两节点给平移向量，或直接给分量 |

- 网格节点要求：shadow 侧及其邻面节点分布必须与原 periodic 侧及其邻面相同（`#L24490-#L24494`）。
- 初始网格前须合并 shadow 外缘的重复节点（`#L24484-#L24488`）。
- **Recover**：读入已有周期网格后选周期边界，Periodicity 显示提取的 angle、pivot、origin；Recover 先建 shadow 再删重复 face zones（`#L24502-#L24520`）。
- 若 shadow face zone 比 leader 更复杂，Recover 失败并告警；可**反转角度**并改选更复杂的 face zone 作为定义侧（`#L24516`）。

## 边界

- 周期 face zone 不能用 Use Conformal Remesh，且其上不生长棱柱（`#L23858`、`#L25360`）。
- Recover 的失败提示只说明两边复杂度/节点分布不匹配，不表示几何间隙可被自动缝合。
