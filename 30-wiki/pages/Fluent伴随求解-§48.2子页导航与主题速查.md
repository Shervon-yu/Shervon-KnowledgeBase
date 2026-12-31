---
type: concept
title: Fluent伴随求解-§48.2子页导航与主题速查
question: §48.2「Using the Adjoint Solver」包含哪些主题，各自应查哪一子页？
description: §48.2 全节（#L128927-#L132253）子页导航：模型边界限制、源项 UDF、观测量与表达式、求解稳定化、残差诊断、后处理、梯度优化器设置/步长/保存、湍流模型优化选型，键→页速查。
aliases: [adjoint solver using navigation, 伴随求解子页索引]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2
    lines: "#L128927-#L132253"
related: ["[[Fluent伴随求解-模型适用范围]]", "[[Fluent伴随求解-适用模型与边界条件限制]]", "[[Fluent伴随求解-观测量定义与表达式约束]]", "[[Fluent伴随求解-稳定化方案]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent湍流模型优化-在线与离线策略选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-§48.2子页导航与主题速查

> 主去向页：《Ansys Fluent User's Guide》§48.2 Using the Adjoint Solver（`#L128927-#L132253`）。子页各带精确子行号，本页只做导航。

## 查询对象

| 主题 | 子页 |
|:--|:--|
| 可求解的流动/湍流模型与警告回退 | [[Fluent伴随求解-模型适用范围]]、[[Fluent伴随求解-一致性检查-Warning与Error]] |
| 边界/源项/物性限制 | [[Fluent伴随求解-适用模型与边界条件限制]] |
| 源项 UDF 必须提供的导数 | [[Fluent伴随求解-源项UDF的导数要求]] |
| 观测量类型与表达式允许/禁止项 | [[Fluent伴随求解-观测量定义与表达式约束]]、[[Fluent伴随求解-表达式约束]]、[[Fluent伴随求解-一次只选一个观测量与灵敏度符号]] |
| 稳定化：耗散 vs 残差最小化 | [[Fluent伴随求解-稳定化方案]]、[[Fluent伴随求解-耗散稳定化]]、[[Fluent伴随求解-残差最小化稳定化]] |
| 停止判据与残差诊断 | [[Fluent伴随求解-停止判据与残差诊断]]、[[Fluent伴随残差诊断-不收敛原因与命令]] |
| 观测导数后处理与场变量 | [[Fluent伴随求解-观测导数后处理与场变量]]、[[Fluent伴随后处理-Adjoint Reporting标量报告流程]]、[[Fluent伴随后处理-形灵敏度正方向与最优位移]]、[[Fluent伴随后处理-形灵敏度重光滑方法选型]] |
| 梯度优化器（设置、步长、停止、监控、保存） | [[Fluent梯度优化器-设置与运行流程]]、[[Fluent梯度优化器-设计迭代与步长策略]]、[[Fluent梯度优化器-停止判据与继续方式]]、[[Fluent梯度优化器-监控曲线判读与灵敏度失配]]、[[Fluent梯度优化器-网格质量闸门]]、[[Fluent梯度优化器-自动保存与Execute Commands关键字速查]] |
| 湍流模型优化（在线/离线、目标观测量） | [[Fluent湍流模型优化-在线与离线策略选型]]、[[Fluent湍流模型优化-目标观测量定义流程]] |

## 判读说明

- 伴随解给出的是**每个单元格的灵敏度场**；单个标量观测量一次求解、多个观测需多次求解（`#L128927-#L132253`）。
- 梯度优化器三种步长策略的适用条件见 [[Fluent梯度优化器-设计迭代与步长策略]]。

## 相关

- [[Fluent伴随求解器-离散伴随原理]]：§48.1 原理。
- [[Fluent伴随求解-形状变形的网格变形方法选型]]：§48.1.7 网格变形。
- [[Ansys Fluent User's Guide]]：原书目录。
