---
type: concept
title: FluentPCB模型-材料支持与网格平台前提
question: Fluent PCB 模型对 ECAD 中的导体/介质材料、PCB 区网格类型、ECAD+MCAD 接口以及运行平台有哪些支持与限制？
description: 依据 §16.6.1 与 §16.6.4，ECAD 文件 .aedb/edb.def 中导体层当前仅支持 Cu-Pure 与 copper，介质层当前仅支持 FR-4、FR4_epoxy 与 air；被指定为 PCB 的 zone 必须用 Fluent Meshing 的 Multizone 架构划成纯六面体，周围流体域可为多面体或四面体，
aliases: [PCB model limitations, .aedb edb.def materials, PCB multizone hex requirement]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.6.1 PCB Model Workflow with ECAD File
    lines: "#L67759-#L67777"
  - book: Ansys Fluent User's Guide
    section: §16.6.4 Limitations for the PCB Model
    lines: "#L67969-#L67973"
related:
  - "[[FluentPCB模型-ECAD文件工作流程]]"
  - "[[FluentPCB模型-板配置文件工作流程]]"
  - "[[FluentPCB模型-材料subst物性口径与设置保存]]"
supersedes: []
updated: 2026-12-31
---

# FluentPCB模型-材料支持与网格平台前提

## 1. ECAD 文件与支持材料（`#L67759-#L67765`）

- 用 ECAD 文件计算正交各向异性导热系数时须有电子 CAD 网格文件 `.aedb/edb.def`（在 ANSYS SIWave 或 ANSYS Electronics Desktop 中生成的金属层/介质层 ECAD 文件）（`#L67761`）。
- 当前 `.aedb` 中**导体层**支持材料：`Cu-Pure`、`copper`；**介质层**支持材料：`FR-4`、`FR4_epoxy`、`air`（`#L67765`）。
- 要算功率分布图（power distribution map）还需 SIWave 导出文件 `.outb`（`#L67767-#L67769`）。

## 2. 网格前提（`#L67771-#L67777`）

- 被指定为 PCB 的 zone 必须用 Fluent Meshing 的 **Multizone** 网格架构划网格（`#L67773`）。
- Multizone 只生成 hex 单元；周围流体域可由 poly 或 tet 网格组成；划分完成后 PCB 区的 hex 与周围 poly/tet 之间为非协调界面；随后切换到 Solution Mode 继续 PCB 工作流（`#L67773`）。
- 若同时读入 ECAD 网格与 MCAD（机械）网格，须在两套独立网格 zone 之间创建合适的 interface（`#L67777`）。

## 3. 运行平台限制（`#L67969-#L67973`）

- PCB 模型不支持 Windows/Linux 混合平台（`#L67973`）。

## 相关

- [[FluentPCB模型-ECAD文件工作流程]]
- [[FluentPCB模型-板配置文件工作流程]]
- [[FluentPCB模型-材料subst物性口径与设置保存]]
