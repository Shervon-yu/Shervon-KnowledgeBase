---
type: concept
title: Fluent多相自适应时间步长-物理约束公式体系
question: Fluent 多相自适应时间步（Multiphase-Specific Time Stepping）的全局时间步如何由对流、粘性、重力、表面张力、声学与网格运动时间尺度取最小确定，Global Courant Number 默认多少、推荐范围是多少？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.13.4，多相特定时间步长在显式/隐式体积分数多相模型中可用（湿蒸汽、in-cylinder 动网格、声学与结构模型除外）；默认按通量型对流 Courant 时间尺度取 Δt_global=C_global·Δt_conv,flux；
aliases: [Multiphase-Specific Time Stepping, 多相时间步, 多相自适应时间步长, Global Courant Number, 流体体积分数时间步]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.13.4
    lines: "#L105898-#L106085"
related: ["[[Fluent非线性瞬态统计量不是真实统计]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Ansys Fluent User's Guide]]", "[[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相自适应时间步长-物理约束公式体系

## 单点断言

多相特定时间步长（Multiphase-Specific Time Stepping）默认以通量型对流 Courant 时间尺度决定全局时间步：$\Delta t_{global}=C_{global}\Delta t_{conv,flux}$；加入物理与网格运动约束后，取物理约束时间步与网格运动时间步的较小者：$\Delta t_{global}=\min(\Delta t_{physical},\Delta t_{mesh})$，其中 $\Delta t_{physical}=C_{global}\min(\Delta t_{conv,aggregate},\Delta t_{visc},\Delta t_{grav},\Delta t_{acoustic},\Delta t_{surf})$。**Global Courant Number 默认 2**；推荐：显式体积分数格式瞬态精确解取 2、时间平均解可更高但 ≤5；隐式格式瞬态精确解取 2（一阶时间格式）或最高 5（二阶时间格式），时间平均可到 20（§36.13.4，`#L105898-#L106085`）。

## 依据：公式体系（§36.13.4.1–§36.13.4.2）

### 无物理约束与动网格约束时

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t_{conv,flux}=\dfrac{Vol}{\sum_{f}F_{conv}}$ | （36-1） |
| **文字式** | $\Delta t_{\text{通量型对流}}=\dfrac{\text{单元体积}}{\sum_{f}\text{流出通量}_{f}}$ |  |
| **符号式** | $\Delta t_{global}=C_{global}\,\Delta t_{conv,flux}$ | （36-2） |
| **文字式** | $\Delta t_{\text{全局}}=C_{\text{全局}}\times\Delta t_{\text{通量型对流}}$ |  |

式(36-1)(36-2) 对应原文式 36.9、36.10；$F_{conv}$ 为通过单元面的流出通量之和，$Vol$ 为该单元体积（`#L105906-#L105912`）。

### 含物理约束与动网格约束时

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t_{visc}=\dfrac{0.5}{\nu_{max}\left(\dfrac{1}{\Delta S_{avg}^{2}}\right)}$ | （36-3） |
| **文字式** | $\Delta t_{\text{粘性}}=\dfrac{0.5}{\nu_{\text{最大}}\times\left(\dfrac{1}{\Delta S_{\text{平均}}^{2}}\right)}$ |  |
| **符号式** | $\Delta t_{grav}=\sqrt{\dfrac{g}{\Delta s_g}}$ | （36-4） |
| **文字式** | $\Delta t_{\text{重力}}=\sqrt{\dfrac{\text{重力加速度}}{\Delta s_{\text{重力网格尺度}}}}$ |  |
| **符号式** | $\Delta t_{surf}=C_{surf}\sqrt{\dfrac{\rho_{avg}\Delta s_{avg}^{3}}{2\pi\sigma}}$ | （36-5） |
| **文字式** | $\Delta t_{\text{表面张力}}=C_{\text{表面张力}}\sqrt{\dfrac{\text{平均密度}\times\Delta s_{\text{平均网格尺度}}^{3}}{2\pi\times\text{表面张力系数}}}$ |  |
| **符号式** | $\Delta t_{acoustic}=\dfrac{\Delta s_{avg}}{c}$ | （36-6） |
| **文字式** | $\Delta t_{\text{声学}}=\dfrac{\Delta s_{\text{平均网格尺度}}}{\text{声速}}$ |  |

式(36-3)–(36-6) 对应原文式 36.13–36.16；$C_{surf}$ 为表面张力时间尺度系数，$\sigma$ 为表面张力系数，$\nu_{max}$ 为最大运动粘度，$\Delta S_{avg}$ 为平均网格尺度（`#L105916-#L105936`）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t_{conv,aggregate}=\dfrac{1}{2}\left(\overline{\Delta t}_{conv,flux}+\Delta t_{conv,vel}\right)$ | （36-7） |
| **文字式** | $\Delta t_{\text{对流聚合}}=\dfrac{1}{2}\times\left(\overline{\Delta t}_{\text{通量型对流}}+\Delta t_{\text{速度型对流}}\right)$ |  |
| **符号式** | $\Delta t_{physical}=C_{global}\min\left(\Delta t_{conv,aggregate},\ \Delta t_{visc},\ \Delta t_{grav},\ \Delta t_{acoustic},\ \Delta t_{surf}\right)$ | （36-8） |
| **文字式** | $\Delta t_{\text{物理}}=C_{\text{全局}}\times\min\left(\Delta t_{\text{对流聚合}},\ \Delta t_{\text{粘性}},\ \Delta t_{\text{重力}},\ \Delta t_{\text{声学}},\ \Delta t_{\text{表面张力}}\right)$ |  |
| **符号式** | $\Delta t_{global}=\min\left(\Delta t_{physical},\ \Delta t_{mesh}\right)$ | （36-9） |
| **文字式** | $\Delta t_{\text{全局}}=\min\left(\Delta t_{\text{物理}},\ \Delta t_{\text{网格}}\right)$ |  |

式(36-7)(36-8)(36-9) 对应原文式 36.19、36.21、36.23。$\overline{\Delta t}_{conv,flux}$ 是通量型对流时间步按"单元及其面连通邻居"的体积平均；$\Delta t_{conv,vel}=\dfrac{\Delta s_n}{V_f}$（式 36.12）为速度型对流时间步，$\Delta t_{mesh}=\dfrac{Vol}{\sum_{f}F_{mesh}}$（式 36.17）、$\Delta t_{mesh,vel}=\dfrac{\Delta s_v}{V_{mesh}}$（式 36.18）、$\Delta t_{mesh,aggregate}=\dfrac{1}{2}\left(\overline{\Delta t}_{mesh,flux}+\Delta t_{mesh,vel}\right)$（式 36.20）、$\Delta t_{mesh}=C_{mesh}\Delta t_{mesh,aggregate}$（式 36.22）（`#L105918-#L105952`）。

## 判据与参数取值

- **适用模型**：所有采用隐式或显式体积分数格式的多相模型，**湿蒸汽（wet steam）除外**；不支持 in-cylinder 动网格、声学模型、结构模型（`#L105900`）。
- **默认依据**：默认由对流（Courant）时间尺度决定，取决于界面单元网格密度与速度；若其他时间尺度（表面张力、网格变形）控制物理，Courant 型时间尺度并非好选择（`#L105900`）。
- **Global Courant Number 含义**：时间步与流体穿过控制体特征时间之比；通量型定义下为单元体积除以离开单元的流出通量之和（单元排空时间），取界面处最小者作为特征通过时间；默认 2 即 Δt≈2×特征通过时间（`#L106014-#L106024`）。
- **推荐取值**（`#L106026-#L106034`）：见单点断言。
- **初始时间步**：必须介于 min 与 max 时间步之间；取使初始 Global Courant 接近 1 或指定值（取较低者）以利启动；对已初始化的自适应算例，Fluent 使用 case 文件中保存的 Δt（`#L106036`）。
- **自适应时间步控制**（Adaptive Time Stepping 对话框，`#L106044-#L106052`）：Minimum/Maximum Step Change Factor（当前步/上一步的 Δt 之比）限制每步变化幅度；推荐最小 0.5–0.8、最大 1.2–1.5；默认 0.8 与 1.2。
- **可选约束**：Moving Mesh CFL Constraint（仅 VOF）启用后调 Moving Mesh Courant Number（默认 1；仅 Frame Motion、Mesh Motion 或 Dynamic Mesh 下可用）；Physics Based Constraint（仅 VOF）把粘性、声学、重力、表面张力等纳入估计（`#L106056-#L106085`）。
- **有效全局 Courant 数**：控制台以 Effective Global Courant Number 打印 $C_{global,eff}=C_{global}\Delta t_{global,eff}/\Delta t_{global}$，其中 $\Delta t_{global,eff}$ 受 $\Delta t_{old}f_{min}<\Delta t_{global,eff}<\Delta t_{old}f_{max}$ 与 $\Delta t_{min}<\Delta t_{global,eff}<\Delta t_{max}$ 约束（`#L105994-#L106010`）。

## 适用范围与边界

- 多相特定时间步长是 Adaptive Time Stepping 的 Multiphase-Specific Method，在 Run Calculation 任务页的 Adaptive Type 与 Multiphase-Specific Method 中选择后生效（`#L106012`）。
- 动网格约束仅 VOF 模型有（`#L106076-#L106080`）。
- 原文各公式的系数（$C_{surf}$、$\Delta s_g$ 等）取值未在本节列出，需查 Theory Guide 相应条目；本页不补猜。

## 相关

- [[Fluent非线性瞬态统计量不是真实统计]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]
