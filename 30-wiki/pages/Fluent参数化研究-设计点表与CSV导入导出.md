---
type: concept
title: Fluent参数化研究-设计点表与CSV导入导出
question: Fluent 参数化研究的 Design Point Table 有哪些列、右键操作与 CSV 导入导出规则？
description: 依据用户指南 §46.5–§46.6，速查设计点表列（输入/输出参数、Write Data、Capture Simulation Report Data、Status、Units）、可见列、手加设计点与右键菜单，以及 CSV 导入忽略 Name/Units/Status、列名须与参数名一致、导入后统一 Needs Update 等规则。
aliases: [Design Point Table, Fluent设计点表, Fluent parametric CSV import, Fluent Design Point context menu]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.5
    lines: "#L125180-#L125235"
  - book: Ansys Fluent User's Guide
    section: §46.6 Working With the Design Point Table（主去向：整节；本页正文详述设计点表与 CSV，其余子节见文末「§46.6 全节范围索引」）
    lines: "#L125236-#L126087"
related:
  - "[[Fluent参数化研究-入门流程与功能区]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Fluent参数化研究-更新方式与并行更新]]"
  - "[[Fluent参数化研究-optiSLang自动生成与优化]]"
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Fluent参数化研究-复用已加载Case免读Case的三前提]]"
  - "[[Fluent参数化研究-更新后改动的三分支处理]]"
  - "[[Fluent参数化研究-设计点报告设置须早于更新]]"
  - "[[Fluent输入输出参数-默认命名与删除后不复用规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-设计点表与CSV导入导出

> 覆盖：《Ansys Fluent User's Guide》§46.5 Outline View（`#L125180-#L125235`）、§46.6 Design Point Table 全节（`#L125236-#L126087`；本页详述设计点表与 CSV，其余子节见文末全节范围索引）。

## 查询对象与口径

**Design Point Table**：每行一个设计点；列含输入/输出参数值、是否写解数据、是否捕获报告数据、状态与单位（`#L125236-#L125264`）。

| 列 | 含义 | 默认/备注 |
|:---|:---|:---|
| Name | 设计点标识（Base DP、DP1…） | Base DP 通常为当前点 |
| 输入参数列（I/P） | 各输入参数数值 | 期望数值；非法字符串自动高亮 |
| 输出参数列（O/P） | 各输出参数数值 | 更新后填充 |
| Write Data | 是否保存该设计点数据文件 | 新加点默认不勾选；偏好 `Write Data by Default` 可改默认 |
| Capture Simulation Report Data | 是否在该点捕获仿真报告数据 | 受偏好默认值影响 |
| Status | 进度/完成状态 | 取值见 [[Fluent参数化研究-界面控件与状态]] |
| Units | 参数单位 | 来自 case 参数定义 |

可见列：点设计点表的 **Select Visible Columns** 图标，或右键任一单元格 → `Manage Visible Columns` → `Set Visible Columns`，勾选/取消后 `OK`（§46.6.1）。隐藏列只影响显示，不删参数或数据。

手动加点：Parametric Ribbon → **Design Point** → **Manual** → **Add Design Point**（或表右键）→ 在新增行修改输入参数值（§46.6.3.1）。

## 控件与条目速查表

| 右键操作 | 作用与规则 |
|:---|:---|
| Set As Current | 把该设计点加载到当前会话 |
| Set As Current (No Data) | 所选点没有数据时提示、不能加载 |
| Update Selected Design Point | 更新选中的单个/多个设计点 |
| Delete Design Point | 删除设计点 |
| Duplicate Design Point | **只复制输入参数值**，不复制解数据；只允许**单个**设计点 |
| Clear Data and Edit Values | 移除该点已生成数据，保留输入值可编辑 |
| Show | 打开 Transcript、Monitor plots、Residual plots 等结果窗口 |
| Change Status To | 在 `Needs Update` 与 `Do Not Update` 间切换 |

菜单可用项随设计点状态/当前加载状态变化；更新中的设计点部分操作被禁用（§46.7，见状态页）。

**CSV 导入导出**（Parametric Ribbon → Design Point → Import/Export，§46.6.5）：

| 项目 | 规则 |
|:---|:---|
| 匹配已有设计点 | Fluent 提示**覆盖匹配的设计点**还是**追加** |
| Name 列 | 忽略；名称由 Fluent 管理 |
| Units 列 | 忽略；只导数值；单位与当前 case 不一致时警告 |
| Status | 忽略；导入后所有设计点状态统一为 **Needs Update** |
| 列标题 | 必须与输入参数名**完全一致**；否则该列不被识别；不认识的其他列（除两控制列）被忽略 |
| 缺 Write Data 列 | 采用初值：Write Data 不启用（可被 `Write Data by Default` 改变） |
| 缺 Capture Simulation Report Data 列 | 采用初值：Capture Report Data 启用（受偏好控制） |
| 导出 | 把设计点表**全部列**写入 `.csv`，供外部编辑或留档 |

## §46.6 全节范围索引

本页 `sources` 合并覆盖 §46.6 全节 `#L125236-#L126087`，用于整节检索；正文详述设计点表与 CSV，其余子节按下列索引跳转到对应页面（各页正文再给精确引文）：

| 子节 | 原文行范围（按小节标题划分） | 内容与详述页面 |
|:---|:---|:---|
| §46.6–§46.6.1 | #L125236-#L125310 | 设计点表列与可见列（本页） |
| §46.6.2–§46.6.2.3 | #L125311-#L125506 | 更新设计点：同会话/新会话、本地并发 GPU 更新、当前点与全部点更新（[[Fluent参数化研究-更新方式与并行更新]]） |
| §46.6.3–§46.6.3.1 | #L125507-#L125532 | 加设计点概述与手动加点（本页） |
| §46.6.3.2–§46.6.3.2.2.2 | #L125533-#L125812 | 自动加设计点：optiSLang DOE、DOE 与优化、One-Click 设置（[[Fluent参数化研究-optiSLang自动生成与优化]]） |
| §46.6.4–§46.6.5 | #L125813-#L125864 | 设计点右键操作、CSV 导入导出（本页） |
| §46.6.6 | #L125865-#L125894 | 更新设计点时保存 journal（[[Fluent参数化研究-更新方式与并行更新]]） |
| §46.6.7–§46.6.8 | #L125895-#L126087 | Update Mesh Morphs、更新顺序、数据初始化来源、复用 case 三前提与改动分支（[[Fluent参数化研究-更新流程与数据初始化]]；另见 [[Fluent参数化研究-复用已加载Case免读Case的三前提]]、[[Fluent参数化研究-更新后改动的三分支处理]]） |

## 未定项

- 无。原文未见对 CSV 列顺序的额外要求；只要求列名与参数名完全一致。

## 相关

- [[Fluent参数化研究-入门流程与功能区]]：Ribbon 与 Outline 入口。
- [[Fluent参数化研究-界面控件与状态]]：状态、刷新、监控与对比图。
- [[Fluent参数化研究-更新方式与并行更新]]：Sequential/Concurrent、Save Journals。
- [[Fluent参数化研究-设计点报告设置须早于更新]]：Capture 列与报告设置时序。
- [[Fluent输入输出参数-默认命名与删除后不复用规则]]：参数命名与输入常量限制。
- [[Ansys Fluent User's Guide]]：本页出处章。
