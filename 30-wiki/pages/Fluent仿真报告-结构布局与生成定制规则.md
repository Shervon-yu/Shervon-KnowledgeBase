---
type: concept
title: Fluent仿真报告-结构布局与生成定制规则
question: Fluent 仿真报告由哪些段组成、哪些节点可重排或不可改，生成后如何查看保存导出，图像/布局/模板与 User Data 怎样定制？
description: 依据 Fluent 2024 R2 §45.2–§45.8，说明 Header 必居最前、container 节点内容不可改、Report Sections 拖放重排、默认 tabs 与 columns=1、首次生成启动 report server、保留 FluentReportServer 可免重生成、导出 PDF/HTML/PowerPoint、*.fsrt 模板及 User Data 加图。
aliases: [Simulation Report sections, Report Outline, FluentReportServer, fsrt模板, Simulation Reports TUI]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §45.2–§45.8
    lines: "#L124422-#L125039"
related: ["[[Fluent仿真报告-多会话服务器风险与已知限制]]", "[[Fluent Web界面-结果后处理与报告]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent仿真报告-结构布局与生成定制规则

> 覆盖：《Ansys Fluent User's Guide》§45.2–§45.8（#L124422-#L125039）

## 一、报告结构与组织规则

- Header 默认含 Analyst name、Date；可选 Company name、Logo image file、URL、Phone、Fax、Address、Description（#L124422-#L124440）。
- 可含：System Information；Geometry and Mesh（Mesh Quality、Orthogonal Quality）；Simulation Setup（Solver Settings、Physics：Models、Material Properties、Cell Zone Conditions、Boundary Conditions）；Run Information；Solution Status；Named Expressions；Report Definitions；Plots（Residuals、Report Plots）；可选图形 Mesh、Contours、Vectors、Pathlines、LICs、XY Plots、FFT、Scenes、Animations、Histograms、custom views；User Data（#L124440-#L124475）。
- `Report Settings` 全局项：Visibility 用 checkbox include/exclude；Layout Settings 对所有 graphics results 生效；Image Settings 控默认视图方向/分辨率；`Use Dark Theme` 使报告与 plots 深色背景白字，已捕获的 graphics images 保持原样；Fluent 用 Dark theme 时默认启用（#L124475-#L124500）。
- **组织约束**：拖放 Report Sections 节点可重排顺序/内容；拖到节点上通常成为其最后一个子节点；节点间显示 line 表示可插入（#L124475-#L124500）。
- **Header 必须始终在报告最前/树顶**；专门 container 节点（其子节点为各自容器内 tabs，如 Contours、Vectors）内容不可改，不能增删或移出（#L124475-#L124500）。

## 二、生成、查看、保存与导出

1. `Generate` 在 Simulation Reports task page 底部；首次可能较慢（启动 Fluent report server 并初始化）；有进度条，可点右侧 `Stop` 停止（#L124500-#L124525）。
2. 生成后出现在 graphics window 旁的独立 tab，或 task page 选报告点 `View`；报告设置随 case 保存（#L124526-#L124545）。
3. 只要工作目录的 `FluentReportServer` 文件夹未移动/删除，重读曾生成报告的 case 可点 `View` 而不必重新生成；超链接 TOC 可跳转（#L124526-#L124545）。
4. 导出：可 `Export` 为 PDF 或 standalone HTML，也可导 PowerPoint（提供默认 Ansys PowerPoint template）；默认存工作目录也可指定任意位置（#L124936-#L124960）。
5. Linux 导 PDF 需支持 X11 的环境（X11 server 并配置显示认证等）（#L124936-#L124960）。
6. 选项：`Delete Report` 删除生成报告及关联 images/files；`Duplicate Report Settings` 复制报告与自定义设置到 Outline，副本名为原名末尾追加 `"1"`；`Current Report` 下拉可回看旧报告与副本；`Reset to Default Settings` 恢复默认（#L124936-#L124960）。

## 三、图像、布局、模板与额外图形

| 定制项 | 规则 |
|---|---|
| Image Settings | 默认 `Object State View`（对应 view 最近保存状态）；适用所有 graphics results；X/Y Resolution 控制捕获分辨率，默认同 Save Picture 对话框；`Capture Current Resolution` 取当前 graphics window 分辨率；`Save Hardcopy` 另存独立图像到工作文件夹（#L124958-#L124990） |
| Layout | 默认 tabs（同类型多图分开 tab）；可选 columns 表格排布，`Number of Columns` 默认 1 可改；可 per category 或全局（#L124980-#L125000） |
| Templates | 自定义 report 配置可存为 `*.fsrt` 文件；task page 上部 icons 载入/保存；录制 journal 涉及 simulation report 设置/生成时用本机存储 report templates 跟踪报告设置（#L124990-#L125020） |
| 额外图形 | 外部图像：Image Path + Image Name + Add Image；仿真图形：图形窗设好 view → 右键 `Add to Report` 捕获 → 新图像出现在 User Data → 点 Generate 重新生成（#L124990-#L125020） |
| 默认包含 | 所有 report sections 默认 include；取消勾选后 Generate 仅含所选段（#L125020-#L125033） |

- 各段查看：System Information 自动列 application/settings/version/source revision/build time/CPU/OS；Geometry and Mesh 默认 Mesh Quality 表（region names、volume fill type、min ortho quality、max aspect ratio）+ Orthogonal Quality 图；Simulation Setup 默认勾 `Show Only Modified Settings`（仅显示修改自默认者）；BC 与 Named Expressions 相互超链接；Run Information 列机器数/核数/case read/data read/虚拟与峰值内存/每百万 cell 内存，可选 Include License Usage；Plots 支持 Download Plot as PNG、Zoom、Pan、Autoscale、Reset axes；AVZ 动画在报告中用静态 proxy image，悬停可播放（#L124545-#L124935）。
- **TUI**：`/report/simulation-reports/` 菜单提供 simulation report 相关命令（详见 report/）（#L125034-#L125039）。

## 适用范围与边界

- 报告引用的是已保存 case/data 的内容；部分 graphics 设置（轴范围、缩放）可交互调整，但 container 结构与 Header 位置不可改。
- 多会话共享 report server 的关闭风险见 `[[Fluent仿真报告-多会话服务器风险与已知限制]]`。

## 相关

- [[Fluent仿真报告-多会话服务器风险与已知限制]]
- [[Fluent Web界面-结果后处理与报告]]
- [[Ansys Fluent User's Guide]]
