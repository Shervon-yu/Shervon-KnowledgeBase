---
type: concept
title: Fluent声学源FFT的SPL为表面压力级不是声压级
question: 声学源 FFT 生成的 "SPL" 变量表示声压级吗？
description: 不是。原文明确注明：尽管沿用同一缩写 SPL，声学源 FFT 算出的值表征表面上的瞬态流动压力，而不是声学压力；此处 SPL 指 Surface Pressure Level（表面压力级），不是 Sound Pressure Level（声压级）。因此该变量不能当作接收点处声压级解读。
aliases: [Surface Pressure Level, acoustic source SPL meaning, SPL not sound pressure level]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2.6
    lines: "#L77100-#L77112"
related: ["[[Fluent声学源FFT与CGNS谱场导出流程]]", "[[Fluent声学源FFT变量与谱场导出参数速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学源FFT的SPL为表面压力级不是声压级

> 覆盖：《Ansys Fluent User's Guide》§23.2.6（#L77100-#L77110）

## 定义（断言）

对声学源 ASD 文件做 FFT 时，频带结果给出表面压力级（SPL）与压力时间导数的功率谱密度（PSD）；但原文特别注明：尽管使用常见缩写 "SPL"，**声学源 FFT 计算得到的值表征的是表面上的瞬态流动压力（transient flow pressure），不是声学压力（acoustic pressure）**；此处该缩写指 **Surface Pressure Level（表面压力级）**，而不是 Sound Pressure Level（声压级）（《Ansys Fluent User's Guide》§23.2.6 #L77108-#L77110）。

## 判据与含义

- 该 SPL 的物理对象：所选声源面（wall face zones）上的**流动压力**时间历程的频带 RMS 涨落（经面积平均后转 dB）——用于看表面压力谱/流动激励（#L77102、#L77106）。
- 转 dB 默认参考压力为声学参考压力 $2\times10^{-5}$ Pa，可在 Acoustics Models 对话框 Ffowcs Williams & Hawkings 中改 Reference Acoustic Pressure（#L77186）。
- 若需**接收点处的声压**（sound pressure），须走 FW-H 的 Acoustic Signals 流程得到 `.ard` 声压信号再用 Plot/Modify Input Signal 的 FFT 处理（§23.2.5.4 #L77096），不能把声源面 SPL 当成接收点声压级。

## 适用范围与边界

- 本页只界定 SPL 变量含义；变量数量、频带类型、命名与 CGNS 导出见 [[Fluent声学源FFT变量与谱场导出参数速查]] 与 [[Fluent声学源FFT与CGNS谱场导出流程]]。
- CGNS 导出的是流动压力复数振幅谱场，可作 Ansys Mechanical 谐响应的分布激励力（#L77112）。

## 相关

- [[Fluent声学源FFT与CGNS谱场导出流程]]
- [[Fluent声学源FFT变量与谱场导出参数速查]]
- [[Ansys Fluent User's Guide]]
