---
type: concept
title: FluentLES统计稳态模拟流程-初始化到统计采样
question: Fluent 做 LES 统计稳态模拟时，怎样从 RANS 预收敛过渡到 LES 并生成湍流脉动初始场，随后如何设置时间步、时间统计与采样时长？
description: 用户指南 §15.19 的 LES 流程：可用 RANS 预收敛，启用 LES 前以 solve/initialize/init-turb-vel-fluctuations 生成脉动初场（SA 除外）；启用 LES 自动转瞬态与二阶隐式；用 init-flow-statistics 清零后开启 Data Sampling for Time Statistics，采样至少数个平均停留时间。
aliases: [LES流程, LES initialization, init-turb-vel-fluctuations, init-flow-statistics, Data Sampling for Time Statistics, Sampled Time, LES simulation steps]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.19
    lines: "#L63333-#L63454"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentLES亚格子模型与近壁处理速查]]", "[[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]", "[[Fluent湍流初始化-k与epsilon或omega的估算公式]]", "[[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# FluentLES统计稳态模拟流程-初始化到统计采样

> 覆盖：《Ansys Fluent User's Guide》§15.19（#L63333-#L63454）

## 定义

本流程适用于用 LES（大涡模拟）求统计稳态湍流场的算例：目标是避免“从静止或均匀初场直接启动导致统计不稳定”，并在统计量稳定后再平均。指南在 §15.19 给出 LES 专用的初始化、求解设置、统计采样与后处理流程（`#L63411`–`#L63453`）；整体湍流模拟框架见 [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]。

## P-02 流程

| 阶段 | 操作 / 判据 | 关键默认与说明 | 出处 |
|:---|:---|:---|:---|
| 1. 可选 RANS 预收敛 | 先用 steady RANS（standard k-ε、k-ω、RSM 等）迭代到“合理收敛” | 预收敛不是必须；但用于生成初始瞬时场时须先用 RANS 求解 | `#L63421`–`#L63429` |
| 2. 生成脉动初场 | 在**启用 LES 之前**，于 TUI 输入 `solve/initialize/init-turb-vel-fluctuations` | 该命令对除 SA 外的所有基于 RANS 的模型可用；生成满足边界条件的瞬时速度脉动，提供真实初场、帮助统计稳定 | `#L63421`–`#L63425` |
| 3. 启用 LES | 打开 LES 后，Fluent 自动切到**瞬态求解器**与**二阶隐式**时间格式；设置时间步长 | 需继续执行 §15.13 的亚格子模型与近壁处理设置 | `#L63427`–`#L63431` |
| 4. 离散格式检查 | 压力基：动量自动选 Bounded Central Differencing（BCD）；BCD 与 pure central 对所有方程可选；密度基 BCD 可用于流场方程但非默认 | 时间二阶推荐；避免一阶迎风过度耗散；LES 推荐中心差分类；LES/SAS/DES/SDES/SBES 动量默认为 bounded | `#L63443`–`#L63449` |
| 5. 统计稳态运行 | 运行到统计上稳态；监测选定位置的力或解变量 | 逐步取样；统计量稳定前不宜停止 | `#L63433`–`#L63439` |
| 6. 清零统计并开启采样 | 重启前 TUI `solve/initialize/init-flow-statistics` 清零；在 Run Calculation 勾选 **Data Sampling for Time Statistics**，设置 Sampling Interval | Sampling Interval 为每隔多少个时间步采样；每次采样更新均值与 RMSE | `#L63439`–`#L63443` |
| 7. 采样时长与检查 | 统计稳态后至少运行 **数个平均流动停留时间（mean flow residence times）**；可用平均流速与特征长度估算停留时间 | 观察 Sampled Time 与采样数据稳定性；Sampled Time/Δt 可换算数据集数 | `#L63447`–`#L63453` |

## 判据 / 检查口径

- **初场检查**：`init-turb-vel-fluctuations` 必须在 LES 启用前执行，且模型不能是 SA（`#L63421`–`#L63425`）。
- **时间步**：时间推进为二阶隐式；LES 的显式/隐式 CFL 建议见 [[FluentSRS时间步-CFL小于1的建议判据]]（`#L61813`–`#L61821`）。
- **采样口径**：Sampled Time 为总采样时长；恒定时间步下 `Sampled Time / Δt` 等于数据集个数；变时间步按当前 Δt 加权（§15.20.2 `#L63899`–`#L63903`，详见 [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]）。
- **统计性质**：后处理得到的 Resolved Reynolds Stress、Resolved Heat Flux 等是对采样流场的统计，不是模型化湍流脉动（`#L63907`–`#L63913`）。

## 常见失效模式

- 直接用均匀初场启动 LES：统计可能长期不稳定；应先走 RANS→脉动初场步骤（`#L63421`–`#L63425`）。
- 忘记清零旧统计再重启：均值/RMSE 混入旧样本；重启前用 `init-flow-statistics`（`#L63439`–`#L63443`）。
- 采样时间远短于几个停留时间：时均量未充分采样（`#L63447`–`#L63453`）。
- 统计采样仅收集内部单元、不含壁面（见 U 页），在壁面上画均值实际取相邻内部单元值（`#L63933`–`#L63937`）。

## 相关

- [[Ansys Fluent User's Guide]]：§15.19 原文。
- [[FluentLES亚格子模型与近壁处理速查]]：启用 LES 时的模型/近壁选项。
- [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]：LES 网格分辨率前提。
- [[Fluent湍流初始化-k与epsilon或omega的估算公式]]：RANS 预收敛阶段的初始化估算。
- [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]：统计采样口径。
- [[Fluent残差定义与收敛判据]]：RANS 预收敛的残差判据。
- [[Fluent湍流模型选择要点]]：是否选 LES 的总体判断。
