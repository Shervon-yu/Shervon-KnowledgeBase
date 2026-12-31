---
type: concept
title: Fluent泵压气机与透平效率-计算公式
question: Fluent Turbo Report 中泵/压气机与透平的不可压、可压等熵效率及多变效率如何定义，等熵关系式和紧凑公式在什么假设下成立？
description: §14.10.5.1.1.9–14.10.5.1.1.10：泵/压气机不可压 η=QΔp_t/(Tω)，可压等熵 η_c=Δh_t,actual/Δh_t,ideal，恒比热时用总温差，并给出多变效率；透平为输出功/可用能之比，对应膨胀等熵与多变效率。假设稳态、进出口质量流量相等。
aliases: [isentropic efficiency, polytropic efficiency, pump efficiency, compressor efficiency, turbine efficiency, 等熵效率, 多变效率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.5.1.1.9–§14.10.5.1.1.10 Efficiencies for Pumps and Compressors / Efficiencies for Turbines
    lines: "#L60924-#L61072"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]", "[[Fluent涡轮转子轴向力与扭矩-定义公式]]", "[[Fluent涡轮性能-TurboPerformance与命名表达式适用边界]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent泵压气机与透平效率-计算公式

## 定义与共同假设

Turbo Report 的 Process 选 Compression（泵/压气机）或 Expansion（透平）计算效率（§14.10.5.1 #L60748-#L60750）。以下公式（§14.10.5.1.1.9–§14.10.5.1.1.10 #L60924-#L61072）假设过程为**稳态、定常流动**，且设备进、出口质量流量相等（无叶片膜冷却、抽气/放气等，no film cooling, bleed air removal 等，#L60936、#L61004）。

对泵/压气机，工作流体从状态 1 到 2 需输入功；对透平，工质膨胀输出功。$\gamma$ 为比热比（Reference Values 页指定，#L60990）。本页是效率公式汇编；其命名表达式工具与使用限制见 [[Fluent涡轮性能-TurboPerformance与命名表达式适用边界]]，公式中的 $T$（净扭矩）、$\omega$（角速度）、$Q$（体积流量）见 [[Fluent涡轮转子轴向力与扭矩-定义公式]]。

## 1. 泵/压气机效率

### 1.1 不可压流动（Eq.14.33，#L60938-#L60954）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta=\dfrac{Q\left(p_{t2}-p_{t1}\right)}{T\omega}$ | （14.10-1） |
| **文字式** | $\text{效率}=\dfrac{\text{体积流量}\times\left(\text{出口总压}-\text{入口总压}\right)}{\text{净扭矩}\times\text{旋转角速度}}$ |  |

解释：适用于液体泵、低速风机等不可压流动（2D 边界或 3D 流体区）；常称“水力效率”（hydraulic efficiency）。若计入泄漏的容积效率与传动机械效率，可得系统总效率（#L60940-#L60954）。

### 1.2 可压流动等熵效率（Eqs.14.34–14.37，#L60956-#L60996）

实际绝热压缩效率：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_c=\dfrac{h_{t2,i}-h_{t1}}{h_{t2}-h_{t1}}$ | （14.10-2） |
| **文字式** | $\text{压缩等熵效率}=\dfrac{\text{出口等熵总焓}-\text{入口总焓}}{\text{出口实际总焓}-\text{入口总焓}}$ |  |

解释：效率定义为理想（可逆）压缩所需功与实际输入功之比；$h_{t1}$ 入口总焓，$h_{t2}$ 出口实际总焓，$h_{t2,i}$ 出口等熵总焓；压力比通常取 $p_{t2}/p_{t1}$；若过程绝热，理想状态 2 为等熵状态（#L60958-#L60970）。公式 Eq.14.34 对应压缩过程。

定比热时的温差形式：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_c=\dfrac{T_{t2,i}-T_{t1}}{T_{t2}-T_{t1}}$ | （14.10-3） |
| **文字式** | $\text{压缩等熵效率}=\dfrac{\text{出口等熵总温}-\text{入口总温}}{\text{出口实际总温}-\text{入口总温}}$ |  |

等熵关系：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{T_{t2,i}}{T_{t1}}=\left(\dfrac{p_{t2}}{p_{t1}}\right)^{\dfrac{\gamma-1}{\gamma}}$ | （14.10-4） |
| **文字式** | $\dfrac{\text{出口等熵总温}}{\text{入口总温}}=\left(\dfrac{\text{出口总压}}{\text{入口总压}}\right)^{\dfrac{\text{比热比}-1}{\text{比热比}}}$ |  |

紧凑形式（只需实际状态 1、2 数据）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_c=\dfrac{T_{t1}\left[\left(\dfrac{p_{t2}}{p_{t1}}\right)^{\dfrac{\gamma-1}{\gamma}}-1\right]}{T_{t2}-T_{t1}}$ | （14.10-5） |
| **文字式** | $\text{压缩等熵效率}=\dfrac{\text{入口总温}\times\left[\left(\dfrac{\text{出口总压}}{\text{入口总压}}\right)^{\dfrac{\text{比热比}-1}{\text{比热比}}}-1\right]}{\text{出口实际总温}-\text{入口总温}}$ |  |

### 1.3 压气机多变效率（Eq.14.38，#L60998-#L61000）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_{c,p}=\dfrac{\dfrac{\gamma-1}{\gamma}\ln\left(\dfrac{p_{t2}}{p_{t1}}\right)}{\ln\left(\dfrac{T_{t2}}{T_{t1}}\right)}$ | （14.10-6） |
| **文字式** | $\text{压气机多变效率}=\dfrac{\dfrac{\text{比热比}-1}{\text{比热比}}\times\ln\left(\dfrac{\text{出口总压}}{\text{入口总压}}\right)}{\ln\left(\dfrac{\text{出口实际总温}}{\text{入口总温}}\right)}$ |  |

解释：压气机设计者用多变效率比较压气机；式 14.38 为手册定义（#L60998-#L61000）。

## 2. 透平效率

### 2.1 不可压流动（Eq.14.39，#L61012-#L61028）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta=\dfrac{T\omega}{Q\left(p_{t1}-p_{t2}\right)}$ | （14.10-7） |
| **文字式** | $\text{透平效率}=\dfrac{\text{净扭矩}\times\text{旋转角速度}}{\text{体积流量}\times\left(\text{入口总压}-\text{出口总压}\right)}$ |  |

解释：透平不可压效率为输出给转子的功与流体可用能之比；同样可另计容积/机械效率（#L61014-#L61028）。

### 2.2 可压流动膨胀等熵效率（Eqs.14.40–14.43，#L61030-#L61068）

实际绝热膨胀效率：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_e=\dfrac{h_{t1}-h_{t2}}{h_{t1}-h_{t2,i}}$ | （14.10-8） |
| **文字式** | $\text{膨胀等熵效率}=\dfrac{\text{入口总焓}-\text{出口实际总焓}}{\text{入口总焓}-\text{出口等熵总焓}}$ |  |

解释：定义为从流体实际提取的功与理想（可逆）过程可提取功之比；$h_{t1}$ 入口总焓，$h_{t2}$ 出口实际总焓，$h_{t2,i}$ 出口等熵总焓；膨胀压力比为 $p_{t1}/p_{t2}$；绝热时理想状态 2 为等熵状态（#L61032-#L61044）。原文 Eq.14.40 左侧印作 $\eta_c$，但正文属透平膨胀效率；本页按 Eq.14.41/Eq.14.43 统一记 $\eta_e$。

定比热时的温差形式：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_e=\dfrac{T_{t1}-T_{t2}}{T_{t1}-T_{t2,i}}$ | （14.10-9） |
| **文字式** | $\text{膨胀等熵效率}=\dfrac{\text{入口总温}-\text{出口实际总温}}{\text{入口总温}-\text{出口等熵总温}}$ |  |

等熵关系：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{T_{t1}}{T_{t2,i}}=\left(\dfrac{p_{t1}}{p_{t2}}\right)^{\dfrac{\gamma-1}{\gamma}}$ | （14.10-10） |
| **文字式** | $\dfrac{\text{入口总温}}{\text{出口等熵总温}}=\left(\dfrac{\text{入口总压}}{\text{出口总压}}\right)^{\dfrac{\text{比热比}-1}{\text{比热比}}}$ |  |

紧凑形式：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_e=\dfrac{T_{t1}-T_{t2}}{T_{t1}\left[1-\left(\dfrac{p_{t2}}{p_{t1}}\right)^{\dfrac{\gamma-1}{\gamma}}\right]}$ | （14.10-11） |
| **文字式** | $\text{膨胀等熵效率}=\dfrac{\text{入口总温}-\text{出口实际总温}}{\text{入口总温}\times\left[1-\left(\dfrac{\text{出口总压}}{\text{入口总压}}\right)^{\dfrac{\text{比热比}-1}{\text{比热比}}}\right]}$ |  |

### 2.3 透平多变效率（Eq.14.44，#L61070-#L61072）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\eta_{e,p}=\dfrac{\ln\left(\dfrac{T_{t1}}{T_{t2}}\right)}{\dfrac{\gamma-1}{\gamma}\ln\left(\dfrac{p_{t1}}{p_{t2}}\right)}$ | （14.10-12） |
| **文字式** | $\text{透平多变效率}=\dfrac{\ln\left(\dfrac{\text{入口总温}}{\text{出口实际总温}}\right)}{\dfrac{\text{比热比}-1}{\text{比热比}}\times\ln\left(\dfrac{\text{入口总压}}{\text{出口总压}}\right)}$ |  |

## 适用范围与边界

- 上述公式假设稳态、定常流动、进/出口质量流量相等；存在抽气、膜冷却质量加入等时假设不成立（#L60936、#L61004）。
- 恒比热（constant $C_p$）是 Eq.14.35、14.37、14.41、14.43 等温差紧凑式的前提；变比热应使用焓形式或通用命名表达式函数（见 Turbo Performance 页）。
- 手册指出 Turbo Report 默认按 Total-to-Total、常数 $C_p$ 与 $\gamma$ 计算等熵/多变效率；可用 TUI `/report/efficiency/use-in-turbo-report?` 切到更通用公式（§14.10.6.3 #L61311-#L61315）。
- 原文 Eq.14.40 左侧符号印作 $\eta_c$、Eq.14.41 印作 $\eta_e$ 属原文符号不统一；本页按膨胀过程统一为 $\eta_e$。

## 相关

- [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]
- [[Fluent涡轮转子轴向力与扭矩-定义公式]]
- [[Fluent涡轮性能-TurboPerformance与命名表达式适用边界]]
- [[Ansys Fluent User's Guide]]
