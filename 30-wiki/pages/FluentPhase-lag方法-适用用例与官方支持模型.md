---
type: concept
title: FluentPhase-lag方法-适用用例与官方支持模型
question: Fluent Phase-lag 方法支持哪些涡轮机械瞬态用例，对湍流与湿蒸汽模型官方支持到什么范围，使用时应满足哪些前提与推荐运行设置？
description: §14.5：Phase-lag 仅用于瞬态，支持入口/出口扰动与叶片颤振 TWM；官方支持 k-epsilon、k-omega、SST 与 Wet Steam；DBNS 只移相压力/温度/速度/k/ε/ω，PBNS 还含密度、静焓及导数重构梯度。推荐足够小时间步（如每周期 40 步）和双精度。
aliases: [Phase-lag Method, 相滞方法, 相位滞后, 相滞边界条件, 时间相位滞后]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.5（整节）
    lines: "#L59709-#L59961"
  - book: Ansys Fluent User's Guide
    section: §14.5.2 Phase-lag Capabilities and Limitations
    lines: "#L59755-#L59765"
  - book: Ansys Fluent User's Guide
    section: §14.5.3.1 Pre-requisites and Recommendations
    lines: "#L59783-#L59823"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPhase-lag接口-创建谱描述与初始化流程]]", "[[Fluent非平衡湿蒸汽模型-支持求解器与相滞方法]]", "[[FluentTWM叶片颤振-相位角与气动阻尼功符号判据]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPhase-lag方法-适用用例与官方支持模型

## 定义与用途

涡轮机械几何/流动具有旋转周期性，可用周期界面缩小模型；当流动周期性与几何周期性不匹配时普通周期界面不可靠。Phase-lag 边界条件在原本应为周期边界的位置施加**时间相移**，通常可将模型缩到单个叶片通道，用于（§14.5 #L59711-#L59715）：

- 瞬态转子-定子（TRS）中相邻叶片排节距不等的周期条件；
- 边界扰动问题中信号周期与计算域节距不等；
- 叶片颤振中计入叶间相位角。

方法在 S1/S2 边界间施加相位差，并用时间 Fourier 级数避免像直接法那样在整个周期内存储所有边界信号；通常很快收敛到准周期（quasi-periodic）状态（§14.5.1 #L59717-#L59727）。入口扰动情形相移 $\phi=-2\pi P_s/P_R$，等效时间平移 $\Delta T=(P_R-P_s)/V_{\text{signal}}$（#L59737-#L59745）。

## 支持范围矩阵（§14.5.2 #L59755-#L59765）

| 类别 | 官方支持范围 |
|---|---|
| 用例 | 入口/出口扰动（可含多个同时扰动）；叶片颤振（TWM） |
| 湍流模型 | k-epsilon、k-omega、SST |
| 多相/相变 | Non-Equilibrium Condensation（Wet Steam）模型 |
| DBNS 移相原始变量 | 静压、温度、速度分量、湍动能、湍流耗散率 ε、比耗散率 ω |
| PBNS 移相变量 | 除上述变量外，还作用于密度、静焓以及所选数值方法涉及的导数与重构梯度 |

## 前提与推荐设置（§14.5.3.1 #L59783-#L59823）

1. **仅用于瞬态模拟**。
2. 启用 Turbo Models：`Domain → Turbomachinery → Turbo Models`，或 TUI `/define/turbo-model/enable-turbo-model? y`。
3. 外侧周期边界上需有 pitch-wise 方向的 **phase-lag 周期界面**。
4. 不得有扰动信号相对其作用部件的速度为 0。
5. 必须有 Turbomachine Description：Turbo Workflow 自动生成，或 TUI `/define/turbo-model/createturbomachine-description`。
6. 推荐用 Frequency-Based 或 Period-Based 时间推进并选足够小时间步：令 Frequency/Period 匹配扰动，并保证足够高的 **Time Steps per Period（如 40）**。
7. 额外谱设置（TUI `/define/turbo-mode/phase-lag-extra-settings`）：多数默认值足够；Fourier 系数积累欠松弛默认 **0.7**（可更低提高稳健性）；Number of initialization cycles 控制在切换 phase-lag 前先用 periodic-like BC 跑多少个周期以改善初始 Fourier 系数；默认对每个基频使用默认谐波数（默认 **10**），可改为显式列表。
8. 求解 Phase-lag 时手册**强烈推荐双精度**，以提高精度与稳健性。

## 适用范围与边界

- 手册明确“当前特性矩阵受限制”，上表之外未列出的模型不应当作已官方支持。
- Phase-lag 的理论可组合流动边界扰动、TWM 与 TRS，但软件当前仅支持入口/出口扰动与叶片颤振（TWM）两类用例（#L59747-#L59757）。
- 界面创建、谱描述与初始化流程见 [[FluentPhase-lag接口-创建谱描述与初始化流程]]。
- Wet Steam 与 Phase-lag 的兼容性及求解器范围见 [[Fluent非平衡湿蒸汽模型-支持求解器与相滞方法]]。

## 相关

- [[FluentPhase-lag接口-创建谱描述与初始化流程]]
- [[Fluent非平衡湿蒸汽模型-支持求解器与相滞方法]]
- [[FluentTWM叶片颤振-相位角与气动阻尼功符号判据]]
- [[Ansys Fluent User's Guide]]
