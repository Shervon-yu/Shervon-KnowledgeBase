---
type: concept
title: Fluent内建单位制
question: Fluent 内建的四套单位制具体是哪四套，Set Units 对话框在哪里打开、Set All to 各按钮分别选什么，default 与 SI 的唯一差别是什么？
description: 依据 §4.3：Fluent 内建 British、SI、CGS、default 四套单位制；在 Set Units 的 Set All to 中点击切换，default 类似 SI 但角度用度而非弧度。
aliases: [Fluent built-in unit systems, Set Units dialog, British SI CGS default, Set All to]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.3
    lines: "#L34273-#L34288"
related: ["[[Fluent单位制强制口径]]", "[[Fluent自定义单位的换算系数与偏置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent内建单位制

## 单点断言

Fluent 提供**四套内建单位制：British、SI、CGS 和 "default"**；它们在 Set Units 对话框的 Set All to 下选择，default 与 SI 类似但角度用度而非弧度（`#L34275-#L34283`）。

## 依据

| 要点 | 原文规定 | 出处 |
|:---|:---|:---|
| 四套内建制 | British、SI、CGS、"default" | `#L34275` |
| 打开对话框 | 树中右键 General → `Units...`；或 Setup → General → Units | `#L34275-#L34277` |
| british | English Engineering 标准 | `#L34283` |
| si | International System of Units 标准 | `#L34283` |
| cgs | CGS（centimeter-gram-second）标准 | `#L34283` |
| default | 类似 SI，但角度用 degrees 而非 radians | `#L34283` |
| 切换动作 | 点 Set All to 下某按钮**立即改变单位制**；之后所有带单位的输入都基于新单位制 | `#L34283-#L34287` |
| 自定义 | 混合单位或四套之外的自定义在 §4.4 的 Set Units 中设置 | `#L34289-#L34291` |

## 边界

- 本页只覆盖 §4.3 内建四套制；逐量选单位/新建自定义单位见 [[Fluent自定义单位的换算系数与偏置]]；§4.1 强制 SI 的输入见 [[Fluent单位制强制口径]]。
- 原文未在本节列各制的完整单位表；本页不补写。

## 相关

- [[Fluent单位制强制口径]]
- [[Fluent自定义单位的换算系数与偏置]]
- [[Ansys Fluent User's Guide]]
