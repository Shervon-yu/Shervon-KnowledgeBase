---
type: concept
title: Fluent伴随求解-一致性检查-Warning与Error
question: Fluent 伴随求解器初始化或评估观测量时执行的一致性检查，Warning 与 Error 分别会怎样处理、原算例设置会不会被改？
description: 依据用户指南 §48.2.1.1，说明一致性检查在迭代前执行，Warning 只打印警告并退回受支持设置、不改原设置，Error 则打印错误并使伴随不运行、需手动修改。
aliases: [adjoint consistency checks, adjoint warning error, 伴随一致性检查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.1.1
    lines: "#L129127-#L129137"
related: ["[[Fluent伴随求解-模型适用范围]]", "[[Fluent伴随求解-适用模型与边界条件限制]]", "[[Fluent伴随残差诊断-不收敛原因与命令]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-一致性检查-Warning与Error

> 覆盖：《Ansys Fluent User's Guide》§48.2.1.1（`#L129127-#L129137`）。

## 单点断言

在初始化伴随求解器或评估观测量时、迭代开始之前，Fluent 执行一致性检查（`#L129129`）：**Warning** 只说明不一致但不禁止继续——伴随仍运行，但不支持的设置会在伴随计算中退回对应的受支持设置，结果质量可能更差，返回流动计算时原设置保持不变、修改不会迁移回原算例；**Error** 表示模型或边界条件与当前伴随实现不兼容——伴随不运行，必须在控制台按解释性错误手动修改所指设置后再运行（`#L129131-#L129137`）。

## 依据

- 这些要求是伴随求解器的建模限制，不是常规流动求解器的严格条件（`#L129127`）；支持范围见 [[Fluent伴随求解-模型适用范围]]，白名单见 [[Fluent伴随求解-适用模型与边界条件限制]]。
- 不支持的模型在伴随初始化时以 Warning 报告，同时也是伴随残差不收敛的常见原因之一（`#L130018-#L130026`）。
- profile 定义的边界条件在初始化伴随求解器时不应出现警告（`#L129121`）。

## 适用范围与边界

- Warning 后的结果可能质量更差，但不阻止计算；Error 必须先改设置（手动），不能靠稳定化绕过。
- 残差不收敛时的分支排查见 [[Fluent伴随残差诊断-不收敛原因与命令]]。

## 相关

- [[Fluent伴随求解-模型适用范围]]：哪些模型/边界进入检查清单。
- [[Fluent伴随求解-适用模型与边界条件限制]]：物性与边界条件白名单。
- [[Fluent伴随求解-稳定化方案]]：检查通过后仍迭代不稳定时的策略。
