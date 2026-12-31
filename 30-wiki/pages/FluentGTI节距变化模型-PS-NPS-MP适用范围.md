---
type: concept
title: FluentGTI节距变化模型-PS-NPS-MP适用范围
question: Fluent 的 General Turbo Interface 提供 Pitch-Scale、No Pitch-Scale 与 Mixing Plane 三种节距变化模型，各自适用什么节距比与运动方式，求解器和模型兼容边界是什么？
description: §14.3：GTI 的界面类型由 Fluid zone motion 隐式决定，Mesh Motion 为 TRS，Frame Motion 可为 FR 或 MP。PS 仅节距比小于 2；NPS 可用任意节距比但大节距差可能损失总压；MP 周向平均，仅压力基耦合或密度基隐式，瞬态仅限 Frame Motion。
aliases: [General Turbo Interface, GTI, Pitch-Scale, No Pitch-Scale, Mixing Plane, 节距变化界面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.3（整节）
    lines: "#L58468-#L58959"
  - book: Ansys Fluent User's Guide
    section: §14.3 引言、模型判定与兼容限制
    lines: "#L58468-#L58538"
  - book: Ansys Fluent User's Guide
    section: §14.3.1.1–§14.3.2 三类节距模型与叶片组合
    lines: "#L58542-#L58656"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentGTI接口检查-失败项与几何连通判据]]", "[[FluentLegacy混合平面-启用前提与不兼容模型]]", "[[Fluent单参考系MRF设置]]", "[[Fluent冻结阵风建模-转子尾迹与定子势场施加流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGTI节距变化模型-PS-NPS-MP适用范围

## 定义

General Turbo Interface（GTI）在 Fluent 中连接不同拓扑的转子与定子：可从整圈到周期扇区，再到任意节距比（pitch-ratio）的节距变化；也可将二次流道（腔、喷射、抽气）接到涡轮机械主通道（§14.3 #L58468-#L58480）。GTI 适用于稳态与瞬态，由 `Domain → Turbomachinery → Turbo Create...` 创建/编辑。

## 界面类型由运动隐式决定

- 流体区运动为 **Mesh Motion** 时，跨该区的 GTI 视为 **Transient Rotor-Stator（TRS）**，GTI 选择 PS 或 NPS（#L58488-#L58496）。
- 流体区运动为 **Frame Motion** 时，可为 **Mixing-Plane（MP）**，也可为 PS/NPS 的 **Frozen-Rotor（FR）**（#L58492-#L58496）。
- Fluent 不要求显式选择 FR 或 TRS；选择的是 GTI 及其 pitch-change 类型，界面模型由 fluid zone motion 隐式确定（#L58496）。
- Frame Motion 可用于稳态和瞬态；Mesh Motion 仅用于瞬态（#L58640）。

## 三种节距变化模型选择

| 模型 | 核心处理 | 节距比/切换 | 运动/瞬态特征 | 主要代价或限制 |
|---|---|---|---|---|
| Pitch-Scale（PS） | 拉伸/压缩界面两侧解的通量剖面维持通道连通 | 仅当相连通道 pitch-ratio **<2**；超过 2 或全圈用 NPS；超过 2 时选择 PS 会警告并建议 NPS | Frame Motion→FR；Mesh Motion→TRS；瞬态可保留相互作用，但周期性近似不保留精确频率内容（pitch-ratio≠1） | 用于改善气动性能；不要用于预测 pitch-ratio≠1 时的准确频率成分 |
| No Pitch-Scale（NPS） | 对较小通道的流动剖面创建虚拟副本 | 支持任意 pitch-ratio，包括扇区到 360° 或整圈界面 | Frame Motion→FR；Mesh Motion→TRS；瞬态可保留相互作用但不保留 pitch-ratio≠1 的精确频率内容 | 大节距差且 Frame Motion 或无运动时可能产生总压损失；降低损失专家选项 `define/turbo-model/general-turbo-interface-settings/expert/nps-minimizepo-loss` |
| Mixing Plane（MP） | 非共形节距变化界面上作 pitchwise 平均/混合，移除周向非定常 | 适用于多级/大节距差；每个流体区当作稳态求解 | 仅 Frame Motion（稳态或瞬态）；Mesh Motion 上不允许创建并会警告 | 给稳态/时间平均流场近似；默认最多 40 个等宽 bands，经可行性检查可远少于 40 |

（PS：#L58542-#L58560；NPS：#L58562-#L58590；MP：#L58592-#L58628）

## 兼容性边界

- 仅稳态与瞬态模拟；适用于 3D 旋转涡轮机械的转子-定子构型（轴流/径流压气机、透平、液力变矩器）；**不可用于 2D** 或 3D 平移问题（如 linear cascade）（#L58522-#L58524）。
- **PS/NPS**：pressure-based coupled、density-based implicit、SIMPLEC pressure-based segregated 可用；其他 pressure-based segregated 或 density-based explicit 不可用（#L58512）。
- **MP**：仅 pressure-based coupled 或 density-based implicit 可用；pressure-based segregated 与 density-based explicit 不可用（#L58514）。
- 相对速度形式仅在稳态 pressure-based coupled 下可用（#L58516）。
- 支持所有 Species models 与 User-Defined Scalars（UDS）（#L58518-#L58520）。
- 不兼容：Multiphase（Wet Steam 例外）、Radiation、DPM、Acoustics（#L58526-#L58534）。
- GTI 不支持 Repartition 与 Migration（#L58536-#L58538）。
- 每排多叶片/叶片组（ensemble）：每侧 ensemble pitch-ratio 为整数时 PS/NPS 可用于 Frame Motion 或 Mesh Motion；任一侧为分数时仅 Frame Motion；因此 TRS 叶片组仅当两侧节距比均为整数时可用。MP 不要求整数节距比（仅 Frame Motion）（#L58632-#L58640）。叶片组示例 Table 14.1 中 IGV ratio=10、Rotor ratio=5.333（非整数，不能 TRS）（#L58650-#L58656）。

## 适用范围与边界

- PS 与 NPS 在瞬态中可用于改善气动性能/非对称流或入口畸变，但不能凭周期性近似获得 pitch-ratio≠1 的精确频率内容（#L58558、#L58584）。
- NPS 用于扇区连接 360° 界面时，扇区节距须使整圈为整数个通道（#L58588）。
- 手冊另建议旧 profile-exchange 混合平面改用 GTI 的 MP；迁移与 legacy 限制见 [[FluentLegacy混合平面-启用前提与不兼容模型]]。
- 接口创建步骤与几何/ghost 检查见 [[FluentGTI接口检查-失败项与几何连通判据]]。

## 相关

- [[FluentGTI接口检查-失败项与几何连通判据]]
- [[FluentLegacy混合平面-启用前提与不兼容模型]]
- [[Fluent单参考系MRF设置]]
- [[Ansys Fluent User's Guide]]
