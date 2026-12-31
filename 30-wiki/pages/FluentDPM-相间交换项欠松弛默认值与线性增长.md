---
type: concept
title: FluentDPM-相间交换项欠松弛默认值与线性增长
question: Fluent 耦合离散相计算中相间动量/热量/质量交换项的欠松弛公式是什么，默认欠松弛因子在一般分析与非稳态颗粒追踪下各是多少、在哪里修改，线性增长源项选项的意义与 TUI 命令是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.8.1.2.3（P-01 单点断言）：交换项按 E_new=E_old+α(E_calculated−E_old)（式24.14）欠松弛；
aliases: [under-relaxation of interphase exchange terms, Discrete Phase Sources under-relaxation, Equation 24.14, linear-growth-of-dpm-source-term, DPM source term under-relaxation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8
    lines: "#L82431-#L82461"
related: ["[[FluentDPM-耦合两相流计算设置流程]]", "[[FluentDPM-非耦合与耦合追踪计算的选择]]", "[[FluentDPM-耦合计算的随机追踪次数规则]]", "[[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]]", "[[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-相间交换项欠松弛默认值与线性增长

> 覆盖：《Ansys Fluent User's Guide》§24.8（#L82345-#L82528）。页型：P-01 断言页。

## 单点断言

耦合离散相与连续相时，Fluent 对动量、热量、质量交换项做欠松弛，使离散相影响只能逐渐变化以增加耦合计算稳定性；**默认欠松弛因子 α 一般为 0.5，唯独"非稳态流动且采用非稳态颗粒追踪"时为 0.9**（§24.8.1.2.3，`#L82433-#L82437`）。

## 依据

**欠松弛公式（式 24.14，`#L82435`）**：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $E_{new} = E_{old} + \alpha\left(E_{calculated} - E_{old}\right)$ | （24.14） |
| **文字式** | $\text{交换项}_{\text{新}} = \text{交换项}_{\text{旧}} + \text{欠松弛因子} \times \left(\text{交换项}_{\text{本次计算}} - \text{交换项}_{\text{旧}}\right)$ |  |

其中 $E_{new}$ 为交换项（exchange term），$E_{old}$ 为上一次值，$E_{calculated}$ 为新计算值，$\alpha$ 为颗粒/液滴欠松弛因子（particle/droplet under-relaxation factor）；原文式后 "and is the … factor" 处符号 $\\alpha$ 在 OCR 中缺失，按上下文补注为 $\alpha$（`#L82437`）。四项均无量纲（源项量纲随动量/热量/质量方程而异）。

- **默认值**：除上述非稳态颗粒追踪情形取 **0.9** 外，所有分析类型默认 **0.5**（`#L82437`）。
- **修改位置**：Solution Controls 任务页 → Under-Relaxation Factors → **Discrete Phase Sources** 字段；稳定性需要时可减小 α（`#L82437`）。

## 源项更新的迭代数含义

原文图 24.58（整页图片，md 中仅有整页占位与公式转述，不引图）说明源项 $S$ 随更新次数趋近终值 $S_\infty$（开始时 $S_0$ 通常为零）。例：连续相流动模拟、连续 DPM 追踪，DPM 欠松弛因子取 0.5，每次 DPM 迭代之间有 20 次连续相迭代：从图中约需 **10 次源项更新** DPM 源项才达到终值，故在 DPM 源项发生任何变化（如新增注射或改变 DPM 质量流量）之后，**至少需要 200 次连续相迭代**才能保证变化已生效（`#L82439-#L82447`）。

## 线性增长源项选项（TUI）

对收敛困难算例常需减小欠松弛因子，但 α 很小时源项要很多迭代才到 $S_\infty$。可用 TUI 让 DPM 源项**线性爬升**到最大 $S_\infty$：每个迭代结束时源项按下式计算（`#L82449-#L82453`，原文如此，未给式号，本页记为 24.8-1）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_i = i\,\alpha\,S_{i-1}$ | （24.8-1） |
| **文字式** | $\text{源项}_{i} = i \times \text{欠松弛因子} \times \text{源项}_{i-1}$ |  |

其中 $S_i$ 为第 $i$ 次迭代结束时的源项；$i$ 为迭代序号；$\alpha$ 为 DPM 源项欠松弛因子；$S_{i-1}$ 为上次更新值。**注**：该式照录原文印刷形式，指数/递增因子含义按原文解释为"线性爬升"，未按量纲改写。

- **命令**：`define/models/dpm/interaction/linear-growth-of-dpm-source-term?` → 提示 "Change the DPM source term linearly every DPM iteration [no]"，答 **y** 启用；原文提醒其效果**因算例而异**（`#L82455-#L82461`）。
- **收益示例**：对上例，采用线性增长后**最少 2 次源项更新**即可达到终值，因此只需 **40 次连续相迭代**（原文从 200 次降至 40 次）即可完全计入 DPM 源项变化（`#L82453`）。

## 相关

- [[FluentDPM-耦合两相流计算设置流程]]：耦合计算总流程。
- [[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]]：Reset DPM Sources。
- [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]：逐迭代随机化开关与代价。
- [[FluentDPM-耦合计算的随机追踪次数规则]]：随机轨迹数对耦合收敛的影响。
