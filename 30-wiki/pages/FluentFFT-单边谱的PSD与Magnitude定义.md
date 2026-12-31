---
type: concept
title: FluentFFT-单边谱的PSD与Magnitude定义
question: Fluent FFT 输出的单边谱中 Power Spectral Density、Magnitude 与声压级/声幅值级各按什么公式定义？
description: 给出 Fluent FFT 单边谱的 PSD（E/Δf）、倍频程带 PSD（ΣE）、Magnitude 与倍频程带幅值，以及声压级、声幅值级的对数和参考声压口径。
aliases:
  - Power Spectral Density
  - PSD
  - FFT Magnitude
  - Sound Pressure Level
  - Sound Amplitude
  - 单边谱
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.12.4.3.1
    lines: "#L116404-#L116485"
related:
  - "[[FluentFFT后处理-输入限制与轴函数速查]]"
  - "[[FluentFFT-窗函数只修改两端各八分之一数据]]"
  - "[[Fluent声学源FFT的SPL为表面压力级不是声压级]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFFT-单边谱的PSD与Magnitude定义

> 覆盖：《Ansys Fluent User's Guide》§40.12.4.3.1（#L116404-#L116485）。页型：P-01 断言页。

## 断言

**Fluent FFT 的全部输出都是正频率范围内的单边谱**；功率谱密度按 $PSD(f_n)=E(f_n)/\Delta f$ 定义，谱幅值 $A(f_n)$ 在 $n=0$ 与 $N/2$ 取 $|\hat{\phi}_n|$、其余模态取 $2|\hat{\phi}_n|$（§40.12.4.3.1，#L116406-#L116446）。

## 公式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $PSD\left(f_{n}\right)=E\left(f_{n}\right)/\Delta f\qquad n=1,2,\ldots,N/2$ | （40.12-1） |
| **文字式** | $\text{功率谱密度}\left(\text{频率}_{n}\right)=\text{傅里叶模态功率}\left(\text{频率}_{n}\right)/\text{频率步长}\qquad n=1,2,\ldots,\text{样本数}/2$ |  |
| **符号式** | $E\left(f_{n}\right)=\begin{cases}0.5\left(2\left|\hat{\phi}_{n}\right|\right)^{2} & n=1,2,\ldots,N/2-1\\ \left|\hat{\phi}_{n}\right|^{2} & n=N/2\end{cases}$ | （40.12-2） |
| **文字式** | $\text{傅里叶模态功率}\left(\text{频率}_{n}\right)=\begin{cases}0.5\left(2\left|\text{傅里叶系数}_{n}\right|\right)^{2} & n=1,2,\ldots,\text{样本数}/2-1\\ \left|\text{傅里叶系数}_{n}\right|^{2} & n=\text{样本数}/2\end{cases}$ |  |
| **符号式** | $PSD\left(f_{\mathrm{band}}\right)=\sum E\left(f_{n}\right)$ | （40.12-3） |
| **文字式** | $\text{功率谱密度}\left(\text{频带}\right)=\sum\text{傅里叶模态功率}\left(\text{频率}_{n}\right)$ |  |
| **符号式** | $A\left(f_{n}\right)=\begin{cases}\left|\hat{\phi}_{n}\right| & n=0,N/2\\ 2\left|\hat{\phi}_{n}\right| & n=1,2,\ldots,N/2-1\end{cases}$ | （40.12-4） |
| **文字式** | $\text{幅值}\left(\text{频率}_{n}\right)=\begin{cases}\left|\text{傅里叶系数}_{n}\right| & n=0,\text{样本数}/2\\ 2\left|\text{傅里叶系数}_{n}\right| & n=1,2,\ldots,\text{样本数}/2-1\end{cases}$ |  |
| **符号式** | $A\left(f_{\mathrm{band}}\right)=\sqrt{2\,PSD\left(f_{\mathrm{band}}\right)}$ | （40.12-5） |
| **文字式** | $\text{幅值}\left(\text{频带}\right)=\sqrt{2\times\text{功率谱密度}\left(\text{频带}\right)}$ |  |
| **符号式** | $L_{\mathrm{sp}}=10\log\dfrac{PSD}{p_{\mathrm{ref}}^{2}}$ | （40.12-6） |
| **文字式** | $\text{声压级}=\text{10}\log\dfrac{\text{功率谱密度}}{\text{参考声压}^{2}}$ |  |
| **符号式** | $A_{\mathrm{sp}}=10\log\dfrac{A}{p_{\mathrm{ref}}}$ | （40.12-7） |
| **文字式** | $\text{声幅值级}=\text{10}\log\dfrac{\text{幅值}}{\text{参考声压}}$ |  |

## 符号与单位口径

- $f_n$：第 $n$ 个离散频率；$\Delta f$：离散谱的频率步长；$n=1,\ldots,N/2$；$N$ 为 FFT 所用数据点数（Fluent 中恒为偶数）；$\hat{\phi}_n$ 为离散傅里叶系数（§40.12.3 式 40.9）。
- 定义均按 $n\le N/2$ 给出，且已包含复共轭对两个元素的贡献（即负频率侧的 $N-n$ 分量），因此是单边谱（§40.12.4.3.1，#L116414）。
- **PSD 单位随 X 轴函数变化**：X 轴取 Frequency、Strouhal Number 或 Fourier Mode 时，PSD 单位为“信号幅值平方/频率”（如 Pa²/Hz）；X 轴取 Octave Band 或 1/3-Octave Band 时，式（40.12-3）对带内全部傅里叶模态求和，PSD 单位为“信号幅值平方”（如 Pa²）（#L116418-#L116432）。
- **Magnitude 的 $n=0$ 分量** $A(f_0)$ 是信号均值（#L116440）。
- 式（40.12-6）为声压级 $L_{\mathrm{sp}}$（dB），要求采样量为压力（静压或声压）。$p_{\mathrm{ref}}$ 为参考声压，默认 $2\times10^{-5}$ Pa，可在 FW-H 声学设置中修改（#L116448-#L116456）。
- 式（40.12-7）为声幅值级 $A_{\mathrm{sp}}$（dB），是压力信号幅值的对数换算。**原书式（40.16）即写作 $10\log(A/p_{\mathrm{ref}})$，此处按原文转录，不代为补平方**（#L116458-#L116464）。
- 式（40.12-1）—（40.12-7）依次对应原书式（40.10）—（40.16）。dB 相关函数仅在启用 Acoustics Analysis 后可用（#L116412）。

## 选项对应

- Y Axis Function：Power Spectral Density → 式（40.12-1）~（40.12-3）；Magnitude → 式（40.12-4）~（40.12-5）；Sound Pressure Level (dB) → 式（40.12-6）；Sound Amplitude (dB) → 式（40.12-7）；A/B/C-Weighted, Sound Pressure Level → 仅倍频程或 1/3 倍频程带可用（#L116466-#L116478）。
- 详细谱（Frequency / Strouhal Number / Fourier Mode）与倍频程分析（Octave Band / 1/3-Octave Band）对 PSD 和 Magnitude 使用两套定义，见 [[FluentFFT后处理-输入限制与轴函数速查]]。

## 相关

- [[FluentFFT后处理-输入限制与轴函数速查]]
- [[FluentFFT-窗函数只修改两端各八分之一数据]]
- [[Fluent声学源FFT的SPL为表面压力级不是声压级]]
