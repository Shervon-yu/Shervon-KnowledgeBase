---
type: concept
title: FluentAutosave-保留最近文件选项会丢弃并重置内存解历史
question: Fluent Autosave 开启 Retain Only the Most Recent Files 时，对保留文件范围和内存中现有解历史有什么影响？
description: 依据 §51.15.1，Retain Only the Most Recent Files 需手动开启，开启后只保留关联的 case 文件，并且内存中现有的 solution history 会被丢弃并重置。
aliases: [Retain Only the Most Recent Files, Fluent只保留最近文件, Autosave solution history, 自动保存丢弃解历史]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.15.1 Autosave Every Dialog Box
    lines: "#L152599-#L152609"
related:
  - "[[FluentAutosave-控件默认值与文件命名速查]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent自动保存解的管理-Solution Files对话框]]"
  - "[[Fluent检查点与保存退出流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentAutosave-保留最近文件选项会丢弃并重置内存解历史

## 单点断言

在 Autosave Every 对话框中开启 **Retain Only the Most Recent Files** 后，只保留关联的 case 文件（`#L152605`）；而且**启用该选项时，内存中现有的 solution history 会被丢弃并重置**（`#L152607-#L152609`）。该选项不是默认开启，需要用户手动勾选（`#L152599-#L152601`）。

## 依据

- 选项入口与默认状态：Retain Only the Most Recent Files 需手动启用（§51.15.1，`#L152599-#L152601`）。
- 文件范围：开启后只保留关联的 case 文件（`#L152605`）。
- 内存副作用：启用时，内存中现有的 solution history 被丢弃并重置（`#L152607-#L152609`）。
- 写出频率与命名等其他控件见 [[FluentAutosave-控件默认值与文件命名速查]]。

## 适用范围与边界

- 本断言针对 **Retain Only the Most Recent Files** 这一个选项，不等于 Maximum Number of Data Files 的“达到上限覆盖最早文件”规则——后者只讲磁盘文件覆盖（`#L152615-#L152617`），不涉及内存解历史，归入 [[FluentAutosave-控件默认值与文件命名速查]]。
- 原文只说明开启时现有 solution history 被丢弃并重置，没有给出内部机制或额外适用模型限定，本页不补猜。
- 若关心“最多保留几个文件”的计数口径与命名示例，见 §3.3.5 汇总页 [[Fluent自动保存-命名与保留规则]]；保存后的解如何读取/删除见 [[Fluent自动保存解的管理-Solution Files对话框]]。

## 相关

- [[FluentAutosave-控件默认值与文件命名速查]]
- [[Fluent自动保存-命名与保留规则]]
- [[Fluent自动保存解的管理-Solution Files对话框]]
- [[Fluent检查点与保存退出流程]]
- [[Ansys Fluent User's Guide]]
