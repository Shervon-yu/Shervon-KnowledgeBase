---
type: concept
title: Fluent Web界面-启动连接与远程访问
question: 在 Fluent 2024 R2 中要用远程浏览器访问一个正在运行或批处理启动的 Fluent 会话，应选哪种启动方式、命令行选项和端口设置？连接时 token 与 Port Span 如何工作？
description: 依据用户指南 §47.1–§47.2：Web 界面限定功能范围与 Pro 许可、桌面/Web 不同步与求解中禁令、浏览器/图形支持、三种启动方式与 -ws* 选项、Port Span 端口探测、Home 页 token 连接及不得泄露 token。
aliases: [Fluent Web Interface, Fluent Web Server, Fluent web session, Specify Web Server Details, Fluent -ws-port]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.1
    lines: "#L126778-#L126869"
  - book: Ansys Fluent User's Guide
    section: §47.2
    lines: "#L126870-#L126967"
related:
  - "[[Fluent Web界面-界面控件与操作速查]]"
  - "[[Fluent Web界面-结果后处理与报告]]"
  - "[[Fluent Web界面-Port Span端口探测规则]]"
  - "[[Fluent Web界面-桌面与Web不同步及求解中禁令]]"
  - "[[Fluent Job Service-部署与HTTPS证书]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent Web界面-支持许可边界与功能范围]]"
  - "[[Fluent Web界面-浏览器环境与显示限制]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-启动连接与远程访问

> 覆盖：《Ansys Fluent User's Guide》§47.1 Overview（`#L126778-#L126869`）与 §47.2 Getting Started（`#L126870-#L126967`）。

## 选择任务与约束

**目标**：让远程浏览器周期性查看长时仿真进度、监控与后处理，并对会话做有限控制（§47.1，`#L126778-#L126869`）。

**硬约束**：

- 能力仅限 **Pro 许可**覆盖的功能（可压缩/不可压缩、稳态/瞬态、单相、湍流、非反应流动与传热），界面只显示受支持项（`#L126826`）。
- Web 界面与桌面 Fluent 会话的改动**不自动同步**：对方需关闭并重新打开对应面板/对话框/任务页才可见（`#L126818-#L126822`）。
- 求解推进中**禁止**：读写 case/data、启动另一计算、改模型设置、改求解/初始化设置（`#L126830-#L126840`）。
- 先启动 Fluent 会话并打开 case/data；即使批处理无界面启动（`-g`/`-gu`）仍可经 Web 访问（`#L126878-#L126880`）。

## 候选启动方式 × 适用场景

| 候选 | 操作 | 适用/备注 |
|:---|:---|:---|
| File 菜单（交互会话） | `File → Applications → Web Server → Start…`，填写 Specify Web Server Details | 已在 GUI 会话内打开 case；`Print Web Server Info` 打印详情到控制台，`Stop` 停止 Web Server |
| Fluent Launcher | General 标签启用 **Start Web Server** | 启动 Fluent 同时开 Web 服务 |
| 命令行默认设置 | `fluent … -ws` | 默认 Web 设置 |
| 命令行指定会话名 | `-ws=<x>` | 会话名用于区分多个 Web 会话 |
| 命令行指定端口 | `-ws-port=<x>`、`-ws-portspan=<x>` | 端口与回退范围，见 [[Fluent Web界面-Port Span端口探测规则]] |
| 注册 Job Service | `-ws-js-url=<x>` | 指定 Web Server 注册到的 Job Service URL（部署见 [[Fluent Job Service-部署与HTTPS证书]]） |

原文 §47.2 末还列“在 Console 窗口输入…”一种，但命令文本 OCR 缺失，待核，不补写。

## 推荐分支与验证

- **单机交互调试**：推荐 File 菜单→Start… 或 Launcher Start Web Server，最直接；启动后 `File → Applications → Web Server → Print Web Server Info` 核对 Session Name、Token、Port、Port Span、Job Service URL（§47.2.1）。
- **批处理/远程集群**：用 `fluent … -ws`（或 `-ws=<name> -ws-port=<port> -ws-portspan=<n> [-ws-js-url=<url>]`）与作业一起启动；无 Job Service 时用 token 在 Home 页连接；有 Job Service 时通过其网页发现 server URL。
- **连接验证**：浏览器打开 Web 界面→Home 页输入 token→列出使用同一 token 的可用会话→点击会话名进入（§47.2.2，`#L126962-#L126964`）。安全要求：不得把 token 或网络路径分享给任何人。
- 需要 Python 交互需 Enterprise/Premium；`Show all available settings (beta)` 需 Enterprise；否则在选定 Pro 会话时不要期待这些入口。浏览器用近期 Chrome/Firefox/Edge，支持 Windows 10/11 与 Linux；`-g` 下 pathlines 不可用（§47.1.1–47.1.2）。

## 注意

- 同一台机器访问可设 `FLUENT_WEBSERVER_DISABLE_GRAPHICS_COMPRESSION=1` 关闭图形压缩（原文环境变量名换行断字，待核）以改善渲染；Firefox 滑块会拖动整个面板；大网格性能取决于内存与浏览器。
- 环境变量、端口跨度细节与停止语义见各 P-01 页；Web 后处理/报告见 [[Fluent Web界面-结果后处理与报告]]。

## 相关

- [[Fluent Web界面-界面控件与操作速查]]：登录后的界面与操作。
- [[Fluent Web界面-结果后处理与报告]]：surfaces、图形对象、plots、reports。
- [[Fluent Web界面-Port Span端口探测规则]]：Port Span 0/1/2 的含义。
- [[Fluent Web界面-桌面与Web不同步及求解中禁令]]：同步与操作禁令。
- [[Fluent Job Service-部署与HTTPS证书]]：Job Service 与 HTTPS。
- [[Fluent启动命令行关键选项与默认值]]：`-g`/`-gu`/`-ws*` 等。
- [[Ansys Fluent User's Guide]]：本页出处章。
