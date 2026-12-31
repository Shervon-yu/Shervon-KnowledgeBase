---
type: concept
title: Fluent表达式示例-受控出口温度
question: 如何在受控出口温度示例中查读各命名表达式的定义、更新频率与赋给入口温度的操作？
description: 依据用户指南 §5.4.3：稳态管流部分壁面 350 K、目标出口 320 K；给出 TStart、TTarget、TMaxOut、TInCurrent、relax、TAdjust、TIn 七个命名表达式的定义、每 10 次迭代的反馈控制律与赋给入口 Temperature 的步骤速查。
aliases: [Controlled Outlet Temperature, TAdjust, TIn expression, 入口温度反馈控制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.4
    lines: "#L35003-#L35310"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent命名表达式的命名与使用约束]]", "[[Fluent表达式示例-抛物线入口与时变入口]]", "[[Fluent表达式示例-参数化攻角受力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式示例-受控出口温度

## 查询对象与口径

- 对象：§5.4.3 的反馈控制示例；问题为稳态层流管流、管壁部分加热到 350 K、控制目标是使出口温度达到 320 K，通过调节入口温度实现（`#L35133-#L35139`）。
- 表达式返回值按 Profile Update Interval 更新；本示例通过 `Iteration` 取模实现每 10 个迭代步更新一次控制器。

## 表达式键值表

| 名称 | 定义/作用 | 初始化或取值口径 |
|:---|:---|:---|
| `TStart` | 初始/目标计算用入口温度参考 | 设初值（示例给定入口起始温度） |
| `TTarget` | 出口目标温度 | `320 [K]` |
| `TMaxOut` | 出口最高温度观测 | 对出口位置取 `Maximum(StaticTemperature, ...)` |
| `TInCurrent` | 当前入口温度 | 保存当前入口温度设定值，供迭代更新 |
| `relax` | 松弛因子 | 控制每次调整步长，防止振荡 |
| `TAdjust` | 调整量 | `(TTarget - TMaxOut) * relax` 型反馈（原文式 5.2） |
| `TIn` | 赋给入口 Temperature 的最终表达式 | 当 `mod(Iteration,10)=0` 时更新为 `TInCurrent + TAdjust`；其余迭代保持 `TInCurrent`（原文式 5.3） |

> 各表达式原文的逐字符拼写、括号与单位见 `#L35141-#L35197`；本表给出查读口径，不把 OCR 可能的符号缺失当公式改写依据。

## 操作步骤速查

1. 在 Named Expressions 中依次新建上述常量、观测量与控制器表达式，`relax` 取适于稳定的值（过大会振荡）。
2. 将 `TIn` 赋给入口边界的 Temperature 字段；入口温度随迭代每 10 步按反馈律更新。
3. 监控出口最高温度是否收敛到 `TTarget=320 K`；若振荡先减小 `relax`。

## 边界

- 本示例是反馈式边界调节，不是对能量方程的修改；目标温度单位用 K，表达式均须满足量纲一致。
- 原文图 5.11–5.13 为对话框/结果截图，不引用；运算语义见 [[Fluent表达式语法与单位校验]]。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式的变量来源与引用语法]]
- [[Fluent表达式示例-抛物线入口与时变入口]]
- [[Ansys Fluent User's Guide]]
