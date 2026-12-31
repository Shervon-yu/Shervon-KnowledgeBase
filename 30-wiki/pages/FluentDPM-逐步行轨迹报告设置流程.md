---
type: concept
title: FluentDPM-逐步行轨迹报告设置流程
question: 如何在 Fluent 中为稳态算例生成颗粒轨迹的逐步（Step by Step）文字报告：在哪选 Report Type 与 Report to、Significant Figures 起什么作用、Reporting Variables 对话框可增删哪些量、Color by 变量为何能进报告、Coarsen 有何影响？
description: 依据 Fluent 2024 R2 用户指南 §24.9.4（P-02 操作流程页）：Step by Step 仅稳态可用；在 Particle Tracks 对话框选 Report Type=Step by Step，Report to 选 File（Track 变 Write...）或 Console；填 Significant Figures；
aliases: [Step by Step report, Reporting Variables dialog, Significant Figures, step-by-step trajectory report, Add Color by]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83244-#L83296"
related: ["[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-非稳态当前颗粒位置报告与样本格式]]", "[[FluentDPM-轨迹绘图选项与样式速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-逐步行轨迹报告设置流程

> 覆盖：《Ansys Fluent User's Guide》§24.9.4（#L83244-#L83296）。页型：P-02 操作流程页。

## 目标与前提

目标：获得颗粒轨迹的逐步（step-by-step）文字报告，逐点查看颗粒位置、速度、温度或粒径等随轨迹的变化（`#L83246`）。前提：完成 §24.9.1 显示轨迹的前两步（选注射、设跟踪参数）；建议一次只追踪一条颗粒流（Track Single Particle Stream）（`#L83250`）。适用性：**Step by Step 仅适用于稳态算例**；瞬态见 [[FluentDPM-非稳态当前颗粒位置报告与样本格式]]（`#L83254-#L83256`）。

## 有序步骤

1. 在 Particle Tracks 对话框按 §24.9.1 选注射与跟踪参数，必要时用 **Track Single Particle Stream**（`#L83250`）。
2. **Report Type 选 Step by Step**（`#L83252`）。
3. **Report to 选 File**，此时 Track 按钮变 **Write...**（`#L83258`）；也可选 Console。
4. **Significant Figures** 填报告使用的有效数字位数（`#L83260`）。
5. 点击 **Reporting Variables...** 打开 Reporting Variables 对话框（图 24.68 为整页图，md 未带独立文件名，不引；`#L83262-#L83270`），修改报告变量：

| 按钮 | 作用 | 锚点 |
|:--|:--|:--|
| Remove | 从 Variables in Report 列表移除所选变量 | `#L83272` |
| Default Variables | 恢复默认变量列表 | `#L83274` |
| Add Variable | 把选择加入报告 | `#L83276` |
| Add Color by | 把 Color by 变量加入 Variables in Report；**这是把 cell 值或自定义场函数（customized field functions）带入报告的唯一途径** | `#L83278` |

6. 点击 **Write...**，在 Select File 对话框指定逐步报告文件名（`#L83281-#L83284`）。
7. 报告在轨迹绘制前写入文件（`#L83286`）。

## 报告内容与规则

- **默认报告**：沿轨迹在选定时间步列出颗粒的**位置、速度、粒径、温度、密度、质量**；此外还包含 Color by 列表中所选变量（`#L83290`）。
- **Console 形式**：变量名会写为每列表头；报告很长，原文称以该形式使用不太可能有用（`#L83286`、`#L83290`）。
- **改过变量后**：只显示所选变量；**颗粒时间始终报告在第一列**（`#L83292`）。
- **去重规则**：可在 Reporting Variables 里选一个变量同时在 Particle Tracks 的 Color by 里选一个变量，但**每个变量只报告一次**（`#L83282`、`#L83292`）。
- **写文件时的表头**：文件开头用表列出全部所选变量及对应单位（`#L83294`）。
- **Coarsen 影响**：Coarsen 选项会影响逐步报告（`#L83296`）。

## 相关

- [[FluentDPM-轨迹绘图选项与样式速查]]：Particle Tracks 对话框、Coarsen 定义。
- [[FluentDPM-非稳态当前颗粒位置报告与样本格式]]：非稳态的 Current Position 报告。
- [[FluentDPM-颗粒变量-通用与传热传质查表]]：可用于报告的颗粒变量名。
