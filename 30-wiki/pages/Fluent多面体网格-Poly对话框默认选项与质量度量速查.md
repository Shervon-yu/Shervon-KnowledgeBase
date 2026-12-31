---
type: concept
title: Fluent多面体网格-Poly对话框默认选项与质量度量速查
question: Poly 对话框默认启用哪些选项、Feature Angle 与 Non-Fluid Type 默认值是多少，多面体质量度量和生成后行为是什么？
description: 依据 §7.12.2（P-04）：Poly 默认启用 Merge Free Nodes、Delete Unused Nodes、Improve Poly Mesh，Feature Angle 30°，Non-Fluid Type dead；最佳度量 squish 与 ortho skew，生成后设为 Inverse Orthogonal Quality，重划前须 Restore Faces。
aliases: [Poly对话框默认值, Feature Angle 30, squish ortho skew, poly节点权重]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.12.2
    lines: "#L27727-#L27851"
related: ["[[Fluent多面体网格-前置条件与单元数优势]]", "[[Fluent多面体网格-四面体对偶机理与单元数优势]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多面体网格-Poly对话框默认选项与质量度量速查

> 覆盖：《Ansys Fluent User's Guide》§7.12.2（`#L27727-#L27851`）

## 查询对象与口径

本页汇总 Poly 对话框默认选项、多面体质量度量，以及生成之后的表面/节点默认行为（§7.12，`#L27727-#L27851`）。

## Poly 对话框默认选项

| 选项 | 默认/取值 | 说明 |
|:--|:--|:--|
| Merge Free Nodes | 启用 | 合并自由节点（`#L27787-#L27807`） |
| Delete Unused Nodes | 启用 | 删除未用节点 |
| Improve Poly Mesh | 启用 | 生成后改进多面体网格 |
| Feature Angle | **30°** | 用于特征捕捉；其他取值以对话框为准 |
| Non-Fluid Type | **dead** | dead cell zones 初始化后自动删除；区域类型决定 cell zone 类型 |

## 质量度量与改进

| 项目 | 规则 | 出处 |
|:--|:--|:--|
| 多面体最佳度量 | **squish** 与 **ortho skew** | `#L27729` |
| 度量选择对平滑的影响 | 选这两种时，平滑中的偏斜度评估会补充内部度量；选其他度量时内部用 squish 的变体 | `#L27729` |
| 生成后的质量度量 | 自动设为 **Inverse Orthogonal Quality** | `#L27845` |
| 改进操作 | 合并短边、分裂单元；凹单元、凹边界面、阶梯状 poly 单元被分裂提质后再平滑 | `#L27727` |

## 生成后行为与限制

| 行为 | 规则 | 出处 |
|:--|:--|:--|
| 表面变化 | 生成多面体把表面网格的三角面变成六边形面 | `#L27687` |
| 重新生成体网格 | 一旦多面体体网格存在，若不先用 **Restore Faces**（删除当前对象面区与单元区）就不能重新生成 | `#L27687` |
| 节点权重 | Fluent Meshing 生成的原生 poly 默认启用 node-based gradients 的节点权重；传入求解模式会提示；可用 `/display/set/nodewt-based-interp?` 设为 `no` 关闭 | `#L27847-#L27851`、`#L22506` |
| 棱柱支持 | 不支持 zone-specific prisms，只可用 scoped prisms；棱柱层与相邻四面体过渡区出现 stair-stepping | `#L27761-#L27765`、`#L27699` |

## 未定项与边界

- 本页不裁定求解器侧节点权重的取舍，只记录默认开启及关闭命令。
- Restore Faces 对对象面区与单元区的删除不可逆，先备份；通用规则见 [[Fluent对象体网格-表面备份与Restore Faces]]。

## 相关
- [[Fluent多面体网格-四面体对偶机理与单元数优势]]
