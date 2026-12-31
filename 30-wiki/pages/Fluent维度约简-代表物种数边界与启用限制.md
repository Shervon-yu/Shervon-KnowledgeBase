---
type: concept
title: Fluent维度约简-代表物种数边界与启用限制
question: Fluent Dimension Reduction 的代表物种数必须满足什么上下界，默认值多少，为什么只能与 ISAT 联用？
description: 依据 §19.3，Dimension Reduction 的 Number of Represented Species 默认 12，必须大于 10、小于完整机理物种数，并小于 700 减去未代表元素数；DR 面向超过 700 物种的 CHEMKIN 机理且仅能与 ISAT 同用。
aliases: [Dimension Reduction represented species bounds, DR default 12, Fluent DR ISAT only]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72441-#L72473"
related: ["[[Fluent化学加速方法-候选选型]]", "[[Fluent组分输运-物种数上限与超限禁用模型]]", "[[FluentCHEMKIN导入-末位物种必须最丰]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent维度约简-代表物种数边界与启用限制

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 单点断言

Dimension Reduction 的 **Number of Represented Species** 默认 **12**，必须同时满足：大于 10、小于完整机理物种数，且小于 `700 − 未代表元素数`；DR **只能与 ISAT 一起使用**（`#L72441-#L72473`）。

## 依据

- Fluent 最多输运 700 个物种，超过 700 的 CHEMKIN 机理需用 Dimension Reduction 仅求解代表物种（`#L72441-#L72447`）。
- 手动设置代表物种数时，必须大于 10、小于完整机理物种数，并小于 700 减去未代表元素数；默认值为 12，兼顾精度与成本（`#L72445-#L72457`）。
- 手册明确 DR 仅与 ISAT 联合可用（`#L72471`）。
- 代表物种应覆盖边界/初始的 fuel、oxidizer、product 物种及关注污染物/中间体/关键路径物种；未代表元素在边界与初始条件的质量分数必须为 0（`#L72449-#L72465`）。
- DR 开启期间不得重命名生成的 reduced-dimension mixture 或改选其它 active mixture；未代表元素以 `u` 前缀 proxy species 参与（`#L72457-#L72465`）。

## 边界

- “>10 且 <full”是软件允许范围，不代表任意数值都有足够精度；需要按 CH4 等机理中关键物种（如 CH3）纳入代表集进行验证。
- DR 不适用于普通 <700 物种且无需降阶的情形；它不能与 DAC 同用（DAC 不与 ISAT 兼容）。

## 相关

- [[Fluent化学加速方法-候选选型]]：DR 与其他化学加速方法的选择。
- [[Fluent组分输运-物种数上限与超限禁用模型]]：700 个输运物种上限的来源。
- [[FluentCHEMKIN导入-末位物种必须最丰]]：CHEMKIN 机理导入规则。
- [[Ansys Fluent User's Guide]]：原书来源。
