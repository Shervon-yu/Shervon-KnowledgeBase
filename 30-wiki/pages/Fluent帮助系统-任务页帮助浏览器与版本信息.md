---
type: concept
title: Fluent帮助系统-任务页帮助浏览器与版本信息
question: Fluent 2024 R2 的任务页/对话框帮助从哪里打开、指向哪类文档，哪些浏览器受支持，许可证和版本信息在哪里查看？
description: 依据 Fluent 2024 R2 用户指南 §1.6（P-04 查表页），汇总任务页与对话框 Help 按钮、Reference Guide 的组成、Learning and Support 入口、支持浏览器、许可证信息位置及 Version 入口。
aliases: [Fluent Help, Task Page Help, User's Guide, Reference Guide, Learning and Support, Fluent Version]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.6
    lines: "#L31469-#L31514"
related: ["[[Fluent图形界面-主要组件与操作入口速查]]", "[[Fluent偏好设置-作用范围与存储位置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent帮助系统-任务页帮助浏览器与版本信息

> 覆盖：《Ansys Fluent User's Guide》§1.6（#L31469-#L31514）。页型：P-04 查表页。

## 查询对象与口径

查询键为 Help 相关入口或信息项，值为入口位置、返回内容或适用范围；口径为 Fluent 2024 R2 §1.6（含 1.6.1–1.6.4）。

## 键值表

| 键 | 入口/返回内容与限制 | 出处 |
|:---|:---|:---|
| 任务页/对话框帮助 | 点当前 task page 或 dialog box 中的 `Help` 按钮；打开 User's Guide 中逐项说明该页/框功能的节，节内再以超链接指向操作方法与相关信息 | `#L31497` |
| Ansys Help 浏览器 | 推荐最新版 Google Chrome 或 Mozilla Firefox；**不支持** Microsoft Internet Explorer 或 Microsoft Edge | `#L31501` |
| User's Guide 目录 | 进入 User's Guide 内容页用链接定位所需信息 | `#L31471` |
| 其他 Fluent 文档 | 可从帮助系统访问 Theory Guide、Fluent Customization Manual 等 | `#L31471` |
| Reference Guide | 指 User's Guide 最后两章 Task Page Reference Guide 与 Ribbon Reference Guide，逐项描述 task page 与 dialog box | `#L31475` |
| Learning and Support | ribbon 中 Learning and Support 标签提供 tutorials、training courses、videos、documentation 与支持资源 | `#L31489` |
| 许可证使用信息 | 安装由 Ansys License Manager（ANSLIC_ADMIN）管理；所用 license 信息打印到 console；更多见 Licensing Documentation | `#L31505` |
| 版本与发布信息 | 点帮助菜单按钮后选 `Version...`，查看当前运行的 Fluent 版本与发行版 | `#L31509` |

## 未定项

原文未列出各 task page 对应 User's Guide 小节的具体映射表；具体映射以各页 Help 按钮实际跳转为准。

## 相关

- [[Fluent图形界面-主要组件与操作入口速查]]：Task Pages、Ribbon 与 console 的入口和组成。
- [[Fluent偏好设置-作用范围与存储位置]]：帮助文档涉及的偏好设置存储口径。
- [[Ansys Fluent User's Guide]]：§1.6 原文。
