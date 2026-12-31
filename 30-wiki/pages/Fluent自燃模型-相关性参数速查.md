---
type: concept
title: Fluent自燃模型-相关性参数速查
question: Autoignition Model 对话框里 Ignition Delay 与 Knock 的四条相关式（Hardenburg、 Douaud、Generalized）各需输入哪些参数，默认值在哪里查？
description: 查表：Hardenburg=指前因子、压力指数、活化能、十六烷值；Generalized=式10.9八参数（含温度/转速/压力/当量比/辛烷值指数）；Douaud=指前因子、压力指数、活化温度、辛烷值、辛烷指数；Knock Generalized 同式10.9；默认值见 Theory Guide。
aliases: [Hardenburg parameters, Douaud parameters, Generalized autoignition correlation, Activation Temperature, Octane Number]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §21.2
    lines: "#L75282-#L75367"
related: ["[[Fluent自燃模型-敲缸与诱导期模型选型对照]]", "[[Fluent火花模型-参数字段与旧模型切换速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自燃模型-相关性参数速查

> 覆盖：§21.2 参数对话框部分（#L75282-#L75367，图 21.4 Knock Model #L75282、图 21.5 Ignition Delay Model #L75286）

## 查询对象与口径

Species Model 下启用 **Knock Model** 或 **Ignition Delay Model** 后的相关式输入区；选定 Correlation 后参数面板随相关式切换（Knock 页默认 Douaud，Ignition Delay 页默认 Hardenburg）#L75282-#L75300。各参数的单位以面板标签为准，原文仅列名称；常数默认值见 Theory Guide 对应相关性小节（原文指向 §21.2 未逐项列出数值）#L75350-#L75354。

### Ignition Delay 模型

| 相关性 | 输入参数（原文名称） | 说明 / 依据 |
|:---|:---|:---|
| **Hardenburg** | Pre-Exponential；Pressure Exponent；Activation Energy；**Cetane Number** | 柴油自燃延迟常用相关式；含十六烷值 #L75292-#L75306 |
| **Generalized**（理论指南式 10.9） | Pre-Exponential；Temperature Exponent；Activation Energy；RPM Exponent；Pressure Exponent；Equivalence Ratio Exponent；Octane Number；Octane Number Exponent | 通用八参数相关式；同时可拟合温度、压力、转速、当量比与燃料性质 #L75308-#L75312 |

### Knock 模型

| 相关性 | 输入参数（原文名称） | 说明 / 依据 |
|:---|:---|:---|
| **Douaud** | Pre-Exponential；Pressure Exponent；**Activation Temperature**；Octane Number；Octane Exponent | SI 发动机敲缸经验式；注意是 Activation Temperature 而非 Activation Energy #L75320-#L75334 |
| **Generalized**（理论指南式 10.9） | Pre-Exponential；Temperature Exponent；Activation Energy；RPM Exponent；Pressure Exponent；Equivalence Ratio Exponent；Octane Number；Octane Number Exponent | 与 Ignition Delay 的 Generalized 同为式 10.9 的八参数形式 #L75336-#L75340 |

### 其他相关选择项

- 在 Species Transport 与 Partially Premixed 模型下选 Ignition Delay，会出现 **Fuel Species** 下拉，须指定燃料相物种 #L75280、#L75290。
- 模型设置步骤：Name（可选）；激活 Knock model / Ignition Delay model 复选框；选 Correlation；输入常数；点 OK #L75290-#L75346。

| 项 | 说明 | 依据 |
|:---|:---|:---|
| 相关式默认 | Knock 页默认 **Douaud**；Ignition Delay 页默认 **Hardenburg**（原文以“默认显示…”表述） | #L75282-#L75300 |
| 默认常数来源 | Theory Guide 的 Hardenburg correlation、Douaud correlation 等对应小节 | #L75350-#L75356 |
| 有效性范围 | Knock 模型仅用于敲缸倾向指示/自燃时刻预测；常数须按发动机燃料标定 | #L75362-#L75366 |

## 使用提示

- Generalized 同时含 Octane Number 与 Octane Number Exponent（或无 Octane Exponent）；别把 Douaud 的 Activation Temperature 错填 Activation Energy，两者名称不同 #L75320-#L75340。
- Hardenburg 的 Cetane Number 与 Knock 两式的 Octane Number 不可互换模型输入；柴油看十六烷值、汽油看辛烷值 #L75292-#L75334。
- 实际常数默认值不在本节给出，运行时以面板显示或 Theory Guide 等值核对；本页不臆造数值 #L75350-#L75354。
- Correlation 切换会重置/更换参数字段；切换后须重查每个字段再进行标定 #L75300、#L75336。

## 相关

- [[Fluent自燃模型-敲缸与诱导期模型选型对照]]
- [[Fluent火花模型-参数字段与旧模型切换速查]]
