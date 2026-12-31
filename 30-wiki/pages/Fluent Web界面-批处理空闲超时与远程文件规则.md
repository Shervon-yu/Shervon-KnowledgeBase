---
type: concept
title: Fluent Web界面-批处理空闲超时与远程文件规则
question: Fluent Web 会话的空闲超时何时应用？未设 Idle Timeout 时批处理会话何时自动获得 30 分钟超时？Web 端 Browse 看到的是哪个文件系统，报告写文件何时提示覆盖？
description: 依据用户指南 §47.3.1.8 Note：未设 Idle Timeout 且批处理会话有显式文件结束机制时，journal 停止并转交互式后才开始 30 分钟超时并立即在 Console 提示；无文件结束机制则无提示且保持运行需手停。另 §47.1.2 报告写文件覆盖提示与 §47.3.1.1 Browse 显示 Fluent 主机远程文件系统。
aliases: [Fluent web idle timeout, Fluent web 30 minutes timeout, Fluent web batch session, Fluent web remote file system]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3.1.8
    lines: "#L127344-#L127372"
  - book: Ansys Fluent User's Guide
    section: §47.3.1.1
    lines: "#L127036-#L127081"
  - book: Ansys Fluent User's Guide
    section: §47.1.2
    lines: "#L126816-#L126869"
related:
  - "[[Fluent Web界面-桌面与Web不同步及求解中禁令]]"
  - "[[Fluent Web界面-界面控件与操作速查]]"
  - "[[Fluent空闲超时-自动退出机制与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-批处理空闲超时与远程文件规则

> 覆盖：《Ansys Fluent User's Guide》§47.3.1.8 Note（`#L127344-#L127372`）、§47.3.1.1 Main Menu（`#L127036-#L127081`）、§47.1.2（`#L126816-#L126869`）。

## 断言一：未设 Idle Timeout 时的 30 分钟规则

标准 Fluent 批处理模式默认迭代完成后不退出，除非脚本等显式设置文件结束机制（stdin 不再存在）（`#L127352-#L127354`）。批处理计算出错或用户中断→journal 停止；若 Web Server 仍在运行，Fluent 保持活动并可经 Web 界面交互，效果同交互式会话（`#L127356`）。

| 条件 | 结果 |
|:---|:---|
| Fluent Preferences 指定了 Idle Timeout | Web 界面在指定空闲时间内无活动则 Fluent 关闭；关闭前界面显示倒计时（`#L127358-#L127362`） |
| **未设** Idle Timeout + 所连批处理会话**存在显式文件结束机制** | 自动应用 **30 分钟**超时，并**立即在 Console 显示消息**；计时**只在 journal 停止、批处理会话转为交互式会话后**开始（`#L127364-#L127368`） |
| **未设** Idle Timeout + **不存在**显式文件结束机制 | 不显示消息，Fluent 保持运行，需手动停止（`#L127370`） |

**易错点**：30 分钟不是从批处理启动时计时，也不是所有批处理会话都自动应用；必须同时满足“未设 Idle Timeout + 有显式文件结束机制”，且从 journal 停止转交互后才开始。

## 断言二：Browse 看到的是 Fluent 主机文件系统

`Browse…` 的 Select File(s) 对话框显示 **Fluent 运行所在的“远程”文件系统**，不是 Web 浏览器所在的本地机器（`#L127044`、`#L127050`）。读写 case/data 等路径应按 Fluent 主机可见路径填写。

## 断言三：Web 报告定义写文件的覆盖提示

Web 会话写报告文件时可能一开始不提示将覆盖既有文件；再次在 File Name 框按 Enter 后，将允许选择追加（append）或覆盖（overwrite）（§47.1.2）。

## 相关

- [[Fluent Web界面-桌面与Web不同步及求解中禁令]]：空闲与禁令总览。
- [[Fluent Web界面-界面控件与操作速查]]：Main menu/Console 位置。
- [[Fluent空闲超时-自动退出机制与限制]]：Fluent 全局空闲超时机制。
- [[Ansys Fluent User's Guide]]：本页出处章。
