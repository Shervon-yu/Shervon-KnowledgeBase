---
type: concept
title: FluentDPM-与其他模型及并行方法的兼容性限制
question: Fluent DPM 与滑移/动网格、重叠网格、燃烧模型联用时有哪些限制，Hybrid 并行 DPM 跟踪在哪些情形会静默回退或禁用 DPM Domain？
description: 依据 Fluent 2024 R2 用户指南 §24.1.2.5–24.1.2.6，列出多相模型下禁用 Shared Memory、Eulerian 只跟主流相、流壁膜仅液体、相对参考系不兼容滑移/动网格、非 zone 面注射不兼容动网格/自适应、重叠网格须 High-Res 且壁膜不可跨界、Hybrid 并行的回退与 Use DPM Domain 被抑制的情形。
aliases: [DPM compatibility, Hybrid parallel DPM, Use DPM Domain, Track in Absolute Frame, overset DPM]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.1
    lines: "#L77644-#L77839"
related: ["[[FluentDPM-适用边界-体积分数与Knudsen数限制]]", "[[FluentDPM-高分辨率追踪-子四面体与重心插值]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[Fluent多相流模型设置流程与体积分数格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-与其他模型及并行方法的兼容性限制

> 覆盖：《Ansys Fluent User's Guide》§24.1（#L77644-#L77839）

## 与其他 Ansys Fluent 模型的限制（§24.1.2.5）

- **多相模型**：DPM 与 VOF、mixture 或 Eulerian 联用时不能选 **Shared Memory** 并行方法；Message Passing 或 Hybrid 才使所有多相模型与 DPM 兼容（`#L77774`）。
- **Eulerian 多相**：颗粒只依赖主流相计算曳力、传热传质，DPM 源项只施加于主流相，不提供对次要相的颗粒追踪（`#L77778`）。
- **流向周期流**：给定质量流量或压降的流向周期流不能用稳态颗粒轨迹做耦合模拟，须用瞬态颗粒轨迹（`#L77780`）。
- **预混燃烧**：只允许非反应颗粒（`#L77782`）。
- **表面注射与动网格**：滑移网格或运动/变形网格下表面注射随网格移动，但只重算与边界关联的面；切平面表面注射不随网格移动，重网格时被删除（`#L77784`）。
- **壁膜模型**：仅对液体材料有效；非液体颗粒撞壁膜边界时默认用 reflect 边界条件（`#L77786`）。
- **参考系**：默认相对局部参考系跟踪，注射速度须相对该参考系定义；可启用 Track in Absolute Frame（Numerics 页或 `define/models/dpm/options/track-in-absolute-frame`）以绝对系跟踪，此时注射速度也须用绝对系；**滑移与运动变形网格始终用绝对系跟踪，不允许切回相对系**（`#L77788-#L77792`）。
- **非 zone 面注射**：使用非网格 zone 释放面的表面注射不兼容网格运动（滑移网格）、动网格、自动自适应（`#L77794-#L77800`）。
- **重叠网格**：DPM 与重叠网格联用时必须启用 **High-Res Tracking**；壁膜颗粒不能在彼此不同的重叠网格之间移动（`#L77802-#L77806`）。

## Hybrid 并行 DPM 跟踪（§24.1.2.6）

- **不支持、且会静默回退到 Message Passing 的情形**：PDF Transport 模型；DDPM 且在多相模型 Phases 页勾选 Volume Fraction Approaching Packing Limit；颗粒轨迹图形显示；把颗粒轨迹导出到 particle history 文件（`#L77810-#L77822`）。
- **Use DPM Domain 选项不被使用的情形**：启用 Eulerian Wall Film 模型；启用 PDF Transport；算例含 dynamic zone；算例含滑移界面；含非 zone 表面注射（位置由非 zone 面定义）。若在这些情形仍启用 Use DPM Domain，Fluent 会告警 DPM Domain 被抑制；可在 Discrete Phase Model 对话框 Parallel 页关掉该选项避免告警（`#L77824-#L77836`）。
- 其他 Hybrid 并行限制另见 §24.1.2.5（`#L77838`）。

## 相关

- [[FluentDPM-高分辨率追踪-子四面体与重心插值]]：重叠网格所要求的 High-Res Tracking。
- [[FluentDPM-适用边界-体积分数与Knudsen数限制]]：稀相与连续介质适用界限。
- [[FluentDPM-连续相相互作用与源项更新]]：DPM 源项如何进入流场。
