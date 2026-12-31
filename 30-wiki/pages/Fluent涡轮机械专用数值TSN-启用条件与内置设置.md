---
type: concept
title: Fluent涡轮机械专用数值TSN-启用条件与内置设置
question: Fluent 的 Turbomachinery-Specific Numerics（TSN）在什么求解器和伪时间方法下可用，启用后自动设置哪些高阶项松弛与限制器参数，收敛困难时如何退回？
description: §14.9：TSN 仅在 Turbo Models 启用、压力基求解器做稳态计算且 Pseudo Time Method 设为 Global Time Step 时可用；启用后自动采用 HOTR Convection Only（松弛因子 0.1）与修改参数的极限器过滤。收敛困难可关闭 TSN 并把动量伪时间显式松弛由 0.5 降至 0.1。
aliases: [TSN, Turbomachinery-Specific Numerics, 涡轮机械专用数值, HOTR Convection Only]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.9（整节）
    lines: "#L60348-#L60375"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]", "[[Fluent求解模式与分析能力范围]]", "[[Fluent求解控制与瞬态设置已知限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮机械专用数值TSN-启用条件与内置设置

## 启用条件

TSN（Turbomachinery-Specific Numerics）是内置的涡轮机械流动数值定制，用于帮助达到并加速稳态收敛（§14.9 #L60350-#L60350）。它**仅在**以下组合可用：

1. 启用 **Turbo Models**；
2. 使用 **pressure-based solver**，且为 **steady calculation**；
3. Pseudo Time Method 设为 **Global Time Step** 选项。

启用位置：Solution Methods Task Page 勾选 **Turbomachinery-Specific Numerics**（#L60350-#L60352）。

## 启用后激活的设置

TSN 会激活内置 solver customizations，并采用下列可选 solver 设置（#L60360-#L60370）：

| 设置 | TSN 启用时的取值 |
|---|---|
| High Order Term Relaxation（HOTR）Type | **Convection Only** |
| HOTR Relaxation Factor | 对所有变量 **0.1** |
| Apply Limiter Filter | 启用，并采用修改后的参数 |

禁用 TSN 会把上述选项恢复为默认值（#L60370）。

## 适用情形与失败回退

- 手册指出：Time Step Method 选 **Automatic**、使用较大 Time Scale Factor 并保持默认 pseudo time 设置时，TSN 对更快、更稳健收敛尤其有帮助（#L60372-#L60374）。
- 若启用 TSN 仍难收敛：建议**禁用 TSN**，并在 Solution Controls Task Page 把 momentum 的 pseudo time explicit relaxation 从默认 **0.5** 降到 **0.1**。手册称在默认设置和/或 TSN 无效时该做法已被证明能收敛，但速度会慢得多（#L60374）。

## 适用范围与边界

- 本页只记录 TSN 的可用条件、内置参数变化和回退建议；HOTR 与 limiter 的理论见原文引用章节，不在本页重建。
- TSN 仅针对 pressure-based steady 且 pseudo time 为 Global Time Step；其他求解器、瞬态或 local time step 设置不在其声明适用范围。
- 禁用 TSN 恢复默认，但若再启用应按上表重新由 TSN 管理这些选项。

## 相关

- [[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]
- [[Fluent求解模式与分析能力范围]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Ansys Fluent User's Guide]]
