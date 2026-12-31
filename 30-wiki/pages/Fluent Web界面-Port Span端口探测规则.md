---
type: concept
title: Fluent Web界面-Port Span端口探测规则
question: Fluent Web Server 的 Port Span 取 0、1、2 等值时分别探测哪些端口？给定端口不可用时如何回退？
description: 依据用户指南 §47.2.1：Port Span 表示给定端口不可用时额外尝试的端口数量；给定端口 5000 时，Port Span=0 是特例可用任意端口，=1 只试 5000，=2 试 5000 与 5001，依此类推；全部不可用时报消息。
aliases: [Fluent Port Span, Fluent -ws-portspan, Fluent Web Server port range]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.2.1
    lines: "#L126922-#L126951"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-Port Span端口探测规则

> 覆盖：《Ansys Fluent User's Guide》§47.2.1 Web Server Details（`#L126922-#L126951`，Port Span 规则约 `#L126946`）。

## 断言

**Port Span 指定“给定端口不可用时尝试的其他端口数量”；给定端口 5000 时：**

| Port Span | 尝试的端口 | 说明 |
|---:|---|---|
| 0 | 任意可用端口 | **特例**：若 5000 不可用，可使用任意端口 |
| 1 | 只试 5000 | 无额外端口；5000 不可用则失败 |
| 2 | 5000、5001 | 给定端口 + 后一个端口 |
| n（n≥1） | 5000 起连续 n 个端口 | 依此类推；均不可用则报消息 |

（`#L126946`）

## 相关入口与字段

- 命令行用 `-ws-port=<x>` 指定监听端口、`-ws-portspan=<x>` 指定端口跨度（§47.2，`#L126940` 附近）。
- Web Server Details 字段：Session Name、Token、Port、Port Span、Job Service URL（§47.2.1）。
- 验证：启动后查看 Print Web Server Info 或界面 Web Server Details 中 Port 是否落在预期范围。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：启动方式与详情字段。
- [[Fluent启动命令行关键选项与默认值]]：`-ws-port`、`-ws-portspan` 等命令行。
- [[Ansys Fluent User's Guide]]：本页出处章。
