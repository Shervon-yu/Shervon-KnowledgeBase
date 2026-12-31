---
type: concept
title: Fluent启动文件-fluent与tgrid加载规则
question: Fluent 启动时自动查找并加载哪些用户配置文件（.fluent 与 .tgrid），它们能放什么、两者谁的 Scheme 函数优先、切换模式时会不会自动加载？
description: 说明 Fluent 启动时在 home folder 查找可选 `.fluent` 并用 Scheme `load` 加载，文件可含 Scheme 函数定制代码行为，也可含经 Scheme 执行的 TUI 命令；若存在 `.tgrid` 也加载，用于定制 meshing mode；
aliases: [Fluent .fluent文件, Fluent .tgrid文件, Fluent启动加载文件, Fluent Scheme startup file]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §3.25 The .fluent File
    lines: "#L34101-#L34114"
related:
  - "[[Fluent Scheme源文件-载入方式与回显差异]]"
  - "[[Fluent界面语言-多语言设置与本地化范围]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent启动文件-fluent与tgrid加载规则

> 覆盖：《Ansys Fluent User's Guide》§3.25（#L34101-#L34114）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Fluent 在启动时会在用户 home folder 中查找可选配置文件并自动加载，让用户把自己写的 Scheme 函数和 TUI 命令挂到启动流程上（《Ansys Fluent User's Guide》§3.25，#L34101-#L34103）。

### `.fluent` 文件

- Fluent 启动时在 **home folder** 查找名为 `.fluent` 的可选文件；若存在，就用 Scheme 的 `load` 函数加载（#L34103-#L34105）。
- 文件可包含 **Scheme 函数**，用于定制代码的运行行为（#L34107-#L34109）。
- 文件也可包含 **TUI 命令**；这些命令通过 Scheme 函数 `ti-menu-load-string` 执行（#L34105-#L34107；OCR 文本把该函数名分别拆成 `ti-menuload-string`、`timenu-load-string` 两种写法，规范名取 `ti-menu-load-string`，标「OCR 待核」）。
- 原文示例（#L34113）：Scheme 文件中的条件代码（OCR 缺失，示意结构）会在某些条件下读入 case 文件（OCR 中可见 `test.cas.h5`）；**原文此段代码不完整，本页不据此给出可复制示例，仅说明用途**。

### `.tgrid` 文件与加载顺序

- 若 home folder 存在可选文件 `.tgrid`，启动时也会加载；它可含 Scheme 函数，用于定制 **meshing mode** 行为（#L34105-#L34105）。
- 两个文件都存在时：
  - 启动 **solution mode**：先加载 `.tgrid`，再加载 `.fluent`；因此 solution mode 下 `.fluent` 中定义的函数对 `.tgrid` 中同名函数具有**优先权**（覆盖关系）（#L34107-#L34107）。
  - 从 **meshing mode 切换到 solution mode**：`.fluent` **不会自动加载**；若需其中 Scheme 函数，必须用 Scheme `load` 函数单独显式加载（#L34109-#L34109）。

### 适用范围与边界

- 两个文件均为可选；文件位置是 home folder（即进程启动时的用户主目录），与 case 文件所在目录无关（#L34103-#L34105）。
- `.fluent` 经 Scheme `load` 加载，属于 Scheme 源文件；一般 Scheme 文件的交互载入方式与回显差异见 [[Fluent Scheme源文件-载入方式与回显差异]]。
- 启动文件的查找与加载不依赖界面语言；多语言界面范围见 [[Fluent界面语言-多语言设置与本地化范围]]。关于 Fluent 配置/偏好存储位置另见 [[Fluent偏好设置-作用范围与存储位置]]。
- 本页所述 `.fluent` 是 home folder 启动文件，不要与求解器的 Fluent 可执行程序名混淆。
- 与既有页 [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] 的分工：该页据 §1.3 说明以网格模式启动时的加载顺序与 `.tgrid` 示例；本页据 §3.25 说明 home folder 两个启动文件的用途、求解模式下的优先级，以及 `.fluent` 通过 `ti-menu-load-string` 执行 TUI 命令的写法。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent Scheme源文件-载入方式与回显差异]]：Scheme 文件交互加载方式。
- [[Fluent偏好设置-作用范围与存储位置]]：配置文件与偏好设置位置。
- [[Ansys Fluent User's Guide]]：§3.25 原文。
