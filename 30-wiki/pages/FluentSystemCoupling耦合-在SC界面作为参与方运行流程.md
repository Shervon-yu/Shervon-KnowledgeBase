---
type: concept
title: FluentSystemCoupling耦合-在SC界面作为参与方运行流程
question: 在 System Coupling 的 GUI 或 CLI 中运行已建好的耦合分析（或导出 Workbench 设置后运行）时，Fluent 作为参与方按什么入口操作？
description: 依据用户指南 §49.10，说明在 SC 界面中建好的耦合分析按 Preparing/Creating/Modifying/Running 步骤运行，Workbench 建好的可导出后在 SC GUI/CLI 执行，重启见 Restarting a Coupled Analysis。
aliases: [running Fluent participant, system coupling GUI CLI run, exported setup]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.10
    lines: "#L133894-#L133919"
related: ["[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-在SC界面作为参与方运行流程

> 覆盖：《Ansys Fluent User's Guide》§49.10 Running Fluent as a Participant from System Coupling's GUI or CLI（`#L133894-#L133919`）。

## 目标与前提

在 System Coupling 的任一用户界面（GUI 或 CLI）中运行耦合分析并让 Fluent 作为参与方；前提是已完成 Fluent 侧设置与 `.scp` 生成（见 [[FluentSystemCoupling耦合-运行方式与输入文件]]）（`#L133894-#L133919`）。

## 路线 A：在 SC 界面中建好的耦合分析

1. 按 System Coupling User's Guide 的 Preparing for a Coupled Analysis、Creating a Coupled Analysis、Modifying Coupled Analysis Settings 完成准备/创建/修改设置（`#L133894-#L133919`）。
2. 按 Running a Coupled Analysis 在 SC GUI 或 CLI 中运行（`#L133894-#L133919`）。

## 路线 B：在 Workbench 中建好的耦合分析

1. 按 SC User's Guide 的 Setting Up a Coupled Analysis in Workbench 在 Workbench 中建好；
2. 按 Advanced Tasks for System Coupling in Workbench 导出耦合设置；
3. 按 Running an Exported System Coupling Setup 在 SC GUI/CLI 中执行导出的设置（`#L133894-#L133919`）。

## 完成判据与注意

- 重启在 SC 界面中建立并运行的分析见 Restarting a Coupled Analysis（Fluent 侧重启点见 [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]）（`#L133894-#L133919`）。
- 其他工作流与能力见 SC User's Guide 的 Common Coupled Analysis Tasks（`#L133894-#L133919`）。

## 相关

- [[FluentSystemCoupling耦合-运行方式与输入文件]]：在 Fluent 侧写 `.scp` 与 Workbench 连接。
- [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]：重启点对齐。
- [[FluentSystemCoupling耦合-支持能力与限制]]：能力边界。
