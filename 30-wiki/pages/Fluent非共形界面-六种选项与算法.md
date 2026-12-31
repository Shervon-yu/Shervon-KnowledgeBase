---
type: concept
title: Fluent非共形界面-六种选项与算法
question: Fluent 非共形界面六种选项（Periodic BC、Periodic Repeats、Coupled Wall、Matching、Mapped、Static）各是什么含义与启用条件，界面算法有哪三种？
description: 依据用户指南 §6.6.1–§6.6.2：默认先求两 zone 交集并按材料生成 interior/coupled wall，非重叠处生成 non-overlapping zones；六选项的适用前提、互斥/自动启用关系与限制；界面算法三类（interface boundary metrics、projection、virtual polygon）及 left-handed faces 处理。
aliases: [Non-conformal interface options, Periodic Repeats, Coupled Wall, Matching, Mapped interface, Static interface, virtual polygon]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.6
    lines: "#L37726-#L38461"
related: ["[[Fluent非共形界面-六种选项选型]]", "[[Fluent非共形网格-使用要求与限制]]", "[[Fluent非共形网格-创建编辑与运动传递]]", "[[Fluent非共形网格-zone归属周期与模型限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非共形界面-六种选项与算法

## 查询对象与口径

- 对象：非共形界面（mesh interface）的六种选项及算法。Fluent 默认先求两 interface zones 交集；同材料 solid-solid/fluid-fluid 交叠处生成 interior 面，不同材料 solid-solid 或 fluid-solid 默认 coupled wall；不重叠处生成 non-overlapping zones 可另作处理。通量按交集面而非原网格面计算（`#L37726-#L37800`）。

## 六选项速查

| 选项 | 行为/启用条件 | 关键限制 |
|:---|:---|:---|
| Periodic Boundary Condition | 两 zone 几何可平移/旋转 offset 合并节点后周期；Matching 默认随其启用 | 旋转角需整除 360°；第二 zone 相对第一偏移同一量（`#L37803-#L37820`） |
| Periodic Repeats | 两 zone 部分重叠，重叠处常规耦合、非重叠处按 offset 周期重复；用于滑移网格转子-定子 | 邻接 solid zone 不支持；不重叠部分须形状尺寸完全相同并靠运动保持（`#L37821-#L37836`） |
| Coupled Wall | 流体不穿透、可共轭传热；默认不同材料 solid-solid/fluid-solid 自动建，fluid-fluid 需手动启；可与 Periodic Repeats 联用 | mapped 仅与其联用并自动启用（`#L37837-#L37846`） |
| Matching | 按几何匹配两侧面；匹配很差、大间隙或完全重叠又不想生成 wall 时有用 | 启用时检查穿透；Info 非匹配 / Warning 匹配提示可能 left-handed faces（`#L37847-#L37861`） |
| Mapped | 替代 coupled walls，改善穿透/间隙网格；仅与 Coupled Wall 联用并自动启用；选项可全局或转全部/仅穿透 | 至少一侧全 solid；不兼容 shell conduction、Eulerian 多相热耦合；不支持 density-based、DPM、运动/变形网格；S2S F2F 与多面体 mapped 不兼容（`#L37862-#L37880`） |
| Static | 默认或启 Coupled/Matching 时自动建静态 zones；仅确定界面对不运动/变形时推荐，省内存时间；界面有运动/变形仍启用会结果错误 | 一旦界面运动/变形出错；不限稳态（`#L37900-#L37920`） |

## 算法与命名

- 自动建界面的分类顺序：interface boundary metrics → Coupled Wall；projection → Mapped；其余 → virtual polygon（`#L37920-#L37940`）。
- 前两类稳健，不产生 left-handed faces；virtual polygon 存面积向量与质心、不移动节点，做梯度修正；静止界面在 update 时自动保留（`#L37940-#L37980`）。
- 沿革：16.0 及以前全部 virtual polygon，6.1 及以前三角面；旧 case 重建时按新分类。差滑移网格可能产生 left-handed 面，Fluent 会自动尝试修正，残留可用 TUI `define/mesh-interfaces/remove-left-handed-interface-faces?`；尖角先拆 zone 再建界面；face-periodic 重建可能需输入 angle/vector（`#L37980-#L38044`）。
- 自动命名前缀表（periodic、non-overlapping 等）为界面生成产物，非新建对话框选项。

## 边界

- 如何按场景选六个选项见 [[Fluent非共形界面-六种选项选型]]；几何/zone 级别要求见 [[Fluent非共形网格-使用要求与限制]] 与 [[Fluent非共形网格-zone归属周期与模型限制]]；创建步骤见 [[Fluent非共形网格-创建编辑与运动传递]]。
- 原文图 6.30–6.39 为示意图，本页以文字转述其要点，不引用截图。

## 相关

- [[Fluent非共形界面-六种选项选型]]
- [[Fluent非共形网格-使用要求与限制]]
- [[Ansys Fluent User's Guide]]
