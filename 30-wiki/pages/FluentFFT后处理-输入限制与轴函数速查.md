---
type: concept
title: FluentFFT后处理-输入限制与轴函数速查
question: Fluent 的 FFT 后处理接受哪些输入、可分辨的最低与最高频率是多少，X/Y 轴函数和 Ansys Sound 分析各有哪些选项？
description: 汇总 §40.12 FFT 后处理的输入格式与采样前提、频率上下限、主因子 FFT 支持点数上限、信号裁剪与分段平滑、X/Y 轴函数与倍频程表，以及 Ansys Sound 声学指标与输出文件。
aliases:
  - FFT Postprocessing
  - Fast Fourier Transform
  - Fourier Transform Dialog
  - Ansys Sound Analysis
  - Octave Band
  - FFT频带
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.12
    lines: "#L116215-#L116651"
related:
  - "[[FluentFFT-单边谱的PSD与Magnitude定义]]"
  - "[[FluentFFT-窗函数只修改两端各八分之一数据]]"
  - "[[Fluent声学源FFT变量与谱场导出参数速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFFT后处理-输入限制与轴函数速查

> 覆盖：《Ansys Fluent User's Guide》§40.12（#L116215-#L116651）。页型：P-04 查表页。

## 查询对象与口径

本页按入口、输入限制、信号预处理、X/Y 轴函数、倍频程表、输出与 Ansys Sound 分析汇总 FFT 后处理；PSD/Magnitude 公式与窗函数公式见同组 P-01 页。

## 入口与用途（§40.12，#L116215-#L116227）

- 用途：从瞬态数据提取频谱特征，例如阻力时间历程的主涡脱落频率、表面测点静压谱、脉动速度的湍动能谱。
- 入口：Results→Plots→FFT→Set Up...，打开 Fourier Transform 对话框；Plot/Modify Input Signal 对话框用于输入信号定制与窗选择。

## 输入限制（§40.12.1，#L116229-#L116241）

| 项目 | 规定 |
|---|---|
| 可读输入文件 | Ansys Fluent report file、monitor、x-y file、Kirchhoff 模型信号（*.ark）、Ffowcs Williams and Hawkings 模型信号（*.ard） |
| 采样前提 | 等间隔采样、按时间递增连续 |
| 最低可分辨频率 | $1/t$，$t$ 为总采样时间；低于此频率的成分会混叠到更高频率 |
| 最高可分辨频率 | $1/(2\Delta t)$，$\Delta t$ 为采样间隔（时间步） |

## 主因子 FFT 与点数（§40.12.3，#L116277-#L116327）

- 离散傅里叶对为式（40.8）（40.9）；Fluent 采用主因子（prime-factor）FFT，不要求点数为 2 的幂。
- 支持点数上限 720720 = 5×7×9×11×13×16；所有支持点数见原书 Table 40.2（#L116297-#L116327）。
- 变换前 Fluent 按主因子确定不超过样本数的最大可用点数，**多余数据被丢弃**（#L116295）。

## 输入信号定制（§40.12.4.2，#L116360-#L116403）

| 功能 | 口径 |
|---|---|
| Signal Statistics | 显示 Min、Max、Mean、Variance、总 Number of Samples、Min Frequency（#L116390-#L116393） |
| Clip to Range | 指定 X Axis Range 的 Min/Max 截取信号（#L116374-#L116381） |
| Subtract Mean Value | 从输入信号减去均值（#L116374-#L116381） |
| Set Defaults | 恢复默认：Min/Max 回原值、关闭 Clip to Range、关闭分段等（#L116374-#L116381、#L116400-#L116403） |
| Plot Title / X、Y Axis Label | 自定义标题与轴标签（#L116394-#L116399） |

### 分段平滑（§40.12.4.2.2，#L116382-#L116389）

- 目的：长宽带噪声谱有伪波动，将信号分成重叠段分别 FFT 后对 **Fourier 幅值的平方**取算术平均（守恒能量），代价是频率分辨率变粗。
- Segment Control：Control Method 选 Samples（填每段样本数）或 Frequency（填 Frequency Resolution Δf，段长=1/Δf）；最终段长由 Fluent 按最大支持样本数选定；Console 显示实际信号长度与段数。
- Overlap：相邻段重叠量；用窗时建议 ≥0.125，一般推荐 0.5；hop size 为相邻段起始样本间隔，最小 1；Console 显示实际段数与 hop size。

## Y 轴函数（§40.12.4.3.1，#L116410-#L116485）

| Y Axis Function | 定义/口径 | 可选条件 |
|---|---|---|
| Power Spectral Density | 式（40.10）—（40.12）；详细谱单位 信号²/频率，倍频程带单位 信号² | 全部 |
| Magnitude | 式（40.13）（40.14）；$A(f_0)$ 为信号均值 | 全部 |
| Sound Pressure Level (dB) | 式（40.15），$p_{\mathrm{ref}}$ 默认 2×10⁻⁵ Pa | 启用 Acoustics Analysis |
| Sound Amplitude (dB) | 式（40.16） | 启用 Acoustics Analysis |
| A-Weighted, Sound Pressure Level (dB A) | A 计权，拟人耳响应；适用于 <55 phons，最常用 | 仅 Octave/1/3-Octave Band + 声学开启 |
| B-Weighted, Sound Pressure Level (dB B) | 55–85 phons，少用 | 同上 |
| C-Weighted, Sound Pressure Level (dB C) | >85 phons，常用于交通等高强度噪声 | 同上 |

