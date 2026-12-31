---
type: concept
title: Fluent收敛条件-Res-m报告定义残差与停止判定
question: Fluent 的 Convergence Conditions 如何用报告定义值构造 Res-m 残差并停止计算，Res-m 与打印的 Pres-m 有何不同，Ignore … Before 与 Np 窗口各起什么作用？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.16，Convergence Conditions 可在 Solution→Reports→Convergence... 设置：以报告定义（surface/volume integral、lift/drag 等）值为 m(n)…
aliases: [Convergence Conditions, 收敛条件, Res-m, Pres-m, 报告定义收敛, Ignore Iterations Before, Stop Criterion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.16
    lines: "#L106690-#L106793"
related: ["[[Fluent收敛条件-All与Any判定口径]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent残差监控参数速查]]", "[[FluentExecuteCommands-When选项与执行时机速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent收敛条件-Res-m报告定义残差与停止判定

## 单点断言

Convergence Conditions 用**报告定义**的当前值 m(n) 与最多 Np 个前迭代/时间步前的值 m(n−Np) 构造相对残差 $\mathrm{Res}\text{-}m(N_p)=|m(n)-m(n-N_p)|/m(n)$（Np 由 Use Iterations / Use Time Steps 指定）；当所选条件为 **All Conditions are Met**（更严格，默认逻辑：报告定义条件与残差收敛都满足）且全部活跃条件的 Res-m 都小于 Stop Criterion 时计算判定收敛；条件切换为 **Any Condition is Met** 时任一活跃条件（或任一启用的残差）满足即停（§36.16，`#L106690-#L106793`）。

> 与既有页 [[Fluent收敛条件-All与Any判定口径]] 的分工：该页据 §52.2.18 给出 All/Any 判据的对话框定义；本页据 §36.16 补充 Res-m/Pres-m 计算口径、Ignore … Before、Use Iterations/Time Steps 与 Stop Criterion。两页互相引用，不重复定义。

## 依据

- **入口**：Solution → Reports → Convergence...；Active 列复选框启用/停用每条收敛条件；点 Add 并从下拉框选 Report Definition（`#L106696-#L106712`）。
- **Check For 两组**：Solution Convergence = Fluent 在每个时间步检查解收敛；Time Step Convergence = 在每个迭代检查（`#L106696-#L106700`）。
- **Condition 两组**：All Conditions are Met = 所有活跃报告定义条件与已启用的残差都满足才算收敛；Any Condition is Met = 满足任一活跃报告定义条件或任一已启用残差即算收敛（`#L106702-#L106706`）。
- **默认判定逻辑**：默认情况下，报告定义的收敛条件和残差收敛条件都满足才判收敛；若只想按报告定义值判断，应在 Residual Monitors 中清除 Check Convergence 复选框（`#L106708`）。
- **波动段跳过**：Ignore Iterations Before / Ignore Time Steps Before 用于预期前若干迭代/时间步有波动的情形，填入预期波动的迭代/时间步数，计算在经过该数量后才开始判断（`#L106714-#L106726`）。
- **Np 窗口**：Use Iterations / Use Time Steps 指定收敛检查计入的之前迭代/时间步数；对波动型模拟应足够大以抵消波动（`#L106718-#L106724`）。
- **Res-m 定义**（`#L106726-#L106742`）：对 n 个迭代或时间步，残差定义为 |m(n)−m(n−Np)|/m(n)；若所有活跃报告定义的最大 Res-m 小于 Stop Criterion → 第 n 步判收敛，否则继续下一步。
- **打印值 Pres-m 与 Res-m 的区别**（`#L106744-#L106752`）：勾选 Print 会打印报告定义残差，但打印值只相对紧邻的上一值计算：Pres-m(n)=|m(n)−m(n−1)|/m(n)，Pres-m(n+1)=|m(n+1)−m(n)|/m(n+1)；因此打印值不等于用于停止判定的 Res-m。原文以 Fig. 36.40 的波动模拟为例说明。
- **配套**：报告定义本身在 §36.15.3 已述：力、力矩、surface/volume integral 等每迭代（稳态）或每时间步（瞬态）末计算并保存收敛历史，可做运行平均（`#L106420-#L106430`）。

## 判据 / 使用口径

| 选项 | 含义 |
|---|---|
| Ignore Iterations/Time Steps Before | 前若干迭代/时间步不计入：跳过启动波动段 |
| Use Iterations/Time Steps (=Np) | Res-m 的窗口：与 Np 步前的值比较 |
| Stop Criterion | Res-m 上限；最大 Res-m < Stop Criterion 即收敛 |
| Print | 控制台打印 Pres-m（逐点相邻差），≠停止判定用 Res-m |
| Conditions | All Conditions are Met（全部满足）或 Any Condition is Met（任一满足） |

## 适用范围与边界

- 判据只基于用户挑选的报告定义对象（表面/体积报告、升力/阻力等）；报告定义收敛只约束其覆盖的积分量，不能替代对残差与其他物理量的检查（§36.21.1，`#L107836`）。
- 原文公式以"最大 Res-m < Stop Criterion"为停止条件（`#L106742`）；对波动过大或监控量不具代表性的情形，Res-m 可能误判，需结合 §36.21.1 的判据。
- 原文未给出 Stop Criterion 的统一推荐值；应按监控量波动幅度与收敛目标设定。

## 相关

- [[Fluent残差定义与收敛判据]]
- [[Fluent残差监控参数速查]]
- [[FluentExecuteCommands-When选项与执行时机速查]]
