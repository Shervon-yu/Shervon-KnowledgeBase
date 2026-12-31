---
type: concept
title: Fluent内禀FSI-结构模型写出case与data仅支持CFF
question: Fluent 在启用内禀 FSI 的结构模型后，写 case 与 data 文件还能用 legacy 格式吗？支持哪种格式及其原因是什么？
description: 用户指南 §28.2 第 14 步（P-01 单点断言，L93900）：启用结构模型时，为保证结构模型文件质量，写 case 与 data 文件仅支持 Common Fluids Format（CFF），不支持 legacy 格式。该规则位于初始化步骤之后、结果动画之前，是内禀 FSI 文件输出的格式限制。
aliases: [CFF only structural model, intrinsic FSI file format, Common Fluids Format, 内禀FSI文件格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.2
    lines: "#L93682-#L93991"
related:
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]"
  - "[[Fluent内禀FSI-非协调界面仅支持流固界面]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-结构模型写出case与data仅支持CFF

> 覆盖：《Ansys Fluent User's Guide》§28.2（#L93682-#L93991）

## 定义

启用内禀 FSI 的结构模型（Structural Model）时，写出 case 与 data 文件只支持 **Common Fluids Format（CFF）**（《Ansys Fluent User's Guide》§28.2，#L93900）。

## 判据与原文要点

| 情形 | 支持的写出格式 | 原因 / 说明 | 出处 |
|---|---|---|---|
| 已启用结构模型，写 case 与 data 文件 | 仅 CFF（Common Fluids Format） | 原文 Note：为确保结构模型文件（structural model files）的质量 | §28.2，#L93900 |
| 启用结构模型时写 legacy 格式 | 不受支持（原文“only the Common Fluids Format (CFF) is supported”） | 同上 | §28.2，#L93900 |

## 做法与位置

- 该限制出现在 §28.2 设置流程第 14 步“Initialize the solution”之后：标准初始化可指定初始 X/Y/Z Displacement；紧接着的 Note 给出 CFF -only 规则（#L93892-#L93900）。
- 因此在内禀 FSI 算例中保存 case/data 时应使用 CFF 默认格式；不要按普通流体算例的 legacy 习惯写文件。

## 适用范围与边界

- 规则针对**启用结构模型时写 case 与 data 文件**（#L93900）；不表示只读入流体网格也受同一限制，也不表示所有 FSI 路线（如仅 mapping 或 System Coupling）都同样。
- 该 Note 只给出 CFF-only 与“保证结构模型文件质量”的理由，未列出更多兼容性矩阵或报错文本；本页不补造。
- 完整设置步骤见 [[Fluent内禀FSI-完整设置流程]]；其他限制见 [[Fluent内禀FSI-限制与不支持功能速查]]。

## 相关

- [[Fluent内禀FSI-完整设置流程]]：第 14 步初始化与随后的 Note 位置。
- [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]：求解器控制与双精度推荐。
- [[Fluent内禀FSI-非协调界面仅支持流固界面]]：非协调界面的额外限制。
- [[Fluent内禀FSI-限制与不支持功能速查]]：内禀 FSI 其他不支持项。
- [[Ansys Fluent User's Guide]]：出处原书。
