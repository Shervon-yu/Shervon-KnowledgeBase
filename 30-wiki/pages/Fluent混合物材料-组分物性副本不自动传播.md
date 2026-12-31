---
type: concept
title: Fluent混合物材料-组分物性副本不自动传播
question: 在 Fluent 中修改 mixture material 的 constituent species 物性后，已经创建的 mixture material 会自动更新吗？
description: 依据 §19.1，创建 mixture material 时会复制 constituent species 的 fluid properties，而不是引用指针；之后再修改组分物性不会自动传播到既有混合物材料，需在创建混合物前完成组分修改。
aliases: [mixture material copy, constituent species properties, Fluent mixture no propagation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69438-#L69476"
related: ["[[Fluent非预混燃烧设置步骤]]", "[[Fluent湍流模型选择要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent混合物材料-组分物性副本不自动传播

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

创建 mixture material 时，Fluent 保存的是 constituent species 物性的**副本**而非指向组分材料的指针；此后修改 constituent species 的物性**不会自动传播**到已经创建的 mixture material（`#L69474`）。

## 依据

- mixture material 记录各 constituent species、mixing laws、物种物性以及反应类型、化学计量和速率参数（`#L69438-#L69472`）。
- 手册的 Important 提示明确说明 mixture 使用 constituent fluid properties 的副本；必须在创建 mixture 之前修改组分物性，后续修改才可被纳入（`#L69474`）。

## 边界

- 规则适用于把 constituent fluid properties 拷贝进 mixture 的物性设置方式；它不是对用户后来直接在 mixture 界面改值的否定。
- 本页只断言“既有 mixture 不随组分材料修改自动更新”；重新创建或手工改写 mixture 物性的具体界面步骤不在本句范围内。

## 相关

- [[Fluent非预混燃烧设置步骤]]：燃烧模型中的材料与混合分数设置。
- [[Fluent湍流模型选择要点]]： Species Transport 所需湍流模型背景。
- [[Ansys Fluent User's Guide]]：原书来源。
