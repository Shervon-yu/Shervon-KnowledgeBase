---
type: concept
title: Fluent内禀FSI-单向与双向耦合及稳态瞬态选择
question: Fluent 内禀 FSI 何时可用单向耦合、何时必须用双向耦合，两者在稳态/瞬态与动网格上有什么要求？
description: 用户指南 §28.1–§28.2（P-05 选型页）：单向 FSI 只有流体侧通过流体力影响固体，无固体反馈，可稳态或瞬态，并可同时或先后计算流体/结构；若固体域会影响流体侧则必须做双向 FSI，启用动网格并必须用瞬态，只有固体变形显著到影响流动时才必须双向。建议先算稳态流场或先收敛流体再启用结构模型。
aliases: [one-way FSI, two-way FSI, intrinsic FSI, 单向流固耦合, 双向流固耦合, 内禀FSI]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.1
    lines: "#L93622-#L93681"
  - book: Ansys Fluent User's Guide
    section: §28.2
    lines: "#L93682-#L93991"
related:
  - "[[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]"
  - "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]"
  - "[[FluentFSI映射HTC-三种温度口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-单向与双向耦合及稳态瞬态选择

> 覆盖：《Ansys Fluent User's Guide》§28.1（#L93622-#L93681）、§28.2（#L93682-#L93991）

## 定义

Fluent 的 intrinsic FSI（内禀流固耦合）能力允许在**同一个 Fluent 会话内**完成单向或双向 FSI 模拟；与把结构数据经 mapping 或 System Coupling 引入 Fluent 的 extrinsic 路线不同，内禀 FSI 的结构计算全部由 Fluent 执行（《Ansys Fluent User's Guide》§28.1，#L93616 前导说明与 #L93624）。

## 选型对照

| 维度 | 单向 FSI（one-way） | 双向 FSI（two-way） | 出处 |
|---|---|---|---|
| 物理含义 | 假设只有流体侧通过作用在结构上的流体力影响固体侧；固体侧没有反馈信息 | 固体域会影响 FSI 模拟的流体侧 | §28.1，#L93624 |
| 流体与结构如何求 | 可同时计算流体流动与结构变形，也可在流体模拟完成后独立计算结构侧 | 必须为流体域启用动网格（mesh motion through dynamic mesh）来耦合 | §28.1，#L93624 |
| 时间依赖 | 可为稳态（Steady）或瞬态（Transient） | **必须为瞬态（Transient）** | §28.2，#L93694 |
| 是否一定需要 | 只需单向影响时选它 | 只有固体区变形显著到足以影响流体流动时才有必要做双向 | §28.2，#L93694 |

## 做法与顺序建议

- 双向 FSI：在 General 设为 Transient；在定义固体区后，原文推荐此时先运行计算得到流体的收敛解，再继续设置并运行结构模型（#L93704、#L93694）。
- 单向 FSI 加速技巧：先在 Equations 对话框只启用流体方程计算，再只启用结构方程计算，可缩短单向 FSI 总计算时间（#L93920）。
- 无论单向还是双向，都推荐先求解稳态流动问题：这样容易辨别并解决与流固耦合无关的收敛问题（#L93926）。
- 所有内禀 FSI 模拟推荐使用双精度（Double Precision）（#L93688）。

## 适用范围与边界

- 内禀 FSI 指结构计算由 Fluent 完成、在单会话内耦合；外部的映射（mapping）与 System Coupling 属于 extrinsic 路线，见关联页（#L93616）。
- 双向 FSI 必须瞬态且需按 §28.2 第 9 步设置动网格（Smoothing + Intrinsic FSI 动网格区）；单向不强制动网格（#L93694、#L93808-#L93814）。
- 内禀 FSI 还有网格类型、壁面对、材料与求解器限制，分别见 [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]、[[Fluent内禀FSI-限制与不支持功能速查]]。

## 相关

- [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]：哪些固体单元可用于内禀 FSI。
- [[Fluent内禀FSI-限制与不支持功能速查]]：动网格、UDF、单位制等限制。
- [[Fluent内禀FSI-完整设置流程]]：从 General 到结果查看的步骤。
- [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]：开启结构模型后的文件格式限制。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]、[[FluentFSI映射HTC-三种温度口径]]：extrinsic FSI 路线对照。
- [[Ansys Fluent User's Guide]]：出处原书。
