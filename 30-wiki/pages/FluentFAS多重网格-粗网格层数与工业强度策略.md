---
type: concept
title: FluentFAS多重网格-粗网格层数与工业强度策略
question: Fluent 密度基显式求解器的 FAS 多重网格如何启用与设置粗网格层数，工业强度 FAS 策略包含哪些参数？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.4.7 与 §36.5.5，给出 FAS 适用求解器、粗网格层数默认建议与停止规则、残差光滑使 CFL 翻倍的设置、工业强度 FAS 的 Pre/Post-Sweeps、Correction Reduction、Correction Smoothing 与 Courant Number Reduction 默认值。
aliases: [FAS多重网格, Full-Approximation Storage, 工业强度FAS, Corresidual Smoothing, Correction Reduction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.4.7
    lines: "#L104470-#L104509"
  - book: Ansys Fluent User's Guide
    section: §36.5.5
    lines: "#L104694-#L104753"
related: ["[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent代数多重网格AMG-循环类型与粗化松弛参数]]", "[[Fluent空间离散格式的选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFAS多重网格-粗网格层数与工业强度策略

## 定义

FAS（Full-Approximation Storage）多重网格是密度基**显式**格式的可选组件；密度基隐式格式默认始终开启 AMG 多重网格（`#L104472`）。FAS 在逐层更粗的网格上求解，再把修正传回原细网格，从而加快解的传播速度、加速收敛（`#L104480`）。

**关键限制**：FAS 不能与显式时间推进（explicit time stepping）同用，因为粗网格修正会破坏细网格解的时间精度（`#L104474-#104476`）。

除收敛困难外，对多数问题设置非零粗网格层数后不再需要其他 FAS 参数；显式格式几乎都能从 FAS 收敛加速中获益，因此通常应设非零层数（`#L104472`）。

## 粗网格层数设置（§36.4.7.1）

- 粗网格层由相邻"细"单元凝聚（agglomerate）为一个"粗"单元形成；最优层数依赖问题（`#L104480-#104482`）。
- **推荐起点**：多数问题 4 或 5 层；大三维问题可增加层数（每级需额外内存，受内存限制）；若怀疑多重网格导致收敛困难，可减少层数（`#L104482-#104486`）。
- **自动提前停止**：若在建成所请求层数前已达到只剩 1 个单元的粗网格层，Fluent 就此停止。例如请求 5 层而第 4 层只有 1 个单元，则只建 4 层（第 4、5 层相同）（`#L104488`）。
- **设置位置**：Solution Controls 任务页的 Multigrid Levels（`#L104490-#104492`）；或 Advanced Solution Controls 对话框 Multigrid 页 FAS Multigrid Controls 下的 Max Coarse Levels（`#L104494`）。两处自动同步（`#L104496`）。
- **检查**：粗网格层在首次开始迭代时创建；先迭代一步，再用 Info → Size（Domain 功能区）列出每层单元数；满意则继续，否则调整层数再查（`#L104498`）。Fluent 状态求解器中的 Multigrid Levels 与 Advanced 对话框设置保持一致。

## 残差光滑以增大 Courant 数（§36.4.7.2）

- 密度基显式下，隐式残差光滑（残差平均）可降低时间步长限制、允许更大的 Courant 数；隐式光滑按 Theory Guide 用迭代 Jacobi 法实现（`#L104504`）。
- **默认**：Iterations for Residual Smoothing = 0，即关闭；设为 1 或更大后可填 Smoothing Factor（`#L104508`）。
- **经验**：Smoothing Factor 0.5、2 遍 Jacobi 光滑通常足以把 Courant 数翻倍（`#L104508`）。

## 收敛困难与"工业强度"FAS（§36.5.5）

FAS 仅由密度基显式格式使用（`#L104698-#104700`）。设置好粗网格层数后一般无需改 FAS 参数；若遇收敛困难：

- **残差趋平、"卡住"**（如细长管道中多重网格对压力信息传播过慢）：把 Solution Controls 的 Multigrid Levels 设为 0 关闭多重网格（`#L104702-#104704`）。
- **收敛极慢**：可试"工业强度（industrial-strength）"FAS，加快解修正的传播（`#L104706-#104708`）。其策略为（`#L104718-#104728`）：
  1. 增加进入更粗层前每层迭代次数——把 FAS Multigrid Controls（不是 Algebraic Multigrid Controls）下的 Pre-Sweeps 尝试增至 10（`#L104740`）；
  2. 增加从粗层返回后每层迭代次数——把 Post-Sweeps 增至 10（`#L104746`）；
  3. 粗层到细层传递全部修正而非折减值——Correction Reduction 默认 0.6，改为 1 传全部值（`#L104748`）；
  4. 不光滑插值修正——Correction Smoothing 默认做插值后光滑，设为 0 关闭（`#L104750`）。
- **其他参数**：Species Correction Reduction 仅在组分输运建模时出现，控制组分修正的折减以稳定多重网格（`#L104748`）；Courant Number Reduction 对粗网格层（除最细层外）折减 Courant 数，默认 0.9，因为不规则粗单元上稳定极限不如细网格精确（`#L104752`）。
- **使用时机与代价**：这些设置非常激进，默认解信息经多重网格传递时已较准确；只有在迭代足够多、解已有良好起步后才可尝试。过早使用（解远离正确值时）无益且可能不稳定，因为错误值会被迅速传播回原网格。通常减少总迭代数，但每个多重网格循环计算量大增——更少但更长的迭代（`#L104710-#104712`）。

## 适用范围与边界

- 密度基显式：FAS 可选、AMG 始终默认；密度基隐式：默认 AMG，不适用 FAS（`#L104472`）。
- FAS 不可与显式时间推进同用（`#L104476`）。
- 公式型参数含义（β₁、β₃、修正折减等）见 Theory Guide 的 Multigrid Cycles 与 FAS Multigrid 章节；本页只给用户指南中的默认值与操作阈值（`#L104596`、`#L104748-#104752`）。

## 相关

- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent代数多重网格AMG-循环类型与粗化松弛参数]]
- [[Fluent空间离散格式的选择]]
- [[Fluent伪时间方法-局部与全局时间步及松弛]]
