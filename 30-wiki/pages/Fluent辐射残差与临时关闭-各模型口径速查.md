---
type: concept
title: Fluent辐射残差与临时关闭-各模型口径速查
question: 按辐射模型查 P-1、DO、DTRM、S2S、Rosseland 的残差报告方式与临时关闭辐射通量更新的做法分别是什么？
description: 依据 §16.3.9.7，查残差与临时关闭：P-1 报告归一化残差，DO 报告所有输运方程的复合残差；DTRM/S2S 只在辐射迭代打印归一化辐射误差；Rosseland 经能量方程。临时关闭：P-1/DO 在 Equations 取消 P1/Discrete Ordinates，DTRM/S2S 把 Energy Iterations per Radiation Iteration 设大。
aliases: [DTRM residual, S2S normalized radiation error, 关闭辐射计算, Equations P1, 辐射残差报告]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.9.7 Running the Calculation
    lines: "#L65742-#L65784"
related:
  - "[[Fluent辐射更新频率-稳态与瞬态间隔默认值]]"
  - "[[Fluent辐射解策略-各模型参数默认值速查]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射残差与临时关闭-各模型口径速查

## 查询对象与口径

查询 §16.3.9.7：按键「模型」查**残差报告方式**与**临时关闭辐射通量更新的做法**（`#L65742-#L65784`）。残差口径分两类：进入常规残差报告的模型（P-1、DO）与只在每次辐射迭代打印归一化辐射误差的模型（DTRM、S2S）；Rosseland 无独立辐射残差。表中 `energy` 等方程名与控件名按原文写法。

## 键值表

### 残差报告口径（键：模型）

| 模型 | 对应口径（残差报告方式） | 出处 |
|:---|:---|:---|
| P-1 | 每次迭代更新并在所有变量残差中报告归一化 P-1 辐射残差（按其他输运方程的归一化口径） | `#L65752-#L65754` |
| DO | 每次 DO 迭代后报告**所有 DO 输运方程的复合归一化残差**，定义类似其他输运方程 | `#L65756-#L65758` |
| DTRM | 常规残差报告**不含** DTRM 残差；辐射影响通过能量场与能量残差观察；每次 DTRM 辐射迭代打印归一化辐射误差（式 16.4），默认收敛判据为降到 1e-3 或以下 | `#L65760-#L65766` |
| S2S | 常规残差报告**不含** S2S 残差；经能量场与能量残差观察；每次 S2S 迭代打印归一化辐射误差（式 16.5），默认判据见残差收敛标准 0.001 | `#L65768-#L65778` |
| Rosseland | 只通过能量方程影响解，无独立辐射残差 | `#L65744`、`#L65640` |

### 临时关闭辐射通量更新（键：模型）

| 模型 | 对应做法 | 出处 |
|:---|:---|:---|
| P-1、DO | 右键 `Solution Controls`（Solution 下）→ `Equations...`，取消勾选 `P1` 或 `Discrete Ordinates` | `#L65782` |
| DTRM、S2S | Equations 对话框没有可取消的辐射方程；改为在 Radiation Model 的 Iteration Parameters 把 `Energy Iterations per Radiation Iteration` 设得很大 | `#L65782` |

## 未定项与边界

- **归一化误差口径**：DTRM 式 16.4 为当前辐射迭代强度最大变化除以最大表面发射功率、以辐射表面数归一（`#L65764-#L65766`）；S2S 式 16.5 为 radiosity 最大变化除以最大表面发射功率、以辐射表面簇数归一（`#L65772-#L65774`）。
- **关闭的生效边界**：关闭只跳过后续迭代的辐射场更新，**当前辐射场对能量源（吸收等）与壁面热流的影响仍保留**；可用于先不激活辐射起步或把算力集中到其他方程（`#L65784`）。
- **并行提示**：并行求解器跑 S2S 时耦合壁被封装（encapsulated），可能给网格分区带来问题（`#L65750`）。
- **未定项**：原文未给出所有模型的关闭命令统一 TUI 入口；DTRM/S2S 只能按上表的迭代参数做法变相关闭。

## 相关

- [[Fluent辐射更新频率-稳态与瞬态间隔默认值]]
- [[Fluent辐射解策略-各模型参数默认值速查]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
