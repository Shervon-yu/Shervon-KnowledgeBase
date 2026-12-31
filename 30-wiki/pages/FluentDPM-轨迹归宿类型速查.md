---
type: concept
title: FluentDPM-轨迹归宿类型速查
question: Fluent 的 DPM 汇总报告与追踪统计中 Escaped、Incomplete、Incomplete_parallel、Trapped、Evaporated、Aborted、Shed、Coalesced、Splashed、Injected 以及非稳态下的 Transformed、Inserted、In Fluid、In Film、filmrelease 各表示什么，何种模型下才出现；单条注射的逐边界宿命如何记录？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3.1（P-04 查表页）：Escaped=到 escape 边界终止；Incomplete=超过 Max. Number of Steps；Incomplete_parallel=并行分区交换次数（默认 1000，可经 scheme 改 20000）超限；Trapped=到 trap 边界；Evaporated=域内蒸发；
aliases: [Trajectory Fates, Escaped Trapped Aborted Incomplete, Incomplete_parallel, filmrelease, dpm-zone-summaries-per-injection]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82932-#L82970"
related: ["[[FluentDPM-粒子追踪统计数字含义]]", "[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-轨迹归宿类型速查

> 覆盖：《Ansys Fluent User's Guide》§24.9.3.1（#L82932-#L82970）。页型：P-04 查表页。

## 一、基本归宿（全部追踪）

| 归宿名 | 定义 | 出现条件 | 锚点 |
|:--|:--|:--|:--|
| Escaped | 到达设为 escape 条件的流动边界而终止的轨迹 | 始终 | `#L82936` |
| Incomplete | 超过 Max. Number of Steps（Discrete Phase Model 对话框，Numerics）所限最大时间步数而终止 | 始终 | `#L82938` |
| Incomplete_parallel | 并行模拟附加归宿：分区之间颗粒交换次数超限；计算节点上剩余颗粒被停止（数字为剩余颗粒数），其后续源项不再计入；交换次数限制为避免不完整颗粒导致计算过长 | 并行 | `#L82940`（默认 1000，可经 scheme 命令改 20000，需联系技术支持） |
| Trapped | 到达设为 trap 条件的流动边界而终止 | 始终 | `#L82942` |
| Evaporated | 颗粒在域内蒸发的轨迹 | 蒸发模型 | `#L82944` |
| Aborted | 因颗粒受力不连续而滞留于内部面（DPM 颗粒）或边（Lagrangian 壁膜颗粒）；建议对流动密度、黏度、壁膜物性等启用插值以减少 | 可能发生 | `#L82948` |
| Shed | 大液滴破碎时新生成的颗粒轨迹 | 仅启用破碎模型 | `#L82950` |
| Coalesced | 颗粒—颗粒碰撞后聚并被移除的颗粒 | 仅启用聚并模型 | `#L82952` |
| Splashed | 颗粒撞到壁膜时新生成的颗粒 | 仅启用壁膜模型 | `#L82954` |
| Injected | 所有注入颗粒之和（仅出现在 DPM summary reports） | 汇总报告 | `#L82956` |

## 二、非稳态追踪附加归宿（启用 Unsteady Particle Tracking 时）

| 归宿名 | 含义 | 锚点 |
|:--|:--|:--|
| Transformed | 被其他包裹替换（对比 Inserted）或替换为等量流体的 Eulerian 表示 | `#L82960` |
| Inserted | 通过注入以外途径加入模拟的包裹：二次破碎、凝结、各类膜相互作用、模型转换（如 Eulerian VOF 与 DPM 间切换） | `#L82962` |
| In Fluid | 自由流颗粒包裹当前仍在域内行进、尚未到达终局 | `#L82964` |
| In Film | Lagrangian 壁膜颗粒包裹当前仍在域内、尚未到达终局 | `#L82966` |
| filmrelease | 壁膜包裹被释放进自由流、但尚未按物理模型（如剥离或分离）赋予粒径；若大量出现需改进算例设置；也可出现在追踪统计中 | `#L82968` |

## 三、逐边界与逐注射记录规则

- DPM 汇总报告中，**Escaped 与 Trapped 对每个流动边界分别报告**（`#L82970`）。
- **例外**：算例含多条注射且汇总报告是按单条注射生成（而非所有注射合并单次报告）时，默认不给出逐边界信息；要在追踪前（非稳态须在第一个颗粒注入前）发 TUI **`/report/dpm-zone-summaries-per-injection?`**，才能为每条注射分别记录逐流动边界的归宿（`#L82970`、`#L82904`）。
- 其他归宿总是对每条注射分别记录（`#L82970`）。
- 文本命令拼写歧义：`#L82904` 处写作 `/report/dpmzone-summaries-per-injection?`，`#L82970` 与 `#L83211` 处写作 `/report/dpm-zone-summaries-per-injection?`；以带连字符的后者为两处一致写法，前者疑为 OCR 连字符丢失。

## 相关

- [[FluentDPM-粒子追踪统计数字含义]]：控制台追踪统计。
- [[FluentDPM-轨迹汇总报告设置与存储规则]]：Summary 报告。
- [[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]：Reinject/Inserted/BC-UDF 宿命。
