---
type: concept
title: Fluent旧case读入-UNS与RAMPANT的求解模式映射
question: 读入 Fluent/UNS 或 RAMPANT 的旧版 case 时，Fluent 会自动映射成哪种求解模式，旧 data 还能读吗？
description: 说明旧版 Fluent/UNS 3/4 与 RAMPANT 2/3/4 的 case 可像当前 case 一样读入，UNS 自动选压力基求解器，RAMPANT 自动选密度基隐式求解器，UNS 4 与 RAMPANT 4 的 data 可按当前 data 读取。
aliases: [Fluent UNS case, Fluent RAMPANT case, Fluent旧版case, Fluent求解器模式映射]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.5 Reading Old Fluent Files
    lines: "#L32003-#L32012"
related:
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent旧case读入-UNS与RAMPANT的求解模式映射

> 覆盖：《Ansys Fluent User's Guide》§3.5（#L32003-#L32012）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

旧版 Fluent 的 case 文件（Fluent/UNS、RAMPANT）可在当前 Fluent 中读取，Fluent 按来源自动选择求解模式（《Ansys Fluent User's Guide》§3.5，#L32003-#L32007）。

### 自动映射规则

| 旧文件来源/版本 | 读入后的行为 | 出处 |
|:---|:---|:---|
| Fluent/UNS 3 或 4 的 case | 像当前 case 一样读入；自动选择 **Pressure-Based** 求解器 | #L32005-#L32009 |
| RAMPANT 2、3 或 4 的 case | 像当前 case 一样读入；自动选择 **Density-Based** + **Explicit** 求解器 | #L32007-#L32011 |
| Fluent/UNS 4 或 RAMPANT 4 的 data | 像当前 data 一样读入 | #L32009-#L32012 |

### 适用范围与边界

- 自动映射只保证读入时选择对应的求解模式，不改变旧文件的数值设置；读入后仍需自行核对模型与材料（#L32005-#L32011）。
- 求解模式的能力与限制见 [[Fluent求解模式与分析能力范围]]。
- legacy 与 CFF 的文件格式差异见 [[Fluent文件格式-CFF与legacy读写规则]]。
- 压力基求解器的算法与欠松弛见 [[Fluent压力速度耦合算法与欠松弛]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent求解模式与分析能力范围]]：Pressure-Based 与 Density-Based 的能力边界。
- [[Fluent压力速度耦合算法与欠松弛]]：压力基求解器的耦合算法与松弛。
- [[Fluent文件格式-CFF与legacy读写规则]]：旧格式与默认 CFF 的读写差异。
- [[Ansys Fluent User's Guide]]：§3.5 原文。