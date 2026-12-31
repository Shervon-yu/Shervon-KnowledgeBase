---
type: concept
title: Fluent涡轮机械描述-所需信息与TUI命令
question: Fluent 的 Turbomachinery Description 需要提供哪些机器信息，何时由 Turbo Workflow 自动生成，手动创建命令是哪一个、哪些后处理功能以它为前提？
description: §14.8：描述需给出建模叶片排数、每排建模通道/扇区数与整圈叶片数；Turbo Workflow 自动生成，或 TUI define/turbo-models/create-turbomachine-description 手动创建。谐波导出与通用谐波后处理以描述为前置条件，另有 list/delete 命令。
aliases: [Turbomachinery Description, Turbomachine Description, 涡轮机械描述, create-turbomachine-description]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.8（整节）
    lines: "#L60320-#L60347"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPhase-lag方法-适用用例与官方支持模型]]", "[[Fluent涡轮后处理-Fourier系数变量与相位谱设置]]", "[[FluentTWM叶片颤振-相位角与气动阻尼功符号判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮机械描述-所需信息与TUI命令

## 核心断言

涡轮机械描述（Turbomachinery Description）记录机器/CFD 模型的概念信息：**建模叶片排数、每排建模的叶片通道数（或扇区数）、整圈叶片数**；谐波导出与谐波后处理等功能以它为前置条件（§14.8 #L60322-#L60336）。

## 两种生成方式

1. 使用 Turbo Workflow：自动定义 turbomachine description（#L60324）。
2. 不使用 Turbo Workflow 时，在控制台手动输入（#L60326-#L60328）：
   `/define/turbo-models/create-turbomachine-description`

手动命令提示输入：建模的 rows 数；对每一 row 输入名称（或采用默认）、定义该 row 的 cell IDs、360° 轮盘的 sectors 总数、CFD 网格模型中建模的 sectors 数（#L60336）。

## 配套命令

| 命令 | 作用 |
|---|---|
| `/define/turbo-models/create-turbomachine-description` | 创建/输入机器描述 |
| `/define/turbo-models/list-turbomachine-description` | 把当前机器描述状态写到控制台（无论来自 workflow 还是手动） |
| `/define/turbo-models/delete-turbomachine-description` | 删除先前定义的机器描述 |

（#L60338-#L60346）

## 适用范围与边界

- §14.8 明列的前提功能：TWM 谐波导出（§14.4.2.2）与通用谐波后处理（§14.10.3）；Phase-lag 前提中也要求 Turbomachine Description（§14.5.3.1），可作交叉核对。
- 本章不同小节的 TUI 拼写有差异：§14.8 写 `turbo-models/create-turbomachine-description`，§14.4/§14.5 出现 `turbo-model/create-turbomachine-description` 或 `createturbomachine-description` 变体。本页按 §14.8 原文记录；实际会话以当前版本 TUI 补全/帮助为准，不把变体当作额外命令。
- 描述只记录机器/模型几何计数信息，不替代完整 Turbo Topology 的边界定义。

## 相关

- [[FluentPhase-lag方法-适用用例与官方支持模型]]
- [[Fluent涡轮后处理-Fourier系数变量与相位谱设置]]
- [[FluentTWM叶片颤振-相位角与气动阻尼功符号判据]]
- [[Ansys Fluent User's Guide]]
