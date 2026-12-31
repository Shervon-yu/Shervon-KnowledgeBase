---
type: concept
title: Fluent网格变形优化器-控制点分布选型
question: Fluent 网格变形优化器的 Regular 与 Unstructured 两种控制点分布各支持哪些运动类型、变形机制与适用场景，怎样选？
description: 依据用户指南 §48.5，对照 Regular（规则分布、仅平移、Bernstein 多项式变形、便宜但精度低）与 Unstructured（边界/坐标/探针布点、可平移旋转径向、RBF 变形、精确控制节点），并给出内流/外流等选择分支。
aliases: [control point distribution, regular control points, unstructured control points]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132480-#L132566"
related: ["[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-边界约束默认口径]]", "[[Fluent网格变形优化器-参数值与运动口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-控制点分布选型

> 覆盖：《Ansys Fluent User's Guide》§48.5 Region 设置（`#L132480-#L132566`）。

## 选择任务与约束

每个变形区域的控制点如何分布决定了可用的运动类型、变形算法与计算代价；**一个算例中所有变形区域必须使用同一种 Control Point Distribution**，更改它会删除 Regions 页已有设置（`#L132480-#L132490`）。

## 候选×准则对照

| 准则 | Regular | Unstructured |
|:--|:--|:--|
| 布点方式 | 在整个区域按方向均匀分布，设各方向数量（总数=乘积） | 右键边界区分布近似数量、鼠标探针、或直接输入 X/Y/Z 坐标（可精确落在网格节点上） |
| 允许的运动 | 仅平移（各方向参数值） | 平移、绕点/轴旋转、绕点/轴径向 |
| 变形机制 | Bernstein 多项式张量积——计算更省 | 径向基函数（RBF）——求解方程组更贵但精确 |
| 精度 | 不能精确定位到具体节点/边界，适合区域整体变形 | 可只变形特定节点/区域、保持几何特征；参数值为 0 的节点静止；易做扭转与轴对称运动 |
| 典型场景 | 内流（管道/风道内整个网格可变形）；网格很密时靠对控制点 | 外流与气动外形（需保持特征/局部控制） |

依据：`#L132480-#L132500`。

## 推荐分支

- 内流、允许整个区域自由变形 → Regular（成本低）。
- 外流/气动、需要扭转/径向/局部保持 → Unstructured（RBF，代价高）。
- 用 RBF 时若控制点坐标与网格节点重合可精确控制该节点（`#L132492-#L132502`、`#L132528-#L132536`）。

## 验证与检查要求

- 多区域时核对各区域总控制点数一致（Regular 的数量乘积，原文“Important”注）（`#L132528-#L132536`）；控制点 Green、选中变 Red。
- Unstructured 边界布点用 Binary Space Partitioning（BSP）：点数可能超给定值、曲面上分布不如平面均匀（`#L132520-#L132528`）。

## 相关

- [[Fluent网格变形优化器-边界约束默认口径]]：控制点与边界约束的关系。
- [[Fluent网格变形优化器-参数值与运动口径]]：两种分布对应不同的运动设置。
- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：整体操作流程。
