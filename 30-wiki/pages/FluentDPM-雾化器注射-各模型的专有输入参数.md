---
type: concept
title: FluentDPM-雾化器注射-各模型的专有输入参数
question: Fluent DPM 的五类雾化器注射（plain-orifice、pressure-swirl、air-blast、flat-fan、effervescent）除共同属性外各须指定哪些专有输入，哪些模型限 3D 或默认开启 Stagger Positions？
description: 依据 Fluent 2024 R2 用户指南 §24.3.8–§24.3.12 与 §24.3.18，给出 plain-orifice 的 vapor pressure/内径/孔长/入口圆角/Constant A、pressure-swirl 的 Spray Half Angle/Upstream Pressure/Sheet Constant/Ligament Constant/Dispe 等。
aliases: [atomizer injection, plain-orifice atomizer, pressure-swirl atomizer, air-blast atomizer, flat-fan atomizer, effervescent atomizer]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-Cone注射几何参数与旋流分数]]", "[[FluentDPM-Madabhushi破碎推荐常数]]", "[[FluentDPM-雾化器注射-各模型的专有输入参数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-雾化器注射-各模型的专有输入参数

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 共同前提

雾化器注射不指定初始直径、速度、位置，而是指定全局参数（§24.3 开篇，`#L78984`）；若选任一雾化器模型，还须在 Create/Edit Materials 中设置**黏度（Viscosity）与液滴表面张力（Droplet Surface Tension）**（§24.3.18，`#L80169`）。以下各模型除表中所列外，还共用 plain-orifice 的 position、axis（3D）、temperature、mass flow rate、duration（非稳态时）、injector inner diameter、azimuthal angles（如适用）等属性（`#L79581`、`#L79611`、`#L79705`）。

## 五类雾化器的专有输入

| 模型 | 专有参数（Point Properties） | 出处 |
|:--|:--|:--|
| **Plain-Orifice** | **Vapor Pressure**（孔内流动控制压力 $p_v$）；**Injector Inner Diameter**（孔径）；**Orifice Length**（孔长）；**Corner Radius of Curvature**（入口角曲率半径）；**Constant A**（喷雾角关联式常数 $C_A$）；Azimuthal Start/Stop Angle（3D 扇区）；3D 时 Axis；Stagger Positions **默认启用**，交错区域由所给孔直径定义 | `#L79519-#L79577` |
| **Pressure-Swirl** | 除上述共用项外还须给：**Spray Half Angle**（喷雾半角）；**Upstream Pressure**（注射上游绝对压力）；**Sheet Constant**（决定液膜破碎后形成的液丝长度的经验常数）；**Ligament Constant**（短波下液丝直径与破碎波长比例常数）；**Dispersion Angle**（初始速度在此角内变化以平滑液滴分布） | `#L79579-#L79605` |
| **Air-Blast / Air-Assist** | 共用项外还须给：**Injector Outer Diameter**（与内径共同决定液膜厚度）；**Spray Half Angle**（液膜离开孔口端时的初始轨迹）；**Relative Velocity**（液膜与空气产生的最大相对速度）；**Sheet Constant**；**Ligament Constant**；**Dispersion Angle** | `#L79607-#L79639` |
| **Flat-Fan（仅 3D 模型可用）** | **X/Y/Z-Center（arc position）** 弧中心坐标；**X/Y/Z-Virtual Origin** 扇面虚原点（扇面边界延长线交点）；**X/Y/Z-Fan Normal Vector** 扇面法向；**Temperature**；**Flow Rate**；duration；**Spray Half Angle**（液滴离孔端初始半角）；**Orifice Width**（法向孔宽）；**Flat Fan Sheet Constant**；**Dispersion Angle**；Reinjection Time Delay。Stagger Positions **默认启用**，交错区域以孔宽为半径 | `#L79641-#L79693` |
| **Effervescent** | 共用项（mass flow rate 含闪蒸与非闪蒸组分）外还须给：**Mixture Quality**（混合物中汽化的质量分数）；**Saturation Temp.**（挥发物饱和温度）；**Dispersion Constant**（控制液滴尺寸空间散布的 $C_{eff}$）；**Maximum Half Angle**（液膜离孔端的初始轨迹） | `#L79703-#L79725` |

## 相关

- [[FluentDPM-颗粒类型与激活的定律]]：雾化器常用 Droplet 等类型。
- [[FluentDPM-Madabhushi破碎推荐常数]]：含雾化器适用的破碎模型（§52.2 参考页）。
- [[FluentDPM-注射类型与初始条件概述]]：注射类型概览。
