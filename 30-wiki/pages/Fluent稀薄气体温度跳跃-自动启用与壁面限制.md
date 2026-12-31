---
type: concept
title: Fluent稀薄气体温度跳跃-自动启用与壁面限制
question: Fluent 稀薄气体温度跳跃边界何时自动启用，对求解器、流态和壁面热条件有哪些限制，双温模型下是否也施加跳跃？
description: §17.7：动量页选部分滑移（Partial Slip for Rarefied Gases）后，壁面温度跳跃自动启用，并可在 Thermal Accommodation Coefficient 输入 σ_T；仅密度基层流可用，不支持壁厚与生热，只适用于给定温度壁面，不适用于热流、耦合壁或共轭传热；双温模型下对振动-电子能量也施加跳跃并需振动-电子适应系数。
aliases: [Temperature Jump, 温度跳跃, Thermal Accommodation Coefficient, Vibrational-Electronic Accommodation Coefficient]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.7 Temperature Jump for Rarefied Gases
  lines: "#L68417-#L68442"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent稀薄气体部分滑移-Knudsen区间与启用条件]]", "[[Fluent双温模型-启用流程与物性混合律设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稀薄气体温度跳跃-自动启用与壁面限制

## 定义与自动启用

- 稀薄区气体在壁面附近的温度可能与所施加壁温不同，可用温度跳跃关系式计算（Eq.17.5，#L68419-#L68423）。式中 T_slip 为壁面附近气体温度，q 为热流向量，σ_T 为热适应系数。
- 温度跳跃边界不需要单独勾选：在 Wall 对话框的**动量页**选择 **Partial Slip for Rarefied Gases** 后，温度跳跃条件会自动启用（#L68425）。
- 在 **Thermal Accommodation Coefficient** 输入 σ_T（#L68425）。

## 双温模型下的额外跳跃

- 若启用 **Two-Temperature Model**，按 Nompelis 等的建议，还会对**振动-电子能量**施加跳跃边界（Eq.17.6，#L68427-#L68429）。
- 对应适应系数在 **Vibrational-electronic Accommodation Coefficient** 输入（#L68433）。

## 硬性限制

- 仅适用于**密度基求解器**与**层流**（#L68437）。
- 由动量页选择部分滑移后自动启用；**不支持壁厚（wall thickness）与生热（heat-generation）**（#L68437）。
- 仅对**给定温度（imposed temperature）** 的壁面提供；**不可用于 heat-flux、coupled 边界，也不可用于涉及共轭传热（conjugate heat-transfer）的模拟**（#L68437）。

## 相关

- [[Fluent稀薄气体部分滑移-Knudsen区间与启用条件]]
- [[Fluent双温模型-启用流程与物性混合律设置]]
- [[Ansys Fluent User's Guide]]
