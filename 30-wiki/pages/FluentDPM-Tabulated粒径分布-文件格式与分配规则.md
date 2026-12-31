---
type: concept
title: FluentDPM-Tabulated粒径分布-文件格式与分配规则
question: Fluent DPM 的 Tabulated（离散）粒径分布适用于哪些注射类型，表格文件的行列格式与归一化规则是什么，只给数分数、只给质量分数、两者都给时如何分配到粒径类，包裹数有何最低要求？
description: 依据 Fluent 2024 R2 用户指南 §24.3.16，给出表文件第1行表名、第2行列名、第3行起数据；列含代表直径（升/降序）、数分数和/或质量分数、可累积或非累积，求解器自动归一化到 0–1；只给数分数→归一化累积随机分配，只给质量分数→先换算数分数再同法并强制每类流率，两者都给→按数分数分配并强制每类流率；
aliases: [tabulated diameter distribution, table file format, particle size distribution table, Accumulated, Interpolate Between Classes]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L79928-#L80070"
related: ["[[FluentDPM-RosinRammler分布公式与参数拟合]]", "[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-体积注射-释放区域与包裹规格]]", "[[FluentDPM-表面注射-流率按面积缩放与随机起点]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Tabulated粒径分布-文件格式与分配规则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 适用范围与文本冲突

手册 §24.3.16 开篇说 cone、surface、volume 注射可用表格指定粒径分布；但第 1 步 Note 写 **tabulated 选项仅 cone 与 surface 注射类型可用**（`#L79929`、`#L79951-#L79955`），两处不一致，以所用版本对话框实际可选为准。选表法后在 Set Injection Properties 的 Diameter Distribution 选 **tabulated**，在 Association of Particle Size Distribution Data 对话框（自动弹出）点 Manage Tables... 读表文件（`#L79951-#L79965`）。

## 表文件格式

- **第 1 行**：表名；**第 2 行**：列名（表头）；**第 3 行及以后**：喷雾数据点（`#L79967-#L79973`）。
- 数据列用空格或 Tab 分隔，须含：**液滴代表直径**（区间代表值，按升序或降序排列）；**数分数和/或质量分数**（可给累积或非累积数据）；**数/质量分数不必归一化**——求解器会归一化，使累积与非累积分数落在 0–1 范围（`#L79975-#L79987`）。
- 示例 `Dist-large` 表：列 `drop-diam | num-frac | mass-frac | cum-num-frac | cum-vol-frac`（`#L79989-#L80007`）。

## 关联与读取

- 读入后表名与列名可在 Association 对话框选择；存进 case 的数据含：直径类数、各类代表直径、各类数分数和/或质量分数、其他注射属性（注入流束数、材料密度）（`#L80009-#L80017`）。
- 关联步骤：选表名；在 Reference Diameter from、Number Fraction from、Mass Fraction from 选对应列；若数分数或质量分数为累积数据则勾 **Accumulated**；勾 **Interpolate Between Classes** 则在相邻粒径类之间线性插值生成粒径，否则类内所有颗粒取该类代表直径；可只选用作横纵坐标的两列后点 Display 画直方图（`#L80019-#L80037`）。

## 分配规则（单点断言）

颗粒跟踪器首先按所给数分数把颗粒分到各粒径类；若无分数数据，则由质量分数（该类质量分数×总注入质量）、材料密度与类内单颗粒质量推类内颗粒数。分配到具体类用随机数发生器（`#L80039-#L80041`）。三种数据情形（`#L80051-#L80063`）：

| 给出的数据 | 跟踪器做法 |
|:--|:--|
| **仅数分数** | 累积并缩放到 [0,1] 归一化；每个待注入颗粒生成一个唯一随机数决定落入的粒径类，再取该类代表直径或相邻类插值直径 |
| **仅质量分数** | 由质量分数、颗粒材料与代表粒径算各类近似颗粒数，导出各类数分数；之后同"仅数分数"分配，并**强制各类流率**等于指定值 |
| **数分数与质量分数都给** | 按数分数做类/直径分配（同第一种），并**强制各类流率**等于指定值 |

## 最低包裹数与随机采样开关

- **Cone**：为保证每类至少有一个代表颗粒，Number of Streams 须足够；**至少注入与类数相等的 parcel**；可用最小数分数的倒数粗略估计所需包裹数；求解器容忍空类；对至少含一个 parcel 的各类赋质量以强制总注入质量（`#L80043`）。
- **Surface**：每面片至少注入一个 parcel（`#L80045`）。
- **Volume**：须在 number-of-starting-points 或 parcels-per-cell 指定足够起点；DDPM 时这两个输入不可用，起点数按网格最小单元自动计算——注入包裹直径使**最小单元体积恰好容纳 5 个 parcel**，同时满足 Injection Packing Limit per Cell；若某类数目或每单元质量太小不足以生成至少一个 parcel，该类保持为空（`#L80047`）。
- **关闭随机采样**：初始颗粒位置太少以致随机采样无法准确表示喷雾粒径分布时，用 `define/models/dpm/injections/properties/set/size-distribution/use-randomized-diameter-sampling?` 设为 no；禁用后每个表格粒径类都从**每个颗粒起点**各注入一个 parcel（`#L80065-#L80069`）。

## 相关

- [[FluentDPM-RosinRammler分布公式与参数拟合]]：连续型 Rosin-Rammler 分布。
- [[FluentDPM-体积注射-释放区域与包裹规格]]：DDPM 起点数与 Injection Packing Limit。
- [[FluentDPM-表面注射-流率按面积缩放与随机起点]]：surface 注射。
