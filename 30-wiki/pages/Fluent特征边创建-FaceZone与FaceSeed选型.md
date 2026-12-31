---
type: concept
title: Fluent特征边创建-FaceZone与FaceSeed选型
question: Face zone approach 与 Face seed approach 在范围、可用对话框与 60° 示例结果上有何区别？
description: 依据 §7.6.6.1：Face Zone approach 按角度在整个 face zone 建边线程，Feature Modify 与 Surface Retriangulation 可用；Face Seed 以种子面为中心，仅 Feature Modify 可用，并可配 Adaptive。
aliases: [Face Zone approach, Face Seed approach, 自适应特征角]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.6.1
    lines: "#L23570-#L23630"
related: ["[[Fluent特征边提取的固定角判据]]", "[[Fluent边Zone-方向合并与分离限制]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent特征边创建-FaceZone与FaceSeed选型

> 覆盖：《Ansys Fluent User's Guide》§7.6.6.1（`#L23570-#L23630`）

## 选择任务与约束

为表面重划或特征保留创建 edge zones 时，在 Feature Modify / Surface Retriangulation 中选择提取方法（`#L23578-#L23586`）。

| 准则 | Face zone approach | Face seed approach |
|:--|:--|:--|
| 范围 | 按角度在整个 face zone 上建 | 以所选种子面为中心扩展 |
| 角度方式 | Fixed Angle 或 Adaptive Angle 均可 | Fixed 或 Adaptive 均可 |
| Feature Modify | 可用 | 可用 |
| Surface Retriangulation | 可用且为默认面选择思路 | 不适用 |
| 对象右键/屏幕工具 | — | 仅 Fixed angle（两类工具都不支持自适应） |

（`#L23556`、`#L23578-#L23586`、`#L23682`、`#L23816`）

## 推荐分支与检查

- 需按角度统一处理整张面、或稍后在 Surface Retriangulation 重划 → Face zone approach。
- 只需围绕某种子面局部生成 → Face seed approach。
- 不知道选多少度 → Adaptive；必须手控阈值 → Fixed，且记住“特征角 > Angle 才建”。

## 60° 相邻两面的四类结果（`#L23588-#L23622`）

| 方法 | Fixed 65° | Fixed 55° / Adaptive |
|:--|:--|:--|
| Face Zone | 不建 | 建 |
| Face Seed | 不建 | 建内部线程并生成边界 edge threads |
- [[Fluent特征边提取的固定角判据]]
