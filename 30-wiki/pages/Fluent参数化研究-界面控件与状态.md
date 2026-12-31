---
type: concept
title: Fluent参数化研究-界面控件与状态
question: Fluent 参数化研究的状态列可取哪些值？更新期间哪些界面操作被禁用？如何刷新/统计状态、查看单点监控残差并创建参数化对比图？
description: "依据用户指南 §46.7：速查设计点状态（Needs Update…Updated: Converged/Not Converged、Failed、Interrupted）、更新/排队时 Duplicate 与顺序/并行切换禁用、Refresh/Show Summary、Show 监控残差、Iterations to Plot/Store 调够大、Comparison Plot 与右键自定义。"
aliases: ["Fluent design point status", "Fluent Show Summary parametric", "Fluent Update Status", "Fluent Compare Plots", "Fluent Parametric Plots"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.7
    lines: "#L126088-#L126318"
related:
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Fluent参数化研究-更新方式与并行更新]]"
  - "[[Fluent参数化研究-偏好默认值与刷新间隔]]"
  - "[[Fluent残差定义与收敛判据]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-界面控件与状态

> 覆盖：《Ansys Fluent User's Guide》§46.7 Monitoring and Viewing Status（`#L126088-#L126318`）。

## 查询对象与口径

- **更新状态查看**：设计点表 `Status` 列；Parametric Ribbon → **Update Status**（§46.7）。`Show Summary…` 打开 `Count of Design Points Based on Status` 按状态计数。
- 状态值（`#L126088-#L126318`）：

| 状态 | 含义 |
|:---|:---|
| `Needs Update` | 输入值或设置已变，需更新 |
| `Do Not Update` | 批量更新时跳过该点 |
| `Queued in Fluent` | 在 Fluent 本机排队等待 |
| `Queued in Cluster` | 已提交集群队列等待 |
| `Updating…` | 正在更新 |
| `Updated` | 已更新（未带收敛限定的通用状态） |
| `Updated: Converged` | 已更新且求解收敛 |
| `Updated: Not Converged` | 已更新但未收敛 |
| `Failed` | 更新失败（含 optiSLang 中途停止后残留的失败标记） |
| `Interrupted` | 被中断，可再次更新 |

`Refresh Status`（Ribbon 或右键）向后台取最新状态。分布式并行更新须开启偏好 `Auto Refresh of Design Point Status`；间隔见 [[Fluent参数化研究-偏好默认值与刷新间隔]]。

## 控件与条目速查表

### 1. 更新/排队期间的禁用项

当**任一**设计点处于 `Updating…`、`Queued in Fluent` 或 `Queued in Cluster` 时（`#L126088-#L126318`）：

| 位置 | 被禁用项 |
|:---|:---|
| Ribbon → Study | `Duplicate` |
| Update Options | `Sequential` / `Concurrent` 单选按钮 |
| Parametric Study Tree View 右键 | `Set As Current`、`Duplicate` |
| TUI | 对应等价命令 |

### 2. 单点监控与残差

右键设计点 → **Show** → `Transcript`、`Monitor plots`、`Residual plots` 或 `All of above`，打开对应标签页（`#L126088-#L126318`）。

**残差完整可见的前提**：Residual Monitors 的 `Iterations to Plot` 和 `Iterations to Store` 必须设为当前设置下可能的最大迭代数（每时间步最大迭代数 × 时间步数）。默认值过小会使长计算后段残差曲线被截断，不能据此判断收敛（`#L126088-#L126318`）。

### 3. 参数化对比图（§46.7.2）

创建入口（任选）：双击 Outline 的 **Plots** 节点；Parametric Ribbon → **Comparison Plot** → `Create New`；或右键 Outline 的 Plots 节点 → `New…`。`Parametric Plots` 对话框：Name（图对象名/标题）、X Axis 与 Y Axis 从本研究**输入参数或输出参数**中选择 → `Create`；图对象加入 Outline 的 Plots 树并显示在指定图形窗口。

### 4. 图形/图表右键自定义（§46.7.3）

对设计点监控图/残差图右键，可改：

| 类别 | 可改项 |
|:---|:---|
| 坐标轴 | X/Y 轴变量；线性/对数刻度；范围；网格线数；标签格式；添加变量 |
| 数据 | 把文件加入数据集；添加曲线；更改曲线类型（线/点等） |
| 样式 | 曲线颜色；图标题 |

参数化对比图的 X/Y 轴在创建时选定；要换变量可重新创建或编辑图对象（以界面可用项为准）。

## 未定项

- 原文未列出对比图右键全部菜单项；仅列上述坐标轴/数据/样式类别。

## 相关

- [[Fluent参数化研究-设计点表与CSV导入导出]]：表列、右键菜单与 CSV。
- [[Fluent参数化研究-更新方式与并行更新]]：Queued/Updating 的触发与停止。
- [[Fluent参数化研究-偏好默认值与刷新间隔]]：自动刷新开关与间隔。
- [[Fluent残差定义与收敛判据]]：收敛判据。
- [[Fluent后处理报告与图形对象已知限制]]：图形对象限制。
- [[Ansys Fluent User's Guide]]：本页出处章。
