---
type: concept
title: Fluent预混后处理-PremixedCombustion变量类别速查
question: 预混燃烧（含 G 方程）后处理时有哪些额外报告变量，它们在哪个变量类别下，绝热与非绝热、G 方程与 C 方程各自多出或隐藏哪些变量？
description: 查表：预混燃烧后处理变量在 Premixed Combustion… 类别，含进度变量、Damkohler 数、拉伸因子、湍流/层流火焰速度、产物生成率、临界应变率等；绝热时静温与绝热火焰温度在此类别，非绝热静温在 Temperature…；G 方程另有两项火焰距离变量。
aliases: [预混燃烧后处理变量, Premixed Combustion 类别, Mean Distance from Flame, Product Formation Rate]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.4
    lines: "#L74414-#L74450"
related: ["[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent预混-物种浓度自定义场函数公式]]", "[[Fluent非预混后处理-变量类别与名称速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混后处理-PremixedCombustion变量类别速查

> 覆盖：§20.2.4（#L74414-#L74450）

## 查询对象与口径

对象：后处理对话框（Contours、Vectors、XY Plot、Reports 等）变量下拉列表中的 **Premixed Combustion...** 类别，及受模型分支影响的类别归属。可用于图形云图/矢量与文本报告 #L74416、#L74440。

| 变量（手册名） | 出现条件 | 物理含义 | 依据 |
|:---|:---|:---|:---|
| Progress Variable | 全部 | 反应进度 c #L74418 | #L74418 |
| Damkohler Number | 全部 | 湍流与化学时间尺度比 | #L74420 |
| Stretch Factor | 全部 | 火焰拉伸因子 | #L74422 |
| Turbulent Flame Speed | 全部 | 湍流火焰速度 | #L74424 |
| Static Temperature | **绝热**在 Premixed Combustion...；**非绝热**在 Temperature... | 静温 #L74428、#L74442 | #L74442 |
| Product Formation Rate | 全部 | 产物生成率 | #L74430 |
| Laminar Flame Speed | 全部 | 层流火焰速度 | #L74432 |
| Critical Strain Rate | 全部 | 临界应变率 | #L74434 |
| Unburnt Fuel Mass Fraction | **仅非绝热**模型 | 未燃燃料质量分数 | #L74436、#L74442 |
| Adiabatic Flame Temperature | **仅绝热**在 Premixed Combustion... | 绝热火焰温度 | #L74438、#L74442 |
| Mean Distance from Flame | **仅 G 方程模型** | 到火焰面的平均有符号距离 | #L74446 |
| Variance of Distance from Flame | **仅 G 方程模型** | 瞬时火焰相对平均火焰位置的距离方差 | #L74448-#L74450 |

## 模型分支速查

| 模型配置 | 变量类别变化 |
|:---|:---|
| 绝热预混 | Static Temperature 与 Adiabatic Flame Temperature 都在 Premixed Combustion...；无 Unburnt Fuel Mass Fraction #L74442 |
| 非绝热预混 | Static Temperature 移到 Temperature... 类别；无 Adiabatic Flame Temperature；新增 Unburnt Fuel Mass Fraction #L74442 |
| G-Equation（仅非稳态） | 额外有 Mean Distance from Flame 与 Variance of Distance from Flame，同在 Premixed Combustion... 类别 #L74444-#L74450 |
| C-Equation | 只有前 11 项中适用项，无火焰距离两个变量 #L74444-#L74450 |

## 使用要点与边界

- 变量都在 **Premixed Combustion...** 下拉类别中检索；找不到 Static Temperature 时先检查是否选了非绝热（去 Temperature... 找）#L74442。
- Damkohler Number 等湍流相关量由湍流/火焰速度模型诊断得出，仅供后处理；不能作为边界条件输入。
- 对 G 方程，Variance of Distance from Flame 是瞬时火焰相对平均火焰位置的距离方差，不是混合物分数方差（后者是 Pdf... 类别）#L74448-#L74450。
- 本页仅列 §20.2.4 明列的预混模型报告变量；通用流场变量、湍流变量与组分输运变量不在此列，完整字段定义见 Field Function Definitions（#L74440）。

## 相关

- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent预混-物种浓度自定义场函数公式]]
- [[Fluent非预混后处理-变量类别与名称速查]]
