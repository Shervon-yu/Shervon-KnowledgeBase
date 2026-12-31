---
type: concept
title: Fluent密度基求解器-CFL库朗数与通量格式
question: Fluent 密度基隐式与显式求解器的默认库朗数、稳定范围与调节策略是什么，对流流通量格式如何选择？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.4.1–36.4.2（及 §36.4.4 指针），给出密度基显式/隐式 CFL 默认值、稳定上限、自动降 CFL 机制、CFL 报告定义与 Roe-FDS/AUSM/Low Diffusion Roe-FDS 的适用条件。
aliases: [密度基CFL, Courant Number 密度基, Roe-FDS, AUSM, Low Diffusion Roe-FDS]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.4
    lines: "#L104258-#L104509"
  - book: Ansys Fluent User's Guide
    section: §36.4.1–§36.4.2
    lines: "#L104312-#L104387"
  - book: Ansys Fluent User's Guide
    section: §36.4.4
    lines: "#L104442-#L104445"
related: ["[[Fluent密度基求解器-CASM与发散抑制]]", "[[Fluent空间离散格式的选择]]", "[[Fluent解导向SolutionSteering-流型分档与两阶段策略]]", "[[Ansys Fluent User's Guide]]", "[[Fluent求解器导言-压力基与密度基及算法选型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent密度基求解器-CFL库朗数与通量格式

## 定义

对密度基求解器，时间推进方案的主要控制量是 Courant 数（CFL）：时间步长与 CFL 成正比（理论指南 Eq. 23.89；`#L104314`）。线性稳定性理论给出允许的 CFL 范围；在允许范围内 CFL 越大时间步越大、通常收敛越快（`#L104316`）。

| 形式 | 默认 CFL | 稳定/可用范围 | 起步与调节 |
|---|---|---|---|
| 密度基显式（多阶段） | 1.0 | 线性稳定分析一般到 2.5；实践中常更低；通常不应高于 2.0 | 发散时降低，启动可由 0.1–0.5 起步，瞬态过渡减弱后再提高 |
| 密度基隐式 | 5.0 | 线性理论无条件稳定，非线性仍限稳定性；常可增至 10、20、100 甚至更高 | 启动阶段可用较低 CFL，随解推进提高 |

- 显式：最大允许 CFL 取决于多阶段数及耗散项/粘性项更新频率（`#L104320-#104326`）。
- 隐式：耦合 AMG 能在一次迭代内检测多重网格循环发散，自动降低 CFL 重算并打印信息；最多尝试 5 次；成功后恢复原 CFL 继续迭代（`#L104328-#104336`）。
- CFL 报告定义：密度基隐式稳态求解器自动创建 CFL report definition，可在启用解导向（§36.22）或发散防止（§36.4.5）时跟踪 CFL；右键该定义 → Include In → Report Plots/Report Files → New 即可绘图或写文件（§36.4.1.3，`#L104338-#104342`）。
- 设置位置：Solution Controls 任务页的 Courant Number；在 Solution Methods 选 Explicit 时自动设为 1，选 Implicit 时自动设为 5（§36.4.1.4，`#L104358-#104360`）。
- 补充：通过 Solution Controls 可设 FAS 多重网格层数与残差光滑（§36.4.7，见 [[FluentFAS多重网格-粗网格层数与工业强度策略]]）；隐式只须输入 CFL；两者均可设其他方程（如湍流）的欠松弛因子（`#L104288-#104292`）。
- 密度基求解器在 Solution Methods 还可选：形式（Implicit/Explicit）、Flux Scheme（Roe-FDS、AUSM、Low Diffusion Roe-FDS）、空间离散精度、稳态加速选项（伪时间方法仅隐式；CASM）、High-Speed Numerics；瞬态形式为一阶隐式、二阶隐式，显式可用显式瞬态格式（`#L104260-#104284`）。
- High-Speed Numerics（§36.4.4）：密度基求解器内置的高超声速/高速流定制数值设置，用于稳定并加速收敛（`#L104442-#104445`）。

## 对流流通量格式选择（§36.4.2）

| 格式 | 特点与适用 |
|---|---|
| Roe flux-difference splitting（Roe-FDS） | 按对应通量法特征值分裂通量；默认，推荐多数算例（`#L104372-#104374`） |
| AUSM（Advection Upstream Splitting Method） | 精确分辨接触间断与激波间断，对 Carbuncle 现象不敏感（`#L104376-#104378`） |
| Low Diffusion Roe-FDS | 仅在启用 Scale-Resolving Simulation（SRS）湍流模型且时间隐式时可用；降低湍流计算中的耗散；只应用于亚声速流（`#L104380-#104382`） |

- 原文建议：使用 SRS 湍流模型和/或包含气动声学计算时，推荐 Roe-FDS 配合 Bounded Central Differencing（BCD），比 Low Diffusion Roe-FDS 更数值稳健且同样精确；BCD 通过减小标准 Roe-FDS 的扩散实现；未启用 SRS 时要看到 BCD，需先执行 `solve/set/advanced/show-all-discretization-schemes`（`#L104384-#104386`）。

## 判据 / 做法

1. 显式密度基：默认 CFL 1.0；若残差快速上升且算例设置与初始化正确，优先降低 CFL（视启动条件可低至 0.1–0.5），稳定后再逐步增大；一般不超过 2.0。
2. 隐式密度基：默认 5.0；启动期可低，随后可增到 10–100+；依赖自动降 CFL 机制时注意控制台提示（最多 5 次重试）。
3. 以 CASM 加速拉伸网格（§36.4.3）时无需很大 CFL，通常 5–10 即可（`#L104414`）。

## 适用范围与边界

- 显式稳定上限 2.5 是线性分析的一般估计，实际因控制方程非线性而更低（`#L104322`）。
- 隐式"无条件稳定"仅在线性稳定性理论下成立，非线性常限制实际稳定性（`#L104330`）。
- CASM 启用时 Pseudo Time Method 自动关闭不可用（§36.4.3，`#L104426-#104428`）；CASM 详见 [[Fluent密度基求解器-CASM与发散抑制]]。
- 通量格式下拉项只在密度基求解器下提供（`#L104362-#104370`）。

## §36.4 导语：密度基求解器设置总览

- 使用密度基求解器须先在 General 任务页选求解器类型并确定稳态/瞬态；设置主要在 Solution Methods 与 Solution Controls 两个任务页（#L104258-#L104264）。
- Solution Methods 可选：Solution formulation（Implicit/Explicit）；Flux Scheme（Roe-FDS、AUSM、Low Diffusion Roe-FDS）；流动方程与模型方程的空间离散精度；稳态可选 Pseudo time method（仅隐式）、CASM 等加速项与 High-Speed Numerics；瞬态可选一阶隐式、二阶隐式，显式还可用 explicit transient formulation（#L104266-#L104298）。
- Solution Controls：显式可设 Courant 数、FAS 多重网格层数与残差光滑；隐式只需 Courant 数；两种方法都可给与流动方程一起求解的其他方程（如湍流）欠松弛因子（#L104300-#L104310）。
- 各分项：Courant 数与通量格式见本页；CASM/高速数值/局部欠松弛/显式松弛见 [[Fluent密度基求解器-CASM与发散抑制]]；FAS 见 [[FluentFAS多重网格-粗网格层数与工业强度策略]]。

## §36.4 子节导航

- 本节主去向页即本页：§36.4 条目的 `sources.lines` 覆盖整节 `#L104258-#L104509`（单条整段覆盖）。
- §36.4–§36.4.2：密度基设置总览、CFL 默认值/范围与通量格式（本页正文）。
- §36.4.3–§36.4.6：[[Fluent密度基求解器-CASM与发散抑制]]（CASM、High-Speed Numerics、局部欠松弛、显式松弛）。
- §36.4.7：[[FluentFAS多重网格-粗网格层数与工业强度策略]]（FAS 多重网格层数与残差光滑）。

## 相关

- [[Fluent密度基求解器-CASM与发散抑制]]
- [[Fluent空间离散格式的选择]]
- [[Fluent解导向SolutionSteering-流型分档与两阶段策略]]
- [[FluentFAS多重网格-粗网格层数与工业强度策略]]
- [[Fluent求解器导言-压力基与密度基及算法选型]]
