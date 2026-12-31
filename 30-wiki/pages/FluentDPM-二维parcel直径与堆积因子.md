---
type: concept
title: FluentDPM-二维parcel直径与堆积因子
question: Fluent DPM 在二维模拟中 parcel 为什么按直径 d2D、深 1 m 的圆柱处理，理论堆积因子为何恒为 2/3，d2D 与三维 d3D 怎样换算？
description: 依据 Fluent 2024 R2 用户指南 §24.2.2，给出二维 parcel 体积 V2D=π/4·d2D²·1m、颗粒仍视为球 Vp=π/6·dp³、堆积因子 β=2/3、同质量注入条件 d2D=sqrt(NP·dp³/1m)=sqrt(d3D³/1m)，并提示 d2D 用作碰撞范围而与三维 d3D 不同。
aliases: [2D parcel diameter, atomic packing factor 2/3, d2D, V2D, DPM 2D parcel]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L77982-#L78032"
related: ["[[FluentDPM-Parcel释放方法与粒子数公式]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-DEM碰撞模型-设置与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-二维parcel直径与堆积因子

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义

**二维注射的质量流量按每米深度定义**；每个注入 parcel 被视作直径 $d_{2D}$、深 1 m 的实心圆柱，而包裹内密堆的颗粒仍视为球体而非"冰球"（`#L77982-#L77990`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $V_{2D}=\dfrac{\pi}{4}d_{2D}^{2}\cdot1\,\mathrm{m}$ | （24.2-1） |
| **文字式** | $\text{二维包裹体积}_{\text{【m³】}}=\dfrac{\pi}{4}\times\text{二维包裹直径}_{\text{【m】}}^{2}\times1\,\text{m}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $V_{p}=\dfrac{\pi}{6}d_{p}^{3}$ | （24.2-2） |
| **文字式** | $\text{单颗粒体积}_{\text{【m³】}}=\dfrac{\pi}{6}\times\text{颗粒直径}_{\text{【m】}}^{3}$ |  |

（`#L77986-#L77990`。）

## 单点断言：堆积因子 β = 2/3

二维中直径 $d_p$ 的颗粒沿直径 $d_p$、深 1 m 的圆柱叠放，最多叠 $1\,\mathrm{m}/d_p$ 个，其总体积 $V_1=\frac{\pi}{6}d_p^3\cdot1\mathrm{m}/d_p$，外围包裹圆柱体积 $V_2=\frac{\pi}{4}d_p^2\cdot1\mathrm{m}$，故理论原子堆积因子（全部颗粒体积与全部注入包裹体积之比）恒为（`#L77992-#L78006`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\beta=\dfrac{V_{1}}{V_{2}}=\dfrac{\dfrac{\pi}{6}d_{p}^{3}\cdot1\,\mathrm{m}/d_{p}}{\dfrac{\pi}{4}d_{p}^{2}\cdot1\,\mathrm{m}}=\dfrac{2}{3}$ | （24.2-3） |
| **文字式** | $\text{堆积因子}=\dfrac{\text{颗粒总体积}_{\text{【m³】}}}{\text{包裹圆柱体积}_{\text{【m³】}}}=\dfrac{2}{3}$ |  |

## 与三维同质量的换算

为使 3D 与 2D 的 DEM 弹簧-阻尼模型用同一组参数（spring constant 与恢复系数），二维与三维必须注入**相同质量**的包裹（`#L78008`）：

- 三维：球形包裹 $m_{3D}=\rho_p\frac{\pi}{6}d_{3D}^3$，球形包裹内球颗粒数 $NP=m_{3D}/m_p$（`#L78010-#L78012`）。
- 二维：圆柱包裹同质量 $m_{2D}=m_{3D}$，但体积为 $V_{prcl,2D}=\frac{\pi}{4}d_{2D}^2\cdot1\mathrm{m}$；颗粒所占体积与三维相同 $V_{p,2D}=V_{p,3D}=NP\frac{\pi}{6}d_p^3$；由体积比等于 $\beta=2/3$ 得（`#L78014-#L78028`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $d_{2D}=\sqrt{\dfrac{NP\cdot d_{p}^{3}}{1\,\mathrm{m}}}=\sqrt{\dfrac{d_{3D}^{3}}{1\,\mathrm{m}}}$ | （24.2-4） |
| **文字式** | $\text{二维包裹直径}_{\text{【m】}}=\sqrt{\dfrac{\text{单包裹颗粒数}\times\text{颗粒直径}_{\text{【m】}}^{3}}{1\,\text{m}}}=\sqrt{\dfrac{\text{三维包裹直径}_{\text{【m】}}^{3}}{1\,\text{m}}}$ |  |

## 边界

- 二维中 $d_{2D}$ 被用作**碰撞范围**，与三维的 $d_{3D}$ 不同；对每种释放方法，输入值（包裹质量 $m_{3D}$ 与包裹直径 $d_{3D}$）在 2D 与 3D 中相同，而输出直径不同：2D 为 $d_{2D}$，3D 为 $d_{3D}$（`#L78030-#L78032`）。

## 相关

- [[FluentDPM-Parcel释放方法与粒子数公式]]：四种释放方法与式 24.1。
- [[FluentDPM-DEM碰撞模型-设置与限制]]：两维同质量要求所服务的 DEM 模型。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：parcel 与颗粒直径概念。
