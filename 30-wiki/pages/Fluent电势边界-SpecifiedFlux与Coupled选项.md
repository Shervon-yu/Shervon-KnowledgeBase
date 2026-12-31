---
type: concept
title: Fluent电势边界-SpecifiedFlux与Coupled选项
question: Fluent 电势边界条件的三种类型（Specified Flux、Specified Value、Coupled）各适用于什么场合，双面内壁如何设置接触电阻？
description: 电势边界可选 Specified Flux（填 Current Density）或 Specified Value（填 Potential）；双面内壁另有 Coupled，设一侧自动套用到 wall/wall-shadow 对；解耦时可两侧分别设不同条件；同时需填 Contact Resistance。
aliases: [Potential Boundary Condition, Specified Flux, Specified Value, Coupled, Contact Resistance, 电势边界条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.1
    lines: "#L94784-#L94796"
related: ["[[Fluent电势模型-启用与边界设置流程]]", "[[Fluent电势与锂电-后处理变量清单]]", "[[Fluent锂离子电池-启用与设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电势边界-SpecifiedFlux与Coupled选项

> 覆盖：§30.1.2 步骤 4 的 a–b 项（#L94784-#L94796）

## 定义与结论

在导电壁的边界条件对话框中选择 **Potential Boundary Condition**，有三种选项 #L94784-#94790：

| 选项 | 需填参数 | 适用场合 | 出处 |
|:---|:---|:---|:---:|
| Specified Flux | Current Density | 给定壁面电流密度 | #L94786 |
| Specified Value | Potential | 给定壁面电势 | #L94788 |
| Coupled（仅双面内壁） | — | 壁与壁影成对耦合 | #L94790 |

- **Coupled**：在一侧壁设置的耦合边界会自动同时应用于该 wall / wall-shadow 对中的两个壁面 #L94792。
- **解耦边界**：对双面内壁使用 Specified Flux 或 Specified Value 时，可对 wall 与 wall-shadow 分别定义不同的边界条件 #L94794。
- 无论选哪种，都需指定 **Contact Resistance**（对应 Theory Guide 式 18.3）#L94796。

## 边界

- Coupled 选项仅出现在双面内壁；单面外壁只有 Flux/Value 两种 #L94790。
- Contact Resistance 与接触界面电势跳变有关，不填则不给接触电阻 #L94796。
- 默认其余边界为零电流通量，通常无需更改 #L94798。

## 相关

- [[Fluent电势模型-启用与边界设置流程]]
- [[Fluent电势与锂电-后处理变量清单]]
- [[Fluent锂离子电池-启用与设置流程]]
