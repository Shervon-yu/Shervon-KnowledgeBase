---
type: concept
title: Fluent伴随后处理-Adjoint Reporting标量报告流程
question: Fluent 伴随后处理中如何在 Adjoint Reporting 对话框对一个边界输出观测量对各项边界设置的灵敏度报告，结果怎样解读与保存？
description: 依据用户指南 §48.2.4，给出 Design→Gradient-Based→Reporting... 的入口、选边界、Report 列出的内容（如速度每改 1 m/s 力变多少 N）、线性外推性质与 Write 保存。
aliases: [Adjoint Reporting, scalar adjoint report, 伴随标量报告]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.4
    lines: "#L130470-#L130490"
related: ["[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Fluent伴随后处理-形灵敏度正方向与最优位移]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随后处理-Adjoint Reporting标量报告流程

> 覆盖：《Ansys Fluent User's Guide》§48.2.4（`#L130470-#L130490`）。

## 目标与前提

在已得到伴随解的前提下，对单个边界的观测量灵敏度做标量数值报告；入口 Design → Gradient-Based → Reporting...，打开 Adjoint Reporting 对话框（`#L130470-#L130490`）。

## 有序步骤

1. 在 Adjoint Reporting 对话框的 Scalar Data 中选择要报告的**单个边界**（`#L130470-#L130490`）。
2. 点击 **Report**：列出该边界条件设置及观测量对各设置（含边界速度等）的灵敏度，例如“边界速度每改变 1 m/s，力改变 54.2 N”（`#L130470-#L130490`）。
3. 需要留档时点 **Write...** 把报告写到命名文件（`#L130470-#L130490`）。

## 完成判据与注意

- 报告数值是**线性外推近似**，仅在当前流场状态附近成立；伴随解对应当前流场（见 [[Fluent伴随求解器-离散伴随原理]]）。
- 报告只针对所选单个边界；全部灵敏度场变量与向量场见 [[Fluent伴随求解-观测导数后处理与场变量]]、[[Fluent伴随求解-观测导数后处理与场变量]]。

## 相关

- [[Fluent伴随求解-观测导数后处理与场变量]]：报告中的边界设置灵敏度与场变量的对应。
- [[Fluent伴随求解-观测导数后处理与场变量]]：灵敏度场与向量场总表。
- [[Fluent伴随后处理-形灵敏度正方向与最优位移]]：法向形灵敏度正负号口径。
