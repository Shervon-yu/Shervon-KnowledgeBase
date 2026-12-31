---
type: concept
title: Fluent自动初始化与算例修改-设置顺序与重置口径
question: Fluent 的 Automatically Initialize and Modify Case（自动初始化与算例修改）如何开启、Pre-Initialization / Original Settings / New 三类修改怎样按序生效，迭代数从中断处如何续算？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.18，在 Solution→Calculation Activities→Automatically Initialize and Modify Case→Edit... 中…
aliases: [Automatically Initialize and Modify Case, Case Modification Manager, Original Settings, Pre-Initialization, Modify Case]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.18
    lines: "#L106944-#L107099"
related: ["[[FluentExecuteCommands-When选项与执行时机速查]]", "[[Fluent标准初始化-初值来源与重置口径]]", "[[FluentExecuteCommands-When选项与执行时机速查]]", "[[Ansys Fluent User's Guide]]", "[[Fluent稳态运行-Profile更新间隔与数据重置口径]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自动初始化与算例修改-设置顺序与重置口径

> 页型：P-02 操作流程页。

## 目标与前提

- **目标**：在 Workbench、Run Calculation 或批处理运行时，让 Fluent 在初始化前、初始化后、迭代间按预定顺序自动执行文本命令与修改，并按"修改 → 迭代 → 再修改"的序列推进到收敛（§36.18，`#L106946-#L106950`）。
- **前提**：算例已完成常规设置；该功能默认停用（原文 "Automatically Initialize and Modify Case" 需在 Calculation Activities 任务页启用）（`#L106950-#L106954`）。
- **入口**：Solution → Calculation Activities → Automatically Initialize and Modify Case → Edit...（`#L106950`）。

## 有序步骤

1. **启用并进入 Edit...**：启用后 Calculation Activities 报告算例"pre-initialization 未激活、original settings 激活并挂起"（仅原始设置默认激活待执行）——即待执行动作在列表中可见（`#L106952-#L106954`）。
2. **设定初始化方法**（Edit... → Initialization Method... → Auto Initialization Method 三选一）（`#L106956-#L106962`）：
   - Initialize with Values from the Case：用 Solution Initialization 任务页所设初值；**注意**：即使在那里选了 Hybrid Initialization，此选项也不执行混合初始化；
   - Use Solution Data from File：读入含所需初始化的数据文件；
   - Use Existing Solution Data：类似改值后继续计算，但**迭代计数复位为 0** 以便修改生效；无解数据时用（类似首次运行）（`#L106962-#L106966`）。
3. **配置 Pre-Initialization 修改**（可选）：在 Case Modification Manager 选 Pre-Initialization → Edit... → Modify Case 对话框填文本命令；若该项被停用，先在 Active 复选框勾选，再在右侧字段输入命令（`#L106968-#L106972`）。
4. **配置 Original Settings**：选 Original Settings → Edit... → Modify Case 对话框；激活后在文本字段输入命令与/或指定 "Iterations/Time Steps after Modification"（修改后跑的迭代/时间步数）（`#L106974-#L106978`）。Original Settings 的命令在**首次迭代/时间步之前**应用于算例（`#L107050`）。
5. **New... 添加后续修改**：每点一次 New... 打开 Modify Case 对话框，为下一段迭代设新命令与迭代数；可添加多条，按序执行（`#L106980-#L106990`）。
6. **输入文本命令的写法**（`#L107000-#L107020`）：需要后续提示答复（数值、文件名、yes/no 等）的命令，把答复一并写入；否则命令不执行；纯 yes/no 问题默认 yes。多条命令时每条以 `/` 开头或每条另起一行（原文：begin each with / or start new line）。
7. **调整顺序 / 导入导出**：在 Defined Commands 列表选中后用 Up/Down 改顺序；Copy/Delete；Export... 生成制表符分隔的 .tsv 命令快照；Import... 读入已有 .tsv（`#L107020-#L107040`）。
8. **确认并 Close**：完成后点 Close；可能弹出 Question 对话框（如 Original Settings 字段为空而保存 case → 提示原始设置可能丢失，询问是否把命令加入 Original Settings）（`#L107040-#L107046`）。
9. **运行**：Run Calculation 点击 Calculate；按"Pre-Initialization → 初始化 → Original Settings 命令 → 迭代 N1 → New... 修改 → 再迭代 ..."的顺序自动推进（原文 Fig. 36.52 示例节奏：默认初值→100 iter→改 CFL 3.5→75 iter→改 TKE 二阶迎风与 CFL 2.5→1000 iter）（`#L107020-#L107050`、`#L107080-#L107098`）。

## 完成判据与注意

- **迭代计数复位**：无论何时初始化，迭代计数都置 0（`#L106966`）。
- **与 Run Calculation 的关系**：启用本功能后，Run Calculation 中定义的迭代数被忽略，Number of Iterations 变为 Automatic（显示为 Automatic，由命令序列决定）（`#L107060-#L107072`）。
- **停用**：关闭 Automatically Initialize and Modify Case 后设置仍在但不应用到算例（`#L107052-#L107056`）。
- **中途改设置**：若已算 ≥1 次迭代后再进入 Modify Case 修改并确定，Fluent 会提示该修改已作为当前解的一部分执行过，要更新已执行修改必须重新初始化；继续则重新初始化解（`#L107094-#L107098`）。
- **易错点**：Original Settings 字段为空时若保存 case 并继续，可能丢失原定"原始设置"；按 Question 对话框提示处理（`#L107036-#L107046`）。
- 文本命令在运行时按命令序列逐条执行，且每条命令执行后才有下一步；不要依赖并行/乱序（原文示例为顺序列出）。

## 相关

- [[FluentExecuteCommands-When选项与执行时机速查]]
- [[Fluent标准初始化-初值来源与重置口径]]
- [[Fluent混合初始化-默认适用与多孔介质限制]]
- [[Fluent稳态运行-Profile更新间隔与数据重置口径]]
