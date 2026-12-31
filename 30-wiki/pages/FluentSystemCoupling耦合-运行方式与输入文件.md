---
type: concept
title: FluentSystemCoupling耦合-运行方式与输入文件
question: Fluent 作为 System Coupling 参与方时如何在 GUI/CLI 与 Workbench 两种方式下运行，.scp 文件及 Fluent Input 的 Journal 文件如何生成？
description: 依据用户指南 §49.2–§49.3，给出 GUI/CLI 路线（Write SCP、Auto-write SCP、GenerateInputFile）与 Workbench 路线（连接 Setup、更新 SC Solution 单元、Export System Coupling Setup）的步骤与注意。
aliases: [System Coupling run, Write SCP File, GenerateInputFile, Workbench System Coupling]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.2–§49.3
    lines: "#L133098-#L133224"
related: ["[[FluentSystemCoupling耦合-Fluent Input输入选项选型]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]", "[[FluentSystemCoupling耦合-在SC界面作为参与方运行流程]]", "[[FluentSystemCoupling耦合-许可口径]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-运行方式与输入文件

> 覆盖：《Ansys Fluent User's Guide》§49.2 Performing System Coupling in GUI or CLI、§49.3 Performing System Coupling in Ansys Workbench（`#L133098-#L133224`）。

## 目标与前提

在参与方 UI 里设物理，在 System Coupling（SC）界面启动耦合服务、加载参与方、设耦合分析值并自动启动参与方；或在 Workbench 连接后运行（`#L133098-#L133224`）。SC GUI/CLI 方式需 Fluent 写出 `.scp` 参与方设置文件；Workbench 方式不必手工生成（`#L133100-#L133110`）。

## 路线 A：GUI/CLI

1. 写 `.scp`：File → Export → System Coupling... → **Write SCP File...**，输入名称 OK（可在任何时刻写，即使尚未设任何 SC 信息）（`#L133112-#L133130`）。
2. 或用 **Auto-write SCP File...** 勾选 “Auto-write SCP File with Case File” → 每次写 case 时同步写 `.scp`（含全部可用面与体信息）。
3. 2020 R1 起可用元素数据映射面守恒量（表面力、热流率、体积热流率）提高映射精度；旧 `.scp` 建议重新生成（`#L133116-#L133122`）。
4. 定制输入：SC 的 participant → Execution Control → Fluent Input → Option 选 Initial Case File / Initial Case and Data File / Journal File；后两者可自订输入或改写脚本；Journal File 由专家使用（`#L133124-#L133166`）。
5. 若 Option 非 Journal File，可用 GenerateInputFile() 生成 Fluent journal 脚本并设为 Journal File，之后再编辑（`#L133168-#L133181`）。
6. 在 SC GUI/CLI 中加载参与者并运行；Fluent 受 SC 控制逐步推进（`#L133098-#L133110`）。

## 路线 B：Workbench

1. 把 Fluent 的 Setup 单元连接到 System Coupling 组件系统的 Setup 单元，告诉 SC Fluent 作为协同仿真参与方；大多数耦合设置改在 SC 的 Setup UI 完成（`#L133183-#L133200`）。
2. 运行：更新 **System Coupling 系统的 Solution 单元**（不是 Fluent 系统的 Solution）（`#L133200-#L133210`）。
3. 在工作台外运行：右键 System Coupling Setup 单元 → Export System Coupling Setup，导出输入文件（.cas、.dat、.scp）后到 SC GUI/CLI 运行（`#L133202-#L133224`）。

## 完成判据与注意

- Workbench：把 Fluent 改动传到下游 SC 系统须保存工程/与 Workbench 同步/关闭 Fluent；否则分析可能运行但末尾报 “Update of the Solution component in System Coupling failed...” 状态错误（`#L133206-#L133224`）。
- Fluent Input 各选项语义与选择见 [[FluentSystemCoupling耦合-Fluent Input输入选项选型]]。

## 相关

- [[FluentSystemCoupling耦合-Fluent Input输入选项选型]]：三种输入选项对照。
- [[FluentSystemCoupling耦合-支持能力与限制]]：参与前的能力边界。
- [[FluentSystemCoupling耦合-Fluent侧设置要点]]：运行前 Fluent 侧须开的设置。
