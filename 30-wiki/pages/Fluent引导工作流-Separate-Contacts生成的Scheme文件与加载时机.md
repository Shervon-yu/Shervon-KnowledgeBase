---
type: concept
title: Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机
question: Fluent 容忍网格工作流完成 Separate Contacts 任务后会生成什么文件，应在何时以何种方式加载到求解器？
description: 用户指南 §4.29：Separate Contacts 任务处理接触面并分隔流体 cell zones 之间的接触；完成后生成 Scheme 文件 out_solver_f2f_set_nci.scm，可在网格缩放完成后通过 File > Read > Scheme 加载到 Fluent 求解器，自动设置网格界面。
aliases: [Separate Contacts, Separating Contacts, out_solver_f2f_set_nci.scm, 分离接触, 接触面分隔]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.29
    lines: "#L17603-#L17614"
related: ["[[Fluent引导工作流-零件替换的Volume与Surface策略选择]]", "[[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机

> 覆盖：《Ansys Fluent User's Guide》§4.29 Separating Contacts（#L17603-#L17614）

## 定义

**Separate Contacts** 是体网格完成后可添加的任务，用于处理接触面（contact surfaces）问题并分离流体 cell zones（fluid regions）之间的接触（《Ansys Fluent User's Guide》§4.29，`#L17605`）。任务中的 **Use Separate Contacts** 字段可启用/禁用是否实际分离表面之间已有的接触（`#L17607`）。

## 单点断言：任务完成即生成固定命名 Scheme 文件，网格缩放后在求解器加载

**Separate Contacts 任务完成后会生成 Scheme 文件 `out_solver_f2f_set_nci.scm`；该文件应在网格缩放完成之后，通过 File > Read > Scheme 加载到 Fluent 求解器，加载后会自动设置网格界面（mesh interfaces）**（`#L17611`）。

| 环节 | 规定 | 依据 |
|:--|:--|:--|
| 何时生成 | Separate Contacts 任务完成时生成（upon completion） | `#L17611` |
| 文件名 | **`out_solver_f2f_set_nci.scm`** | `#L17611` |
| 加到哪里 | Fluent 求解器（Fluent solver），不是网格模式继续操作 | `#L17611` |
| 加载时机 | **网格缩放（mesh scaling）完成后** | `#L17611` |
| 加载方式 | 求解器菜单 **File > Read > Scheme** | `#L17611` |
| 加载效果 | 自动设置网格界面（automatically set mesh interfaces） | `#L17611` |

**依据**：§4.29 原文说明点击更新任务后，任务完成时生成 Scheme 文件 `out_solver_f2f_set_nci.scm`；网格缩放后可在 Fluent 求解器通过 File > Read > Scheme 加载，自动设置 mesh interfaces（`#L17611`）。

## 适用范围与边界

- **任务可用时机**：在体网格生成完成后才可添加 Separate Contacts 任务（`#L17605`）；不是 CAD/表面网格前段任务。
- **只处理接触问题**：任务目的与生成的 Scheme 效果是分离流体区域之间的接触并在求解器自动设置 mesh interfaces（`#L17605`、`#L17611`）；不要指望它替代一般边界条件设置或网格质量修复。
- **调用入口**：Use Separate Contacts 字段控制是否启用分离已有表面接触；点击 Separate Contacts 更新（`#L17607`、`#L17609`）。任务状态仍受工作流编辑语义影响，Revert/Update/Cancel 会改变任务状态，与本页单点无关，详见 §2.7（`#L17613`）。
- **不以文件名猜测内容**：原文只给出文件名与“自动设置 mesh interfaces”的后果，没有展示脚本内容；本页不编造脚本原文（`#L17611`）。

## 相关

- [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]：Part Replacement 的 Volume/Surface 策略选型（P-05）。
- [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]：Extrude Volume Mesh 的周期/阴影面区处理（P-01）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 的两类通常成因（P-01）。
- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：Gap Cover 任务位置与方法约束（P-01）。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent 网格文件读写与 Meshing 限制背景。
- [[Fluent网格质量评价指标]]：网格质量检查背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
