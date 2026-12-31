---
type: concept
title: FluentSystemCoupling耦合-Fluent Input输入选项选型
question: System Coupling 中 Fluent Input 的 Initial Case File、Initial Case and Data File 与 Journal File 三种 Option 各用于什么场景、首次与重启运行各读什么文件？
description: 依据用户指南 §49.2.2 表 49.1，对照三种 Fluent Input 选项的输入定义、自动生成 journal 脚本与否、重启运行行为与适用人群，并给出一般工作流推荐。
aliases: [Fluent Input options, initial case file, journal file, system coupling input]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.2.2
    lines: "#L133098-#L133224"
related: ["[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-Fluent Input输入选项选型

> 覆盖：《Ansys Fluent User's Guide》§49.2.2 表 49.1（`#L133098-#L133170`）。

## 选择任务与约束

在 System Coupling 的 participant → Execution Control → Fluent Input 中，Option 决定耦合运行的输入文件类型与定制程度；System Coupling **不会在启动/重启前校验输入文件是否有效**，须用户确保文件正确（`#L133124-#L133166`）。

## 候选×准则对照（表 49.1）

| Option | 输入文件定义 | 首次运行 vs 重启运行 | 定制能力 | 适用 |
|:--|:--|:--|:--|:--|
| Initial Case File（默认） | 由 Case File 指定 | 首次：SC 按输入文件自动生成 Fluent journal 脚本；重启：用 Fluent 前一次运行生成的 case/data | journal 可生成后编辑以进一步定制；输入文件可编辑 | 一般工作流的推荐（原文：best option for general workflows） |
| Initial Case and Data File | 由 Case File 与 Data File 指定 | 首次：自动生成 journal 脚本；重启：用前次运行生成的 case/data 文件 | 输入文件可编辑，journal 可生成/编辑 | 有初值 data 的一般工作流 |
| Journal File | 由 Journal File 设置指定 Fluent journal 脚本 | 首次与重启均使用指定的 journal 脚本 | 可编辑输入文件、向脚本追加命令 | 专家用户（expert users） |

## 推荐分支

- 普通 FSI/热耦合：保持 Initial Case File（默认）；有初值需求选 Initial Case and Data File。
- 需自定义初始化/求解命令流：Journal File（并注意 SC 不校验输入文件）。

## 验证与检查要求

- 使用任意输入文件时须保证有效；多次重启时保持 case/data 字段为最新（`#L133124-#L133166` 脚注）。
- 若 Option 不是 Journal File，可用 `GenerateInputFile()` 生成尊重当前 Fluent Input 设置的脚本，再将其值设为 Journal File 并编辑（见 [[FluentSystemCoupling耦合-运行方式与输入文件]]）。

## 相关

- [[FluentSystemCoupling耦合-运行方式与输入文件]]：Write SCP、GenerateInputFile 与 Workbench 路线。
- [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]：重启文件的准备。
- [[FluentSystemCoupling耦合-支持能力与限制]]：整体能力边界。
