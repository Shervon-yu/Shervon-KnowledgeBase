---
type: concept
title: Fluent仿真报告-多会话服务器风险与已知限制
question: Fluent 仿真报告在多会话共享同一工作目录时有什么服务器关闭风险，Linux 与导出 PowerPoint 有哪些已知限制？
description: 依据 Fluent 2024 R2 用户指南 §45.1，说明同目录多 session 共享 report server 时首个启动服务器的 session 关闭会停服，可能致第二会话报错或报告数据损坏；并列出 Linux H264 插件/图形加速、旧 QtWebEngine 残留、字体大小不生效、BC 不显示 species mass fractions、PowerPoint 长表不自动分页。
aliases: [Simulation Reports限制, Fluent report server, 报告服务器关闭, 报告H264, QtWebEngine]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §45.1
    lines: "#L124360-#L124421"
related: ["[[Fluent仿真报告-结构布局与生成定制规则]]", "[[Fluent并行架构-主机与计算节点职责及扩展性边界]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent仿真报告-多会话服务器风险与已知限制

> 覆盖：《Ansys Fluent User's Guide》§45.1 Overview of Simulation Reports（#L124360-#L124421）

## 定义与入口

- Fluent simulation reports 把设置与结果编译成可分享的 HTML、PDF 或 PowerPoint 报告，可自定义并导出（#L124360-#L124385）。
- 需已保存 case/data 的完整仿真；从 Outline View 的 `Simulation Reports → Report Outline` 打开报告大纲（#L124385-#L124421）。
- Generate Options：Current Report 选已有报告；Report Name 生成后仍可改；Report Address 给出可分享 URL；Report Sections 可填各段说明；可改单节设置后反复 Generate（#L124395-#L124421）。

## 多会话服务器风险（关键判据）

- 同一工作目录下多个 Fluent sessions 访问同一个 **active report server**（#L124395-#L124421）。
- 若 ≥2 个 session 连到同一报告服务器，**第一个启动该服务器的 session 关闭时，服务器随之关闭**（#L124395-#L124421）。
- 第二个 session 后续需要时会尝试自动重启；但若关闭时服务器正被第二个 session 使用，可能**报错或造成报告数据损坏**（#L124395-#L124421）。
- 实践含义：不要在一个 session 生成报告后直接退出，而另一 session 仍在同目录继续生成/更新同一报告。

## 其他已知限制

| 平台/场景 | 限制与处理 |
|---|---|
| Linux HTML 动画 | 浏览器不支持 H264 MP4 时需安装相应插件（#L124395-#L124421） |
| Linux 报告生成 | 必须有图形加速（如 OpenGL2 driver with accelerated graphics）（#L124395-#L124421） |
| Linux 旧残留 | 旧版本留下的 `.local/share/fluent/QtWebEngine` 中间文件可致失败；删除旧本地文件可恢复（#L124395-#L124421） |
| 报告动画文件 | 为报告创建的 animations/AVZ 文件不在 Fluent 界面显示（#L124395-#L124421） |
| 字体 | Preferences 的 Application Font Size 不适用于 simulation reports（#L124395-#L124421） |
| 边界条件内容 | 报告不显示 boundary conditions 的 species mass fractions（#L124395-#L124421） |
| PowerPoint 导出 | named expression tables（长表）不会自动跨多页分割（#L124395-#L124421） |

## 适用范围与边界

- 以上为 Fluent 2024 R2 原文限制；Linux 图形环境依赖不等于 Windows 同样需要手动配置。
- 报告内容是仿真当前状态快照，生成后源 case 改变需重新生成而非自动更新。

## 相关

- [[Fluent仿真报告-结构布局与生成定制规则]]
- [[Fluent并行架构-主机与计算节点职责及扩展性边界]]
- [[Ansys Fluent User's Guide]]
