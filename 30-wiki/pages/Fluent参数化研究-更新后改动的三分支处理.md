---
type: concept
title: Fluent参数化研究-更新后改动的三分支处理
question: 更新 Base DP 后新增/删除参数、改了 case 设置或更新过程中改动 base case，会弹什么提示，应选哪个分支？
description: 依据用户指南 §46.6.8.3–§46.6.8.4：更新 Base DP 后增删参数、改 case 设置或更新中改 base 会提示 Create a new study、Discard changes、Reset the study and design points and use changes；仅更新中弹窗的 Create/Reset 附自动继续复选框。
aliases: [Fluent parametric study changed after update, Reset the study and design points, Fluent Create a new study parametric]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.6.8.3
    lines: "#L126001-#L126040"
  - book: Ansys Fluent User's Guide
    section: §46.6.8.4
    lines: "#L126041-#L126087"
related:
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Fluent参数化研究-复用已加载Case免读Case的三前提]]"
  - "[[Fluent参数化研究-设计点报告设置须早于更新]]"
  - "[[Fluent参数化研究-已声明的已知限制清单]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-更新后改动的三分支处理

> 覆盖：《Ansys Fluent User's Guide》§46.6.8.3–§46.6.8.4（`#L126001-#L126087`）。

## 断言

触发条件（任一）：
1. 已更新 Base DP 后**新增/删除输入或输出参数**；
2. 修改 case 设置后再尝试把另一 DP 设为 current；
3. 更新某 DP 时对已更新 base case 做了除“通过 DP 表改输入参数值”外的显式改动。

触发后 Fluent 提示三选一，使所有 DP 基于一致设置：

| 分支 | 作用 |
|:---|:---|
| `Create a new study` | 以改动后的 case 新建研究 |
| `Discard changes` | 丢弃对已更新 base case 的改动 |
| `Reset the study and design points and use changes` | 用改动重置研究与所有设计点，使全部 DP 采用新设置 |

## 条件差异

- 若提示在**正在更新过程中**弹出，选择 `Create a New Study` 或 `Reset the Study` 时另有 `Automatically proceed with design point updates` 复选框。
- 以下两类场景虽弹同一提示但**没有**自动继续选项：① Base DP 更新后增删输入/输出参数；② 改一个或多个 case 设置后再把其他 DP 设为 current。

## 适用边界

- 想避免三分支重置，所有参数与后处理对象要在首次更新 Base DP 前设置好（§46.1）。
- 更新后再改报告设置只影响之后生成的报告，不回填已更新设计点（见 [[Fluent参数化研究-设计点报告设置须早于更新]]）。

## 相关

- [[Fluent参数化研究-更新流程与数据初始化]]：首次/后续更新步骤。
- [[Fluent参数化研究-复用已加载Case免读Case的三前提]]：Read Case=No 三前提。
- [[Fluent参数化研究-设计点报告设置须早于更新]]：报告时序。
- [[Fluent参数化研究-已声明的已知限制清单]]：已知限制。
- [[Ansys Fluent User's Guide]]：本页出处章。
