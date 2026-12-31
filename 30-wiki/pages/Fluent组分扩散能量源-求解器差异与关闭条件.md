---
type: concept
title: Fluent组分扩散能量源-求解器差异与关闭条件
question: 压力基求解组分输运时遇到收敛困难，能否关闭组分扩散对能量方程的影响？密度基呢？
description: 依据 §16.2.2.3，压力基求解组分输运时若收敛困难，可在 Species Model 对话框取消 Diffusion Energy Source 以忽略组分扩散对能量方程的影响；密度基始终计入该效应，无此开关。
aliases: [Diffusion Energy Source, 组分扩散能量源, species diffusion energy, 关闭组分扩散]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.2.3 Disabling the Species Diffusion Term
    lines: "#L64119-#L64127"
related:
  - "[[Fluent导热与对流传热求解设置流程]]"
  - "[[Fluent能量方程欠松弛-默认值与耦合取值]]"
  - "[[Fluent质量扩散系数-方法选型与输入流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent组分扩散能量源-求解器差异与关闭条件

## 单点断言

用**压力基求解器**做组分输运且遇到收敛困难时，可取消 `Setup → Models → Species Edit...` 中的 **Diffusion Energy Source** 选项，使 Fluent **忽略组分扩散对能量方程的影响**；但**密度基求解器始终计入**组分扩散效应（§16.2.2.3，`#L64121-#L64127`）。

## 依据

- 原文：“If you are solving for species transport using the pressure-based solver and you encounter convergence difficulties, you may want to consider disabling the Diffusion Energy Source option in the Species Model dialog box.”（`#L64121`）
- “When this option is disabled, Ansys Fluent will neglect the effects of species diffusion on the energy equation.”（`#L64125`）
- “Note that species diffusion effects are always included when the density-based solver is used.”（`#L64127`）

## 边界

- 这是**收敛困难时的可选处理**，不是默认设置；关闭后传热模型不再包含组分扩散引起的能量输运。
- 入口路径：`Setup → Models → Species Edit...`（`#L64123`）。

## 相关

- [[Fluent导热与对流传热求解设置流程]]
- [[Fluent能量方程欠松弛-默认值与耦合取值]]
