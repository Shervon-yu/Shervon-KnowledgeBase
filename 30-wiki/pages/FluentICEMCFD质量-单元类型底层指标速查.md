---
type: concept
title: FluentICEMCFD质量-单元类型底层指标速查
question: Fluent 的 ICEM CFD Quality 对四面体、六面体、金字塔与棱柱分别用哪些底层指标，Determinant、Max Orthogls、Warp 等如何定义？
description: 依据 §6.3.3.4：四面体用其 skewness；六面体用 Determinant/Max Orthogls/Max Warpgls 归一化后最小值；金字塔用 Determinant；棱柱用 Determinant 与 Warp 的最小值；并定义 Jacobian 行列式比、最大正交偏角与面 warp。
aliases: [Determinant, Max Orthogls, Max Warpgls, Warp, ICEM CFD Quality 底层指标]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（ICEM CFD Quality 各单元指标）
    lines: "#L20054-#L20084"
related: ["[[FluentICEMCFD质量-0至2取值与换算]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentICEMCFD质量-单元类型底层指标速查

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 ICEM CFD Quality 的单元类型底层指标（#L20054-#L20084）

## 查询对象与口径

查询 Fluent 报告 ICEM CFD Quality 时，各类单元计算 **ANSYS ICEM CFD 原生质量**所依据的底层指标。Fluent 报告值为 `1 − 原生质量`，换算/取值方向见 [[FluentICEMCFD质量-0至2取值与换算]]（#L20060、#L20088）；本页列的是原生指标（#L20054-#L20084）。

## 键值表

| 键：单元类型 | 原生质量所用指标 | 计算口径 | 出处 |
|---|---|---|---|
| Tetrahedra 四面体 | 该四面体的 **skewness** | 直接取四面体 skewness | #L20056 |
| Hexahedra 六面体 | `Determinant`、`Max Orthogls`、`Max Warpgls` | 各指标归一化后取三个归一化诊断值的**最小值** | #L20062-#L20070 |
| Pyramids 金字塔 | `Determinant` | 基于该指标 | #L20074-#L20076 |
| Prisms 棱柱 | `Determinant` 与 `Warp` | 元素质量为二者**最小值** | #L20078-#L20084 |
| `Determinant` | 每个节点计算 Jacobian 矩阵，取各节点 Jacobian 行列式的**最小值与最大值之比** | 四/六/金/棱柱的相应计算均引用此定义 | #L20064、#L20076、#L20080 |
| `Max Orthogls` | 单元内角偏离 90° 的最大值 | 180°–360° 的角也纳入考虑（最大偏差可达 270°） | #L20066 |
| `Warp`（六面体） | 每个面的 warp 取该面对角线连接的两个三角形之间夹角的最大值；`Max Warpgls` 为组成该单元各面 warp 的最大值 | 用于六面体的 Max Warpgls | #L20068 |
| `Warp`（棱柱） | 每个面的 warp 是相应边与“包含该面各边中点的平面”之间夹角的最大值；单元 warp 为各面 warp 的最大值 | 用于棱柱的 Warp | #L20082 |

## 未定项

- 原文未给六面体归一化各指标的公式细节，只说明归一化后取最小值；不要把归一化方法补成猜测公式（#L20062-#L20070）。
- 更多 ICEM CFD 质量指标定义原文指向 ANSYS ICEM CFD Help Manual；本页不复述（#L20086）。
- 原生指标经 `1 −` 换算后才是 Fluent 报告值，切勿把 skewness/Determinant 等原生方向与 Fluent 报告值大小方向混用（#L20060、#L20088）。

## 相关

- [[FluentICEMCFD质量-0至2取值与换算]]：报告值=1−原生质量及取值含义。
- [[Fluent网格偏斜度-取值分级速查]]：Fluent skewness 的定义与分级。
- [[FluentCheckQuality-默认指标与详细级别]]：Fluent Meshing 的质量报告入口。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
