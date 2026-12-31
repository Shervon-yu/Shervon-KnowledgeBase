---
type: concept
title: Fluent边界区CSV导出流程
question: Fluent 中如何把一个或多个边界 zone 的表面网格导出为 CSV 文件，导出选项和后续用途是什么？
description: 依据 Fluent 2024 R2 用户指南 §7.1.6，给出右键 Export CSV、选择 zones、是否附加全局节点编号、填写导出文件名的步骤，以及可通过 TUI /define/turbo-model/export-boundary-mesh 导出并在 CFX/System Coupling 中复用的说明。
aliases: [Export Mesh Zones CSV, Fluent export boundary mesh, 边界网格导出CSV]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.1.6
    lines: "#L41194-#L41222"
related: ["[[Fluent单元区与边界条件设置流程]]", "[[Fluent边界条件复制流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界区CSV导出流程

> 覆盖：《Ansys Fluent User's Guide》§7.1.6（#L41194-#L41222）

## 目标与前提

把边界 zone 的表面网格写成 CSV 格式文件，供外部工具读取（例如作为 user surface 导入 CFX-Pre/CFD-Post，或作为 System Coupling 的映射网格）（§7.1.6，`#L41194-#L41202`、`#L41214-#L41220`）。

## 有序步骤

1. 在 Outline View 中右键边界 zone，选择 **Export CSV**，打开 **Export Mesh Zones** 对话框（`#L41196-#L41198`）。
2. 选择要导出的 zones（`#L41200`）。
3. 按需勾选 **Add Global Node Number**：会在输出中增加 "Global Node Number" 列，有助于在多个面共享节点时识别同一节点；**做 System Coupling 映射时必须勾选**（`#L41202-#L41206`）。
4. 在 **Export boundary file name** 填入文件名（Fluent 自动补 `.csv` 扩展名）（`#L41208-#L41210`）。
5. 点击 **Export**，文件写到当前工作目录（`#L41212`）。
6. 如用 TUI，可执行 `/define/turbo-model/export-boundary-mesh`（`#L41214`）。

## 完成判据与注意

- 导出的是 surface mesh，不含求解变量；CSV 可读入 CFX-Pre/CFD-Post 作 user surface，或供 System Coupling 做映射（`#L41214-#L41220`）。
- 多个 zone 共享节点时若不勾 Add Global Node Number，外部工具可能把共享节点当不同节点（`#L41202-#L41206`）。

## 相关

- [[Fluent单元区与边界条件设置流程]]
- [[Ansys Fluent User's Guide]]
