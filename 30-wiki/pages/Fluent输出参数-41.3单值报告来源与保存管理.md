---
type: concept
title: Fluent输出参数-41.3单值报告来源与保存管理
question: Fluent §41.3 的 output parameter 可以由哪些报告生成，保存时 Average Over 与 Per Surface/Per Zone 有什么限制，创建后能在哪里修改、删除、重命名或写出？
description: §41.3：输出参数是多种报告/报告定义生成的单值，用于跨 case 比较或优化目标；从 Parameters 或报告对话框创建，多选面/区只生成一个综合值，Average Over 必须为 1；More 菜单可删除、改名、打印控制台或写文件。
aliases: [Output Parameters, Creating Output Parameters, Parameters Dialog Box, Write All output parameters]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.3 Creating Output Parameters
  lines: "#L117484-#L117571"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]", "[[Fluent输出参数-保存方式与覆盖同类型限制]]", "[[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]", "[[Fluent报告定义-Average Over滑动平均口径]]", "[[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent输出参数-41.3单值报告来源与保存管理

> P-04 速查页：覆盖 §41.3 Creating Output Parameters（`#L117484-#L117571`）。本页回答“哪些报告能产出输出参数、保存时有哪些硬限制、在哪个对话框管理”。

## 单点结论

**输出参数（output parameter）是由报告生成的单值**，可用于比较不同 case 的报告值，或作为 mesh morpher/optimizer 所最小化函数的一部分（`#L117486`）。它位于 **Parameters** 对话框的 Output Parameters 列表，与 Input Parameters 分开；由报告对话框创建，不是在表格里直接输入任意常数。

## 可作为输出参数来源的报告

| 来源组 | §41.3 明列项 | 备注 |
|:---|:---|:---|
| 直接报告 | Fluxes；Forces；Surface integrals；Volume integrals | 也可从各自对话框创建；Flux 报告的 Save Output Parameter 见 [[Fluent输出参数-保存方式与覆盖同类型限制]] |
| 报告定义 | Surface、Volume、Drag、Lift、Moment、Force、Flux、Cell count、Face count、Aerodamping（Travelling Wave Method）、DPM、User Defined、Expression | 共 13 类；均在 §41.2.1 报告定义家族内 |
| 命名表达式 | Named Expressions | §41.3 列表最后一项 |

来源清单见 `#L117488-#L117526`。

## 创建入口与保存限制

| 项目 | 手册规定 | 出处 |
|:---|:---|:---|
| 打开 Parameters | `User Defined → Field Functions → Parameters...`，或用户自定义 ribbon 的 Parameters... 按钮 | `#L117526-#L117532` |
| 参数如何出现 | Input Parameters 列表在完成 Defining and Viewing Parameters 的步骤后填充；创建的输出参数列在 Output Parameters 下 | `#L117532` |
| 两种创建路径 | ① 在报告对话框中直接勾选 Create Output Parameter；② 在 Parameters 对话框 Output Parameters 下点 `Create → From Report Definitions...`，打开 Report Definitions 对话框任选类型创建 | `#L117534` |
| **多选面/区只生成一个值** | 启用 Per Surface 或 Per Zone 并多选面/区，同时 Create Output Parameter，结果是**一个**输出参数，显示所有所选面/区的单一综合值 | `#L117536-#L117538` |
| **Average Over 必须为 1** | 对作为输出参数的报告定义，Average Over 必须设为 1；Average Over>1 再叠加 Per Surface/Per Zone 会给出无效的合并净结果，因为净结果计算不考虑 Average Over | `#L117540-#L117542` |

## 创建后的管理（§41.3）

在 Parameters 的 Output Parameters 列表选中参数后：

| 命令/操作 | 作用 | 出处 |
|:---|:---|:---|
| **Edit...** | 打开生成该参数的报告对话框修改其定义 | `#L117544` |
| **More → Delete** | 从 Output Parameters 列表移除所选输出参数 | `#L117548-#L117550` |
| **More → Rename** | 重命名所选输出参数 | `#L117552-#L117554` |
| **More → Print to Console** | 将值打印到控制台；选中多个输出参数时输出含多个参数的值 | `#L117556-#L117558` |
| **More → Print All to Console** | 输出全部输出参数的值到控制台 | `#L117560-#L117562` |
| **More → Write...** | 弹出文件名对话框，将所选输出写到文件 | `#L117564-#L117566` |
| **More → Write All...** | 提示文件名，然后把全部输出参数值写到文件 | `#L117568-#L117570` |

## 查表边界

- 输出参数是**单值**结果；需要逐面/逐区多个独立值时应拆开报告定义，而不是期待一个参数携带多行（由多面多区合并规则决定，`#L117536-#L117538`）。
- 与报告文件/图的持续监视不同，Output Parameters 是一次报告值的管理与输出入口；报告定义类型与文件/图关系见 [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]。
- 本页不推导各报告公式；通量、力、积分等具体口径转对应报告页。

## 相关

- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Fluent输出参数-保存方式与覆盖同类型限制]]
- [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]
- [[Fluent报告定义-Average Over滑动平均口径]]
- [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]
