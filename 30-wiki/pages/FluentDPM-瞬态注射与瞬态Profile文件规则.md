---
type: concept
title: FluentDPM-瞬态注射与瞬态Profile文件规则
question: Fluent DPM 怎样用瞬态 profile 指定随时间或曲轴角变化的注射点属性，.ttab 文件怎样读入、可赋给哪些属性、单位与命名有什么硬要求？
description: 依据 Fluent 2024 R2 用户指南 §24.3.23，说明瞬态 profile 可赋给 (Total) Mass Flow Rate、X/Y/Z Velocity、Velocity Magnitude、Cone Angle（视注射类型）；须先以 File/Read/Profile（.ttab）或 read-transient-table 读入；profile 名不超过 63 字符；
aliases: [transient profiles, .ttab, read-transient-table, transient injection, Point Properties for Transient Injections]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80849-#L80878"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-File注射的稳态与非稳态格式规则]]", "[[FluentDPM-Cone注射几何参数与旋流分数]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-瞬态注射与瞬态Profile文件规则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义与可赋属性

瞬态颗粒模拟常需随时间变化的注射条件，最多数点属性可随时间变化；方法之一是用 `DEFINE_DPM_INJECTION_INIT` 初始化函数；更简便的是用基于时间或曲轴角（crank angle）的**瞬态 profile** 赋给下列点属性（取决于所选注射类型）（§24.3.23，`#L80851-#L80853`）：

- (Total) Mass Flow Rate
- X-、Y-、Z-Velocity
- Velocity Magnitude
- Cone Angle

## 读入与命名

- 读入方式：`File/Read/Profile...` 选扩展名 `.ttab` 的瞬态 profile 表格文件，或用 `read-transient-table` 文本命令（`#L80855-#L80857`）。
- **profile 名称不得超过 63 个字符**（`#L80859`）。

## 赋值规则

在 Set Injection Properties 的 Point Properties 页，读入瞬态 profiles 后每个可变量可从 **Method** 下拉选 **constant（默认）** 或 **profile**；选 profile 后还须在 Value 列出现的下拉中选对应 profile。文件中作为独立插值变量的时间或曲轴角**不能**再被选作 profile（`#L80872-#L80874`）。

## 单位硬要求

**profile 文件中所有量（包括坐标值）都必须用 SI 单位**：Mass Flow Rate 用 kg/s、Velocity 用 m/s、Cone Angle 用 **rad**；**Fluent 读取 profile 文件时不做单位换算**（`#L80876-#L80878`）。

## 示例

手册给出一个注射在 2.5 ms 注射时间内分 3 个区间的 .ttab 示例：第 2 段（约 0.02251–0.02999 s 区间以零值插值）速度提高到 5 m/s（示例表见 `#L80863-#L80870`）。

## 相关

- [[FluentDPM-Cone注射几何参数与旋流分数]]：Cone Angle 的物理含义。
- [[FluentDPM-File注射的稳态与非稳态格式规则]]：另一种随时间变化的注射输入。
- [[FluentDPM-注射类型与初始条件概述]]：点属性总览。
