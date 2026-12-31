---
type: concept
title: FluentDPM-高分辨率追踪-子四面体与重心插值
question: Fluent DPM 的 High-Res Tracking 默认是否开启、如何把单元分解为子四面体并用重心插值，退化子四面体会造成什么后果？
description: 依据 Fluent 2024 R2 用户指南 §24.2.3，说明 High-Res Tracking 默认启用、把单元分解为子四面体(subtets)跟踪颗粒并用重心插值获得连续流场、自动启用且为高分辨率追踪所必需；禁用时用单元中心或截断泰勒展开；
aliases: [High-Res Tracking, subtet, barycentric interpolation, degenerate subtet, 高分辨率追踪]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78098-#L78313"
related: ["[[FluentDPM-高分辨率追踪子命令默认值速查]]", "[[FluentDPM-追踪参数-最大步数与步长因子默认值]]", "[[FluentDPM-与其他模型及并行方法的兼容性限制]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-高分辨率追踪-子四面体与重心插值

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 单点断言

**High-Res Tracking 默认启用**：启用时把计算单元分解为四面体（subtets），颗粒在 subtets 之间跟踪，并用**重心插值（barycentric interpolation）**由 subtet 顶点线性插值到颗粒位置，得到全域连续的流场插值（§24.2.3，`#L78098-#L78110`）。

## 依据：与普通追踪的差别

- **禁用时**：颗粒直接穿过计算单元，颗粒方程中的流场变量用单元中心值或截断泰勒级数近似插值到颗粒位置；泰勒展开会在单元边界产生不连续（`#L78100`、`#L78110`）。
- **重心插值**：为高分辨率追踪所必需，Fluent 自动启用；与高分辨率追踪结合可提高精度与稳健性，并降低对并行分区的依赖（`#L78110`）。
- **多相/物性变化**：对黏度或密度显著变化的算例（如 VOF 等多相模型），必须启用 `interpolate-flow-density?` 和/或 `interpolate-flow-viscosity?` 使物性在域内连续，否则不连续物性可能使颗粒被困在内部单元面上；多相模型启用时 Fluent 自动打开这些设置（`#L78112`）。
- **适用范围**：自由流颗粒与拉格朗日壁膜颗粒均可用高分辨率追踪；但**流动梯度插值与流场解的时间插值不兼容**，两者都选时 Fluent 禁用瞬态变量插值（`#L78114-#L78116`）。
- **壁膜位置**：不用高分辨追踪时颗粒在壁膜表面稍上方跟踪以避免不完整/丢失；启用后颗粒直接在表面上跟踪，精度与稳健性更好（`#L78164`）；读取旧的无高分辨追踪数据文件时，须清除颗粒或用 `project-wall-film-particles-to-film?` 投影到膜面，之后可关闭该选项以提性能；投影会牺牲精度与稳健性，**推荐直接移除这类颗粒**（`#L78178-#L78182`）。
- **高分辨追踪的切换命令**：`define/models/dpm/numerics/high-resolution-tracking/`（`#L78118-#L78120`）。

## 退化子四面体的风险与处置

- 由翘曲面分解单元时会产生**退化 subtet（零体积）或负体积倒置 subtet**（图 24.3 多面体网格、图 24.4 六面体网格）（`#L78130-#L78148`）。
- 穿过退化 subtet 跟踪会造成**漏掉面交、颗粒丢失**，也可能使颗粒注射初始定位失败（`#L78150`）。
- `check-subtet-validity?`：启用后在颗粒首次进入 subtet 时检查其有效性，若退化则修改跟踪算法适配；**默认禁用**以提性能；建议总用 `mesh/check` 检查域内是否有退化 subtet（`#L78128-#L78130`）。
- `use-quad-face-centroid?`：创建 subtet 时使用四边形面心，改变六面体单元分解方式以避免生成退化 subtet；若 `mesh/check` 发现退化 subtet，Fluent 会自动启用适当设置（`use-quad-face-centroid?` 和/或 `check-subtet-validity?`）并显示提示（`#L78152-#L78156`）。
- 周期边界算例为避免颗粒力在周期边界不连续，会自动启用 `use-quad-face-centroid?`；不需跨周期的颗粒可关闭以提性能，推荐按顺序执行 `always-use-face-centroid-with-periodics? no`、`use-quad-face-centroid? no`、`mesh/check`（`#L78222-#L78228`）。

## 相关

- [[FluentDPM-高分辨率追踪子命令默认值速查]]：交点容差、插值/重定位子命令默认值。
- [[FluentDPM-与其他模型及并行方法的兼容性限制]]：重叠网格必须启用 High-Res Tracking。
- [[FluentDPM-追踪数值格式与AccuracyControl]]：步长自适应控制。
