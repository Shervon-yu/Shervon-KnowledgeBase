---
type: concept
title: Fluent Web界面-Pause与Interrupt的停止语义
question: Fluent Web 界面的 Pause 与 Interrupt 对迭代循环、journal 和后处理分别有什么不同后果？计算中做后处理应选哪个？
description: 依据用户指南 §47.3.3.7 与 §47.3.1.8：Pause 停在安全停止点但不退出迭代循环，稳态在当前迭代后、瞬态在当前时间步后最早安全点停；Interrupt 正式退出迭代循环，并使正在运行的 journal 完全退出；Pause 后只能 Interrupt 或 Resume；计算中做后处理推荐 Pause 以改善性能。
aliases: [Fluent web Pause, Fluent web Interrupt, Fluent web Resume, Pause vs Interrupt Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3.1.8
    lines: "#L127304-#L127342"
  - book: Ansys Fluent User's Guide
    section: §47.3.3.7
    lines: "#L127731-#L127742"
related:
  - "[[Fluent Web界面-界面控件与操作速查]]"
  - "[[Fluent Web界面-批处理空闲超时与远程文件规则]]"
  - "[[Fluent Journal文件-录制与回放规则]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-Pause与Interrupt的停止语义

> 覆盖：《Ansys Fluent User's Guide》§47.3.3.7 Pause/Interrupt（`#L127731-#L127742`）与 §47.3.1.8 Results Arc 的按钮说明（`#L127332-#L127342`）。

## 定义

Web 界面在 Results Arc 提供计算控制：计算进行中可选 `Interrupt` 或 `Pause`；暂停后可再选 `Interrupt` 或 `Resume`（`#L127332-#L127342`）。二者停止层级不同。

## 判据对照

| 动作 | 稳态 | 瞬态 | 迭代循环 | journal 后果 | 恢复/后续 |
|:---|:---|:---|:---|:---|:---|
| **Pause** | 推进到当前迭代之后最早的安全停止点 | 推进到当前时间步之后最早的安全停止点 | **不退出**迭代循环 | 不退出 journal，之后可继续使用该 journal（`#L127737`） | 可 Resume；也可再 Interrupt |
| **Interrupt** | 退出迭代循环 | 退出迭代循环 | **正式退出**迭代循环 | 若正运行 journal 文件，求解器停止并**完全退出** journal 文件 | 不能用 Resume 继续原循环；必要时重新启动计算 |
| **Resume** | 仅在已 Pause 后可用 | 同左 | 恢复暂停的循环 | 继续原 journal | — |

## 推荐与边界

- **计算过程中要做后处理**：推荐 **Pause** 而非 Interrupt，以改善性能（`#L127739-#L127741`）；Pause 期间可读取结果但不退出循环，处理完 Resume。
- **需要彻底停止本次求解/让 journal 结束**：用 **Interrupt**；注意它会完全退出正在运行的 journal，后续由 journal 驱动的操作不会继续。
- Web 界面的停止语义只适用于 Web 会话；桌面 Fluent 的 Interrupt 行为另见 Fluent 求解控制页。批处理会话在 journal 停止后的保留/超时见 [[Fluent Web界面-批处理空闲超时与远程文件规则]]。
- 计算进行中禁止修改模型/求解/初始化设置、读 case/data、启动另一计算（§47.1.2）；要改设置须先停止到允许状态。

## 相关

- [[Fluent Web界面-界面控件与操作速查]]：Results Arc 与各控件。
- [[Fluent Web界面-批处理空闲超时与远程文件规则]]：批处理会话转交互后的 30 分钟超时。
- [[Fluent Journal文件-录制与回放规则]]：journal 生命周期。
- [[Fluent批处理运行与ExitOnError]]：批处理运行与退出。
- [[Ansys Fluent User's Guide]]：本页出处章。
