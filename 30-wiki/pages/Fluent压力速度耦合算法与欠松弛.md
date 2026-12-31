---
type: concept
title: Fluent压力速度耦合算法与欠松弛
question: Fluent 压力基求解器的 SIMPLE、SIMPLEC、PISO、FSM 与 Coupled 算法如何选，欠松弛因子和 CFL 怎么设置？
description: 依据 Fluent 2024 R2 用户指南 §36.3，汇总压力-速度耦合算法选型、pseudo time 与 Courant 默认值及欠松弛调整经验。
aliases: [压力速度耦合, SIMPLE算法, SIMPLEC, PISO, Coupled求解器, 欠松弛因子]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.3
    lines: "#L103762-#L104257"
related: ["[[Fluent空间离散格式的选择]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent非迭代时间推进NITA的设置与兼容性]]", "[[Fluent压力基设置-方程求解顺序与动量修正形式]]", "[[Ansys Fluent User's Guide]]", "[[Fluent海绵层-推荐参数取值]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent压力速度耦合算法与欠松弛

## 定义

压力基求解器可用两类压力-速度耦合算法：分离式（segregated：SIMPLE、SIMPLEC、PISO、FSM）逐方程顺序求解，耦合式（coupled）同时求解连续、动量与能量等方程（来源：§36.3.1，`#L103762-#L104257`）。

## 算法选型

| 算法 | 主要适用场景 | 备注 |
|:--|:--|:--|
| Coupled | 稳态求解首选；瞬态大时间步鲁棒 | 不可与 NITA 并用；porous jump 导致发散时可改用分离式 |
| SIMPLE | 瞬态默认算法 | 可把压力修正欠松弛降到 0.7 或改用 SIMPLE 以应对高畸变网格 |
| SIMPLEC | 与 SIMPLE 类似，默认压力修正欠松弛为 1.0 | 网格畸变高时降低压力欠松弛易失稳，需 skewness correction |
| PISO | 推荐用于瞬态（尤其大时间步） | 压力与动量欠松弛可设为 1.0；LES 小时间步时可改用 SIMPLE/SIMPLEC |
| FSM | 仅支持 NITA | VOF 工况下不如 PISO 稳定 |

（依据 §36.3.1；求解器收敛行为不是唯一的算法选型条件。默认：稳态、单相、无 battery/fuel cell、无 solidification/melting 时启用 Coupled 与 pseudo time，`#L103762-#L104257`。）

## 默认参数与稳定性

- Pseudo time 的 CFL 默认为 5；Coupled 的 Flow Courant Number 默认 200（瞬态或关闭 pseudo time 时）。
- Coupled 的 Explicit Relaxation 动量与压力默认 0.5；高畸变网格可降到 0.25，且 CFL 低于 10 不推荐（改用分离式）。
- 瞬态 Coupled 多数工况把 CFL 设为大值（例如 $10^7$）并把显式松弛设为 1.0。
- PISO 的 Skewness Correction 与 Neighbor Correction 迭代次数默认均为 1；只有 skewness correction 时动量与压力欠松弛因子之和应为 1（例如 0.3 与 0.7）。

（§36.3.1，`#L103762-#L104257`。）

## 欠松弛经验

- 先采用默认欠松弛因子；若前 4~5 次迭代残差仍上升，再降低相应因子。
- 不稳定时把压力、动量、$k$、$\varepsilon$ 的欠松弛降到约 0.2、0.5、0.5、0.5；SIMPLEC 一般不必降低压力欠松弛。
- 温度与动量强耦合（高瑞利数自然对流或混合对流）时还要降低温度或密度欠松弛；弱耦合（常密度）时温度欠松弛可取 1.0。
- 其他标量起始欠松弛可降到 0.8；species 可用统一设置；Coupled 的收敛受其他标量方程顺序求解限制，必要时把标量欠松弛提高到默认值以上。

（§36.3.3，`#L103762-#L104257`。）

## §36.3 子节导航

- 本节主去向页即本页：§36.3 条目的 `sources.lines` 覆盖整节 `#L103762-#L104257`。
- §36.3.1–§36.3.3：压力-速度耦合算法、默认参数与欠松弛经验（本页正文）。
- §36.3.4：[[Fluent非迭代时间推进NITA的设置与兼容性]]（NITA 设置项、子迭代/松弛、模型兼容分档）。
- §36.3.5–§36.3.6：[[Fluent压力基设置-方程求解顺序与动量修正形式]]（方程求解顺序与动量修正形式）。
