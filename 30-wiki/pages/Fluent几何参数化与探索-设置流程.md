---
type: concept
title: Fluent几何参数化与探索-设置流程
question: Fluent 的 Parameterize and Explore 用网格变形探索设计改动时，相比 Design Tool 缺哪些环节、按什么顺序设区域/条件/数值/设计变化？
description: 依据用户指南 §48.3，说明几何参数化无需伴随，界面同 Design Tool 但更简化，按 Region、Region Conditions、Design Conditions、Numerics、Design Change 页步骤操作，并指出不允许重叠区域等注意点。
aliases: [Parameterize and Explore, geometry parameterization, design exploration without adjoint]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.3
    lines: "#L132254-#L132335"
related: ["[[Fluent伴随求解-形状变形的网格变形方法选型]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent网格变形优化器-控制点分布选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent几何参数化与探索-设置流程

> 覆盖：《Ansys Fluent User's Guide》§48.3 Geometry Parameterization and Exploration（`#L132254-#L132335`）。

## 目标与前提

当设计条件用输入参数定义时，可用网格变形做几何参数化与参数化研究/分析；它**不需要伴随求解**，只依据指定设计条件探索几何改动（设计工具则按形状灵敏度与设计约束求最优自由变形）（`#L132254-#L132296`）。入口：Design → Geometry → Parameterize and Explore...。

## 有序步骤（仅用到设计工具的设计改动、区域、区域条件、设计条件、数值设置）

1. **Region**：定义变形区域（同 Design Tool）；只有区域内的网格会被变形（`#L132262-#L132296`）。
2. **Region Conditions**：每个坐标方向可设 Symmetric（显示对称面；启用后可填自定义对称面值）与 External Periodic（圆柱坐标 θ 方向周期，重复数 0 或 1 即无重复）；Apply Continuity 默认启用并建议保留（固定区域边界节点）（`#L132262-#L132296`）。
3. **Design Conditions**：同设计工具，可为常数或用输入参数定义；该模式下允许 translation、scaling、rotation、prescribed-profile、compound、bounded-by-plane、bounded-by-surface（含 fit to surface）等类型；区域内的表面默认都可被改动，故应定义固定壁面约束来固定不该动的面；输入参数的设计条件值会列在 Parameters 组便于试验（`#L132296-#L132302`）。
4. **Numerics**：可选；Constraints 设计条件与固定区域条件残差的绝对容差（单位米；更紧或更耗时间与内存）；Increase Local/Global Smoothness 默认关闭（更多局部/全局控制点提高光滑度）（`#L132302-#L132312`）。
5. **Design Change**：计算设计变化并修改网格；Applied Conditions 列出条件（`#L132312-#L132335`）。

## 完成判据与注意

- 与 Design Tool 不同：Symmetric/External Periodic 区域内网格也会被变形；不包含 morphing/constraint methods 与 observable 设置（`#L132312-#L132335`）。
- 结果检查与其他细节同设计工具（叠加形灵敏度与变形后网格）。

## 相关

- [[Fluent伴随求解-形状变形的网格变形方法选型]]：带伴随的设计工具才有的约束方法。
- [[Fluent网格变形优化器-控制点分布选型]]：另一种无需伴随的变形。
- [[Fluent梯度优化器-设置与运行流程]]：需要伴随的自动优化。
