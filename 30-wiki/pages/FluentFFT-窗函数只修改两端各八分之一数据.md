---
type: concept
title: FluentFFT-窗函数只修改两端各八分之一数据
question: Fluent FFT 的 Hamming、Hanning、Bartlett、Blackman 四种窗函数各自怎么加权，为什么说只影响两端数据？
description: 给出 Fluent FFT 窗函数 W_j 的四种分段定义：在 j≤N/8 与 j≥7N/8 区段按余弦或线性加权，中段 N/8<j<7N/8 恒为 1，默认 Window 为 None。
aliases:
  - FFT windowing
  - 窗函数
  - Hamming window
  - Hanning window
  - Bartlett window
  - Blackman window
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.12.2
    lines: "#L116243-#L116275"
related:
  - "[[FluentFFT后处理-输入限制与轴函数速查]]"
  - "[[FluentFFT-单边谱的PSD与Magnitude定义]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFFT-窗函数只修改两端各八分之一数据

> 覆盖：《Ansys Fluent User's Guide》§40.12.2（#L116243-#L116275）。页型：P-01 断言页。

## 断言

**Fluent 的四种 FFT 窗函数只在采样序列两端各 $N/8$ 的区段改变权值，中段 $N/8<j<7N/8$ 的窗权值恒为 1**；默认窗为 None，即不启用任何窗（§40.12.2，#L116243-#L116275；§40.12.4.3.4，#L116548-#L116551）。

## 公式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\phi_{k}\equiv\phi\left(t_{k}\right),\quad t_{k}\equiv k\Delta t,\quad k=0,1,2,\ldots,(N-1)$ | （40.12-1） |
| **文字式** | $\text{采样值}_{k}\equiv\text{信号}\left(\text{时刻}_{k}\right),\quad \text{时刻}_{k}\equiv k\times\text{采样间隔},\quad k=0,1,2,\ldots,(\text{样本数}-1)$ |  |
| **符号式** | $\tilde{\phi}_{j}=\phi_{j}W_{j}\quad j=0,1,2,\ldots,(N-1)$ | （40.12-2） |
| **文字式** | $\text{加窗采样值}_{j}=\text{采样值}_{j}\times\text{窗权值}_{j}\quad j=0,1,2,\ldots,(\text{样本数}-1)$ |  |
| **符号式** | $W_{j}=\begin{cases}0.54-0.46\cos\left(\dfrac{8\pi j}{N}\right) & j\le\dfrac{N}{8},\ j\ge\dfrac{7N}{8}\\ 1 & \dfrac{N}{8}<j<\dfrac{7N}{8}\end{cases}$ | （40.12-3） |
| **文字式** | $\text{窗权值}_{j}=\begin{cases}0.54-0.46\cos\left(\dfrac{8\pi\times\text{样本序号}_{j}}{\text{样本数}}\right) & \text{样本序号}_{j}\le\dfrac{\text{样本数}}{8},\ \text{样本序号}_{j}\ge\dfrac{7\times\text{样本数}}{8}\\ 1 & \dfrac{\text{样本数}}{8}<\text{样本序号}_{j}<\dfrac{7\times\text{样本数}}{8}\end{cases}$ |  |
| **符号式** | $W_{j}=\begin{cases}0.5\left[1-\cos\left(\dfrac{8\pi j}{N}\right)\right] & j\le\dfrac{N}{8},\ j\ge\dfrac{7N}{8}\\ 1 & \dfrac{N}{8}<j<\dfrac{7N}{8}\end{cases}$ | （40.12-4） |
| **文字式** | $\text{窗权值}_{j}=\begin{cases}0.5\left[1-\cos\left(\dfrac{8\pi\times\text{样本序号}_{j}}{\text{样本数}}\right)\right] & \text{样本序号}_{j}\le\dfrac{\text{样本数}}{8},\ \text{样本序号}_{j}\ge\dfrac{7\times\text{样本数}}{8}\\ 1 & \dfrac{\text{样本数}}{8}<\text{样本序号}_{j}<\dfrac{7\times\text{样本数}}{8}\end{cases}$ |  |
| **符号式** | $W_{j}=\begin{cases}\dfrac{8j}{N} & j\le\dfrac{N}{8}\\ 8\left(1-\dfrac{j}{N}\right) & j\ge\dfrac{7N}{8}\\ 1 & \dfrac{N}{8}<j<\dfrac{7N}{8}\end{cases}$ | （40.12-5） |
| **文字式** | $\text{窗权值}_{j}=\begin{cases}\dfrac{8\times\text{样本序号}_{j}}{\text{样本数}} & \text{样本序号}_{j}\le\dfrac{\text{样本数}}{8}\\ 8\left(1-\dfrac{\text{样本序号}_{j}}{\text{样本数}}\right) & \text{样本序号}_{j}\ge\dfrac{7\times\text{样本数}}{8}\\ 1 & \dfrac{\text{样本数}}{8}<\text{样本序号}_{j}<\dfrac{7\times\text{样本数}}{8}\end{cases}$ |  |
| **符号式** | $W_{j}=\begin{cases}0.42-0.5\cos\left(\dfrac{8\pi j}{N}\right)+0.08\cos\left(\dfrac{16\pi j}{N}\right) & j\le\dfrac{N}{8},\ j\ge\dfrac{7N}{8}\\ 1 & \dfrac{N}{8}<j<\dfrac{7N}{8}\end{cases}$ | （40.12-6） |
| **文字式** | $\text{窗权值}_{j}=\begin{cases}0.42-0.5\cos\left(\dfrac{8\pi\times\text{样本序号}_{j}}{\text{样本数}}\right)+0.08\cos\left(\dfrac{16\pi\times\text{样本序号}_{j}}{\text{样本数}}\right) & \text{样本序号}_{j}\le\dfrac{\text{样本数}}{8},\ \text{样本序号}_{j}\ge\dfrac{7\times\text{样本数}}{8}\\ 1 & \dfrac{\text{样本数}}{8}<\text{样本序号}_{j}<\dfrac{7\times\text{样本数}}{8}\end{cases}$ |  |

