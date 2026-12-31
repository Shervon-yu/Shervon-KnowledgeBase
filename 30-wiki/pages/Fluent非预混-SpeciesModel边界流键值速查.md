---
type: concept
title: Fluent非预混-SpeciesModel边界流键值速查
question: Species Model 的 Boundary 选项卡中各键和默认值是什么，燃料流、氧化剂流和次要流的组成与温度怎样输入？
description: 查表：Species Model Boundary 页的边界物种默认清单、分数输入口径（质量分数默认）、各流温度含义、经验流的 C/H/O/N/S 输入与煤焦炭 C(s) 等键值。
aliases: [非预混边界物种, Boundary Species, Fuel Stream Composition, 非预混各流温度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.4
    lines: "#L73003-#L73102"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent非预混-经验燃料流的适用限制与输入]]", "[[Fluent非预混-入口边界条件与扩散设置速查]]", "[[Fluent非预混-液体燃料蒸发蒸气建模规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-SpeciesModel边界流键值速查

> 覆盖：§20.1.4–§20.1.4.4（#L73003-#L73102）中 Species Model → Boundary 选项卡的键值与输入规则。

## 查询对象与口径

对象：Species Model 对话框的 **Boundary 选项卡**（用于定义燃料、氧化剂及次要流的化学组成与入口温度）；不是 Boundary Conditions 面板的入口边界设置（后者见 [[Fluent非预混-入口边界条件与扩散设置速查]]）。除特别注明外，符号为 2024 R2 手册默认口径（#L73003-#L73062）。

| 键 / 项 | 默认值或取值口径 | 说明 |
|:---|:---|:---|
| Boundary Species 清单（平衡化学） | 默认 `ch4`、`h2`、`jet-a<g>`、`n2`、`o2` | 非预混只需指定边界物种；可 Add Species 或 Delete 增删，List Available Species 打印 thermo.db 全部物种（#L73003-#L73030） |
| Boundary Species 清单（非平衡化学） | 默认同上，或由导入的小火焰/机制决定 | 非平衡化学可选边界物种；生成小火焰时界面中边界物种列表取自 CHEMKIN、不可编辑（#L73031-#L73038、#L73047-#L73062） |
| Specify Species In | **Mass Fraction**（默认），可改 Mole Fraction | 逐物种给分数；切换口径时若分数和已为 0 或 1 则自动换算，否则报错（#L73039-#L73046） |
| Fuel Stream / Oxidizer Stream / Secondary Stream 组成 | 每组物种分数之和应为 1（或用归一化） | 燃料流、氧化剂流与次要流分别给各物种质量或摩尔分数（#L73039-#L73046） |
| Fuel Temperature / Oxidizer Temperature / Secondary Temperature | 绝热：燃料与氧化剂入口温度决定各流入口温度；非绝热：须与边界热条件一致 | 多股燃料入口温度不同时必须按非绝热处理，此处填主导燃料入口温度；液体燃料/煤的燃料入口温度指开始汽化/脱挥发温度（#L73047-#L73070） |
| Empirical Fuel Stream（经验燃料） | 未勾选；勾选后物种分数区禁用，改为输入 C、H、O、N、S 原子质量或摩尔分数 | 需另填低位热值、比热、分子量；煤经验法用此（#L73088-#L73094、#L72777-#L72796） |
| 煤焦炭物种 | 用 `C(s)`（凝聚相） | 原子碳 `C` 只在经验输入法中选；经验式如 C0.9H3O0.2 用经验流（#L73057-#L73070、#L73088-#L73094） |
| 凝聚相物种 | 随附 thermo.db 时密度取自 `propdb.scm`；自定义库缺密度时默认 **1000 kg/m³** | 液相/固相名称后缀 (l)/(s)；改凝聚相密度后必须重算 PDF 表（#L73071-#L73082） |
| 液体燃料蒸汽组成 | 若多组分燃料，蒸发流物种取最大组分 | 用于计算蒸发速率的扩散驱动势；液体燃料走 DPM 蒸发而非气相入口（#L73095-#L73102） |

## 常见报错与边界

- 自定义边界物种必须存在于化学数据库且名称格式一致（如 `ch4`、`c(s)`、`jet-a<g>`），否则报错（#L73003-#L73030）。
- 平衡化学可增删边界物种；非平衡化学的自生成小火焰边界物种清单不可改（#L73031-#L73062）。
- 煤中含水分时不要在 Species Model 里按普通蒸发处理：水释放不按蒸发模拟（区别于湿燃烧模型），煤水分可加 H2O(l) 并需从 excluded species 移出（#L73190-#L73208）。
- 修改 thermo.db 前先备份标准库；新物种格式见手册 [79]（#L73083-#L73087）。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent非预混-经验燃料流的适用限制与输入]]
- [[Fluent非预混-液体燃料蒸发蒸气建模规则]]
- [[Fluent非预混-入口边界条件与扩散设置速查]]
