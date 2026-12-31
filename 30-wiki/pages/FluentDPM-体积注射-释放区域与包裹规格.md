---
type: concept
title: FluentDPM-体积注射-释放区域与包裹规格
question: Fluent DPM 的 Volume 注射如何在区域或包围几何中释放颗粒，Use Mass/Volume Fraction 选项与 Injection Packing Limit per Cell 默认值是多少，DDPM 下起点数与 Parcel Specification 有什么特殊规则？
description: 依据 Fluent 2024 R2 用户指南 §24.3.7 与 §24.3.18，说明体积注射位置在 volume zone 或包围几何（sphere/cylinder/cone/hexahedron）中均匀随机；默认给 Total Flow Rate，可改 Total Mass 或 Volume Fraction（至达体积分数或 Injection Limit per Cell）；
aliases: [volume injection, Injection Packing Limit per Cell, Estimate Parcel Count, parcels-per-cell, number-of-starting-points]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-表面注射-流率按面积缩放与随机起点]]", "[[FluentDPM-RosinRammler分布公式与参数拟合]]", "[[FluentDPM-Parcel释放方法与粒子数公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-体积注射-释放区域与包裹规格

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义与释放方式

Volume 注射除初始位置外属性同单注射；初始位置在 **volume zone 或包围几何**内均匀分布的随机点中选取（§24.3.7，`#L79497-#L79499`）。

- **释放区域（Release From）**：`zone`（选一个或多个流体 zone）或 `bounding-geometry`（Bounding Shape：sphere 给半径与中心；cylinder 给半径与轴两端点；cone 给锥角、锥顶与轴上一确定点；hexahedron 给对角线两端点坐标）（`#L80203-#L80229`）。
- **流率/质量/体积分数**：默认给 Total Flow Rate；可勾 **Use Mass Instead of Flow Rate** 改给包裹总质量；或勾 **Use Volume Fraction Instead of Flow Rate** 给 Volume Fraction——模拟中向指定 zone 或包围形状引入包裹，直至达到指定体积分数或 Injection Limit per Cell（`#L79501`）。
- **Massless**：无需输入，速度取连续相速度（`#L79503`）。

## 时间与 DDPM 的硬规则

- 若注射 Stop Time 与 Start Time 跨不同流体流动时间步，则颗粒在**包含注射区间 [Start Time, Stop Time] 中点的那个 Fluid Time Step 一次性全部注入**（`#L79505-#L79507`）。
- **DDPM**：注射 Start Time 与 Stop Time 必须处于**同一个 Fluid Flow Time Step 内**，否则不注入任何颗粒（`#L79509`）。

## Rosin-Rammler 下的包裹总数

选 rosin-rammler 或 rosin-rammler-logarithmic 时参数同表面注射；体积注射在指定 zone 或包围几何中均匀随机分布并赋予 Rosin-Rammler 直径；**总被跟踪包裹数 = Number of Diameters ×（该 zone 的 number-of-starting-points 或 parcels-per-cell，或包围几何的 number-of-starting-points）**（§24.3.7.1，`#L79511-#L79515`）。

## Parcel Specification 与 DDPM 特殊规则

- **Parcel Specification**：`number-of-starting-points`（包裹在单元内均匀随机点注入，其值决定起点数）或 `parcels-per-cell`（仅 zone 释放区；决定每单元起点数）（`#L80231-#L80243`）。
- **DDPM 且 Discrete Phase Domain ≠ none**：Parcel Specification 下拉不可用（§24.3.18，`#L80245`）；Parcel 页也不可用，Fluent 用 **constant-diameter** 包裹释放法（`#L80357`）；起点数按最小单元自动计算：液滴直径的选取使**最小单元体积内可容纳 5 个包裹**，同时满足 Injection Packing Limit per Cell；包裹体积由包裹直径计算，随后按 zone/包围几何能容纳的数量注入并受该极限约束（`#L80249`、`#L80047`）。
- **Injection Packing Limit per Cell**（DDPM 且 DPM Domain≠none 时须输入）：单元内可能的最大颗粒体积分数；达限后单元停止接收注入包裹，包裹质量丢失；**默认取单分散固体颗粒理论值 0.63**；若包裹大于单元则不注入（会超限）；DDPM 中**不建议设为 1 或更大**（满负载/过载会导致收敛问题甚至崩溃）（`#L80251-#L80253`）。
- **Estimate Parcel Count** 可预估：Number of Particle Parcels、Total Mass、Parcel Diameter、Parcel Volume、Minimum Cell Volume in Mesh、Averaged Volume Fraction（`#L80255-#L80267`）。

## 相关

- [[FluentDPM-Parcel释放方法与粒子数公式]]：constant-diameter 等释放法。
- [[FluentDPM-表面注射-流率按面积缩放与随机起点]]：表面注射。
- [[FluentDPM-体积注射-释放区域与包裹规格]]（本页）。
