---
type: concept
title: Fluent多相流后处理与算例检查
question: Fluent 多相算例如何用 mphase-summary 与 VOF Check 检查，15 类检查项与使用前提是什么？
description: 多相流算例检查流程：mphase-summary 的 TUI 命令、需有效 case+data、verbosity 0/1、15 类检查项、修改后须重初始化，及 VOF Check 等价性。
aliases: ["mphase-summary", "多相算例检查", "VOF Check"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.9–§26.10
    lines: "#L93080-#L93423"
related: ["[[Fluent多相流模型专属后处理变量速查]]", "[[Fluent多相流矢量通量壁面力与流量报告速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流后处理与算例检查

> 覆盖：《Ansys Fluent User's Guide》§26.9–§26.10（#L93080-#L93423）。页型：P-02 操作流程页。

## 目标与前提
已读入有效 case 与 data；检查输入一致性后再计算。

## 有序步骤
运行 /report/mphase-summary [verbosity] 或点击 VOF Check，逐项核对警告。

### 定义

§26.9 介绍多相算例设置检查工具 `mphase-summary` 与 VOF Check；§26.10 汇总各多相模型的专属场变量及速度矢量、通量、壁面力、各相质量流量报告（《Ansys Fluent User's Guide》§26.9–§26.10 `#L93080-#L93423`）。

### 多相算例检查：mphase-summary（§26.9 `#L93082-#L93129`）

TUI 命令 `/report/mphase-summary` 检查多相 case 设置并打印摘要、重要模型信息及参数建议。

- **检查类别（15 项）**：MODELING、MESHING、PHASES、PHASE INTERACTION、BOUNDARY CONDITIONS、CELL ZONE CONDITIONS、OPERATING CONDITIONS、SOLVER METHODS/CONTROLS、ADVANCED SOLVER NUMERICS、MULTIPHASE NUMERICS、SOLUTION LIMITS、MONITORS/RESIDUALS、INITIALIZATION、RUN CALCULATION、POST PROCESSING。
- **前提（Important）**：需要有效的 case 与 data（已求解或已初始化）；若 case 被修改，须重新初始化或重算。
- **verbosity**：交互提示输入；**0** 为默认基本报告，**1** 更详细；命令语法 `/report/mphase-summary <verbosity>`。
- 每类按既定规则/内置最佳实践给出建议修改项，由用户决定采纳或保留。
- **VOF Check**：VOF 算例初始化后，Solution Initialization 页面出现 VOF Check 按钮，等效于 verbosity=0 的 `report/mphase-summary`。

## 完成判据与注意
修改任何被检查设置后须重新初始化；VOF Check 等价于 verbosity 0。

## 相关
- [[Fluent多相流模型专属后处理变量速查]]
- [[Fluent多相流矢量通量壁面力与流量报告速查]]
- [[Ansys Fluent User's Guide]]
