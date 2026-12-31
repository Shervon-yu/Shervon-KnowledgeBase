---
type: concept
title: Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则
question: Fluent 拉格朗日壁膜模型中惰性、燃烧与干燃烧颗粒撞到 wall-film 边界时分别怎样处理，壁膜颗粒遇到非 wall-film 边界（trap、symmetry、运动壁面换区）时去向如何？
description: 依据 Fluent 2024 R2 用户指南 §24.6.1（P-01 单点断言）：壁膜模型假定液体颗粒材料，惰性颗粒与壁膜边界作用时按液体处理；燃烧颗粒仅在启用 Wet Combustion Model 且液相分数非零时适用壁膜，干燃烧颗粒粘壁并按燃烧颗粒定律跟随；
aliases: [wall film particle boundary, film boundary traps, symmetry wall film, dry combusting particle, wall film moving boundary]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81532-#L81558"
related: ["[[Fluent拉格朗日壁膜-不兼容模型与网格限制]]", "[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]", "[[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]", "[[FluentDPM-颗粒类型与激活的定律]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-01 断言页。

## 单点断言

拉格朗日壁膜模型**假定液体颗粒材料**：非液体/燃烧颗粒是否形成壁膜取决于模型与液相分数，而一旦成为壁膜颗粒，它只在 wall-film 边界上存在，遇到其他边界即按下列例外规则释放、吸收或反射（§24.6.1，`#L81532-#L81558`）。

## 依据：颗粒侧规则

- **惰性颗粒**与壁膜边界作用时，在壁膜模型计算中**被当作液体**（`#L81532`）。
- **燃烧颗粒**：只有启用 **Wet Combustion Model** 且颗粒内**液相分数非零**时才应用壁膜（`#L81532`）。
- **干燃烧颗粒**撞到壁膜边界：会**粘在壁上**，并按**燃烧颗粒定律**继续（`#L81532`）。

## 依据：壁膜颗粒遇边界的去向

- 只有 Wall 对话框 DPM 页选 **wall-film** 时才适用壁膜模型；若壁膜颗粒与其他类型边界（例如 reflect）相交，会**从膜释放并成为自由流颗粒**（`#L81552`）。
- **例外 1 — trap**：壁膜颗粒在壁面被**吸收**，同时释放动量、能量与组分（若定义了组分）源项（`#L81554`）。
- **例外 2 — symmetry**：壁膜颗粒被**反射**（`#L81556`）。
- **运动壁面**：如果壁膜颗粒移动到另一个未把 wall-film 选为 DPM 边界类型的 zone，颗粒服从该 zone 所定义的边界条件（`#L81558`）。

## 相关

- [[Fluent拉格朗日壁膜-不兼容模型与网格限制]]：模型不兼容与网格限制。
- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：启用步骤。
- [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]：trap、symmetry、reflect 等一般定义。
