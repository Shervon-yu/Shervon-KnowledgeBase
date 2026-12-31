---
type: concept
title: Fluent体网格变换-旋转平移复制流程
question: Fluent 水密几何工作流生成体网格后，如何用 Transform Volume Mesh 做平移或旋转复制，以及周期模型、命名和合并选项如何处理？
description: 依据 Fluent 2024 R2 用户指南 §3.21，列出变换类型与命名、检测到周期时的 Automatic 参数推导、Manual 参数、复制数量、合并与重命名规则、预览及完成的顺序，并标注多周期时的限制。
aliases: [Transform Volume Mesh, translate_copy, rotate_copy, 体网格旋转复制, 体网格平移复制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.21
    lines: "#L14104-#L14169"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Fluent水密工作流-周期边界设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体网格变换-旋转平移复制流程

> 覆盖：《Ansys Fluent User's Guide》§3.21 Transforming the Volume Mesh（#L14104-#L14169）

## 目标与前提

目标：对已生成的体网格施加平移或旋转变换，可选择复制若干份，或直接变换原网格（#L14106、#L14138-#L14148）。

前提：只能在一个 volume mesh 已创建之后加入 Transform Volume Mesh 任务（#L14106）。模型存在周期边界时，Method 选项才可用（#L14122）。

## 有序步骤

| 步骤 | 操作 | 选项与输入 |
|:---:|:---|:---|
| 1 | 填 Name 或使用默认名 | 默认名随变换类型变化：Translational → `translate_copy_1`；Rotational → `rotate_copy_1`（#L14116-#L14120） |
| 2 | 选 Type | Translational 或 Rotational（#L14120） |
| 3 | 若检测到周期，选 Method | 默认 Automatic - using existing periodicity；否则可用 Manual（#L14122-#L14128） |
| 4 | 选 mesh object | 从列表选择要变换的体网格对象（可 Filter Text/通配符）（#L14130-#L14132） |
| 5 | 填变换参数 | Translational：Translational Shift 的 X、Y、Z；Rotational：Angle、Rotation Axis Origin（X、Y、Z）与 Rotation Axis Direction（X、Y、Z）（#L14134-#L14136） |
| 6 | 设置是否复制及份数 | Translational：Create a Copy and Translate? 选 yes 可填 Number of Copies，选 no, only translate 直接平移原网格；Rotational：Create a Copy and Rotate? 选 yes 可填 Number of Copies，选 no, only rotate 直接旋转原网格（#L14138-#L14148） |
| 7 | 若自动使用周期：设合并与重命名 | Merge the cell and face zones?（自动周期时可用，Manual 时不可用）；Rename cell and face zones?（#L14152-#L14162） |
| 8 | 预览并执行 | 点 Preview Transformation 看预览；点 Transform Mesh，变换后的网格显示在图形窗（#L14164-#L14166） |

## 周期自动参数规则

| 周期类型 | Automatic - using existing periodicity 的推导 |
|:---|:---|
| Rotational | 从存储的周期设置自动提取 Angle、Origin、Vector；Number of Copies 自动设为生成完整 360° 模型所需的份数（#L14122） |
| Translational | 自动指定平移位移矢量与距离（#L14122） |
| 存在多个 periodic zones | Automatic - using existing periodicity 不可用，必须改用 Manual（#L14126） |

## 命名与合并规则

- **Merge the cell and face zones?**：自动周期时可选择是否在变换时合并 cell/face zones，避免重复 zone；Manual 时不提供该选项（#L14152-#L14156）。
- **Rename cell and face zones? = Yes**：新 cell zone 名 = 原 zone 名 + 下划线 `_` + 复制编号，例如 `my_zone_1`、`my_zone_2`（#L14160）。
- **Rename cell and face zones? = No**：复制出的 cell/face zones 用冒号 `:` 与复制 ID 命名，如 `solid`、`solid:<id-1>`、`solid:<id-1>:<id-2>`（#L14162）。

## 完成判据与注意

- 成功判据：点 Preview Transformation 可预览变换后的网格；点 Transform Mesh 后变换网格出现在图形窗（#L14164-#L14166）。
- 需要调整设置时，用 Revert and Edit → Update，或 Cancel（#L14168）。
- 多周期模型不能用自动周期推导，需手动给出角度/轴/原点（旋转）或位移（平移），并自行设份数与命名（#L14126、#L14134-#L14162）。
- 预览与命名选项只影响本次变换；若下游还有 Update Boundaries，注意任务插入顺序带来的内外边界归属问题（见 [[Fluent水密工作流-边界类型更新与添加流程]]）。

## 相关

- [[Fluent水密工作流-体网格生成与改进流程]]：产生可变换的体网格。
- [[Fluent水密工作流-周期边界设置流程]]：模型周期设置的来源。
- [[Fluent水密工作流-任务限制速查]]：相关限制索引。
