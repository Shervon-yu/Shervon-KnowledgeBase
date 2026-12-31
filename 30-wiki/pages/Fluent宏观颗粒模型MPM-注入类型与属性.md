---
type: concept
title: Fluent宏观颗粒模型MPM-注入类型与属性
question: Fluent 宏观颗粒模型（MPM）有哪些颗粒注入类型，各类注入要给出哪些参数，from-file 文件格式是什么？
description: 列 point、plane、packing、from-file 四种注入及各自的坐标/速度/分布/尺寸输入、连续注入与移动注入、Cemented 与颗粒直径密度的设置要求，以及 from-file 逐行字段顺序与 SI 单位约定。
aliases: [MPM Injection, MPM注入, from-file injection, packing injection, plane injection]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.4.5
    lines: "#L84600-#L84807"
related: ["[[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]", "[[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]", "[[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-注入类型与属性

> 覆盖：《Ansys Fluent User's Guide》§25.4.5（#L84600-#L84807）。页型：P-04 查表页。

## 定义

MPM 的颗粒注入在 MPM 对话框 **Injections** 标签用 **Create.../Edit.../Copy/Delete** 管理，控件与 DPM 的 Injections 类似；`Write All Injections...` 把所有注入写到文件，`Read...` 从文件读回注入（《Ansys Fluent User's Guide》§25.4.5，`#L84602-#L84626`）。创建注入时在 Create/Modify Injection 对话框设属性，点 Create/Modify 后在 Injections 列表出现（`#L84610`、`#L84688-#L84692`）。

- 复制已有注入：新注入名在原名称后加 **`_d`**（`#L84614`）。
- 读入同名注入：Fluent 把导入的注入名后加 **`_d`**（`#L84626`）。
- **Important**：含 cemented 颗粒的稳态流动不支持 `Write All Injections...`（`#L84624`）。

## 四种注入类型（§25.4.5.1，`#L84636-#L84642`）

| 类型 | 含义 |
|:--|:--|
| point | 从单个点释放的注入（`#L84636`） |
| plane | 从平面按均匀或随机分布释放的注入（`#L84638`） |
| packing | 装在盒形或圆柱形区域内的颗粒注入（`#L84640`） |
| from-file | 从定义注入的文本文件读入（`#L84642`） |

**所有注入共有的属性**：Injection Name（可改默认名 injection-id）；**Cemented Particle(s)**（建模固定颗粒）；**Diameter** 与 **Density**（`#L84632`、`#L84644`、`#L84650`）。`Important`：稳态模拟中所有颗粒必须 cemented（`#L84646-#L84648`）。`Note`：在 Ansys Fluent 中定义的材料不能赋给颗粒（`#L84652-#L84654`）。

**连续注入**：可选 `Enable Continuous Injection` → 点 `Set...` 在 Define Continuous Injection 对话框给 Injection start、stop、interval times；新宏观颗粒在 Start 到 Stop 期间按 Injection Interval Time 定期进入计算域（`#L84668-#L84676`）。
**移动/转动注入**（启用 Moving Injection 时可用）：给出转动轴的 origin (X, Y, Z) 与轴方向、Angular Velocity，以及注入位置的 Translational Velocity 的 X、Y、Z 分量；每个时间步 MPM 求解器由上一步注入原点与给定平移速度确定新的注入位置（`#L84678-#L84686`）。

## 各类注入的输入项

**point（§25.4.5.2，`#L84698-#L84726`）**：颗粒直径；颗粒密度；颗粒材料比热（仅传热模拟）；颗粒初始温度（仅传热模拟）；初始释放位置（笛卡尔 X/Y/Z 或圆柱坐标 Radius/Angle/Axial）；初速度（笛卡尔 X/Y/Z 或圆柱坐标 Radial/Tangential/Axial）；初角速度（`#L84700-#L84722`）。默认用全局笛卡尔坐标；要指定局部圆柱坐标系则启用 Cylindrical Coordinates 选项，并定义其原点 (X, Y, Z) 与 Axis Direction（`#L84724-#L84726`）。

**plane（§25.4.5.3，`#L84736-#L84762`）**：初始条件同 point，但释放位置除外；**plane 注入的速度与初始位置只能用笛卡尔坐标指定**（`#L84736`）。形状：矩形（从坐标平面沿所选 X/Y/Z 方向偏置 X、Y 或 Z Position 距离；范围在 Extents of Rectangular Plane 组给最小、最大值）或圆形（垂直于所选 X、Y 或 Z 方向，原点与半径在 Center Location/Radius of Circular Plane 组给）（`#L84742-#L84750`）。分布：Random（从平面上随机位置释放，给 Total # of Particles）或 Uniform（按矩形阵列排布释放点，给两个轴向的释放点数，如 X-dir、Y-dir 颗粒数）（`#L84756-#L84762`）。

**packing（§25.4.5.4，`#L84770-#L84792`）**：初始条件同 point，但释放位置除外（`#L84770`）。堆积区域：Box-type 给包围盒 X、Y、Z 最小/最大坐标（Box Extents）；Cylinder-type 给圆柱轴、高度坐标最小/最大、圆柱原点及内径和外径（`#L84774-#L84776`）。分布：Random → 在 `Particle VOF` 输入颗粒在 packing 中的初始体积分数；Uniform → 在 `Inter Particle Gap` 输入初始空间均匀排布下颗粒间距（`#L84784-#L84790`）。可选 `Allow Partial Particles in the Domain`：允许颗粒一部分在域外而颗粒中心在域内（`#L84792`）。

**from-file（§25.4.5.5，`#L84798-#L84802`）**：第一行为颗粒数（number-of-particles），其后 number-of-particles 行逐颗粒给参数：直径、密度、初始位置、线速度、角速度、start、end、interval 时间，以及指示颗粒是否运动的整数标志 cemented（`#L84800`）。**cemented=1 为静止颗粒，cemented=0 为运动颗粒**（`#L84800`）。数值以一个或多个空格分隔，需要时可用科学计数法（e 或 E）（`#L84800`）；**所有量均为 SI 单位**（`#L84802`）。

## 适用范围与边界

- 含 cemented 颗粒的稳态流动不支持 Write All Injections...（`#L84624`）。
- 颗粒不能用 Fluent 材料替代，须逐注入给直径、密度，传热时还须给比热与初温（`#L84650-#L84654`、`#L84704-#L84706`）。
- 平面注入速度/位置限笛卡尔坐标；packing 的 Random 分布改用 Particle VOF、Uniform 改用 Inter Particle Gap 定义（`#L84736`、`#L84784-#L84790`）。
- 原文 §25.4.5.4 开头误写为 "for plane injections, velocities and initial position can be specified only in Cartesian coordinates"，该句位于 packing 节，是否适用于 packing 待核（`#L84770`）。

## 相关

- [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]：稳态与 cemented 颗粒的对应关系。
- [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]]：传热所需的颗粒初温与比热。
- [[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]]：注入后颗粒接触参数。
- [[Ansys Fluent User's Guide]]：原书来源页。
