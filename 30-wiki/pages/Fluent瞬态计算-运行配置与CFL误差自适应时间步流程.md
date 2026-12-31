---
type: concept
title: Fluent瞬态计算-运行配置与CFL误差自适应时间步流程
question: 在 Fluent 中做瞬态计算要按什么顺序开启和设置，自适应时间步的 CFL-Based 与 Error-Based 两种方法各有哪些参数、默认值和不可用范围？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.13–§36.13.3，瞬态计算顺序为 General 勾 Transient、定义模型与边界、在 Solution Methods 选压力-速度耦合与 Transient Formulation、在 Run Calculation 给步长类参数；
aliases: [Time-Dependent Calculations, CFL-Based Time Stepping, Error-Based Time Stepping, 瞬态运行参数, PISO, 自适应时间步]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.13
    lines: "#L105340-#L106147"
  - book: Ansys Fluent User's Guide
    section: §36.13.1
    lines: "#L105384-#L105739"
  - book: Ansys Fluent User's Guide
    section: §36.13.2
    lines: "#L105740-#L105847"
  - book: Ansys Fluent User's Guide
    section: §36.13.2.1
    lines: "#L105752-#L105757"
  - book: Ansys Fluent User's Guide
    section: §36.13.2.2
    lines: "#L105758-#L105847"
  - book: Ansys Fluent User's Guide
    section: §36.13.3
    lines: "#L105848-#L105897"
  - book: Ansys Fluent User's Guide
    section: §36.13.3.1
    lines: "#L105858-#L105865"
  - book: Ansys Fluent User's Guide
    section: §36.13.3.2
    lines: "#L105866-#L105897"
