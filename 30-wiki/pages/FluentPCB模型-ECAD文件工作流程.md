---
type: howto
title: FluentPCB模型-ECAD文件工作流程
question: 用 ECAD 文件走 Fluent PCB 模型时，PCB Model 对话框里 Zone Selection、ECAD Files、Powermap 文件、Resolution（按数量或按尺寸）、Orientation、设为 PCB Zone 与自动生成流程各如何操作，TUI 入口是什么？
description: 依据 §16.6.1、§16.6.1.1，入口 Physics→Model Specific→PCB Model...，选 ECAD File；Zone Selection 列出全部 solid cell zone（非 PCB zone），选要赋 PCB 设置者；Load File... 读 .aedb/edb.def（不同 cell zone 可读不同 ECAD 文件，可复用已载入者）；
aliases: [PCB model ECAD workflow, PCB Model dialog ECAD File, subst material PCB, PCB Model TUI 12]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.6 Introduction
    lines: "#L67725-#L67743"
  - book: Ansys Fluent User's Guide
    section: §16.6.1.1 Using the PCB Model with ECAD File
    lines: "#L67779-#L67855"
  - book: Ansys Fluent User's Guide
    section: §16.6 Thermal Analysis of Printed Circuit Boards
    lines: "#L67725-#L67976"
related:
  - "[[FluentPCB模型-材料subst物性口径与设置保存]]"
  - "[[FluentPCB模型-材料支持与网格平台前提]]"
  - "[[FluentPCB模型-板配置文件工作流程]]"
supersedes: []
updated: 2026-12-31
---

# FluentPCB模型-ECAD文件工作流程

## 背景与入口

- PCB 导热系数因层状结构与各处金属份额差异大而需正交各向异性（X、Y、Z 分量）；功率图由 SIWave DC IR Drop 分析算焦耳热损耗并导出 `.outb`；PCB Model 自动化该流程（`#L67727-#L67731`）。
- 入口：`Physics → Model Specific → PCB Model...`（图 16.89）（`#L67733-#L67735`）。
- 切换 ECAD File 与 Board Configuration File 两种工作流会把所有 PCB zones 与设置**回退**并弹出确认框（`#L67741-#L67743`）。

## 步骤（§16.6.1.1，`#L67779-#L67855`）

1. **Zone Selection**：列出全部 solid cell zone（凡在此列表者即非 PCB zone）；选择要赋 PCB 设置的 zone（`#L67789`）。
2. **Input Files**：点 `Load File...` 读入 ECAD 文件（`.aedb/edb.def`），文件名出现在 ECAD Files 字段；不同 cell zone 可读不同 ECAD 文件；已载入的文件可复用于其它 cell zone（`#L67791`）。
3. **功率图（可选）**：勾 `Include Powermap Distribution`，会多出指定 SIWave Export Files 的字段；需当前工作目录下的 SIWave 导出文件 `.outb`（SIWave 中由 DC IR Drop Results → Export Icepak Power Map 输出的二进制文件）；可多选（`#L67793-#L67795`）。
4. **Resolution**：把 ECAD 文件视作图像取“像素化”的金属份额数据，选 `By Count`（填长度方向 Rows 与宽度方向 Columns 的划分数）或 `By Size`（填每个“像素”尺寸）（`#L67801-#L67805`）。
5. **Orientation**：给 PCB 板的局部朝向；下拉选 `global`（当 PCB 原点在 (0,0,0) 且沿坐标轴）或 `Create New` 新建参考坐标系（`#L67807`）。选中任一 cell zone 后点 Create New，Origin 预填所选 cell zone 的最小节点坐标；若要在该 cell zone 上建原点位于最小节点坐标、沿 X–Y 平面的局部坐标系，可直接 OK（`#L67809`）。点 `Display` 可把所选 zone（PCB 或非 PCB）连同所选参考系显示以确认对齐（`#L67811`）。
6. 点 `>>` 把所选 cell zone 设为 PCB Zone，出现在 PCB Zones 列表；点列表中的 PCB zone 可查看其全部 PCB 设置（`#L67815`）。选 PCB zone 点 `<<` 可撤销其全部 PCB 设置（弹框确认，接受后回到 Cell Zones 列表）（`#L67819`）。
7. 点 `OK`，Fluent 自动执行工作流：生成金属份额与板配置文件 → 求 PCB 导热系数图 → 插值到 CFD 网格（`#L67821`）。Fluent 自动创建新固体材料 `subst`（默认赋给 PCB cell zones，`Setup → Materials → Solid → subst`）（`#L67823-#L67825`）；材料属性自动定义见 [[FluentPCB模型-材料subst物性口径与设置保存]]。此后可初始化并求解（`#L67847`）。

## TUI 入口

- `define/models/addon-module` 输入 `12` 选 PCB Model，再输入 `1` 选 ECAD File 工作流并按提示操作（`#L67853-#L67857`）。

## 相关

- [[FluentPCB模型-材料subst物性口径与设置保存]]
- [[FluentPCB模型-材料支持与网格平台前提]]
- [[FluentPCB模型-板配置文件工作流程]]
