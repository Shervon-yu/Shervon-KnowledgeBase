---
type: concept
title: Fluent界面语言-多语言设置与本地化范围
question: 如何把 Fluent 界面切换为中文、日文或韩文，哪些内容不会被本地化？
description: 给出 Fluent 通过启动前环境变量 lang 设置界面语言的方法，并列出不被本地化的对象、仍为 Beta 的 workspace 以及 Console 恒为英文的边界。
aliases: [Fluent界面语言, Fluent本地化, Fluent lang环境变量, Fluent切换中文界面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.4 Setting the User Interface Language
    lines: "#L31365-#L31424"
related:
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent界面语言-多语言设置与本地化范围

> 覆盖：《Ansys Fluent User's Guide》§1.4（#L31365-#L31424）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Fluent 支持英文、中文、日文、韩文界面。语言由**启动 Fluent 前的环境变量 `lang`** 决定，而不是在 case 内设置（《Ansys Fluent User's Guide》§1.4，#L31367-#L31379）。

### 设置方法与取值

| 步骤/项 | 内容 | 出处 |
|:---|:---|:---|
| 在 Fluent Launcher 中 | 打开 **Environment** 选项卡，在环境变量列表中把 `lang` 设为下列值之一后启动 | #L31371-#L31375 |
| 在系统 shell 中启动前 | 把 `lang` 加入启动环境（Linux 置于运行命令前，Windows 在启动 Fluent 前设置） | #L31375-#L31379 |
| `lang=ja` | 日语界面 | #L31369 |
| `lang=ko` | 韩语界面 | #L31369 |
| `lang=zh` | 中文界面 | #L31369 |
| 不设置或设为其他值 | 默认英文界面 | #L31367-#L31369 |

### 不会被本地化的内容

原文明确列出：下拉列表项、快捷搜索结果（quick search results）、弹出消息、图形标题与标签、对象名称、未提供译文的标签（如 `X`、`Y`、`Z`、`Cp`、`OK` 等），以及 **Console 中的文本始终为英文**（#L31379-#L31387）。因此不能用 Console 的英文输出判断界面语言设置是否生效。

### Beta 状态的本地化 workspace

部分 workspace 的本地化仍为 **Beta**，未经过完整测试：**Aero**、**Icing**、**Material Processing**、**Post-Analysis**（#L31387-#L31424）。这些区域以英文界面作为判读依据更稳妥。

### 适用范围与边界

- 本设置只改变 GUI 显示语言，不改变求解器数值结果、单位制或 case 内容。
- 界面语言不需要改 Preferences 文件；与本地化无关的全局配置见 [[Fluent偏好设置-作用范围与存储位置]]。
- 启动环境变量（含 `lang`）与命令行选项的配合见 [[Fluent启动命令行关键选项与默认值]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent偏好设置-作用范围与存储位置]]：同为全局运行环境的设置与存储规则。
- [[Fluent启动命令行关键选项与默认值]]：环境变量与启动开关共同作用于启动阶段。
- [[Ansys Fluent User's Guide]]：§1.4 原文。