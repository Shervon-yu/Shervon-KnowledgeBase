---
type: concept
title: FluentDPM-碰撞聚并与破碎选项的联动
question: Fluent DPM 中启用 Stochastic Collision 后 Coalescence 何时出现、固体颗粒应否保留它，启用 Breakup 默认会打开哪个选项、它有什么作用？
description: 依据 Fluent 2024 R2 用户指南 §24.2.5.10 与 §24.2.5.12，说明 Coalescence 仅在 Stochastic Collision 启用后出现、固体颗粒间碰撞应禁用 Coalescence；
aliases: [Stochastic Collision, Coalescence, Breakup, Consider Children in the Same Tracking Step, 碰撞聚并]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78472-#L78492"
related: ["[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[FluentDPM-DEM碰撞模型-设置与限制]]", "[[FluentDPM向VOF模型转换]]", "[[FluentDPM-Madabhushi破碎推荐常数]]", "[[FluentDPM-体积置换阻挡效应与最大体积分数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-碰撞聚并与破碎选项的联动

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 随机碰撞与聚并

- 在 Options 中勾 **Stochastic Collision and Coalescence** 计入碰撞效应（§24.2.5.10，`#L78472-#L78474`）。
- **Coalescence 选项只有在启用 Stochastic Collision 之后才出现**；若要模拟**固体颗粒之间的碰撞，应禁用 Coalescence**（`#L78476-#L78478`）。
- 注意：启用碰撞模型后无法设置 DPM Iteration Interval（§24.2.2，`#L77980`）；喷雾破碎或碰撞模型启用时 Unsteady Particle Tracking 自动打开（`#L77898`）。

## 破碎 Breakup

- 在 Options 中勾 **Breakup** 后，默认同时启用 **Consider Children in the Same Tracking Step** 并对所有合适注射启用破碎；随后可在 Set Injection Properties 的 Physical Models 页按注射指定破碎模型与参数（或禁用破碎）（§24.2.5.12，`#L78486-#L78488`）。
- **Consider Children in the Same Tracking Step** 收集新生成的子液滴并在同一时间步内跟踪：精度更高，在瞬态流动时间步内可收敛更快；在 Wall 对话框 DPM 页把 Discrete Phase BC Type 选为 wall-film 时该选项也会自动启用（`#L78490`）。

## 相关

- [[FluentDPM-DEM碰撞模型-设置与限制]]：DEM 碰撞模型。
- [[FluentDPM-Madabhushi破碎推荐常数]]：破碎模型参数（§52.2 对话框参考）。
- [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]：Physical Models 页总览。
