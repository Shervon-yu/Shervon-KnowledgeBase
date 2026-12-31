---
type: concept
title: Fluent参数化研究-项目管理与当前参数表
question: Fluent 参数化研究的项目文件格式是什么，Project View 显示哪些文件？Current Case Parameters 表有哪些列？如何以轻量项目打开？
description: 依据用户指南 §46.10–§46.11：Current Case Parameters 表列 ID/Parameter Name/Value/Unit 并列输入输出参数；项目文件 *.flprj；Project View 仅显示已注册文件，DP case/data 仅 Write Data 启用时可见；轻量项目取消 Load Current Case and Data 仍可检查并更新。
aliases: [Fluent flprj, Fluent Project View parametric, Fluent Current Case Parameters, Fluent lightweight parametric project]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.10
    lines: "#L126653-#L126671"
  - book: Ansys Fluent User's Guide
    section: §46.11
    lines: "#L126672-#L126765"
  - book: Ansys Fluent User's Guide
    section: §46.11.1.2
    lines: "#L126688-#L126727"
  - book: Ansys Fluent User's Guide
    section: §46.11.3
    lines: "#L126752-#L126765"
related:
  - "[[Fluent参数化研究-设计点工作目录切换与动画存储规则]]"
  - "[[Fluent参数化研究-偏好默认值与刷新间隔]]"
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Fluent参数化研究-已声明的已知限制清单]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-项目管理与当前参数表

> 覆盖：《Ansys Fluent User's Guide》§46.10 Viewing Current Case Parameters（`#L126653-#L126671`）与 §46.11 Managing Files（`#L126672-#L126765`）。

## 查询对象与口径

| 对象 | 结构/口径 |
|:---|:---|
| Current Case Parameters 表 | 开启偏好 `Show Current Case Parameters` 后显示；列：ID、Parameter Name、Value、Unit；**同时列当前 case 的输入与输出参数**；只读展示，不参与设计点表编辑（§46.10） |
| 项目文件 | `*.flprj`；File 菜单可读写，可打开/保存/归档分享；项目包含各设计点 case/data 及 mesh、report definitions、transcript、journal、plots 等辅助文件（§46.11.1.1） |
| Project View | 从视图列表选 Project View；概览组成项目的输入/输出文件；右键 Name 列附近可 Collapse all items、重排、`Select Columns…`（§46.11.1.2） |
| 轻量参数化项目 | 打开项目 `Select File` 对话框时取消勾选 **Load Current Case and Data**；不把 case/data 加载进会话，Fluent 仍读项目参数信息；可照常 Sequential/Concurrent 更新，也可用 optiSLang 添加设计点（§46.11.3） |

## 控件与条目速查表：Project View 文件可见性

| 文件类别 | 是否在 Project View 可见 |
|:---|:---|
| 某 DP 的 case/data | **仅当该点启用 `Write Data`** 时显示 |
| 各类 DP 的 case/data 与 Simulation Reports | 可见（已生成/已注册者） |
| 更新时生成的 `.out` 等其他输出 | **无论 Write Data 是否启用均可见** |
| 串行更新时多写出的额外文件（simulation 目录） | 不注册、不显示；不代表磁盘没有 |
| 开启 Automatic Transcript 后各 DP 的 transcript | 可见 |
| 示例 | DP2 Solver Files 下 `.cas.h5`、`.dat.h5`、`.trn`；Simulation_Reports 下 `.fsrt` 等 |

文件存哪与工作目录切换见 [[Fluent参数化研究-设计点工作目录切换与动画存储规则]]。

## 未定项

- 原文未列出 Project View 全部可显示列名；只列 `Select Columns…` 可自定义。

## 相关

- [[Fluent参数化研究-设计点工作目录切换与动画存储规则]]：DP 目录、动画与额外文件。
- [[Fluent参数化研究-偏好默认值与刷新间隔]]：Show Current Case Parameters 等布局开关。
- [[Fluent参数化研究-更新流程与数据初始化]]：更新写入与报告捕获。
- [[Fluent参数化研究-已声明的已知限制清单]]：路径长度等限制。
- [[Ansys Fluent User's Guide]]：本页出处章。
