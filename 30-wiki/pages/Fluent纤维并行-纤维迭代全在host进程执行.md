---
type: concept
title: Fluent纤维并行-纤维迭代全在host进程执行
question: Fluent 连续纤维模块在并行计算时如何工作，为什么大量纤维时总体性能可能受 host 进程限制？
description: §34.9.4：纤维模块支持串行与并行且并行无需额外输入；但纤维迭代全部在 host 进程执行，只有流场被并行化。因此当纤维计算比并行流场迭代更耗时，总体性能会受 host 限制；大量纤维时应把 host 进程放到合适机器。
aliases: [纤维并行, Fiber Module parallel, host process纤维, 连续纤维并行性能]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.9.4 Running the Fiber Module in Parallel
  lines: "#L103112-#L103118"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维模块加载-有效case前提交互应答与重载速查]]", "[[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维并行-纤维迭代全在host进程执行

## 单点断言

连续纤维模块**支持串行与并行运行，且并行时不需要额外输入**；但它是“**流场并行、纤维串行**”的混合模式——**所有纤维迭代都在 host 进程执行**，若这部分比并行流场迭代更耗时，整体性能就会受 host 限制；纤维数量很大时，应把 host 进程安排在合适的机器上（§34.9.4 #L103112-#L103118）。

## 依据

1. 手册明确 Fiber module 可在串行与并行 Fluent 中运行，并行运行无需特殊设置/额外输入（#L103114）。
2. 纤维方程迭代全部在 host 进程完成，而流场方程由各计算节点并行求解（#L103116）。
3. 因此总耗时 = 并行流场迭代耗时 + host 上的纤维计算耗时；当后者相对更大时，增加流场计算节点不能继续缩短纤维部分，整体性能被 host 制约（#L103116-#L103118）。

## 边界与操作含义

- 适用于连续纤维模块（Continuous Fiber）的并行运行；对纤维数很多的算例，这是选择并行机器配置与放置 host 进程的依据（#L103118）。
- 手册未给出 host 机器的具体选型门槛或加速比公式，只给“host 可能成为瓶颈、放合适机器”的定性结论（#L103118）。
- 加载前提前见 [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]；纤维结果查看见 [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]
- [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]
- [[Ansys Fluent User's Guide]]
