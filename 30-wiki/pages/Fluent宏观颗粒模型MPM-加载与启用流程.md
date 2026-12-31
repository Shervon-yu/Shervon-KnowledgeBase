---
type: concept
title: Fluent宏观颗粒模型MPM-加载与启用流程
question: Fluent 如何加载 MPM add-on，加载后启用入口与自动加载的库是什么？
description: 加载 MPM add-on 的 TUI 与菜单两条途径、模块编号、加载后自动载入的 Scheme/UDF 库及默认启用状态。
aliases: ["MPM加载", "MPM add-on"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.2
    lines: "#L84312-#L84339"
related: ["[[Fluent宏观颗粒模型MPM-适用条件与限制]]", "[[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]", "[[Fluent宏观颗粒模型MPM-曳力模型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-加载与启用流程

> 覆盖：《Ansys Fluent User's Guide》§25.2（#L84312-#L84339）。页型：P-02 操作流程页。

## 目标与前提
已进入含 MPM 的求解会话，准备加载 add-on 模块。

## 有序步骤
原文给出 TUI 与图形界面两条加载路径。

### 加载与启用（§25.2）

- MPM 随 Ansys Fluent 标准安装放在 `addons/mpm` 目录；只有在已设置或读入有效 Fluent case 文件后才能加载（`#L84314`）。
- 方式一（ribbon）：Physics 标签 → Models 组 → More → Macroscopic Particle Model...（`#L84324`）；方式二（TUI）：控制台列出 add-on 模块后输入模块编号 **10**（`#L84334`）。
- 加载时自动载入含图形与文本界面的 Scheme 库和含 MPM UDF 的 UDF 库，控制台会报告该过程；加载后 Macroscopic Particles 模型出现在 Models 树下、UDF 库出现在 UDF Library Manager，默认该模型为启用状态（`#L84336`）。

## 完成判据与注意
加载后应出现 MPM 模型与面板，且默认启用。

## 相关
- [[Fluent宏观颗粒模型MPM-适用条件与限制]]
- [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]
- [[Fluent宏观颗粒模型MPM-曳力模型选择]]
- [[Ansys Fluent User's Guide]]
