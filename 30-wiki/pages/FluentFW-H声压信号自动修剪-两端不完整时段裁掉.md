---
type: concept
title: FluentFW-H声压信号自动修剪-两端不完整时段裁掉
question: Fluent 算完 FW-H 声压信号后为什么会自动裁掉两端？被裁掉的时间段如何由 τ0、τn、r_min、r_max 与声速 a0 决定？
description: 源数据只在 τ0 到 τn 有记录；接收点 t0=τ0+r_min/a0 起收到近端信号、t1=τ0+r_max/a0 才收齐最远源面贡献；尾段 tm=τm+r_min/a0 到 tn=τn+r_max/a0 也不完整。默认自动修剪（auto-prune）裁掉两段仅留完整信号；可用 define→models→acoustics→auto-prune 关闭，但仍应只用完整段数据。
aliases: [FW-H auto-pruning, 声压信号修剪, pruning receiver data]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2.5.2.1
    lines: "#L77064-#L77086"
related: ["[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[FluentFW-H声学模型-积分法适用条件与流动求解前提]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFW-H声压信号自动修剪-两端不完整时段裁掉

> 覆盖：《Ansys Fluent User's Guide》§23.2.5.2.1（#L77064-#L77086）

## 定义

Fluent 在保存每个接收点的声压数据前，**默认自动修剪（auto-prune）**：把缺少完整源信息的那部分信号尾部裁掉（《Ansys Fluent User's Guide》§23.2.5.2.1 #L77066）。修剪的含义就是裁掉两端不完整时段，即从 $t_0$ 到 $t_1$ 与从 $t_m$ 到 $t_n$（#L77086）。

## 判据 / 计算

声源数据记录于 $\tau_0$ 到 $\tau_n$ 之间（#L77068）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $t_0=\tau_0+\dfrac{r_{min}}{a_0}$ | （23.1） |
| **文字式** | $\text{接收点最早收声时刻}=\text{源数据起始时刻}+\dfrac{\text{源面到接收点的最短距离}}{\text{远场声速}}$ |  |
| **符号式** | $t_1=\tau_0+\dfrac{r_{max}}{a_0}$ | （23.2） |
| **文字式** | $\text{首个源时刻信号收齐时刻}=\text{源数据起始时刻}+\dfrac{\text{源面到接收点的最远距离}}{\text{远场声速}}$ |  |
| **符号式** | $t_m=\tau_m+\dfrac{r_{min}}{a_0}$ | （23.3） |
| **文字式** | $\text{末段起点}=\text{源数据结束时刻}+\dfrac{\text{源面到接收点的最短距离}}{\text{远场声速}}$ |  |
| **符号式** | $t_n=\tau_n+\dfrac{r_{max}}{a_0}$ | （23.4） |
| **文字式** | $\text{末段终点}=\text{源数据结束时刻}+\dfrac{\text{源面到接收点的最远距离}}{\text{远场声速}}$ |  |

其中 $r_{min}$ 为源面与接收点之间的最短距离，$r_{max}$ 为最远距离（#L77072、#L77076）。原文 $t_m$ 处写 $\tau_m$ 为源数据结束时刻（OCR 印刷为 $\tau_m$，式23.3），$t_n$ 用 $\tau_n$（式23.4）；符号沿用原文。

- **首段不完整**：从 $t_0$ 到 $t_1$，接收点累积的声还不含整个源面面积的贡献（只收到距接收点最近的源面部分），因此该时段收到的声压数据不完整（#L77072-#L77076）。
- **尾段不完整**：$t_m$ 到 $t_n$ 同样不完整（源数据已结束，而最远源面的信号尚未全部到达）（#L77076-#L77086）。
- 结论：自动修剪裁掉 $t_0$ 到 $t_1$ 与 $t_m$ 到 $t_n$ 两段，只保留中间完整段（#L77086）。

## 适用范围与边界

- 可用文本命令 `define → models → acoustics → auto-prune` 关闭自动修剪；但即便关闭，也预期只使用完整的声压数据（#L77086）。
- 与源数据选取的配合：只选连续的源数据文件（#L77044）；时间步与声数据采样见 [[FluentFW-H声源数据与接收点设置速查]]。

## 相关

- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[FluentFW-H声学模型-积分法适用条件与流动求解前提]]
- [[Ansys Fluent User's Guide]]
