---
type: concept
title: Fluent Web界面-浏览器环境与显示限制
question: Fluent Web 界面支持哪些浏览器与操作系统，有哪些已知显示/交互限制（pathlines、Firefox 滑块、同机压缩开销、报告文件覆盖提示）？
description: 依据用户指南 §47.1.2–§47.1.3：Web 界面支持近期 Chrome/Firefox/Edge 与 Windows 10/11、Linux；-g 模式无 pathlines；Firefox 滑块问题；同机可设 FLUENT_WEBSERVER_DISABLE_GRAPHICS_COMPRESSION=1 关闭图形压缩。
aliases: [Fluent Web browser, Fluent web requirements, Fluent web limitations, FLUENT_WEBSERVER_DISABLE_GRAPHICS_COMPRESSION]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.1.1
    lines: "#L126790-#L126814"
  - book: Ansys Fluent User's Guide
    section: §47.1.2
    lines: "#L126816-#L126869"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent Web界面-桌面与Web不同步及求解中禁令]]"
  - "[[Fluent Web界面-结果后处理与报告]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-浏览器环境与显示限制

> 覆盖：《Ansys Fluent User's Guide》§47.1.1 Requirements（`#L126790-#L126814`）与 §47.1.2 Limitations（`#L126816-#L126869`）。

## 支持环境

| 项 | 要求 |
|:---|:---|
| 浏览器 | 近期版本的 Chrome、Firefox、Edge |
| 操作系统 | Windows 10、Windows 11、Linux |
| 启动模式 | 批处理无界面 `-g`/`-gu` 会话仍可 Web 访问，但 `-g` 无 graphics 时 **pathlines 不可用**（无图形无法渲染） |
| 大网格 | 性能取决于内存分配与浏览器；图形密集仿真可提高浏览器自定义图形性能 |
| 鼠标交互 | Web 界面忙于处理请求时，鼠标交互可能受限 |

## 已知限制与规避

- **报告定义写文件覆盖提示**：Web 会话可能一开始不提示将覆盖既有文件；再次在 File Name 框按 Enter 后，将允许选择追加（append）或覆盖（overwrite）。
- **Firefox 滑块**：点击/拖动滑块控件会选中并拖动整个面板；可用其他受支持浏览器或谨慎操作。
- **同机图形压缩开销**：REST 与 WebSocket 响应使用 gzip；服务端与客户端同机时压缩/解压增加渲染时间。设环境变量 `FLUENT_WEBSERVER_DISABLE_GRAPHICS_COMPRESSION=1` 可关闭图形数据传输压缩，改善本地环境渲染（原文变量名在换行处断字作 `FLUENT_WEBSERV-ER_…`，按完整名记录，OCR 待核）。
- **求解中限制**与桌面/Web 同步规则见 [[Fluent Web界面-桌面与Web不同步及求解中禁令]]。

## 未定项

- 原文环境变量断字按完整名 `FLUENT_WEBSERVER_DISABLE_GRAPHICS_COMPRESSION` 记录，标 OCR 待核；其余浏览器版本未给出具体最低版本号。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：启动与连接。
- [[Fluent Web界面-桌面与Web不同步及求解中禁令]]：同步与求解中禁令。
- [[Fluent Web界面-结果后处理与报告]]：pathlines 等结果功能。
- [[Ansys Fluent User's Guide]]：本页出处章。
