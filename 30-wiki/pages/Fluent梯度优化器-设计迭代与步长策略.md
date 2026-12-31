---
type: concept
title: Fluent梯度优化器-设计迭代与步长策略
question: Fluent 梯度优化器的 fixed-step-size、adaptive-step-size 与 line-search 三种步长迭代方法各按什么规则推进设计，何时选哪一种？
description: 依据用户指南 §48.2.6，对照三种步长策略的推进/回退规则（自适应遇观测变差恢复最优并把 Step Size 减半；line-search 单目标、1 次伴随配 5–10 次流动、适用形优化），并给出推荐分支与默认迭代数。
aliases: [fixed-step-size, adaptive-step-size, line-search, 梯度优化器步长]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131326-#L131781"
related: ["[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent梯度优化器-停止判据与继续方式]]", "[[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]", "[[Fluent湍流模型优化-在线与离线策略选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-设计迭代与步长策略

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131326-#L131781`）。

## 选择任务与约束

Gradient-Based Optimizer 自动生成一序列设计迭代：每个设计迭代先解流动/伴随（或调参伴随），算出观测量对设计变量的梯度，再按 Objectives 的 Step Size 生成新设计（`#L131326-#L131781`）。要选的是 Optimizer Settings 中的 Method 与步长相关参数。

## 候选×准则对照

| 候选 | 推进规则 | 代价/适用 |
|:--|:--|:--|
| fixed-step-size | 只按用户 Step Size 前进，不论观测量变好或变差；形优化仅在网格质量不达标时缩步（`#L131512-#L131781`） | 每次 1 流动+1 伴随；适合有把握、想观察灵敏度方向时 |
| adaptive-step-size | 当前解视为最优并写盘；新设计流动求解后：若所有工况所有观测量不变差则接受为新最优（覆盖最优文件）；任一变差则恢复最优解并把每个 Step Size 减半再生成设计（`#L131512-#L131781`） | 每次 1 流动+1 伴随；稳健，默认推荐 |
| line-search | 仅支持单个观测量；沿梯度方向做子迭代找最优步长：读写基线 case/data→调步长→算设计变化→改设计→解流动→记录观测量；最优步长供下一设计迭代（`#L131512-#L131781`） | 1 设计迭代 = 1 伴随 + 通常 5–10 次流动；形优化伴随收敛不佳或形灵敏度分布不规则时可比自适应/固定好得多 |

## 推荐分支与默认值

- 单观测量且形优化伴随收敛困难 → line-search；多观测量或多工况 → adaptive-step-size；仅做探索 → fixed-step-size。
- No. of Design Iterations：通常 10–20，line-search 推荐 4–10；No. of Flow Iterations 起点约 300；No. of Adjoint Iterations 起点约 500（`#L131512-#L131781`）。
- 目标变化量（Target change）取观测量初始值的 5%–10% 是常见起点；填写 Percentage? 则 Step Size 变成相对值（`#L131512-#L131781`）。
- adaptive/line-search 依赖最优解文件恢复：占盘空间、勿删改最优文件、停跑后在同一目录续跑；中途改设置后需 Initialize/Reset 使优化器把当前解当作最优（`#L131686-#L131770`）。

## 验证与检查要求

- 迭代后看预期观测量变化（虚线）与实测（实线）是否吻合，另见 [[Fluent梯度优化器-监控曲线判读与灵敏度失配]]。
- 停止/续跑与 Initialize/Reset 差异见 [[Fluent梯度优化器-停止判据与继续方式]]。

## 相关

- [[Fluent梯度优化器-设置与运行流程]]：完整对话框入口与步骤。
- [[Fluent梯度优化器-停止判据与继续方式]]：收敛与停止规则。
- [[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]：最优解文件命名与命令挂点。
- [[Fluent湍流模型优化-在线与离线策略选型]]：湍流模型优化的另一种选择。