related: ["[[Fluent多相自适应时间步长-物理约束公式体系]]", "[[Fluent瞬态统计与通量报告口径]]", "[[Fluent运行时DFT-单频与频带口径]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent非迭代时间推进NITA的设置与兼容性]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent瞬态计算-运行配置与CFL/误差自适应时间步流程

## 目标与前提

瞬态（time-dependent）计算用于涡脱落/时间周期流、可压缩充放气、瞬态导热、瞬态化学混合与反应；也可用于求解趋于不稳定的稳态问题（如 Rayleigh 数接近转捩的自然对流），通过时间推进达到稳态（§36.13，`#L105340-#L105383`）。前提是已确定时间尺度与所需精度档（Transient Formulation）。

## 有序步骤

1. **开启瞬态**：General 任务页勾选 **Transient**（`#L105388-#L105390`）。
2. **定义模型与边界条件**：含用 UDF 定义的随时间变化边界条件（`#L105392-#L105394`）。
3. **Solution Methods 任务页**（`#L105396-#L105440`）：
   - 压力基：Scheme 下拉选 **PISO**（瞬态压力修正）；若用 LES 且时间步很小，PISO 可能过于昂贵 → 推荐 SIMPLE 或 SIMPLEC；若时间步大或网格质量差 → 推荐 Coupled。
   - 选择 **Transient Formulation**（如 First Order Implicit）。
4. **Run Calculation 任务页**：给出时间步长、时间步数、每步最大迭代等输入（§36.13.1.1，`#L105732` 起）；时间推进类型 Type 可选 Fixed 或 Adaptive。
5. **若选 Adaptive**：Method 选 **CFL-Based** 或 **Error-Based**，按下方参数表设置；CFL-Based 的高级选项可由 TUI `solve/set/transient-controls/cfl-based-time-stepping-advanced-options` 设置（`#L105788-#L105790`）。

## 两种自适应方法的参数与判据

| 项目 | CFL-Based | Error-Based |
|---|---|---|
| 可用范围 | 仅压力基与密度基隐式；不可用于密度基显式、多相流、缸内动网格、声学模型、结构模型；用 `solve/set/secondorder-time-options` 或开启动网格选固定时间步二阶隐式时也不可用 | 仅压力基与密度基隐式；不可用于密度基显式、二阶时间积分、缸内动网格、Euler-Euler 多相（Eulerian 启用隐式体积分数除外） |
| 原理 | $\Delta t$ 与 Courant 数成正比；默认只计对流速度（低速不可压合适）；对每单元算 $\Delta t$ 并默认取最小值 | 预测-校正：每步先用显式（一阶非定常为 forward Euler）预测，再以隐式非定常非线性迭代校正；预测与校正解之差的范数作为截断误差度量，与容差比较后增减 $\Delta t$；误差仍超容差时在 5 次尝试内满足，用完 5 次也进入下一步；可回退当前迭代用更小 $\Delta t$ 重算 |
| 关键参数 | Courant Number：$\Delta t$ 与流体穿过控制体特征时间之比；对流主导/波传播建议接近 1；增大→$\Delta t$ 大、更快但可能损害收敛/稳定/精度。TUI 高级选项：minimum CFL（默认，取全域最小）或 averaged CFL；CFL 类型 [1]Convective（默认，式 36.3）、[2]Convective-Diffusive（粘性主导低速，式 36.4）、[3]Acoustic（用声速，超声速可压缩且粘性不重要，式 36.5）、[4]Flow（声学+对流+粘性组合，式 36.6–36.8，较不激进） | Error Tolerance：截断误差阈值；增大→$\Delta t$ 大、精度降；减小→$\Delta t$ 小、精度升、耗时增；多数情况默认 **0.01** 可接受 |
| Initial Time Step Size | 用于首步及随后 Number of Fixed Time Steps 指定的步数；须在 min/max 之间；取使初始 Courant 数接近 1 或指定值（取较小者）；若初始化的是曾用自适应时间步算过的算例，Fluent 用 case 文件保存的时间步 | 同左 |
| Min/Max Step Change Factor | 变化因子 = 当前步/前一步；限制每一步的 $\Delta t$ 变化幅度，抑制高频噪声；建议 min 0.5–0.75、max 1.2–2；默认 **0.5 与 2** | $f$ = 指定截断误差容差/计算截断误差：$1<f<f_{max}$ → $\Delta t$ 增至满足容差；$1<f_{max}<f$ → 增加但上限 $f_{max}\Delta t_{n-1}$；$f_{min}<f<1$ → 不变；$f<f_{min}<1$ → 减小 |
| 其他注意 | 只有流动方程求解启用且为对流主导时 $\Delta t$ 才会变化；若其他时间尺度主导（表面张力、网格变形）CFL 时间步不是好选择 | 截断误差 $\propto \Delta t$，减小 $\Delta t$ 可把误差降到容差以下 |

- 原文路径与设置：Run Calculation 中选 Type=Adaptive、Method=CFL-Based/Error-Based 后出现相应参数；Adaptive Time Stepping 对话框由 Run Calculation 的 Settings... 打开（`#L105758-#L105786`、`#L105866-#L105876`）。
- 预置曲线要点：CFL-Based 默认仅用对流速；建议对流主导/波传播把 Courant 数设得接近 1；Error-Based 首步、步数占比与上表一致。

## 完成判据与边界

- 瞬态设置完成的判据是：General=Transient；压力-速度耦合与 Transient Formulation 已选；Run Calculation 已给出步长/步数或 Adaptive+Method 参数；若用统计/DFT 还需先启用数据采样（见下方相关页）。
- 不可用范围以表中"可用范围"行原文为准，二者不可混用（CFL-Based 不适用于多相流；多相自适应见 [[Fluent多相自适应时间步长-物理约束公式体系]]）。
- 瞬态统计（time mean/RMS/RMSE）见 [[Fluent瞬态统计与通量报告口径]]；运行时 DFT 见 [[Fluent运行时DFT-单频与频带口径]]。

## §36.13 子节导航

- 本节主去向页即本页：§36.13 条目的 `sources.lines` 覆盖整节 `#L105340-#L106147`（单条整段覆盖）。
- §36.13–§36.13.3：瞬态运行配置与 CFL-Based/Error-Based 自适应时间步（本页正文）。
- §36.13.4：[[Fluent多相自适应时间步长-物理约束公式体系]]（多相自适应时间步长物理约束，Eq.36.9–36.23）。
- §36.13.5：[[Fluent瞬态统计与通量报告口径]]（瞬态后处理与时间统计采样）。
- §36.13.6：[[Fluent运行时DFT-单频与频带口径]]（Runtime DFT 输入参数与输出变量口径）。

## 相关

- [[Fluent多相自适应时间步长-物理约束公式体系]]
- [[Fluent瞬态统计与通量报告口径]]
- [[Fluent运行时DFT-单频与频带口径]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent非迭代时间推进NITA的设置与兼容性]]
