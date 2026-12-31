---
type: concept
title: Fluent非共形界面-六种选项选型
question: 面对旋转/滑移、周期重复、穿透错位、完全重叠或静止不动的非共形界面，各应选 Periodic BC、Periodic Repeats、Coupled Wall、Matching、Mapped、Static 中的哪一种？
description: 依据用户指南 §6.6.1–§6.6.2，给出选型任务与约束、候选×准则对照表：平移旋转周期、滑移网格转子定子、共轭传热、错位穿透、完全重叠、运动/变形界面等场景的选择及推荐顺序。
aliases: [non-conformal interface selection, 非共形界面选型, interface options selection]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.6.1–§6.6.2
    lines: "#L37726-#L38044"
related: ["[[Fluent非共形界面-六种选项与算法]]", "[[Fluent非共形网格-使用要求与限制]]", "[[Fluent非共形网格-创建编辑与运动传递]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非共形界面-六种选项选型

## 选择任务与约束

先判断界面两侧是否需要：①周期平移/旋转；②相对滑移重复；③共轭传热但不穿透；④仅几何错位/完全重叠；⑤允许穿透/间隙的映射；⑥界面是否相对运动或变形。再选能同时满足物理行为与运动状态的选项（`#L37726-#L38044`）。

## 候选 × 准则对照

| 场景/准则 | 首选 | 可用但注意 | 不可/避免 | 依据 |
|:---|:---|:---|:---|:---|
| 两 zone 平移或旋转后节点重合的周期边界 | Periodic BC（Matching 自动启用） | — | 旋转角不能整除 360° | `#L37803-#L37820` |
| 滑移网格转子-定子，仅一部分界面重叠 | Periodic Repeats（常与 Coupled Wall 联用） | 重叠区常规耦合、不重叠区按 offset | 邻接 solid zone；不满足形状/运动前提 | `#L37821-#L37836` |
| 不同材料 solid-solid / fluid-solid，需共轭传热不穿透 | Coupled Wall（默认自动建） | fluid-fluid 需手动启 | 要相混/穿透 | `#L37837-#L37846` |
| 网格匹配差、大间隙或完全重叠，不想额外 wall | Matching | 可能提示穿透/left-handed faces，需网格检查 | 期望周期行为 | `#L37847-#L37861` |
| 网格错位/有穿透/间隙，希望映射通量 | Mapped（仅与 Coupled Wall 自动联用） | 至少一侧全 solid | Eulerian 多相热耦合、shell conduction、density-based、DPM、运动/变形网格、多面体 S2S F2F | `#L37862-#L37880` |
| 界面确定静止、无相对运动/变形 | Static（默认创建） | 可省内存/时间 | 界面实际会运动或变形（结果错误） | `#L37900-#L37920` |

## 推荐与验证

- 推荐顺序：先启用物理所需选项（Periodic BC/Periodic Repeats/Coupled Wall），再决定是否启用 Matching/Mapped；运动/变形界面避免 Static，交界处有相对滑移却非周期重复时按 Coupled Wall+Matching 处理。
- 验证：初始化/更新后查界面交叠分数、是否出现 left-handed faces、动网格下是否仍有非预期 gaps；必要时用界面重叠显示。

## 边界

- 选项精确定义与算法见 [[Fluent非共形界面-六种选项与算法]]；几何贴合/zone 与模型限制见 [[Fluent非共形网格-使用要求与限制]] 及 [[Fluent非共形网格-zone归属周期与模型限制]]。
- 本页为选型对照，不替代具体对话框字段设置；创建见 [[Fluent非共形网格-创建编辑与运动传递]]。

## 相关

- [[Fluent非共形界面-六种选项与算法]]
- [[Fluent非共形网格-创建编辑与运动传递]]
- [[Ansys Fluent User's Guide]]
