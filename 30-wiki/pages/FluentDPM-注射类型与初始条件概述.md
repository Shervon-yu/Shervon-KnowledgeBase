---
type: concept
title: FluentDPM-注射类型与初始条件概述
question: Fluent DPM 设置一个注射需要给出哪些离散相初始条件，手册提供哪些注射类型、各在什么场合选用？
description: 依据 Fluent 2024 R2 用户指南 §24.3 开篇与 §24.3.1，列出初始条件（位置、速度、直径、温度、耦合所需质量流量、雾化器参数），12 种注射类型（single/group/cone/surface/volume/五类雾化器/file/condensate）及选用指南，雾化器以全局参数代替初始位置速度直径。
aliases: [injection types, 注射类型, initial conditions DPM, single group cone surface volume]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-雾化器注射-各模型的专有输入参数]]", "[[FluentDPM-表面注射-流率按面积缩放与随机起点]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-多注射共同属性-Modify勾选与Apply规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-注射类型与初始条件概述

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 初始条件

离散相计算的主要输入是定义每条颗粒流起始位置、速度及其他参数的初始条件，通过创建 **injection** 并赋属性给出；所需条件取决于注射类型，物理效应由所选颗粒类型决定（§24.3 开篇，`#L78960-#L78962`）。初始条件为各离散相因变量提供起始值，包括（`#L78966-#L78980`）：

- 颗粒位置（X、Y、Z 坐标）；
- 颗粒速度 $(u,v,w)$（三维也可用速度大小与喷雾锥角定义；移动参考系须给相对速度）；
- 颗粒直径 $d_p$；
- 颗粒温度 $T_p$；
- 跟随该颗粒轨迹的颗粒流质量流量 $\dot{m}_p$（**仅耦合计算需要**）；
- 若用雾化器模型，还需其附加参数。

**雾化器例外**：选雾化器模型时不指定初始直径、速度与位置，而是指定全局参数（因液膜与液丝破碎复杂）（`#L78982-#L78984`）。沿轨迹，这些因变量按运动方程与传热传质定律更新；只要有足够内存可定义任意多组初始条件（`#L78986`）；瞬态算例的质量流量与速度可用瞬态 profiles 指定（`#L78988`）。

## 注射类型（§24.3.1）

| 注射类型 | 用途 |
|:--|:--|
| **single** | 每个初始条件取单一值，定义一条颗粒流 |
| **group** | 为一个或多个初始条件定义范围（如直径范围、初始位置范围） |
| **cone**（仅 3D） | 指定颗粒释放模式 point、hollow、ring 或 solid，定义喷雾速度分布 |
| **surface** | 从面（zone 面或用 Domain 栏 Create 创建的面）释放，每个面片释放一条颗粒流；可用 Plane Surface 的 Bounded 与 Sample Points 在 3D 生成矩形颗粒网格 |
| **volume**（仅非 DEM 的 3D 且非稳态颗粒追踪） | 用颗粒填充 volume zone 或包围几何（sphere、cylinder、cone、hexahedron） |
| **plain-orifice / pressure-swirl / air-blast / flat-fan / effervescent atomizer** | 预定义喷雾雾化器 |
| **file** | 从文件读取属性设置释放颗粒（外部文件也可给位置、速度、直径、温度、质量流量） |
| **condensate** | 模拟膜凝结时定义汽-液材料对与凝结建模设置 |

（`#L79040-#L79104`。）

## 交互预览与限制

- 可对 single、group、全部 cone 与全部 atomizer 注射在保存前交互预览注射位置与方向（Set Injection Properties 点 Update Injection Display；点 OK/Apply 后保存并再更新；打开已有注射对话框也自动显示）；用 profiles 给位置方向或 `DEFINE_DPM_INJECTION_INIT` UDF 时显示不反映实际（`#L79070-#L79086`）。

## 相关

- [[FluentDPM-颗粒类型与激活的定律]]：五种颗粒类型。
- [[FluentDPM-雾化器注射-各模型的专有输入参数]]：五类雾化器参数。
- [[FluentDPM-表面注射-流率按面积缩放与随机起点]]、[[FluentDPM-体积注射-释放区域与包裹规格]]。
