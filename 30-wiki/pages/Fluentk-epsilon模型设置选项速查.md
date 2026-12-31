---
type: concept
title: Fluentk-epsilon模型设置选项速查
question: Fluent 中 Standard、Realizable 与 RNG k-epsilon 模型在 Viscous Model 对话框里分别有哪些选项，近壁处理六种选项如何在 EWT 与 UDF 壁面函数下配置？
description: 用户指南 §15.5：k-ε 的 Standard/Realizable 可选 viscous heating、buoyancy、curvature correction、compressibility、production limiters；RNG 另加 differential viscosity 与 swirl modification；六种近壁处理须选一，EWT 另有压力梯度与热效应。
aliases: [standard k-epsilon setup, realizable k-epsilon options, RNG k-epsilon options, near-wall treatment selection, Menter-Lechner, user-defined wall functions, k-epsilon 对话框选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.5
    lines: "#L61963-#L62062"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentSpalartAllmaras模型设置选项速查]]", "[[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# Fluentk-epsilon模型设置选项速查

> 覆盖：《Ansys Fluent User's Guide》§15.5（#L61963-#L62062）

## 定义

k-ε 家族在 Fluent 中分为 Standard、Realizable 与 RNG 三支；它们在 Viscous Model 对话框中的可选项与近壁处理约束见 §15.5（`#L61963`–`#L62062`）。本页是按键速查；近壁处理为何这样选见 [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]。

## P-04 选项速查

| 选项 / 键 | Standard | Realizable | RNG | 说明 / 出处 |
|:---|:---:|:---:|:---:|:---|
| Viscous Heating | 有 | 有 | 有 | 密度基求解器始终启用（`#L61975`、`#L62023`） |
| Buoyancy Effects | 有 | 有 | 有 | 浮力对湍流影响（`#L61977`、`#L62025`） |
| Curvature Correction | 有 | 有 | 有 | 曲率修正；RNG/Realizable 已有旋转项，见公共选项页告诫（`#L61979`、`#L62027`） |
| Compressibility Effects | 有 | 有 | 有 | 可压缩性效应（`#L61981`、`#L62029`） |
| Production Limiters | 有 | 有 | 有 | 生产限制器/Kato-Launder（`#L61985`、`#L62031`） |
| Differential Viscosity Model | — | — | 有 | 仅 RNG（`#L62019`） |
| Swirl Modification | — | — | 有 | 仅 RNG 的旋流修正（`#L62021`） |
| Near-Wall Treatment（必选其一） | 六选一 | 六选一 | 六选一 | **standard wall functions、scalable wall functions、non-equilibrium wall functions、enhanced wall treatment、Menter-Lechner、user-defined wall functions**（`#L61991`–`#L62005`、`#L62041`–`#L62053`） |
| EWT 子选项 | 选 EWT 后 | 同左 | 同左 | **pressure gradient effects**、**thermal effects**（`#L62007`–`#L62011`、`#L62055`–`#L62059`） |
| User-Defined Wall Functions 挂接 | 选后出现 | 同左 | 同左 | 在 Viscous Model 对话框 User-Defined Functions 组的 **Law of the Wall** 下拉列表挂接 UDF（`#L62013`、`#L62061`） |

## 适用范围与边界

- Standard/Realizable 与 RNG 的差别仅在 RNG 额外提供 **Differential Viscosity Model** 与 **Swirl Modification** 两项；其余选项集相同（`#L61973`–`#L62031`）。
- 近壁处理是强制选择项，不能空白；选 EWT 后才有压力梯度/热效应；选用户定义壁面函数必须从 Law of the Wall 挂 UDF（`#L61991`–`#L62013`）。
- 壁面粗糙度与 EWT/Menter-Lechner 的 k-ε 模型不兼容，见 [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]；可用公共选项的默认值见 [[Fluent湍流公共选项-默认值与可用模型速查]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.5 原文。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：六种近壁处理的选择。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：各选项默认与可用模型。
- [[FluentSpalartAllmaras模型设置选项速查]]：单方程模型选项。
- [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]：粗糙度禁用组合。
- [[Fluent湍流模型选择要点]]：k-ε 各支的适用性。
