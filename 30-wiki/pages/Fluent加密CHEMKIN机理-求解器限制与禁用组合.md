---
type: concept
title: Fluent加密CHEMKIN机理-求解器限制与禁用组合
question: Fluent 导入加密的 CHEMKIN 机理时只能搭配哪些 Chemistry Solver，哪些模型或加速方法与其不兼容？
description: 依据 §19.1.1.3，加密 CHEMKIN 机理仅支持 CHEMKIN-CFD Solver 或 Relax to Chemical Equilibrium，不兼容平衡 PDF 表、多相、Decoupled Detailed Chemistry、加密切换混用及 DMR、DR 等。
aliases: [encrypted CHEMKIN mechanism, CHEMKIN encrypted restrictions, Fluent encrypted mechanism]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69714-#L69732"
related: ["[[Fluent化学求解器-可用条件与选型]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent加密CHEMKIN机理-求解器限制与禁用组合

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

加密 CHEMKIN 机理**只可与 CHEMKIN-CFD Solver 或 Relax to Chemical Equilibrium 搭配使用**；手册列出多项不支持的模型与功能（`#L69714-#L69732`）。

## 依据

手册列出的不支持项（`#L69728`）：

- Chemical equilibrium PDF table
- Multiphase
- Decoupled Detailed Chemistry
- 同一机理中混用 encrypted 与 non-encrypted mechanisms
- DMR（Dynamic Mechanism Reduction）
- DR（Dimension Reduction）

## 边界

- 该限制针对加密机理文件；普通明文机理不受本清单约束。
- 不在列表中的模型不能据此推定一定支持加密机理；需查各模型兼容性说明。
- 选型本身见 [[Fluent化学求解器-可用条件与选型]]。

## 相关

- [[Fluent化学求解器-可用条件与选型]]：CHEMKIN-CFD 与 Relax 的适用条件。
- [[Fluent模型兼容性限制]]：其他求解器/模型互斥。
- [[Ansys Fluent User's Guide]]：原书来源。
