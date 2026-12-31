---
type: concept
title: FluentDPM-恢复系数与摩擦系数-默认值与分段函数
question: Fluent DPM 中恢复系数 1.0 与 0.0 分别代表什么物理含义，default 是多少，可定义成哪些函数形式；壁面摩擦系数何时出现、默认值是多少，其 piecewise-linear 默认速度点与 piecewise-polynomial 三段区间是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.4.3–§24.4.4，说明法向/切向恢复系数 1.0 表示弹性反弹保留全部动量、0.0 表示完全不保留，默认均为常数 1.0，仅 wall 且 reflect 时可设为常数、多项式、分段线性或分段多项式（按撞击角 θv 变化）；
aliases: [coefficients of restitution, normal coefficient, tangential coefficient, friction coefficient, Discrete Phase Reflection Coefficients]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.4
    lines: "#L81066-#L81102"
related: ["[[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]", "[[FluentDPM-颗粒旋转-粗糙壁与布朗运动设置]]", "[[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]", "[[FluentDPM-注射类型与初始条件概述]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-恢复系数与摩擦系数-默认值与分段函数

> 覆盖：《Ansys Fluent User's Guide》§24.4（#L80880-#L81287）

## 恢复系数的物理含义（§24.4.3）

- 法向或切向恢复系数 **= 1.0**：颗粒反弹后保留其全部法向/切向动量（弹性碰撞）；**= 0.0**：反弹后不保留任何法向/切向动量（`#L81068`）。
- 两恢复系数**默认均为常数 1.0**（保留全部动量）（`#L81072`）。
- 对 **reflect** 类型壁面可指定非恒定恢复系数（随撞击角 $\theta_v$ 变化，见 Theory Guide "Particle Reflection at Wall"）（`#L81070`）；仅 wall 边界可修改（`#L81064`）。
- 在 Wall 对话框 DPM 页的 Discrete Phase Reflection Coefficients 下，Normal 与 Tangent 系数可各选 **constant、polynomial、piecewise-linear、piecewise-polynomial** 函数（函数对话框与温度相关物性所用相同）；所施加的壁面传热模型假定液体与壁面接触（`#L81074`）。

## 摩擦系数（§24.4.4）

- **可用条件**：至少一条注射启用了颗粒旋转（Set Injection Properties → Physical Models → Enable Rotation）时，可为 **reflect** 类型壁面 zone 指定摩擦系数，可设为常数、多项式、分段线性或分段多项式（`#L81080`）。
- **默认常数**：**0.2**（`#L81082`）。
- 对分段线性与分段多项式 profile，摩擦系数按**相对切向速度**（颗粒相对壁面）计算，默认输入由摩擦碰撞定律导出（Theory Guide "The Friction Collision Law"）（`#L81082`）。

### 分段线性默认点（相对切向速度）

| 点 | 速度 |
|:--|:--|
| Point 1 | 0 m/s |
| Point 2 | 1 m/s |
| Point 3 | 10 m/s |
| Point 4 | 210 m/s |

（`#L81084-#L81092`。）

### 分段多项式默认区间

| 区间 | 函数 |
|:--|:--|
| 0–1 m/s | 二次函数 |
| 1–10 m/s | 常数 |
| 10–210 m/s | 线性函数 |

（`#L81094-#L81100`。）

## 相关

- [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]：reflect 类型与默认值。
- [[FluentDPM-颗粒旋转-粗糙壁与布朗运动设置]]：旋转模型与摩擦。
- [[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]：壁面 DPM 页其他选项。