## X 轴函数（§40.12.4.3.2，#L116486-#L116521）

| X Axis Function | 定义 |
|---|---|
| Frequency (Hz) | $f_n=n/(N\Delta t)$，n=0..N/2（式 40.17） |
| Strouhal Number | $St_n=f_n L_{\mathrm{ref}}/U_{\mathrm{ref}}$（式 40.18），L_ref、U_ref 取 Reference Values |
| Fourier Mode | 式（40.8）/（40.9）中的指数项序号 n |
| Octave Band (Hz) | 可听阈内离散倍频程带，每带宽度为前一带两倍（表 40.3） |
| 1/3-Octave Band (Hz) | 1/3 倍频程带 | 

- 前三种为详细谱（全部分辨的傅里叶模态）；后两种仅在启用 Acoustics Analysis 时可用（#L116488）。

### Table 40.3 倍频程频率与计权（#L116522-#L116536）

| Lower (Hz) | Center (Hz) | Upper (Hz) | dB A | dB B | dB C |
|---:|---:|---:|---:|---:|---:|
| 11 | 16 | 22 | -56.7 | -28.5 | -8.5 |
| 22 | 31.5 | 45 | -39.4 | -17.1 | -3.0 |
| 45 | 63 | 90 | -26.2 | -9.3 | -0.8 |
| 90 | 125 | 180 | -16.1 | -4.2 | -0.2 |
| 180 | 250 | 355 | -8.6 | -1.3 | 0.0 |
| 355 | 500 | 710 | -3.2 | -0.3 | 0.0 |
| 710 | 1000 | 1400 | 0.0 | 0.0 | 0.0 |
| 1400 | 2000 | 2800 | 1.2 | -0.1 | -0.2 |
| 2800 | 4000 | 5600 | 1.0 | -0.7 | -0.8 |
| 5600 | 8000 | 11200 | -1.1 | -2.9 | -3.0 |
| 11200 | 16000 | 22400 | -6.6 | -8.4 | -8.5 |

## 输出与书写（§40.12.4.3.3，#L116542-#L116546）

- 选 Write FFT to File→点击 Write FFT 选文件与位置写出 FFT 数据。
- 若启用 Acoustics Analysis，此时 Console 还会输出整体声压级（dB，按 Reference Acoustic Pressure）。
- 外观：Curves...；轴：Axes...；默认 Window=None，可在 Plot/Modify Input Signal 对话框改窗（§40.12.4.3.4，#L116548-#L116551）；X/Y Axis Label 默认随所选函数自动命名（§40.12.4.3.5）。

## Ansys Sound Analysis（§40.12.4.4，#L116556-#L116650）

### 步骤

1. Fourier Transform 对话框点 Ansys Sound Analysis...。
2. 选输入类型：Pressure Signal（time vs pressure 两列，通常 *.fmd）或 Spectrum（FFT 输出文件，frequency vs PSD 两列）。
3. 可选勾选 Apply Frequency Response Filters (FRFs)，点 Load Input File... 选输入、Load FRF Files... 选 FRF。
4. 建接收器：Filter to Receiver(s)（每个输入+对应 FRF 生成一个接收器）；Compose to Single Receiver（合并为一个）。多输入时 FRF 列表顺序必须与输入列表对应，可用 Up/Down 调整；接收器 Name 用作 WAV 文件名。
5. Options 中设 Sound Duration。
6. Print Acoustic Indicators 把声学指标打印到 Console。
7. 勾选 Generate Files：WAV (Sound Data)、Out Pressure Signal、Acoustic Indicators；点击 Write 只写已勾选接收器。

### 声学指标

| 指标 | 范围/定义 |
|---|---|
| Loudness（ISO 532B） | −20/+140 phones；sone 加倍=响度加倍；声级加 10 phones 对应 sone 加倍 |
| Sound Level | −20/+200 dB SPL；等效连续声级，信号随时间的平均能量 |
| Sound Level A-weighted | −20/+200 dBA SPL；按 A 计权的声级 |
| Sharpness（DIN 45692） | 0/10 acum；1 acum = 1 kHz、60 dB SPL 的一个 Bark 窄带噪声的锐度 |
| Tonality（DIN 45681） | 0/100 dB；含 Mean difference DL（dB）、Tonal Adjustment（dB）、Tonal adjustment Kt（dB，基于 DIN 45681:2005-03） |
| Articulation Index（ANSI S3.5-1969） | 0=语音不可懂；原书上限数字缺印（"to (speech perfectly clear)"） |

- **重复计算波动**：除 Loudness 外，打印的其余指标值在重复计算时可能略有变化，原因是所用 IFFT 以随机相位生成声音后再计算指标；原书强调差异很小（#L116630-#L116632）。

### 输出文件

- 每个接收器一次 Write 生成两个 WAV：**32-bit** 文件保存样本真实物理值，但部分播放器不支持（可能播放失真）；**16-bit** 适合通用播放器及演示。两者在 Ansys Sound SAS 中都完全支持（32-bit 动态范围与精度更高）。
- Out Pressure Signal 可再读入 Ansys Sound；Acoustic Indicators 是含声级、频率等的指标报告。
- Launch Ansys Sound 以所选接收器和 Sound Duration 启动 Ansys Sound: Analysis and Specification。

## 相关

- [[FluentFFT-单边谱的PSD与Magnitude定义]]
- [[FluentFFT-窗函数只修改两端各八分之一数据]]
- [[Fluent声学源FFT变量与谱场导出参数速查]]
