---
type: concept
title: Fluent宏换热器-辅助流体物性与工况输入
question: 宏换热器里辅助流体的物性（常数比热或自定义焓）怎么选，固定换热量与固定入口温度两种工况各要输入哪些量，UDF 签名与返回值是什么？
description: 依据 §16.5.3.2.5，辅助流物性用 Auxiliary Fluid Properties Method：constant-specific-heat 给定值比热；user-defined-enthalpy 选用 UDF 返回焓、温度或比热（index 0 焓、1 温度、2 比热；d[n] 中 n=0 温度、1 压力、2 干度）；
aliases: [auxiliary fluid properties macro heat exchanger, user-defined-enthalpy, constant-specific-heat]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.3.2.5 Specifying the Auxiliary Fluid Properties and Conditions
    lines: "#L67311-#L67343"
related:
  - "[[Fluent宏换热器-非分组模型设置流程]]"
  - "[[Fluent宏换热器-核心孔隙模型参数与读入]]"
  - "[[Fluent宏换热器-分组模型设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent宏换热器-辅助流体物性与工况输入

## 物性方法（`#L67313-#L67325`）

在 Auxiliary Fluid 标签的 `Auxiliary Fluid Properties Method` 二选一：

| 方法 | 需要输入 | 出处 |
|:---|:---|:---|
| `constant-specific-heat` | 在 Auxiliary Fluid Specific Heat 字段填定值比热 | `#L67313` |
| `user-defined-enthalpy` | 在 Auxiliary Fluid Enthalpy UDF 下拉选自定义焓 UDF | `#L67313` |

自定义焓 UDF 须返回单值，按 `index` 区分（`#L67315-#L67325`）：
- index=0：返回**焓**（给定温度、压力、干度）；
- index=1：返回**温度**（给定焓、压力）；
- index=2：返回**比热**（给定温度、压力）。
- 输入参数 `d[n]` 的 n：0=温度、1=压力、2=干度（`#L67325`）。

## 两种工况的输入（`#L67329-#L67343`）

1. **由 Fluent 计算辅助流入口温度（给定换热量）**（`#L67329-#L67335`）：
   - Model Data 标签启用 `Fixed Heat Rejection`；
   - 在 Auxiliary Fluid 标签填 Heat Rejection（即 Theory Guide 式 6.15 的 $q_{total}$）；
   - 填 Initial Temperature，作为 Fluent 对入口温度的初始猜测（Theory Guide 式 6.11/6.13 中的对应量）。
2. **由 Fluent 计算芯体总换热量（给定辅助流入口温度）**（`#L67337-#L67341`）：
   - Model Data 标签启用 `Fixed Inlet Temperature`；
   - 在 Auxiliary Fluid 标签填 Inlet Temperature（Theory Guide 式 6.11/6.13 中的量）。
3. **用 User Defined Enthalpy 时必须补填**（`#L67343`）：Inlet Pressure（$p_{in}$，式 6.21）与 Inlet Quality（式 6.20）。

## 边界

- 只有 `simple-effectiveness-model` 允许辅助流物性随压力/温度变化从而模拟相变；NTU 模型不能模拟辅助流相变（`#L67089`、`#L67125`）。因此自定义焓+入口干度组合的相变用法受传热模型选择约束。

## 相关

- [[Fluent宏换热器-非分组模型设置流程]]
- [[Fluent宏换热器-核心孔隙模型参数与读入]]
- [[Fluent宏换热器-分组模型设置流程]]
