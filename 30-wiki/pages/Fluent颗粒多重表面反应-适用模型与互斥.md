---
type: concept
title: Fluent颗粒多重表面反应-适用模型与互斥
question: Fluent 的颗粒多重表面反应模型需要哪些燃烧/反应模型前提，不能与哪些 DPM 子模型同时使用？
description: 依据 §19.1.3，颗粒多重表面反应仅在 Species Transport 的 volumetric reactions 下可用，不适用于非预混、预混或部分预混燃烧；燃烧颗粒的 multiple surface reactions 不能与颗粒破碎、碰撞或聚并模型同用。
aliases: [multiple surface reactions particles, particle surface reactions restrictions, Fluent DPM combustion limitations]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70749-#L70755"
related: ["[[Fluent多相流模型设置流程与体积分数格式]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent颗粒多重表面反应-适用模型与互斥

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

颗粒 **multiple surface reactions** 只能在 **Species Transport + Volumetric Reactions** 下使用；不适用于 non-premixed、premixed 或 partially premixed 燃烧模型，并且对 combusting particles 不能与 **breakup、collision、coalescence** 模型同时使用（`#L70749-#L70755`）。

## 依据

- 手册说明 multiple surface reactions for particles 只与 species transport 的 volumetric reactions 组合（`#L70749-#L70751`）。
- 对 combusting particles，multiple surface reactions 不能与 breakup、collision、coalescence 模型并用（`#L70751-#L70755`）。

## 边界

- 这是模型组合限制，不是对单步/单表面反应的否定。
- 多条规则同时列出：任一非预混/预混/部分预混模型都不可用，任一列出的 DPM 子模型也不可叠加。

## 相关

- [[Fluent多相流模型设置流程与体积分数格式]]：DPM 与多相流背景。
- [[Fluent模型兼容性限制]]：其他模型互斥清单。
- [[Ansys Fluent User's Guide]]：原书来源。
