---
type: concept
title: Fluent运行时DFT-单频与频带口径
question: Fluent 的 Runtime DFT 在什么求解器和时间步条件下可用，单频（single tone）与频带（frequency band）各输出什么量，采样时长与频率为何会被自动调整？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.13.6，Runtime DFT 作为时间统计的区域采样实现，对瞬态求解器任何已有场变量可用；但密度基显式瞬态格式不可用，且要求恒定时间步；单频输出幅值与相位（弧度 [−π,π]），频带只输出幅值=sqrt(频带内各谐波幅值平方和)；
aliases: [Runtime DFT, 运行时DFT, DFT 采样, 单频, 频带, inverse DFT animation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.13.6
    lines: "#L106086-#L106147"
related: ["[[Fluent非线性瞬态统计量不是真实统计]]", "[[Fluent多相自适应时间步长-物理约束公式体系]]", "[[Fluent残差定义与收敛判据]]", "[[Ansys Fluent User's Guide]]", "[[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent运行时DFT-单频与频带口径

## 单点断言

Runtime DFT 在瞬态求解中把选定场变量的 Fourier 幅值/相位随空间分布累积下来（用于后处理及可选 Inverse DFT 滤波动画）；**单频（single tone）数据集输出幅值与相位两个场变量（相位单位弧度，范围 [−π,π]），频带（frequency band）数据集只输出幅值场变量，等于频带内各谐波幅值平方和开根号（√band power）**；对非周期信号默认乘 Hanning 窗，校正因子为：单频幅值保持因子 2、频带能量保持因子 √(8/3)（§36.13.6，`#L106088-#L106100`；§36.13.6.1，`#L106110-#L106122`；§36.13.6.3，`#L106142-#L106147`）。

## 依据

- **定位与入口**（`#L106086-#L106096`）：对瞬态、任意已有场变量可用；实现为带 DFT 选项的 zone-specific 时间统计采样；入口 Solution → Run Calculation → Sampling Options (Zone Selection)...；每个数据集 = 一个选定区域集合内、一个量、在一个频带或一个单频上的 DFT 数据；同时选多个量且 DFT 选项相同时每个量各得一个数据集。可选 beta 功能 Inverse DFT 动画，见 beta 手册 "Creating Animations Using Inverse DFT"。
- **限制**（`#L106104-#L106108`）：① 密度基求解器 + 显式瞬态格式不可用；② 需要恒定时间步；③ DFT 数据集必须在指定时间步长之后创建（参数依赖时间步）；若数据集定义后又改时间步，计算过程中该数据集被移除。
- **窗函数与校正**（§36.13.6.1，`#L106112-#L106122`）：基本数学式见 FFT 小节式 40.8、40.9；非周期信号用标准 Hanning 窗，与 Fluent FFT 工具的 "tapered" 修改不同（该工具用它修改信号）；开 Hanning 窗后对累积 Fourier 幅值的校正因子：单频采用 **2**（幅值保持，amplitude-preserving factor），频带采用 **√(8/3)**（能量保持，energy-preserving factor）。
- **输入参数口径**（§36.13.6.2，`#L106124-#L106140`）：
  - 频带：给定 **Frequency Resolution（Hz）或 Sampling Timesteps 数量之一**，其余自动计算；
  - 约束：sampling duration = 频率分辨率的倒数，必须是时间步长的整数倍 → 用户频率分辨率被自动调到最接近的可实现值；频带的最小与最大频率必须是频率分辨率的整数倍 → 自动调到最接近的整数倍；
  - 单频：给定 **tone Frequency 与 Number of Periods**；采样时长由周期（频率倒数）计算并调到最接近的时间步长整数倍，同时保持采样周期数不变来调整 tone frequency → 周期数越高，对用户输入频率的调整越小。
- 公式口径：$\text{band power}=\sum_{\text{频带内谐波}}|X_k|^2$，频带幅值 $=\sqrt{\text{band power}}$；单频相位在 $[-\pi,\pi]$ rad（`#L106142-#L106147`）。

## 判据 / 操作

| 目的 | 选择 | 输出 |
|---|---|---|
| 关心某单一频率的幅值与相位 | Single Tone：填 Tone Frequency（Hz）与 Number of Periods | 幅值场 + 相位场（rad） |
| 关心一段时间内频带的能量/幅值 | Frequency Band：填 Frequency Resolution（Hz）或 Sampling Timesteps 数量 | 幅值场（= √频带功率） |
| 做滤波动画 | 在 beta 下用 Inverse DFT 创建动画 | — |
| 密度基显式瞬态 / 变时间步 | 不可用 / 不满足要求（需恒定时间步） | — |

## 适用范围与边界

- 任何已有场变量可作为 DFT 量；是 zone-specific 时间统计的一部分（`#L106088`）。
- 不支持密度基显式瞬态格式；需恒定时间步；改时间步后数据集被移除（`#L106104-#L106108`）。
- 频率会自动调整：不能靠输入任意频率强行实现任意非整数倍采样周期（`#L106124-#L106140`）。
- 原文提及的 "Phase in radians" 范围 [−π, π]；对具体窗函数推导公式以原文式 40.8/40.9 与 §36.13.6.1 为准（`#L106112`）。

## 相关

- [[Fluent非线性瞬态统计量不是真实统计]]
- [[Fluent多相自适应时间步长-物理约束公式体系]]
- [[Fluent残差定义与收敛判据]]
- [[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]
