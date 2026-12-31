---
type: concept
title: Fluent网格光滑与面交换-参数与命令速查
question: quality-based、Laplacian、skewness-based 三种光滑和 face swapping 各自怎么进入、TUI 命令与参数范围默认值是什么，质量指标会受什么副作用，Delaunay 圆测试与三维面交换判据是什么？
description: 依据 §6.12.17：入口 Domain→Mesh→Quality→Improve Mesh Quality；TUI mesh/smooth-mesh 类型 laplace/skewness，迭代默认4，Laplacian 松弛0–1，skewness 阈值 2D 0.4/3D 0.8；swap-mesh-faces 用于三角 Delaunay circle test 或四面体共边改共面。
aliases: [Improve Mesh Quality dialog, mesh smooth-mesh, mesh swap-mesh-faces, Delaunay circle test, Laplacian relaxation factor]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.17
    lines: "#L40793-#L40953"
related: ["[[Fluent网格光滑与面交换-适用条件与默认参数]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格光滑与面交换-参数与命令速查

## 查询对象与口径

- 对象：§6.12.17 的界面/TUI 参数、默认值、副作用与判据。只列原文给出的默认值；TUI 命令按原文拼写。

## 参数与命令表

| 方法 | 入口/TUI | 参数 | 默认/范围 | 备注 | 出处 |
|:---|:---|:---|:---|:---|:---|
| quality-based | Domain → Mesh → Quality → Improve Mesh Quality...；TUI `mesh/repair-improve/improve`（无百分比控制） | 改最低正交质量 bins 的百分比；Number of Iterations | 最大允许 10%；迭代默认 4 | 百分比大耗 CPU，先小后多次；只串并行皆可 | `#L40835-#L40861` |
| Laplacian | TUI `mesh/smooth-mesh`，类型 `laplace` | 迭代次数；松弛因子 | 默认迭代 4；松弛 0.0–1.0（0 不移动、1 全量移动） | 新位置=邻点平均；副作用：节点聚集、富集网格线越界产生负体积（尖/凸角尤甚）、3D tet 更常损坏、反复光滑丢失边界特征 | `#L40863-#L40893` |
| skewness-based | TUI `mesh/smooth-mesh`，类型 `skewness` | 迭代次数；skewness threshold | 迭代默认 4；threshold 默认 2D=0.4、3D=0.8 | 仅改 skewness>threshold 单元内部节点；内部检查阻止最大偏斜度升高的移动；高偏斜单元改善可能使平均值升高；建议只对很高偏斜（如 0.8/0.9）做 | `#L40895-#L40913` |
| face swapping | TUI `mesh/swap-mesh-faces` | 无物理参数；重复运行 | 直到报告 `0 faces swapped out` | 只三角/四面体、仅串行；报告 visited/tested 面数 | `#L40915-#L40943` |

## 判据

- **三角面交换**：一对单元共享面满足 Delaunay circle test，当且仅当任一单元的外接圆不含第二单元的任何非共享节点；不满足则交换共享面（换对角线）；反复得到 constrained Delaunay mesh，在给定节点分布下最大化最小角、趋于等边（`#L40923-#L40931`；图 6.109、6.110）。
- **四面体面交换**：找 **3 个单元共享一条边** 的构型，转成 **2 个单元共享一个面**，降低偏斜度与单元数（`#L40935-#L40943`；图 6.111）。
- **交替准则**：先 4 次 skewness 光滑（3D 0.8、2D 0.4）→ face swap 到 0 →（仅 3D）threshold 降到 0.6 再重复（`#L40945-#L40953`）。

## 配图

- 原书图 6.106（Laplacian 对节点位置作用）、图 6.108（松弛过度网格线交叉）、图 6.109/6.110（Delaunay 圆测试与换边）、图 6.111（3D 面交换）为示意图；截图未重复收纳，判据已在本页文字转述（`#L40865-#L40943`）。

## 未定项

- quality-based 的默认迭代数原文给 4；其百分比默认值原文未给固定数，只说最大 10%、建议小值多次。

## 相关

- [[Fluent网格光滑与面交换-适用条件与默认参数]]
- [[Fluent网格质量评价指标]]
- [[Ansys Fluent User's Guide]]
