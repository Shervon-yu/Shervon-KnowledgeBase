---
type: concept
title: Fluent求解摘要报告-两种输入摘要的内容与输出速查
question: Fluent 提供哪两种求解设置摘要，各自列出什么内容、从哪里打开以及如何输出或刷新？
description: §41.14：Modified Settings Summary 列算例非默认设置，双击条目打开对应对话框，可从 Setup 右键 List Modified Settings 或 Solution 的 Input Summary 下拉打开。Input Summary 可选模型、边界条件、求解器控制与材料属性，可 Print 或 Save 为文本文件。
aliases: [Modified Settings Summary, Input Summary, 求解设置摘要, 输入摘要]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.14 Summary Reports of Case Settings
  lines: "#L118218-#L118277"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent通量报告-压力功与黏性功适用条件]]", "[[Fluent效率报告-DeviceEfficiency与TurboReport的适用边界]]", "[[Fluent并行CPUInfo报告-处理器内存与GPU信息速查]]", "[[Fluent直方图-控制台报告内容与Print入口]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent求解摘要报告-两种输入摘要的内容与输出速查

## 总览

当需要快速复核算例设置（物理模型、边界条件、材料属性、求解器控制）而不想逐个打开对话框时，Fluent 提供两种摘要（§41.14 #L118218-#L118277）：

| 摘要 | 内容 | 打开入口 | 输出/操作 |
|---|---|---|---|
| **Modified Settings Summary** | 当前算例中**所有非默认设置**（modified settings）的表格 | ① Setup 树分支右键 → List Modified Settings；也可右击许多子分支看**缩减后的**修改设置列表 ② Solution 功能区 **Input Summary** 下拉 → List Modified Settings | 双击任一列出设置打开对应对话框/任务页直接修改；表格与图形窗口以标签页打开；改设置后点刷新更新表格；可点按钮把表**写入文件** |
| **Input Summary 对话框** | 按 Report Options 选择输出：**Models、Boundary Conditions、Solver Controls、Material Properties**（可任意勾选组合） | **Solution → Run Calculation → Input Summary...** | **Print** 输出到 Fluent 控制台窗口；**Save...** 在 Select File 对话框指定文件名保存为文本文件 |

## Modified Settings Summary（§41.14.1 #L118228-#L118256）

- 用途：快速审阅当前 case 与默认值不同的设置，而不是逐个对话框核对（#L118220、#L118230）。
- **交互修改**：双击表中任一设置即可打开相应对话框或任务页，修改该设置或相关设置的值（#L118230）。
- **打开方式**：
  - Setup 分支右键 → **List Modified Settings**；许多子分支也有对应右键菜单，显示范围更小的修改设置列表（#L118234）。
  - Solution 功能区（Run Calculation 组）的 **Input Summary** 下拉列表 → **List Modified Settings**（#L118238）。
- **显示与刷新**：摘要表以标签页形式与图形窗口一起打开；修改设置后点击 **Refresh** 才会更新表内容（#L118242-#L118252）。
- **导出**：点击写文件按钮可将 Modified Settings Summary 表写入文件（#L118254-#L118256）。

## Input Summary 对话框（§41.14.2 #L118258-#L118276）

1. 入口：**Solution → Run Calculation → Input Summary...**（#L118264）。
2. 在 **Report Options** 列表中选择报告要包含的信息：**Models、Boundary Conditions、Solver Controls、Material Properties** 中的一个或多个（#L118272-#L118274）。
3. 输出：
   - 点 **Print** → 将信息打印到 Fluent 控制台窗口（#L118276）；
   - 点 **Save...** → 在随后出现的 Select File 对话框填写文件名，保存为文本文件（#L118276）。

## 相关

- [[Fluent并行CPUInfo报告-处理器内存与GPU信息速查]]
- [[Fluent直方图-控制台报告内容与Print入口]]
- [[Fluent效率报告-DeviceEfficiency与TurboReport的适用边界]]
