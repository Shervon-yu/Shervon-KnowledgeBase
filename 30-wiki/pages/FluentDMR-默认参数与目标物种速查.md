---
type: concept
title: FluentDMR-默认参数与目标物种速查
question: Fluent DMR 的 Error Tolerance、默认目标物种数、两个自动补充目标物种及 minimum mass fraction 的默认值是什么？
description: 依据 §19.3，DMR Error Tolerance 默认 0.01；默认目标物种数为 3，首个为氢自由基，另两个为每步质量分数最大的两个物种；minimum mass fraction 默认 0；自定义目标物种仅 TUI expert mode。
aliases: [DMR Error Tolerance 0.01, DMR target species default 3, DRG target species Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72337-#L72361"
related: ["[[Fluent化学加速方法-候选选型]]", "[[FluentDMR-后处理零查找计数不代表物种消去]]", "[[FluentArrhenius参数-英国单位制仍须SI输入]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDMR-默认参数与目标物种速查

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 查询对象与口径

DMR（Dynamic Mechanism Reduction）的默认误差容限与 target species 规则；DMR 在每个 cell/particle、每个 flow iteration 或 time step 基于 DRG 缩减机理（`#L72297-#L72305`、`#L72337-#L72361`）。

## 键值表

| 参数/规则 | 默认值或行为 |
|:--|:--|
| **DMR Error Tolerance** | 默认 **0.01**；减小容差更准确、计算更慢（`#L72337`） |
| **默认目标物种数 $N_{target}$** | **3**（`#L72355-#L72359`） |
| **默认目标物种** | 第一个是 **hydrogen radical**；另两个是每一步**质量分数最大的两个物种**，由 Fluent 自动补充（`#L72355-#L72359`） |
| **Minimum Mass Fraction** | 默认 **0**；对应的 species-removal 选项默认关闭（`#L72359-#L72361`） |
| **自定义目标物种** | 只能在 TUI **expert mode** 下输入；名称须与 Chemical Formula 字段完全一致并加引号（`#L72361`） |
| **用户给定目标少于 $N_{target}$** | Fluent 用质量分数最大的物种补足（`#L72359`） |

## 例外与未定项

- 默认的“hydrogen radical”对应机理物种名以其 Chemical Formula 为准；TUI 命令为 `define/models/species/integration-parameters`（`#L72361`）。
- 与 ISAT 联用时默认容差下加快但损失精度；应结合验证需求另调容差（`#L72297-#L72305`）。

## 相关

- [[Fluent化学加速方法-候选选型]]：DMR 与其他加速方法组合。
- [[FluentDMR-后处理零查找计数不代表物种消去]]：DMR+ISAT 后处理读数解释。
- [[FluentArrhenius参数-英国单位制仍须SI输入]]：Chemkin 机理物种名称/公式背景。
- [[Ansys Fluent User's Guide]]：原书来源。
