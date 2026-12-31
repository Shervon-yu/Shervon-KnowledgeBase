---
type: concept
title: Fluent非预混-入口边界条件与扩散设置速查
question: 非预混燃烧模型的入口边界条件在 Species 页要填哪些量、取什么典型值，入口混合物分数扩散默认是否启用、如何开启，非绝热时还要补哪些热边界？
description: 查表：非预混入口需给平均混合物分数与方差（标准入口分别取1或0、方差通常0，两混合分数再给次要流均值与方差），入流扩散默认排除可用 inlet-diffusion? 或 Inlet Diffusion 开启，非绝热另设温度与壁面热边界。
aliases: [非预混入口 fmean fvar, Inlet Diffusion, 混合物分数边界条件, 非预混热边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.10
    lines: "#L73970-#L74013"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent非预混-SpeciesModel边界流键值速查]]", "[[Fluent非预混-操作压力与可压缩性密度修正]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-入口边界条件与扩散设置速查

> 覆盖：§20.1.10–§20.1.10.3（#L73970-#L74013）

## 查询对象与口径

对象：**Setup → Boundary Conditions** 中选定入口（速度入口、压力入口、质量流量入口等）的 **Species 选项卡**，以及 Species Model 中的 Inlet Diffusion 开关。此时入口不再输入各物种质量分数，而是输入混合物分数统计量（图 20.30）#L73980-#L73994。

| 键 / 项 | 典型值或默认 | 说明 |
|:---|:---|:---|
| Mean Mixture Fraction（f̄） | 燃料流入口 **1.0**；氧化剂或次要流入口 **0.0** | 平均混合物分数边界值；常规流动入口取 1 或 0 #L73994 |
| Mixture Fraction Variance（f'²̄） | 入口通常取 **0** | 混合物分数方差边界值 #L73994 |
| Secondary Mean Mixture Fraction | 次要流入口 **1.0**；燃料或氧化剂入口 **0.0** | 仅启用次要流（双混合分数）时输入 #L73994 |
| Secondary Mixture Fraction Variance | 入口通常取 **0** | 仅启用次要流时输入 #L73994 |
| 非 0/1 的均值情形 | 仅烟气再循环（flue gas recycle）建模时燃料或次要流混合物分数可介于 0 与 1 之间 | 见 Theory Guide 烟气再循环定义 #L73994 |
| Inlet Diffusion（Species Model） | **不勾选（默认排除入口混合物分数扩散通量）** | 需要入口扩散输运时勾选；等价 TUI `define/models/species/inlet-diffusion?` #L73996-#L74006 |
| Inlet Temperature（非绝热） | 与建表时 Chemistry 页输入的温度一致或接近 | 非绝热必须在各 fuel/oxidizer/secondary 入口设温度边界；若显著偏离建表温度，查表插值会失准 #L74008-#L74013 |
| 壁面热边界（非绝热） | 可选指定壁温、热流、外部换热系数或外部辐射；有辐射时还要给壁面发射率 | 非绝热非预混计算必须设壁面热边界 #L74012 |

## 补充规则

- 流动出口边界也可用同样方式定义反流方向的 f̄、方差（若需回流组分），速度/压力与湍流强度等按常规入口设定 #L73982-#L73984。
- 两混合分数（含次要流）问题除燃料混合物分数均值与方差外，还需求解次要分率均值 p_sec 与方差 pvar；边界需同时给四个量 #L73982-#L73984、#L74054-#L74058。
- 入口扩散开启后 Fluent 会在入口通量中计入混合物分数（及其方差）的扩散项；默认关闭以保持入口给定值恒定 #L73996-#L74006。
- 绝热非预混不需求解能量方程，入口温度仅经建表时 Chemistry 页输入影响查表；非绝热还要在边界热条件重复输入温度 #L74010、#L74115-#L74118。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent非预混-SpeciesModel边界流键值速查]]
- [[Fluent非预混-求解欠松弛默认值与调整建议]]
