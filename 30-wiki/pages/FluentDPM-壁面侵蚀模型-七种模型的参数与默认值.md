---
type: concept
title: FluentDPM-壁面侵蚀模型-七种模型的参数与默认值
question: Fluent DPM 中 Generic、Finnie、McLaury、Oka、DNV、Shear Stress 侵蚀模型各要输入哪些参数，Finnie 速度指数默认值与金属常用范围是多少，默认常数针对什么实验标定，哪些模型仅用于稠密颗粒流，Granular Phase Shielding 何时可用？
description: 依据 Fluent 2024 R2 用户指南 §24.4.6，说明启用 Erosion/Accretion 后可在 Wall 对话框 DPM 页为各侵蚀模型设参数：Generic 给撞击角函数 f(γ)、直径函数 C(dp)、速度指数函数 b(ν)；Finnie 给 k、速度指数（默认 2，金属常用 2.3–2.5）、最大侵蚀角；
aliases: [erosion models, Generic erosion model, Finnie model, McLaury model, Oka model, DNV erosion model, Shear Stress erosion, Granular Phase Shielding]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.4
    lines: "#L81122-#L81286"
related: ["[[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]", "[[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]", "[[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]", "[[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]", "[[FluentDPM-注射物性-曳力律的可用条件与必填参数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-壁面侵蚀模型-七种模型的参数与默认值

> 覆盖：《Ansys Fluent User's Guide》§24.4（#L80880-#L81287）

## 启用前提与总体规则（§24.4.6）

- 在 Discrete Phase Model 对话框 Physical Models 页勾 **Erosion/Accretion** 后，方可在 Wall 对话框 DPM 页启用各侵蚀模型并给对应参数（`#L81124`）。
- **流固耦合壁面**：若在流体区与固体区之间设置侵蚀/结垢，侵蚀模型必须在**耦合壁面的流体侧**启用（`#L81128`）。
- **重要**：各侵蚀模型的**默认侵蚀率参数未必适用于你的分析**，须按自己的实验数据调整（`#L81132`）。**默认所有侵蚀模型均启用**（`#L81278`）。
- 函数类输入（常数、多项式、分段线性或分段多项式）所用对话框同温度相关物性定义（`#L81152`）。

## 各模型参数表

| 模型 | 参数（Theory Guide 对应式） |
|:--|:--|
| **Generic** | 侵蚀率为质量通量与颗粒直径函数、撞击角函数、速度指数函数之积（式 12.346）。输入：**撞击角函数 $f(\gamma)$、直径函数 $C(d_p)$、速度指数函数 $b(\nu)$**（`#L81136-#L81152`） |
| **Finnie** | **模型常数 k**（式 12.331）；**速度指数**：默认 **2**，金属通常在 **2.3–2.5**（原文写作 "2.3 to 2.5 for metals"）；**最大侵蚀角**：接近颗粒轨迹与壁面的撞击角，此时侵蚀最大（`#L81154-#L81172`） |
| **McLaury** | **模型常数 A**（式 12.335）；**速度指数**（式 12.335）；**过渡角 $\gamma_{\lim}$**（式 12.336、12.337）；**撞击角常数 b、c**（式 12.336）；**撞击角常数 w、x、y**（式 12.337）（`#L81174-#L81202`） |
| **Oka** | **参考侵蚀率 $E_{90}$**（式 12.333）；**壁材硬度 $H_v$**（式 12.334）；**模型常数 n1**；**模型常数 n2**；**速度指数 $k_2$**（式 12.333）；**直径指数 $k_3$**；**参考直径 $d_{ref}$**；**参考速度 $V_{ref}$**（`#L81204-#L81232`） |
| **DNV** | **模型常数 k**；**模型常数 n**（式 12.338）；**Ductile Wall Material?** 启用表示壁材为延性（`#L81234-#L81250`） |
| **Shear Stress**（仅含分散颗粒相的稠密流） | **速度指数**（式 12.341）；**经验模型常数**（式 12.341）；**固相堆积极限 $\alpha_{pack}$**（式 12.341）；用于分散相为固体颗粒的稠密多相流（`#L81252-#L81270`） |
| **Granular Phase Shielding**（仅含分散颗粒相的稠密流） | 式 12.344 的颗粒相屏蔽在 shear stress 侵蚀模型中**始终计入**；要在其他已启用侵蚀模型中也计入屏蔽效应，可选 Granular Phase Shielding——该选项**仅在选中 Shear Stress Model Parameters 时可用**（`#L81272-#L81276`） |

## 默认常数的适用条件（重要）

Finnie、Oka、McLaury 的默认常数是为匹配 Oka [108] 的实验而调校的：**326 μm 砂粒以 104 m/s 撞击碳钢壁面**，因此**仅对这些特定条件有效**；可把默认值作起点再按需调整（`#L81280-#L81282`）。侵蚀模型的预测能力有限且强烈依赖具体案例（`#L81284`）。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]：侵蚀率驱动动网格的耦合运行。
- [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]：准稳态侵蚀率与壁面位移公式。
- [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]：壁面 DPM 条件。
- [[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]：同一 DPM 页的传热选项。