## 符号与口径

- $\phi_k$：按固定间隔 $\Delta t$ 采样得到的离散时间序列；$t_k$ 为第 $k$ 个采样时刻；$N$ 为样本数（Fluent 中恒为偶数）；$j$、$k$ 为样本序号，自 0 起。
- $\hat{\phi}_n$：离散傅里叶系数；$W_j$：窗权值；$\tilde{\phi}_j$：加窗后的输入值。
- 式（40.12-1）—（40.12-6）依次对应原书式（40.2）—（40.7）；四种窗按原书顺序为 Hamming、Hanning、Bartlett、Blackman。原书式中的 $8\pi$、$16\pi$ 系数照原样转录，未作标准化改写。

## 为什么要加窗

- 离散 FFT 假设输入序列恰好是一个周期重复信号；首尾采样点通常不相等，周期延拓会在首尾处形成大间断，继而在傅里叶模态中产生高频分量与混叠误差（§40.12.2，#L116245）。
- 加窗用 $W_j$ 乘原信号以缓和首尾间断。由式（40.12-3）—（40.12-6）可见，中间区段 $N/8<j<7N/8$ 的权值为 1，只有两端各 $N/8$ 区段被加权（§40.12.2，#L116275）。
- 原书在“These window functions preserve a large fraction ( ) … affecting only of the data on both ends.”处留的空格在提取文本中缺失；由分段定义可直接看出未加权区段为 $N/8<j<7N/8$（占 3/4）。

## 使用提示

- 在 Plot/Modify Input Signal 对话框的 Window 选项中选择窗型；默认 None 表示不加窗（§40.12.4.3.4，#L116548-#L116551）。
- 窗型会改变功率谱的幅值口径；与 PSD/Magnitude 定义合用，见 [[FluentFFT-单边谱的PSD与Magnitude定义]]。

## 相关

- [[FluentFFT后处理-输入限制与轴函数速查]]
- [[FluentFFT-单边谱的PSD与Magnitude定义]]
