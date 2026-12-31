---
type: concept
title: FluentSystemCoupling耦合-重启点选择与崩溃恢复流程
question: System Coupling 耦合分析重启时 Fluent 侧如何生成、指定对齐重启点（.cas.h5/.dat.h5），重启前如何改设置，Workbench 崩溃后怎样找回重启点？
description: 依据用户指南 §49.8.1–§49.8.4，说明 Fluent 按 SC 请求自动生成重启用 cas/dat、Solution Files 对话框选择重启点（勿开 Setup 单元）、改设置的两种方式及崩溃后 Recover Missing Solution 的步骤。
aliases: [restart point, Solution Files, Recover Missing Solution, system coupling restart]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.8
    lines: "#L133766-#L133893"
related: ["[[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]", "[[FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程]]", "[[FluentSystemCoupling耦合-排错日志文件速查]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[Ansys Fluent User's Guide]]", "[[FluentSystemCoupling耦合-在SC界面作为参与方运行流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-重启点选择与崩溃恢复流程

> 覆盖：《Ansys Fluent User's Guide》§49.8.1–§49.8.4（`#L133766-#L133893`）；一般重启流程见 System Coupling 用户指南 Stops and Restarts。

## 目标与前提

重启耦合分析需要**耦合服务与每个求解器**在对应重启点都有数据；Fluent 会按 System Coupling 的请求自动生成对应的 case/data（.cas.h5/.dat.h5），这是独立于 Calculation Activities 里 Autosave Every 手工保存的结果的额外文件（`#L133766-#L133893`）。

## 有序步骤：指定重启点

1. 在 Project Schematic 中**双击 Fluent 的 Solution 单元**打开界面；不要双击 Setup 单元（会恢复原始网格与设置）（`#L133766-#L133893`）。
2. 选 File/Solution Files... 打开对话框，列表中为所有可用重启点；默认选中最新保存的重启点；只能选一个，要改选先点当前高亮点取消（`#L133766-#L133893`）。
3. 所选重启点须与 System Coupling 服务及其他耦合参与方所选重启点对应（`#L133766-#L133893`）。
4. 点击 Read 读入数据，再 Close 关闭对话框，最后 File/Close Fluent（`#L133766-#L133893`）。

## 重启前改设置（§49.8.3）

- 方式 A：打开 Fluent 改设置（如迭代控制、欠松弛因子）；Fluent 重启会使用当前重启点对应 case 文件中的设置；关闭时若提示修改后的网格/设置将用于当前运行，选 OK（`#L133766-#L133893`）。
- 方式 B：SC GUI/CLI 中用自定义重启文件（由 Execution Control | Fluent Input 对象的设置控制）（`#L133766-#L133893`）。

## 崩溃恢复（§49.8.4）

1. 双击 Fluent Solution 单元打开界面；File/Solution Files... 中崩溃前写入的数据未填充列表；点 **Recover Missing Solution...** 找回最新 case/data 并填充重启点列表（`#L133766-#L133893`）。
2. 选所需重启点（与 SC 及其他参与方对齐），Read，Close，最后关闭 Fluent（`#L133766-#L133893`）。

## 完成判据与注意

- 项目目录（ProjectName_files）含最新 Fluent 与 System Coupling 结果与重启点；`.backup` 目录只保存上次保存后修改文件的原始版本，可用于恢复上次保存状态但**不能用于重启分析**（`#L133766-#L133893`）。

## 相关

- [[FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程]]：清数据重跑时保住 patch 数据。
- [[FluentSystemCoupling耦合-排错日志文件速查]]：失败后的日志。
- [[FluentSystemCoupling耦合-运行方式与输入文件]]：Fluent Input 设置。
