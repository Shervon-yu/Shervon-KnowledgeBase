---
type: concept
title: FluentDPM-SCR尿素沉积风险-水动力风险因子公式
question: Fluent 的 SCR 水动力风险由哪些无量纲膜参数组成，速度基风险、热流基风险与水动力加权风险如何由式 24.31、24.32、24.35 计算？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，定义归一化膜高 h_d、膜速 v_d、膜热流 hf_d，给出速度基风险 r_vel、热流基风险 r_hf 及由热流基/速度基权重、平均液膜尿素质量分数与膜高 RMS 脉动项构成的水动力风险 r_hydro。
aliases: [r_vel, r_hf, r_hydro, Equation 24.31, Equation 24.32, Equation 24.35, hd film, vd film, hf_d film]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84080-#L84104"
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84114-#L84114"
related: ["[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]", "[[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-水动力风险因子公式

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84080-#L84104`、`#L84114`）

## 定性依据

Fluent 采用文献中观测到的水动力趋势来量化沉积风险（`#L84084-#L84086`）：

- 液膜高度波动可量化膜内剧烈动态；波动大时沉积风险受到抑制（`#L84084`）。
- Smith 等：厚膜且高膜速对应低沉积风险（`#L84086`）。
- Brack 等：厚膜且低热流对应高沉积风险（`#L84086`）。

## 一、归一化膜参数

原文式 24.31、24.32 使用以下归一化定义（`#L84098-#L84104`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $h_{d,\mathrm{film}}=\dfrac{h_{\mathrm{film}}}{h_{\mathrm{film,max}}}$ | （定义） |
| **文字式** | $\text{无量纲膜高}=\dfrac{\text{液膜高度}}{\text{最大液膜高度}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $v_{d,\mathrm{film}}=\dfrac{v_{\mathrm{film}}}{v_{\mathrm{film,max}}}$ | （定义） |
| **文字式** | $\text{无量纲膜速}=\dfrac{\text{液膜速度}}{\text{最大液膜速度}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $hf_{d,\mathrm{film}}=\dfrac{hf_{\mathrm{film}}}{hf_{\mathrm{film,max}}}$ | （定义） |
| **文字式** | $\text{无量纲膜热流}=\dfrac{\text{液膜热流}}{\text{最大液膜热流}}$ |  |

其中 $h_{\mathrm{film}}$ 为 Wall Film Height，$v_{\mathrm{film}}$ 为 Wall Film Velocity，$hf_{\mathrm{film}}$ 为 Wall Film Heat Flux；最大值取对应的 Maximum Wall Film ... 量（`#L84100-#L84104`）。

## 二、速度基风险（式 24.31）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{vel}}=y_{\mathrm{film,urea}}\left(1-h_{d,\mathrm{film}}\,v_{d,\mathrm{film}}\right)$ | （24.31） |
| **文字式** | $\text{速度基风险}=\text{液膜尿素质量分数}\times\left(1-\text{无量纲膜高}\times\text{无量纲膜速}\right)$ |  |

出处：`#L84090-#L84092`。

## 三、热流基风险（式 24.32）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{hf}}=y_{\mathrm{film,urea}}\,h_{d,\mathrm{film}}\left(1-hf_{d,\mathrm{film}}\right)$ | （24.32） |
| **文字式** | $\text{热流基风险}=\text{液膜尿素质量分数}\times\text{无量纲膜高}\times\left(1-\text{无量纲膜热流}\right)$ |  |

出处：`#L84094-#L84096`。

## 四、水动力风险（式 24.35）

对时段 $t_0$ 到 $t_1$ 取平均并施加适当权重后，$r_{\mathrm{hydro}}$ 定义为（`#L84106`、`#L84114`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{hydro}}=w_{h-f}\,\overline{r}_{\mathrm{hf}}+w_{\mathrm{vel}}\,\overline{r}_{\mathrm{vel}}+\left(1-w_{h-f}-w_{\mathrm{vel}}\right)\overline{y}_{\mathrm{film,urea}}\left(1-\dfrac{\mathrm{RMS}(h_{\mathrm{film}})'}{\overline{h}_{\mathrm{film}}}\right)$ | （24.35） |
| **文字式** | $\text{水动力风险}=\text{热流基权重}\times\text{平均热流基风险}+\text{速度基权重}\times\text{平均速度基风险}+\left(1-\text{热流基权重}-\text{速度基权重}\right)\times\text{平均液膜尿素质量分数}\times\left(1-\dfrac{\text{液膜高度 RMS 脉动项}}{\text{平均液膜高度}}\right)$ |  |

**说明**：原文 md 中式 24.35 的上下划线、撇号与下标有 OCR 失真（如 $\overline{r}_{hf}$、$RMS(h_{film})'$）。式中带上划线的量表示相应量的时间平均；$\mathrm{RMS}(h_{\mathrm{film}})'$ 为膜高 RMS 脉动项；$w_{h-f}$ 与 $w_{\mathrm{vel}}$ 分别为热流基风险权重与速度基风险权重（`#L84114`、`#L84150-#L84152`）。原文明确 $w_{h-f}$、$w_{\mathrm{vel}}$ 以及总风险权重、结晶权重均由用户给定（`#L84116`）。

## 相关

- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：风险值范围与解释边界。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：水动力风险如何与化学风险合成总风险。
- [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]]：权重和阈值参数名。
