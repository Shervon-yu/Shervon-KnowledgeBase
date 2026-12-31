---
type: concept
title: FluentVOF显式子时间步与每迭代求解设置流程
question: Fluent 显式 VOF 子时间步 Courant 数与计算准则怎么设，何时选 Solve VOF Every Iteration？
description: 显式 VOF 子时间步：默认 Courant 0.25、速度基/通量基公式（26.15/26.16）、Flux Averaged、Hybrid 默认、Global Courant 打印；Solve VOF Every Iteration 的启停条件与代价。
aliases: ["VOF子时间步", "显式VOF Courant数", "Solve VOF Every Iteration"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.11
    lines: "#L87737-#L87793"
related: ["[[FluentVOF相局域紧致格式与显式时间步设置]]", "[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF显式子时间步与每迭代求解设置流程

> 覆盖：《Ansys Fluent User's Guide》（#L87737-#L87793）。页型：P-02 操作流程页。

## 目标与前提
已启用显式 VOF 时间推进并需要控制界面稳定时间步。

## 有序步骤
在 Variable Time Step 设置选速度基/通量基/混合并定 Courant 数；按需启用每迭代解 VOF。

### 显式 VOF 子时间步（`#L87737-#L87783`）

- 显式 VOF 的体积分数在每个时间步解一次或每次迭代解一次；子时间步控制在 Multiphase Model 的 Expert Options 对话框设置（`#L87737-#L87743`）。
- Fluent 根据自由液面附近单元的最大 Courant 数自动细化 VOF 子时间步：最大允许 Courant 数默认 **0.25**，即子时间步不得超过界面单元中流体最小空出时间（transit time）的约 1/4（`#L87749-#L87751`）。
- 子时间步由下列准则计算（`#L87755-#L87767`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t_v=\dfrac{C\,\Delta x}{V_{fluid}}$ | （26.15） |
| **文字式** | $\text{速度基时间步}=\dfrac{\text{最大允许 Courant 数}\times\text{单元尺寸}}{\text{流体相对速度}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t_f=\dfrac{C\,V}{\sum U_f}$ | （26.16） |
| **文字式** | $\text{通量基时间步}=\dfrac{\text{最大允许 Courant 数}\times\text{单元体积}}{\sum\text{单元出流流量}}$ |  |

式 26.15 为 **Velocity Based**，式 26.16 为 **Flux Based**；$C$ 为最大允许 Courant 数，$V_{fluid}$ 为流体相对速度，$\Delta x$ 为单元尺寸，$V$ 为单元体积，$U_f$ 为单元出流量（`#L87755-#L87765`；OCR 对上标符号不完整，符号口径以文字定义为准）。

- **Flux Averaged**：把 Flux Based 结果在相邻单元间做体积平均（`#L87767`）。
- **Hybrid（默认）**：混合 Velocity Based 与 Flux Averaged（`#L87771`）。Flux Based 最保守，Velocity Based 最激进，Flux Averaged 与 Hybrid 介于两者之间；激进方法节省界面重构时间，但截断误差更大，需要更多迭代（`#L87773-#L87777`）。
- **全局 Courant 打印值**：控制台以 `Global Courant Number [Explicit VOF Criteria]` 打印全局 Courant 数，其按已计算的子时间步定义为 $C_{global}=C\,\Delta t_{global}/\Delta t_{sub}$，其中 $C$ 为最大允许 Courant 数，$\Delta t_{global}$ 为全局时间步，$\Delta t_{sub}$ 为求解器算出的子时间步；该关系原文未编号（`#L87779-#L87783`）。

### Solve VOF Every Iteration（`#L87785-#L87793`）

- 默认：每个时间步只解一次体积分数方程，因此其它输运方程的对流通量系数不会在每个迭代步都更新。
- 启用后：每次迭代都解体积分数，对流项更新更充分，但稳定性较差、计算成本更高。
- 在滑移网格、带 layering/remeshing 的动网格中启用本选项，结果更准但代价更大（`#L87793`）。

## 完成判据与注意
激进 vs 保守设置权衡；动网格滑移/重构时考虑每迭代求解的稳定性代价。

## 相关
- [[FluentVOF相局域紧致格式与显式时间步设置]]
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]
- [[Ansys Fluent User's Guide]]
