---
type: concept
title: Fluent尺寸函数-邻近间隙与面邻近选项
question: 尺寸函数中的 Cells per Gap 与面邻近相关选项的取值、默认值与限制是什么？
description: 依据 §7.2.1.2，Cells per Gap 定义间隙内最小单元层数且下限为 0.01；面邻近有 Face Boundary、Face-Face、Ignore Self 默认禁用、Ignore Orientation 默认启用等选项。
aliases: [Cells per Gap, proximity sizing, face proximity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.1.2
    lines: "#L20670-#L20750"
related: ["[[Fluent尺寸函数-曲率与法向角]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent尺寸函数-邻近间隙与面邻近选项]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent尺寸函数-邻近间隙与面邻近选项

> 覆盖：《Ansys Fluent User's Guide》§7.2.1.2（`#L20670-#L20750`）

## 查询对象与口径

邻近尺寸函数（Proximity）按面/边之间距离自动加密；**Cells per Gap** 控制狭窄间隙中至少保留的单元层数。下表为键值速查（`#L20670-#20746`）：

| 键/选项 | 值、默认与行为 |
|:--|:--|
| Cells per Gap | 间隙中最小单元层数；最小值/下限 **0.01**；默认 **3**（Create Defaults） |
| Face Boundary | 仅对**同一 body 内部提取的面边界**启用面邻近，不含外部面；图7.3 与图7.2 对比说明其作用 |
| Face-Face | 面与面邻近；可用 Ignore Self / Ignore Orientation 调整 |
| Ignore Self | **默认禁用**；忽略同一面自身两侧的距离（避免平面薄壁被误判为邻近） |
| Ignore Orientation | **默认启用**；按法向判断是否相对，忽略相背（同向）面的邻近 |
| 至少选一项 | Face Boundary 与 Face-Face 至少要选一个 |
| 边邻近 | 只依据边之间的距离，不看方向 |
| 告警阈值 | 检测到间隙两侧面夹角 **>30°** 时给出告警 |
| Quick Edge Proximity | 加速边邻近计算的选项入口 |

## 边界

- 邻近尺寸只按距离工作；间隙两侧面夹角过大时不适合按邻近处理（`#L20742`）。
- 面邻近各选项的图示：图7.3（Face Boundary）、图7.4（Ignore Orientation）为原书示意图，图像不在此重复。

## 相关

- [[Fluent尺寸函数-曲率与法向角]]
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]
- [[Fluent尺寸函数-邻近间隙与面邻近选项]]
