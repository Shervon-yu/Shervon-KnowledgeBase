---
type: concept
title: FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增
question: Fluent MHD 迭代为什么宜从已收敛流场启动，磁感应与电势方程的欠松弛因子怎么设，强磁场为何用 B0 Scale Factor 渐增加载？
description: §33.3.4.2：感应方程易收敛、松弛因子宜 0.8–0.9，电势方程收敛慢且松弛因子不能取 1；加入动量/能量源项后应减小其松弛因子；强磁场用 B0 Scale Factor 从较小外场分步重启、逐步增至所需强度。
aliases: [MHD迭代策略, MHD欠松弛, B0 Scale Factor, MHD收敛]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.4.2 Iteration
  lines: "#L101798-#L101800"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD求解控制-方程开关源项与比例因子速查]]", "[[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]", "[[FluentMHD后处理-向量场名称单位与UDM导出速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增

## 单点断言

手册对 MHD 迭代的核心策略是“**先有收敛流场、再逐步加载 MHD 效应**”：常用有效做法是从先前已收敛的流场解启动 MHD 计算，此时感应方程本身通常容易收敛，其欠松弛因子可设 **0.8～0.9**；电势方程一般收敛缓慢，但其欠松弛值**不应设为 1**；由于动量与能量方程新增了源项，通常应降低这两个方程的欠松弛因子以改善收敛速率。遇到强外加磁场时，先用较小 **B0 Scale Factor** 从减弱外场启动，接近收敛再逐步增大比例因子，经若干次重启达到目标外场强度（§33.3.4.2 #L101800）。

## 分对象设置表

| 对象/场景 | 手册建议 | 原因/注意 | 出处 |
|:---|:---|:---|:---|
| 起始流场 | 用先前已收敛的流场解启动 MHD 计算 | 感应方程本身通常易于收敛 | #L101800 |
| 感应方程欠松弛 | 可设 0.8～0.9 | 磁场很强时可能需要更小值 | #L101800 |
| 电势方程欠松弛 | 不应设为 **1** | 电势方程收敛一般较慢 | #L101800 |
| 动量/能量方程欠松弛 | 在加入附加源项后通常应降低 | 动量加 Lorentz 力、能量加 Joule 热，需改善收敛速率 | #L101800 |
| 强外场加载 | 用 Solution Control 标签的 **B0 Scale Factor**，先小比例因子启动，接近收敛时逐步增至所需外场强度 | 通过多次重启逐步把 MHD 效应加到实际幅值 | #L101800 |

## 边界与注意

- 这里给的是迭代策略与经验范围，不是收敛保证；`0.8～0.9` 是手册对 MHD 方程给出的“合理欠松弛因子”，强磁场仍可能需更小（#L101800、#L101946）。
- 比例因子在 [[FluentMHD求解控制-方程开关源项与比例因子速查]] 的 Solution Control 标签中设置；求解中修改模型参数后再初始化见 [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]。
- 完整步骤（读网格→加载→设方法/外场/边界→迭代）见 [[FluentMHD建模流程-从加载模块到后处理]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD求解控制-方程开关源项与比例因子速查]]
- [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]
- [[FluentMHD后处理-向量场名称单位与UDM导出速查]]
- [[Ansys Fluent User's Guide]]
