---
type: concept
title: Fluent参数化研究-报告图像滑块与导出交互差异
question: 参数化报告 Image Slider View Settings 的 standard/comparison/both 各是什么？Pan/Probe/Grid/Pin 能否同时启用？HTML 与 PowerPoint/PDF 导出保留哪种交互？
description: 依据用户指南 §46.8.2.3–§46.8.2.4：standard/comparison/both 滑块视图；Pan 与 Probe/Grid 互斥、Probe 不与 Pan 或 Grid 同用，Pin 配合 Probe 留点并报值；XY 对比图可按 DP/输入参数过滤；HTML 导出保留动态交互，PPT/PDF 只给静态快照。
aliases: [Fluent standard slider, Fluent comparison slider, Fluent Parametric Report Pin Probe, Fluent parametric HTML export dynamic]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.8.2.3
    lines: "#L126565-#L126620"
  - book: Ansys Fluent User's Guide
    section: §46.8.2.4
    lines: "#L126611-#L126620"
related:
  - "[[Fluent参数化研究报告-单点与参数化报告]]"
  - "[[Fluent参数化研究-参数化报告条件格式与命名表达式]]"
  - "[[Fluent参数化研究-设计点报告设置须早于更新]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-报告图像滑块与导出交互差异

> 覆盖：《Ansys Fluent User's Guide》§46.8.2.3 Comparing Parametric Results（`#L126565-#L126620`）、§46.8.2.4（`#L126611-#L126620`）。

## 断言一：滑块三种模式

`Image Slider View Settings` 决定结果图（contours、vectors 等）在参数化报告中的呈现（`#L126567`）：

| 取值 | 行为 |
|:---|:---|
| `standard slider` | 单标签内用单滑块逐个设计点查看结果（`#L126569`） |
| `comparison slider` | 单标签内把两个结果并排显示，各自有滑块 |
| `both` | 同时提供以上两种视图 |

## 断言二：Compare 视图工具互斥与 Pin 行为

Comparison 视图工具由复选框控制（`#L126573-#L126597`）：

| 工具 | 行为 | 互斥 |
|:---|:---|:---|
| Pan | 移动图形（配合 Zoom In/Out） | 启用 Pan 时 **Probe、Grid 不可同时启用** |
| Probe | 读取所显示位置的数值 | **不能与 Pan 或 Grid 同时使用** |
| Grid | 在图上加网格线 | 与 Pan/Probe 受上条约束 |
| Pin | 配合 Probe；双击留 pinned marker，并在对比图底部报告该点数值 | 依赖 Probe |

**XY 对比图过滤器**：可显示/隐藏相关 DP 数据，或按输入参数值过滤；已激活过滤器列在绘图区顶部，点其移除按钮可恢复默认/原对比图。

## 断言三：导出格式的交互差异

- **HTML 导出**：保留 XY 对比图的**动态交互结果**。
- **PowerPoint / PDF 导出**：只包含生成时的**静态图快照**（`#L126611`）。

## 适用范围与边界

- 动态交互只在 HTML 导出保留；需要现场筛选/对比应交付 HTML 而非 PPT/PDF。
- 滑块是报告内的结果查看方式；生成/查看/保存入口见 §46.8.2.4 与单点报告页。

## 相关

- [[Fluent参数化研究报告-单点与参数化报告]]：报告总体结构。
- [[Fluent参数化研究-参数化报告条件格式与命名表达式]]：表格条件格式、命名表达式。
- [[Fluent参数化研究-设计点报告设置须早于更新]]：报告时序。
- [[Fluent参数化研究-界面控件与状态]]：对比图创建与监控。
- [[Ansys Fluent User's Guide]]：本页出处章。
