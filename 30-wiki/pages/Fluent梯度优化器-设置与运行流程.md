---
type: concept
title: Fluent梯度优化器-设置与运行流程
question: Fluent 梯度优化器做形状优化或湍流模型优化时，从打开对话框到启动/停止优化应按什么顺序设置？
description: 依据用户指南 §48.2.6，给出 Gradient-Based Optimizer 的入口、类型选择、观测量/工况/目标、步长方法、设计区与变量、网格质量、自动保存、优化运行与 Summarize 的步骤。
aliases: [Gradient-Based Optimizer, shape-opt, turb-model-opt, 梯度优化器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131326-#L131781"
related: ["[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Fluent梯度优化器-停止判据与继续方式]]", "[[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]", "[[Fluent湍流模型优化-在线与离线策略选型]]", "[[Fluent梯度优化器-网格质量闸门]]", "[[Ansys Fluent User's Guide]]", "[[Fluent伴随求解-§48.2子页导航与主题速查]]", "[[Fluent几何参数化与探索-设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-设置与运行流程

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131326-#L131781`）；子页链接：[[Fluent梯度优化器-设计迭代与步长策略]]、[[Fluent梯度优化器-停止判据与继续方式]]、[[Fluent梯度优化器-监控曲线判读与灵敏度失配]]、[[Fluent梯度优化器-网格质量闸门]]、[[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]、[[Fluent湍流模型优化-在线与离线策略选型]]。

## 目标与前提

自动生成一序列设计迭代：形状优化让网格逐步变形到满足多工况多目标的最优形状；湍流模型优化用伴随+机器学习调 GEKO 等参数，缩小与高保真/实验的差距（`#L131326-#L131336`）。

前提（`#L131362-#L131380`、`#L131434-#L131446`）：初始 case 已设置流动求解、初始化和观测定义；形状优化的 Design Tool 只需已建好观测/方法/控制；湍流优化须启用 GEKO、在 Adjoint Solution Methods 启用 Adjoint Turbulence、定义湍流观测量、设置 Design Variables。无需先收敛流场（初始化即可），也无需手工 Run Adjoint Calculation。

## 入口

Design → Gradient-Based → Gradient-Based Optimizer...（`#L131382-#L131386`）。

## 有序步骤

1. 选择 Type：shape-opt 或 turb-model-opt（`#L131388-#L131392`）。
2. Observables...：在 Adjoint Optimizer Observables 对话框选择全部相关观测量，Observable Evaluation Method 选 instantaneous（流动求解末值）或 averaged（按 Sampling Interval 平均，Start after Iteration）（`#L131394-#L131400`）。
3. Operating Conditions...：在 Adjoint Optimizer Conditions 对话框设 Number of Operating Conditions（每个工况是一组仿真设置，Active? 勾选才计算）、Number of Input Parameters（逐列选输入参数并为每个工况填值），Apply（`#L131402-#L131410`）。
4. Objectives 表：每行=一个激活工况×一个观测量；Goal 选 Target change 或 None（不考虑、不报预测变化）；Step Size 填期望/初始变化幅度（可为绝对值或勾 Percentage? 为观测量值的百分比）（`#L131412-#L131420`）。
5. Optimizer Settings：Method 选 fixed-step-size / adaptive-step-size / line-search，设 Curr. Design Iteration、No. of Design Iterations、Convergence Criteria、No. of Flow Iterations（典型起点 300）、No. of Adjoint Iterations（典型起点 500）（`#L131422-#L131512`）。
6. 湍流优化：Design Region...选优化设计区（一般在壁面与尾迹区）；Design Variables...选优化变量（如 GEKO 系数）并设 NN 设置；形状优化：Design Tool...编辑，Mesh Quality 组设 Min. Cell Volume / Min. Orthogonal Quality，Post Morph 设 Smoothing/Remeshing。
7. 可选：Monitor...开监控（见 [[Fluent梯度优化器-监控曲线判读与灵敏度失配]]）；Autosave...设自动保存；Execute Commands...挂 ;@ 命令；Solution Animation...设设计迭代后录制。
8. 形状优化点 Initialize；湍流优化点 Initialize 清历史或切换优化类型（`#L131676-#L131684`）。
9. Optimize → Optimize 对话框选 Stop at the end of the design iteration 或 Stop now；停止条件见 [[Fluent梯度优化器-停止判据与继续方式]]。
10. Summarize 查看每设计迭代报告（观测量、预期/实际变化、流动/伴随收敛、网格质量）；湍流优化离线走 Offline Training，在线走导出训练模型（`#L131686-#L131710`）。

## 完成判据与注意

- 首次可只跑 1 个设计迭代检查设置；流动与伴随收敛质量强烈影响结果（`#L131768-#L131770`）。

## 相关

- [[Fluent梯度优化器-设计迭代与步长策略]]：三种方法的推进/回退规则。
- [[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]：文件命名与命令关键字。
- [[Fluent湍流模型优化-目标观测量定义流程]]：湍流观测量如何定义。
