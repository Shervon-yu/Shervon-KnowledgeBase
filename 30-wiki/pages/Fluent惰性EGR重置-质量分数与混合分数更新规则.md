---
type: concept
title: Fluent惰性EGR重置-质量分数与混合分数更新规则
question: 内燃机多循环部分预混模拟中，Inert EGR 重置事件如何把已燃气转成惰性，贫燃与富燃混合物的惰性质量分数和混合物分数按什么公式更新，温度与进度变量如何处理？
description: Inert EGR 重置在指定曲轴角把燃烧室已燃气体按化学计量惰性组成转成惰性：lean/rich 各自按式更新 Y_I 与 f，进度变量清零，G 方程取负，Fluent 默认保持温度不变地调整焓。
aliases: [Resetting Inert EGR, EGR reset, 惰性 EGR 重置, 已燃气转惰性]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.9.3
    lines: "#L73934-#L73969"
related: ["[[Fluent惰性Inert模型-启用与初始化流程]]", "[[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]", "[[Fluent部分预混-内燃机多循环与FGM标量后处理]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent惰性EGR重置-质量分数与混合分数更新规则

> 覆盖：§20.1.9.3 Resetting Inert EGR（#L73934-#L73969）

## 结论（单点断言）

在部分预混燃烧 + EGR 的内燃机多循环模拟中，Inert EGR 重置（在 Dynamic Mesh Events 中指定曲轴角，通常进气门开启前不久，以及发生转换的流体区，通常燃烧室）将已燃气体转为化学计量惰性组成：贫燃混合物与化学计量惰性再混氧化剂、富燃混合物再混燃料，从而保持总化学计量守恒；同时把反应进度置零（G 方程把 G 设为负值），并按需要调整焓使温度尽可能维持不变（#L73936-#L73968）。

## 重置做了什么

1. 计算化学计量混合物分数 f_sto（燃料与氧化剂恰好完全消耗的混合物分数）；计算惰性物种质量分数为化学计量下的物种质量分数，**摩尔分数低于 0.01 的物种被舍弃** #L73940-#L73944。
2. 按贫燃/富燃分别更新惰性质量分数 $Y_i$、Favre 平均混合物分数 $\tilde f$：下表 f̃_old、Y_i,old 为重置前值，c̃ 为反应进度（#L73946-#L73960）。
3. 把反应进度置零；对 G 方程模型，把 G（到火焰锋面的平均有符号距离）设为负值 #L73962-#L73964。
4. 默认调整焓以抵消比热变化导致的小温度偏差，使重置后温度不变；但新混合物分数可能超出 PDF 表温度上下限，此时重置后温度不再等于重置前值 #L73968。

## 更新公式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y_i=Y_{i,\mathrm{old}}+\left(1-Y_{i,\mathrm{old}}\right)\tilde c\dfrac{\tilde f}{\tilde f_{\mathrm{sto}}}$ | （20.1-2） |
| **文字式** | $\text{惰性示踪质量分数}_{i}=\text{重置前惰性示踪质量分数}_{i}+\left(1-\text{重置前惰性示踪质量分数}_{i}\right)\times\text{平均反应进度}\times\dfrac{\text{平均混合物分数}}{\text{化学计量混合物分数}}$ |  |

上式为**贫燃混合物**的 $Y_i$ 更新；其混合物分数按 （20.1-3）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\tilde f=\tilde f_{\mathrm{old}}\left(1-\tilde c\right)$ | （20.1-3） |
| **文字式** | $\text{平均混合物分数}=\text{重置前平均混合物分数}\times\left(1-\text{平均反应进度}\right)$ |  |

**富燃混合物**（式 20.11 的 rich 分支）按（20.1-4）、（20.1-5）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y_i=Y_{i,\mathrm{old}}+\left(1-Y_{i,\mathrm{old}}\right)\tilde c\dfrac{1-\tilde f_{\mathrm{old}}}{1-\tilde f_{\mathrm{sto}}}$ | （20.1-4） |
| **文字式** | $\text{惰性示踪质量分数}_{i}=\text{重置前惰性示踪质量分数}_{i}+\left(1-\text{重置前惰性示踪质量分数}_{i}\right)\times\text{平均反应进度}\times\dfrac{1-\text{重置前平均混合物分数}}{1-\text{化学计量混合物分数}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\tilde f=\tilde f_{\mathrm{old}}\left(1-\tilde c\right)+\tilde c\dfrac{\tilde f_{\mathrm{old}}-\tilde f_{\mathrm{sto}}}{1-\tilde f_{\mathrm{sto}}}$ | （20.1-5） |
| **文字式** | $\text{平均混合物分数}=\text{重置前平均混合物分数}\times\left(1-\text{平均反应进度}\right)+\text{平均反应进度}\times\dfrac{\text{重置前平均混合物分数}-\text{化学计量混合物分数}}{1-\text{化学计量混合物分数}}$ |  |

符号说明：$Y_i$ 为惰性示踪质量分数；$\tilde f$ 为 Favre 平均混合物分数，下标 sto 为化学计量、old 为重置前；$\tilde c$ 为 Favre 平均反应进度（原文在总述中把反应进度写作 c；式 20.11 写作 $\tilde c$）。原文式 20.11 未给编号，本页按节内公式顺序编号为（20.1-2）–（20.1-5）；两式单位均为 1，量纲为 1（#L73946-#L73960）。

## 触发设置与边界

- 位置：**Dynamic Mesh Events** 对话框；需输入事件发生曲轴角（通常在进气门开启前不久）与转换发生流体区（通常仅燃烧室）#L73936-#L73938。
- 若使用 Inert EGR 模型追踪惰性气体，须同时定义 Inert EGR Reset（柴油非稳态小火焰场景还须 Diesel Unsteady Flamelet Reset）#L72967-#L73002。
- 默认 Fluent 调焓使温度不变；若 PDF 表温度限不够覆盖重置后的新 f，温度不守恒；此时需扩大 PDF 表温度范围或接受偏差 #L73968。
- 重置将反应进度设零对部分预混 C 方程即 c=0；对 G 方程则设 G<0，以阻止新鲜充量混入已燃废气后立即自燃 #L73936、#L73962-#L73964。

## 相关

- [[Fluent惰性Inert模型-启用与初始化流程]]
- [[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]
- [[Fluent部分预混-内燃机多循环与FGM标量后处理]]
