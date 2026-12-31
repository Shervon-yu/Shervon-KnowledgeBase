---
type: concept
title: Fluent预混-火焰速度模型常数与G方程附加选项速查
question: 预混燃烧的 Zimont 与 Peters 火焰速度模型各能改哪些常数、从哪里改，G 方程模型的方差选项和火焰曲率源项默认如何设置？
description: 查表：Zimont 可改 C_D、湍流火焰速度常数、拉伸因子 μ_str、Sct、壁面阻尼 α_w；Peters 常数仅 TUI 可改且 Ewald 修正默认开启；G 方程方差 RANS 推荐输运、LES 推荐代数，火焰曲率源项默认不含。
aliases: [Zimont constants, Peters constants, G方程方差, Flame Curvature Source, Ewald Corrector]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.3–§20.2.3.3
    lines: "#L74332-#L74376"
related: ["[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent预混-未燃混合物物性设定速查]]", "[[Fluent部分预混-状态关系模型选型对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混-火焰速度模型常数与G方程附加选项速查

> 覆盖：§20.2.3–§20.2.3.3（#L74332-#L74376）

## 查询对象与口径

Species Model 对话框（Premixed Combustion 模式）的 Premixed Model（C Equation / G Equation）、Flame Speed Model（zimont / peters）及相关常数与 G Equation Settings；另附非绝热时 Turbulent Schmidt Number 与能量 Prandtl 数的关系 #L74342。

| 控件 / 常数 | 可否在 GUI 修改 | 含义 / 默认 | 依据 |
|:---|:---|:---|:---|
| Premixed Model：C Equation / G Equation | 可选 | G 方程仅非稳态；C 方程反应进度模型 #L74274、#L74334 | #L74334 |
| Flame Speed Model：zimont / peters | 可选 | 湍流火焰速度模型 #L74334 | #L74334 |
| Zimont：Turbulent Length Scale Constant（$C_D$，式 8.79） | 可，GUI | 湍流长度尺度常数；默认值适用于广泛预混火焰 #L74360-#L74362 | #L74362 |
| Zimont：Turbulent Flame Speed Constant（式 8.77） | 可，GUI | 湍流火焰速度常数 #L74362 | #L74362 |
| Zimont：Stretch Factor Coefficient（$\mu_{str}$，式 8.85） | 可，GUI | 拉伸因子系数 #L74362 | #L74362 |
| Zimont：Turbulent Schmidt Number（$Sc_t$，式 8.70） | 可，GUI | 湍流施密特数；非绝热预混同时作能量 Prandtl number #L74342 | #L74362 |
| Zimont/Peters：Wall Damping Coefficient（$\alpha_w$，式 8.88） | 可，GUI | 壁面阻尼系数；两模型定义相同 #L74362、#L74370 | #L74362 |
| Peters 模型常数 | **GUI 不可见，只能 TUI 访问** | 默认适用于广泛预混火焰 #L74368 | #L74368 |
| Peters：Ewald Corrector | **默认启用** | 对应 Peters 火焰速度模型理论中的 Ewald 修正 #L74370 | #L74370 |
| Peters：Turbulent Schmidt Number、$\alpha_w$ | 可，GUI | 同 Zimont 定义 #L74370 | #L74370 |
| G Equation Settings：flame distance variance 选项 | 可选 transport / algebraic | 推荐 **RANS 用 transport equation**、**LES 用 algebraic**（理论式 8.74、8.75）#L74374 | #L74374 |
| G Equation Settings：**Flame Curvature Source** | 复选框 | 启用才包含 G 方程最后一项曲率源项（式 8.72 最后项）；**默认排除（不启用）** #L74376 | #L74376 |
| 非绝热：Turbulent Schmidt Number → 能量 Prandtl number | 自动复用 | Species Model 中输入的 $Sc_t$ 同时作为能量 Prandtl number；Viscous Model 不显示 Energy Prandtl Number #L74342 | #L74342 |

## 使用建议与边界

- Zimont 默认常数对大多数预混火焰足够好，手册明言一般无需修改；确需调整拉伸效应应优先改临界应变率 $g_{cr}$ 而非 $\mu_{str}$（见 [[Fluent预混-未燃混合物物性设定速查]]）#L74360、#L74384-#L74386。
- Peters 常数没有 GUI 入口，要调整只能用 TUI；G 方程 RANS 若用 algebraic 方差可能偏离推荐；LES 若用 transport 方差属可选但非推荐 #L74368、#L74374。
- Flame Curvature Source 默认关闭；若关闭后火焰面传播速度与理论/实验偏差大且流场高曲率，可开启对比，但开启会增加刚度/收敛难度 #L74376。
- G 方程仅能非稳态求解（§20.2.1）；稳态 RANS 用 C 方程，或 G 方程推进至定常 #L74274、#L74334。

## 相关

- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent预混-未燃混合物物性设定速查]]
- [[Fluent部分预混-状态关系模型选型对照]]
