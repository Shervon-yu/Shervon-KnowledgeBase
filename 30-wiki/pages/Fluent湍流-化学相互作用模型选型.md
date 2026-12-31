---
type: concept
title: Fluent湍流-化学相互作用模型选型
question: Fluent 的有限速率化学模型如何按流动状态和湍流-化学相互作用需求在 Finite-Rate/No TCI、Finite-Rate/EDM、EDM 与 EDC 之间选择？
description: 依据 §19.1.1.2，对比四种湍流-化学相互作用选项的速率机理、适用流动与详细机理推荐场景：层流或复杂化学用 Finite-Rate/No TCI，湍流快化学用 EDM，湍流有限速率用 Finite-Rate/EDM，详细机理用 EDC。
aliases: [TCI model selection, Finite-Rate/No TCI, Finite-Rate/Eddy-Dissipation, Eddy-Dissipation Concept]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69514-#L69578"
related: ["[[Fluent湍流模型选择要点]]", "[[Fluent非预混燃烧设置步骤]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]", "[[FluentEDM混合速率-默认A与B常数]]", "[[Fluent内置CHEMKIN机理-组分与反应数速查]]", "[[Fluent加厚火焰模型-适用流动与反应设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流-化学相互作用模型选型

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 选择任务与约束

Species Transport 开启 Volumetric Reactions 后，需按流动是否湍流、化学是否复杂、是否需要详细机理选择 Turbulence-Chemistry Interaction（TCI）模型（`#L69514`）。

## 候选×准则对照

| 候选 TCI | 湍流前提 | 计算的反应速率 | 手册给出的适用场景/限制 |
|:--|:--|:--|:--|
| **Finite-Rate/No TCI** | laminar 可直接用；湍流时可作为选项 | 仅 Arrhenius 速率，忽略 TCI（`#L69518`） | 推荐层流或复杂化学、湍流时间尺度快于化学时间尺度、或化学时间尺度高度分散（`#L69518-#L69520`） |
| **Finite-Rate/Eddy-Dissipation** | turbulent only（`#L69534`） | 同时算 Arrhenius 速率与混合速率，取二者较小值（`#L69536`） | 湍流有限速率燃烧 |
| **Eddy-Dissipation** | turbulent only（`#L69538`） | 只算混合速率（`#L69540`） | 湍流快化学 |
| **Eddy-Dissipation Concept (EDC)** | turbulent only（`#L69542`） | detailed chemical mechanisms，可选 Constant Coefficients 或 Partially Stirred Reactor（`#L69544-#L69566`） | 湍流且需要详细化学机理 |

补充定位：§19.3 开篇将层流火焰划给 Finite-Rate/No TCI，并列出四种湍流 TCI：Finite-Rate/No TCI、EDC、Lagrangian PDF Transport、Eulerian PDF Transport。

## 推荐分支

- 层流燃烧，或湍流中化学复杂、需完整引入有限速率动力学 → **Finite-Rate/No TCI**。
- 湍流快化学 → **Eddy-Dissipation**。
- 湍流并需同时保留有限速率与混合限制 → **Finite-Rate/Eddy-Dissipation**。
- 湍流并需 detailed chemical mechanisms → **Eddy-Dissipation Concept (EDC)**。

## 边界

- 湍流专用选项要求流动为 turbulent；EDM/Finite-Rate/EDM 不适用于本页未列的层流情形（`#L69534-#L69540`）。
- TCI 只决定速率耦合方式；Chemistry Solver 的可用性另见 [[Fluent化学求解器-可用条件与选型]]。

## 相关

- [[Fluent湍流模型选择要点]]：启用湍流模型的选择背景。
- [[Fluent化学求解器-可用条件与选型]]：与 TCI 配套的 Chemistry Solver 可用性。
- [[Ansys Fluent User's Guide]]：原书来源。
