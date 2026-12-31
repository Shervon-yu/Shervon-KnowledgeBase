---
type: concept
title: Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态
question: 封闭域自然对流该用瞬态计算还是稳态 Boussinesq 模型？各自前提与限制是什么？
description: 封闭域自然对流的解依赖域内质量；瞬态法由初始压力温度定初始密度、适合大温差；稳态 Boussinesq 法用常数密度、仅限小温差且不得用于组分、燃烧或反应流；另列 incompressible ideal gas 与 floating operating pressure 的组合限制。
aliases: [封闭域自然对流, closed domain natural convection, Boussinesq稳态选型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: "§7.3（整节）"
    lines: "#L43409-#L43574"
  - book: Ansys Fluent User's Guide
    section: §7.3.1.1
    lines: "#L43417-#L43431"
  - book: Ansys Fluent User's Guide
    section: §7.3.1.3
    lines: "#L43441-#L43443"
related: ["[[FluentBoussinesq近似公式与适用限制]]", "[[Fluent操作密度与修正压力定义]]", "[[Fluent浮升力驱动流动设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态

> 覆盖：《Ansys Fluent User's Guide》§7.3（#L43409-#L43574）中的 §7.3.1.1（#L43417-#L43431）

## 定义

浮升力驱动流动由重力作用于密度变化引起；密度变化由温度引起时称为自然对流（《Ansys Fluent User's Guide》§7.3.1 #L43413）。

封闭域中自然对流的解取决于域内质量；而质量只有知道密度后才能确定，因此不能随意选求解方式（#L43419）。

## 判据/选型

| 候选方式 | 做法 | 前提与限制 | 出处 |
|:---|:---|:---|:---|
| 瞬态计算 | 初始密度由初始压力、温度算出，初始质量已知；随时间推进该质量被守恒 | 域内温差大时必须用此法 | （§7.3.1.1 #L43421） |
| 稳态 + Boussinesq 模型 | 指定常数密度，使质量被明确指定 | 只在域内温差小时有效；温差不大才能用，否则回到瞬态法 | （§7.3.1.1 #L43425、#L43541） |
| 稳态 + 变密度（非 Boussinesq） | 把流体密度定义为温度的函数 | 大温差时 Boussinesq 不适用；需按 §7.3.1.4 步骤设置 | （§7.3.1.4 #L43485、§7.3.1.3 #L43443） |

补充限制：封闭域中 incompressible ideal gas law 只能配合固定操作压力使用，不能配合 floating operating pressure；可压缩理想气体或真实气体定律在固定或浮动操作压力下都可用（《Ansys Fluent User's Guide》§7.3.1.1 #L43429）。

Boussinesq 模型还不得用于组分计算、燃烧或反应流（§7.3.1.3 #L43443），详见 [[FluentBoussinesq近似公式与适用限制]]。

## 适用范围与边界

- 适用对象：封闭域内的自然对流、混合对流浮升力建模（§7.3 #L43409–#L43574）。
- 限制边界：材料出现大温差、组分输运、燃烧/反应时只能走瞬态或变密度路径（#L43421、#L43443）。
- 多流体材料时每种材料可各自选择是否使用 Boussinesq（§7.3.1.4 #L43497）。

## 相关

- [[FluentBoussinesq近似公式与适用限制]]
- [[Fluent浮升力驱动流动设置流程]]
- [[Fluent操作密度与修正压力定义]]
- [[Fluent高瑞利数流动求解策略与时间步估算]]
- [[Ansys Fluent User's Guide]]
