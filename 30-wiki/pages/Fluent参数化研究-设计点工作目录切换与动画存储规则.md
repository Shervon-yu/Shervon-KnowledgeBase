---
type: concept
title: Fluent参数化研究-设计点工作目录切换与动画存储规则
question: 什么时候 Fluent 把工作目录切到设计点目录？初始化之后新建的动画存到哪里？串行更新时多出的文件在哪？
description: 依据用户指南 §46.11.2：设某 DP 为 current 或更新它（无论 Write Data 是否启用）时工作目录切到该 DP 目录并注册文件；初始化后新建动画的 Storage Directory 自动设为“.”并禁用，文件存当前 DP 目录，初始化前已有动画不适用；串行更新额外文件写 simulation 目录、不注册。
aliases: [Fluent design point working directory, animation storage parametric study, Fluent DP files]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.11.2
    lines: "#L126728-#L126751"
related:
  - "[[Fluent参数化研究-项目管理与当前参数表]]"
  - "[[Fluent参数化研究-已声明的已知限制清单]]"
  - "[[Fluent参数化研究-复用已加载Case免读Case的三前提]]"
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-设计点工作目录切换与动画存储规则

> 覆盖：《Ansys Fluent User's Guide》§46.11.2 Managing Design Point Files（`#L126728-#L126751`）。

## 断言一：设为 current 或更新即切换 DP 目录

- 把某设计点设为 **current**，或**更新**某设计点时（**无论 Write Data 开关是否启用**），Fluent 把工作目录切到该设计点目录，使相关文件保存在那里（`#L126738`）。
- 更新设计点时生成的文件还注册到项目，在 Project View 对应设计点下可见（`#L126742`）。

## 断言二：初始化后新建动画的存储目录被锁定为当前 DP 目录

- **初始化参数化研究之后**用 `Animation Definition` 对话框新建的动画，`Storage Directory` 自动设为 `.` 且禁用（`#L126746`）；文件存到当前 DP 目录，此后更新 DP 时这些动画文件存入各自 DP 目录。
- **不适用**于初始化**之前**已存在的动画定义；它们仍按原定义的位置/方式保存（`#L126748`）。
- 依赖此规则的路径选择：输入/导出文件用相对路径，才会落到各 DP 当前目录（§46.6.8）。

## 断言三：串行更新的额外文件在 simulation 目录

串行更新时多出的额外文件写到当前 **simulation 目录**，不注册到项目；无害，可忽略或删除（`#L126750`）。

## 适用边界

- Project View 不显示未启用 Write Data 的 DP case/data，也不显示写到 simulation 目录的文件；不显示不等于磁盘不存在。
- 刷新/动画文件位置问题与 [[Fluent参数化研究-已声明的已知限制清单]] 中报告状态文件位置不同。

## 相关

- [[Fluent参数化研究-项目管理与当前参数表]]：Project View 文件可见性。
- [[Fluent参数化研究-已声明的已知限制清单]]：路径与报告限制。
- [[Fluent参数化研究-复用已加载Case免读Case的三前提]]：Read Case=No 三前提。
- [[Fluent参数化研究-设计点表与CSV导入导出]]：Write Data 列。
- [[Ansys Fluent User's Guide]]：本页出处章。
