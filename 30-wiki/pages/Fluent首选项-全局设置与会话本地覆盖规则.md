---
type: concept
title: Fluent首选项-全局设置与会话本地覆盖规则
question: Fluent 的 Preferences 首选项是全局还是按 case 保存的，会话内本地修改为何在点击 Apply 后仍可能不生效？
description: 依据用户指南 §1.4.3：Preferences 是 case 无关的全局设置；局部偏离不跨会话保留，本地修改仅当前会话显示；重新打开 Preferences 点 Apply 只在全局值相对原全局值有变化时才覆盖本地值。首选项文件位置与恢复默认见既有专页。
aliases: [Preferences, Apply, 本地覆盖, 全局首选项, 会话本地设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.4
    lines: "#L9802-#L10677"
related: ["[[Fluent偏好设置-作用范围与存储位置]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent文本用户界面-基于Scheme的TUI定义]]", "[[Fluent网格模式-tgrid与fluent启动文件的加载顺序]]", "[[Fluent数值输入-小数点必须用句点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent首选项-全局设置与会话本地覆盖规则

> 覆盖：《Ansys Fluent User's Guide》§1.4 Graphical User Interface 中 §1.4.3 Setting Preferences（#L9802-#L10677；核心 `#L10620-#L10649`）。页型：P-01 断言页。

## 单点断言

**Fluent 的 Preferences 是对所有 Fluent 运行都生效、与 case 无关的全局设置；会话内对同一项的本地修改只影响当前会话、退出后不保留；重新打开 Preferences 并点击 Apply 时，只有当全局值相对其原先的全局取值确有变化时才可能覆盖本地值，否则本地覆盖继续胜出**（§1.4.3，`#L10622`、`#L10636-#L10638`）。

## 依据

- **全局作用域**：Preferences 对话框由 `File → Preferences...` 打开；这些首选项在运行 Fluent 时全局生效，且独立于 case（`#L10622`、`#L10624`）。
- **本地规则**：少数项（如标尺/坐标轴可见性）还可由其他界面局部控制；某项若同时受 Preferences 控制，则其本地偏离只对当前会话生效，不会在会话结束后保留（`#L10636`）。
- **Apply 的覆盖条件**：本地改了某设置后，重新打开 Preferences 并点击 Apply，只有在全局值相对原先已指定的全局值发生变化时才看得到改变。原文例子：Preferences 中 Ansys Logo 为 Black，随后在 Display Options 本地改成 White → Logo 显示 White；再打开 Preferences 点 Apply → Logo 仍为 White，因为全局原本就是 Black、Apply 不改变全局颜色，本地 White 覆盖仍然生效（`#L10638`）。
- **生命周期**：本地改动只在本次会话中显示；新会话不再保留该偏离（`#L10636`、`#L10638`）。

## 适用范围与边界

- 本页只收 **全局 vs 会话本地覆盖与 Apply 时机** 这一条规则；不是所有偏好项都对全部 workspace 适用：General → Flow Model 只作用于 Solution workspace，Meshing Workflow 只作用于网格工作流（`#L10640`）。
- Preferences 的存储位置、缺失文件时回退上一版本、恢复默认（Default 按钮或删除文件）已由既有页 [[Fluent偏好设置-作用范围与存储位置]] 按 §1.3 Setting Preferences 覆盖（`#L31353-#L31363`）；本页不重复文件路径，只指向该页。
- 本规则不改变任何具体偏好项的语义；工作流相关首选项的键值见 [[Fluent引导工作流-其他首选项与默认值速查]]，编辑数据保存三档见 [[Fluent引导工作流-编辑数据保存三档选项的行为]]。
- §1.4.3 的 Preferences 对话框图为 UI 截图/整页图，不承载本页结论，不嵌入。

## 相关

- [[Fluent偏好设置-作用范围与存储位置]]：§1.3 的 Preferences 作用范围、按平台文件路径与恢复默认做法。
- [[Fluent引导工作流-其他首选项与默认值速查]]：Dockable Workflow Editor、.wft 自动保存、文件夹与显示等键的规则和默认值。
- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：Saving data for editing tasks 三档及 FTM 回退例外。
- [[Fluent文本用户界面-基于Scheme的TUI定义]]：Preferences 所在 GUI 背后的 TUI/Scheme 基础。
- [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]]：启动时 home 目录 Scheme 文件的加载规则。
- [[Fluent数值输入-小数点必须用句点]]：同一 GUI 设置体系下的数值输入约定。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
