---
type: concept
title: Fluent锂离子电池-ButlerVolmer速率参数速查
question: Fluent 详细锂离子电池模型的 Echem Rate 页需要输入哪些 Butler-Volmer 速率参数？各对应理论指南哪个符号？
description: Echem Rate 页需给 Exchange Current Density（i0）、ce Rate Exponent（α1）、(csmax-cs) Rate Exponent（α2）、cs Rate Exponent（α3）、Anodic/Cathodic Transfer Coefficient（αa/αc）与 Equilibrium Potential。
aliases: [Butler-Volmer, Exchange Current Density, ce Rate Exponent, Equilibrium Potential, DEFINE_EC_KINETICS_PARAMETER]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.2
    lines: "#L94866-#L94887"
related: ["[[Fluent锂离子电池-启用与设置流程]]", "[[Fluent锂离子电池模型-全电极与固液分区限制]]", "[[FluentMSMD电池模型-三种子模型选型与建模流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent锂离子电池-ButlerVolmer速率参数速查

> 覆盖：§30.2.2 步骤 4 的 Echem Rate 参数（#L94866-#L94887）

## 参数与符号对照

| 界面字段 | 理论指南符号/含义 | 出处 |
|:---|:---|:---:|
| Exchange Current Density | i0，式18.9 | #L94866 |
| ce Rate Exponent | α1，式18.9 | #L94868 |
| (csmax-cs) Rate Exponent | α2，式18.9 | #L94870 |
| cs Rate Exponent | α3，式18.9 | #L94872 |
| Anodic Transfer Coefficient | αa，式18.9 | #L94874 |
| Cathodic Transfer Coefficient | αc，式18.9 | #L94876 |
| Equilibrium Potential | 式18.9 中的平衡电势项 | #L94878 |

## 做法与边界

- **定制平衡电势**：可用 DEFINE_EC_KINETICS_PARAMETER 用户自定义函数替代常值 Equilibrium Potential #L94882。
- **线性化选项**：勾选 **Use Linearized Butler-Volmer Equation** 改用式18.10 的线性化形式 #L94884。
- 其余阴极/阳极参数填法见 [[Fluent锂离子电池-启用与设置流程]] 步骤 4；符号引用 Fluent Theory Guide 式18.9。

## 相关

- [[Fluent锂离子电池-启用与设置流程]]
- [[Fluent锂离子电池模型-全电极与固液分区限制]]
- [[FluentMSMD电池模型-三种子模型选型与建模流程]]
