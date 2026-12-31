---
type: concept
title: Fluent参数化研究-复用已加载Case免读Case的三前提
question: 什么情况下可以把 Read Case Before Each Design Point Update 设为 No，直接复用当前已加载的 case 更新设计点？
description: 依据用户指南 §46.6.8.2：Read Case=No 必须同时满足三个前提——仅顺序更新、只有操作条件参数变化、没有任何网格变化（不含 dynamic mesh、mesh morphing、mesh adaptation）；满足时更新流程不再额外读 case，但应用参数与初始化/读数据语义随 Case Settings/Base Data/Previous Updated 不同。
aliases: [Read Case Before Each Design Point Update, Fluent parametric Read Case No, 参数化研究复用已加载case]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.6.8.2
    lines: "#L125978-#L126000"
related:
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Fluent参数化研究-已声明的已知限制清单]]"
  - "[[Fluent参数化研究-更新方式与并行更新]]"
  - "[[Fluent参数化研究-设计点工作目录切换与动画存储规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-复用已加载Case免读Case的三前提

> 覆盖：《Ansys Fluent User's Guide》§46.6.8.2 Reusing the Loaded Case（`#L125978-#L126000`）。

## 断言

右键切换 **Read Case Before Each Design Point Update**：

| 取值 | 行为 |
|:---|:---|
| `Yes`（默认） | 每次设计点更新都读 case |
| `No` | 不额外读 case，复用当前已加载的 case，并按所选初始化方法重置或继续 |

**`No` 必须同时满足的三前提**（缺一不可）：
1. **只能用于 Sequential（顺序）更新**；
2. **只有操作条件（operating condition）参数变化**；
3. **没有任何网格变化**——不包括 dynamic mesh、mesh morphing、mesh adaptation。

## 不同初始化方法的流程差异（Read Case=No 列）

| 初始化方法 | Read Case=No 时流程 |
|:---|:---|
| Case Settings | Set current → 应用参数 → 初始化（即使已加载数据也**重新初始化**）→ 求解 |
| Base Data | Set current → 读 Base DP 数据 → 应用参数 → 求解 |
| Previous Updated | Set current → 应用参数 → 求解（串行下上一 case 已在会话） |

## 适用边界

- 任一前提不满足（并发、非 operating condition 参数、网格变化）就不能用 `No`，应保持 `Yes`。
- 该规则属于更新流程，调度方式另见 [[Fluent参数化研究-更新方式与并行更新]]。

## 相关

- [[Fluent参数化研究-更新流程与数据初始化]]：完整更新流程与初始化来源。
- [[Fluent参数化研究-已声明的已知限制清单]]：其他限制。
- [[Fluent参数化研究-更新方式与并行更新]]：Sequential/Concurrent。
- [[Fluent参数化研究-设计点工作目录切换与动画存储规则]]：DP 目录。
- [[Ansys Fluent User's Guide]]：本页出处章。
