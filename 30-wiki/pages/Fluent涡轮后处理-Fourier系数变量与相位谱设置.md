---
type: concept
title: Fluent涡轮后处理-Fourier系数变量与相位谱设置
question: Fluent 涡轮瞬态后处理的通用 Fourier 系数能累积哪些流动变量，使用前提是什么，Graphics Spectral Content 如何从 Phase-lag 或扰动自动更新，附加设置有哪些默认值？
description: §14.10.3：Turbo Models 启用时所有瞬态算例可累积静压、温度、速度分量、湍动能、耗散率与比耗散率的实部 A/B 系数；前提包括完整机器描述与 Fixed 时间推进。谱内容可从 Phase-lag 数据复制或由入口/出口扰动/颤振模态推导；额外设置默认松弛 1.0、谐波 10。
aliases: [Fourier coefficients, Graphics Spectral Content, Fourier Reconstruction Error, DNorm, 傅里叶系数后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.3 General Fourier Coefficient Postprocessing for Turbomachinery Cases
    lines: "#L60566-#L60702"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPhase-lag方法-适用用例与官方支持模型]]", "[[FluentPhase-lag接口-创建谱描述与初始化流程]]", "[[Fluent涡轮机械描述-所需信息与TUI命令]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮后处理-Fourier系数变量与相位谱设置

## 定义与可累积变量

Fluent 提供涡轮后处理 Fourier 系数可视化能力：**只要启用 Turbo Models，所有瞬态算例均可用**（§14.10.3 #L60566-#L60568）。可累积变量：静压、温度、速度分量、湍动能 k、湍流耗散率 ε、比耗散率 ω（#L60568）。

采用实表示 Fourier 系数，$A_{i,n}$ 与 $B_{i,n}$ 列入可后处理变量；支持多个（M 个）基频 $\omega_i$，每个有自身谐波数 $n_i$；累积基于移动平均，其等价闭周期积分要求 $T_c$ 为全部捕获频率的公共周期（#L60572）。Fluent 还提供重建信号 $\hat f(t)$、Fourier Reconstruction Error $|f-\hat f|$ 与 Fourier DNorm Timestep Delta（#L60576-#L60592；公式 Eq.14.15–14.18）。

## 使用前提（§14.10.3.2 #L60594-#L60604）

1. 启用 Turbo Models：`Domain → Turbomachinery → Turbo Models`。
2. Turbomachinery Description 已完整（见 [[Fluent涡轮机械描述-所需信息与TUI命令]]）。
3. Run Calculation 用 **Fixed** 时间推进；推荐 Frequency-Based 或 Period-Based，时间步足够小：匹配扰动频率/周期并把 Time Steps per Period 取得足够高，例如 **40**。

## 两类用例（§14.10.3.3 #L60606-#L60624）

- **一般周期扇区/整圈**：入口/出口扰动、叶片颤振、transient-rotor-stator；用于帮助可视化任意瞬态周期涡轮模拟的谐波内容。后处理 Fourier 系数有独立谱描述控制，可与其它用途不同。
- **Phase-lag 单通道**：入口/出口扰动与叶片颤振。其 cell-zone-based Fourier 系数与 Phase-lag 边界条件严格来说不同，但若采用相同谱内容可作良好近似；若已定义 Phase-lag，TUI 首问是否沿用相同谱设置。

## 创建 Graphics Spectral Content（§14.10.3.4 #L60626-#L60650）

1. **Ribbon**：`Domain → Turbomachinery → Spectral Content` 提供两项：
   - `Update Graphics Spectral Content from Phase Lag Data`：把 Phase-lag 谱内容逐项复制为 Graphics 谱内容（最常用）。
   - `Update Graphics Spectral Content from Disturbances`：从已定义扰动推导：入口/出口扰动由 inlet/outlet profile 的 `NumberSectors360` 推频率；叶片颤振由附着于振动叶片的模态形状取对应频率。
2. **手动 TUI**：不适用于 ribbon 时（原文命令名缺失），逐个 disturbance、逐个 blade row 输入 frequencies；若要显式指定谐波则输入各频率的谐波列表；频率可按扰动（360°机器 sectors 数 + 参考系）计算或直接给 Hz 实数并附参考系。

## 附加设置（§14.10.3.5 #L60652-#L60692）

TUI `/define/turbo-model/graphics-extra-settings` 修改 graphics/post-processing Fourier coefficients 的谱默认值；多数默认足够：

| 设置 | 默认/含义 |
|---|---|
| Fourier 系数累积欠松弛 | **1.0**；可取更低以提高稳健性 |
| 在 Phase-lag 前用 periodic-like BC 运行的周期数 | 延迟 Phase-lag 以改善 Fourier 系数初始猜测（原文放在此 TUI 的说明中） |
| 每个基频使用默认谐波数 | 默认 y；也可显式给出每个基频的谐波列表 |
| 默认谐波数 | **10** |
| 多排 frequency selection algorithm | ① Nearest neighbors：仅紧邻上游/下游部件的相关频率；② Extended neighbors：所有可能贡献（所有 rotor 看所有 stator 的频率，反之亦然）；③ User selected：提示用户为每排选基频 |

谱内容管理命令：`/define/turbo-model/list-graphics-spectral-content`、`/define/turbo-model/append-graphics-spectral-content`、`/define/turbo-model/delete-graphics-spectral-content`（#L60686-#L60692）。

## 可后处理变量分组

定义 Fourier 系数后，它们按流动变量分组并标注模态/频率，在图形后处理中可选（§14.10.3.6 #L60694-#L60702）。

## 适用范围与边界

- 本节仅适用于启用 Turbo Models 的瞬态算例；完整机器描述与 Fixed 时间推进是前提（#L60594-#L60604）。
- 原手册中手动创建 graphics spectral content 及部分列出自定义命令的 TUI 名称在 OCR 中缺失；本页只记录可见的 ribbon 操作与已印出的管理/附加命令。
- 本节与 Phase-lag 边界的 Fourier 谱不同：后处理系数是 cell-zone 近似，必须用相同谱内容才近似 phase-lag 状态。

## 相关

- [[FluentPhase-lag方法-适用用例与官方支持模型]]
- [[FluentPhase-lag接口-创建谱描述与初始化流程]]
- [[Fluent涡轮机械描述-所需信息与TUI命令]]
- [[Ansys Fluent User's Guide]]
