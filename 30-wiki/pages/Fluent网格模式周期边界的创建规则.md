---
type: concept
title: Fluent网格模式周期边界的创建规则
question: 在网格模式中，究竟哪一步才真正创建 periodic-shadow、把两侧边界设为 periodic 并生成面/节点对应关系？
description: 依据 §7.6.15.6：网格模式只能在 Make Periodic Boundaries 对话框点 Create 才创建周期边界，它自动生成 periodic-shadow、把两侧设为 periodic 并建立面与节点对应关系；仅把 zone 类型改成 periodic 不等于创建。
aliases: [周期边界创建流程, Make Periodic Boundaries, periodic shadow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.15.6
    lines: "#L22838-#L24599"
related: ["[[Fluent周期边界-AxisPivot定义与Shadow前提]]", "[[Fluent边界区域类型改为Interior的前提]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格模式周期边界的创建规则

> 覆盖：《Ansys Fluent User's Guide》§7.6.15.6（`#L22838-#L24599`）

## 适用场景与前提

- 适用：网格中需要一对周期边界，但尚未生成 periodic-shadow（`#L24442-#L24444`）。
- 前提：前处理中只建**一侧**边界（一个或多个 face zones，均须为非周期类型）；另一侧由 Create 生成（`#L24444-#L24458`）。
- 若网格中已存在周期网格要恢复，改用同对话框的 **Recover**，见另一页。

## 操作步骤

1. 确认待设周期的一侧边界 zone 已存在且不是 periodic 类型。
2. 打开 **Make Periodic Boundaries** 对话框，选择创建（Create）方式。
3. 指定变换：旋转给 angle、pivot、旋转轴；平移给平移向量（可用 Define 选两个节点）或坐标分量（`#L24456-#L24478`）。
4. 按所选节点数确定 pivot 与局部轴（见下表，`#L24468-#L24476`）。
5. 点击 **Create**：Fluent 创建 periodic-shadow 相应边界，把两侧都设为 periodic，并生成面与节点的对应关系（`#L24442-#L24448`）。

| 旋转轴定义所选节点数 | Pivot | 轴 |
|:--|:--|:--|
| 1 个节点 | 该节点 | 过节点、平行全局 z 轴 |
| 2 个节点 | 两点中点 | 平行全局 z 轴 |
| 3 个节点 | 第 1 个节点 | 三点所在平面法向（局部 z），正向按右手法则 |
| 4/5/6 个节点 | 过前三点的圆心 | 圆所在平面法向（局部 z）；圆周 0° 方向由第 4–6 个点定义 |

## 完成判据与注意

- 完成：出现 periodic-shadow，两侧 boundary conditions 均显示 periodic，网格存在周期对应关系。
- 多个周期定义只有**第一个**会随网格自动读入（`#L24464`）。
- shadow 外缘重复节点会先标为 free；在生成初始网格前必须合并，否则无法得到合规初始网格（`#L24484-#L24488`）。
- 周期边界节点分布要求见 [[Fluent周期边界-AxisPivot定义与Shadow前提]]。
- [[Fluent网格模式FaceZones管理-改类型名称合并变换]]
