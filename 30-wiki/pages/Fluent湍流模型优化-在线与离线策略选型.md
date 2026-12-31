---
type: concept
title: Fluent湍流模型优化-在线与离线策略选型
question: Fluent 湍流模型设计工具的在线模式与离线模式各自让设计变量成为什么、流程与优缺点如何，何时应组合使用？
description: 依据用户指南 §48.2.6.1.1，对照在线（设计变量直接为流动输入特征的神经网络函数，无需离线训练）与离线（先场反演再离线训练 NN）的做法、优缺点与组合用法。
aliases: [online mode, offline mode, turbulence model design tool strategy]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6.1.1
    lines: "#L131782-#L131920"
related: ["[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent湍流模型优化-目标观测量定义流程]]", "[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流模型优化-在线与离线策略选型

> 覆盖：《Ansys Fluent User's Guide》§48.2.6.1.1（`#L131782-#L131920`）。

## 选择任务与约束

Turbulence Model Design Tool 用伴随+机器学习构造增广湍流模型，让设计变量（如 GEKO 系数或湍流源系数）随流场特征自适应变化，从而缩小与高保真/实验的差距（`#L131790-#L131802`）。要为设计变量选 Model Type 与离线/在线路线。

## 候选×准则对照

| 候选 | 设计变量的性质 | 流程 | 优点/缺点 |
|:--|:--|:--|:--|
| 在线（online） | 设计变量直接是流动 Input Features 的神经网络函数，拓扑在 Optimizer Design Variable Settings 中定义 | Design Variables→Model Type=Neural Network→配 NN→Apply and Hook Model→Close→Optimize→可选导出 | 无需离线训练设置；模型一致（NN 融入整个优化）；数值更稳定。缺点：NN 设置须优化前定好，训练设置不能事后定制（`#L131846-#L131878`） |
| 离线（offline） | 先做场反演：设计变量为随空间变化的系数场（Model Type=None/Smooth Sensitivities），优化后再用 Offline Training 训练 NN 关联输入特征与优化场 | 场反演优化→验证→重开 Design Variables 选 Neural Network→配 Offline Training→Train→应用/导出 | NN 不参与场反演，优化更充分，训练设置可后调。缺点：优化与训练模型不一致可能丢失信息，训练后接入结果可能变差或数值不稳定（`#L131846-#L131922`） |

## 推荐分支

- 新问题首选在线模式（当前推荐）（`#L131846-#L131878`）。
- 想先探索可优化空间/找到合适 NN 设置时，可离线做完（含训练）作为预训练，再切到在线优化（`#L131880-#L131922`）。

## 验证与检查要求

- 离线训练后须比较训练出的设计变量分布与原灵敏度场（如 Adjoint GEKO CSEP (Trained)），差异大则继续训练；再 Apply Trained Model 重跑流动评估改进（`#L132006-#L132042`）。
- 观测量定义见 [[Fluent湍流模型优化-目标观测量定义流程]]。

## 相关

- [[Fluent梯度优化器-设置与运行流程]]：Type=turb-model-opt 的对话框步骤。
- [[Fluent梯度优化器-设计迭代与步长策略]]：优化迭代停止与步长。
- [[Fluent湍流模型优化-目标观测量定义流程]]：自适应优化的目标如何定义。
