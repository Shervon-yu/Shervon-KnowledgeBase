---
type: concept
title: FluentMHD初始化-InitializeMHD清理范围与外磁场保留
question: Fluent 的 Initialize MHD 按钮会初始化什么、清除哪些变量，又保留哪些外磁场数据？
description: §33.3.4.1：case 初始化把全部 UDS/UDM 置零并由 B0 标签设外磁场；Initialize MHD 用于已求解流场或参数变更后，只清 MHD 标量与大部分内存，保留外磁场数据的内存变量。
aliases: [Initialize MHD, MHD初始化, MHD Model Initialization]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.4.1 MHD Model Initialization
  lines: "#L101792-#L101796"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD求解控制-方程开关源项与比例因子速查]]", "[[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD初始化-InitializeMHD清理范围与外磁场保留

## 单点断言

MHD 模型初始化包含两件事：**设置外加磁场**，以及**初始化全部 MHD 相关的用户自定义标量（UDS）与内存变量（UDM）**（§33.3.4.1 #L101794）。其中 Fluent case 初始化时全部 UDS 与 UDM 被置零，外磁场数据取自 **MHD Model → External Field B0 标签**（#L101796）；而 **Initialize MHD** 按钮只清理标量变量与 MHD 模型使用的大部分内存位置，**外加磁场数据对应的内存变量被保留**（#L101796）。

## 三种初始化时的行为对照

| 触发时机 | 外磁场数据 | MHD 标量/内存变量 | 出处 |
|:---|:---|:---|:---|
| Fluent case 初始化 | 从 External Field B0 标签设置 | 全部 UDS 与 UDM 置零 | #L101796 |
| 向已完全或部分求解的流场加入 MHD 效应 | 保留（不由按钮清除） | Initialize MHD 初始化 MHD 相关 UDS 与 UDM；只清标量与大部分内存 | #L101796 |
| MHD 求解过程中改变模型参数 | 保留 | 同上，用 Initialize MHD 重新初始化 | #L101796 |
| case 启用 DPM 时的相关 DPM 变量 | — | 用 Solution Control 标签的 **Initialize DPM** 初始化（见下） | #L101768 |

## 适用条件与边界

- `Initialize MHD` 位于 MHD Model 对话框的 **Solution Control 标签**，在 Fluent 求解过程中使用；用于两种场景：给已求解/部分求解流场加 MHD 效应，或求解中修改模型参数（#L101796）。
- 当 case 启用 DPM 模型时，MHD 中相关的 DPM 变量另由 **Initialize DPM** 按钮初始化（#L101768）；两个按钮都在 [[FluentMHD求解控制-方程开关源项与比例因子速查]] 的同一标签下。
- 本页只回答初始化清什么、留什么；初始化的前置建模步骤见 [[FluentMHD建模流程-从加载模块到后处理]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD求解控制-方程开关源项与比例因子速查]]
- [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]
- [[Ansys Fluent User's Guide]]
