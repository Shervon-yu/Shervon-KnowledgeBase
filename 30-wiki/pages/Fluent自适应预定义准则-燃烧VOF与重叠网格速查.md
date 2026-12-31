---
type: concept
title: Fluent自适应预定义准则-燃烧VOF与重叠网格速查
question: Fluent 预定义自适应准则中，燃烧（Flame Indicator）、VOF 多相与重叠网格各有怎样的设置项、默认值和生成对象？
description: §38.2.1.3–.5 预定义准则速查：燃烧（基于燃烧相关变量与梯度的单元标记，可设阈值与频率）、多相 VOF（界面附近细化/粗化选项与体积分数相关阈值）、重叠网格 Overset（网格适配相关选项）。各 criterion 列出菜单路径、Input Parameters、默认频率与限制。
aliases: [Combustion Adaption, VOF Adaption, Overset Adaption, Fluent燃烧自适应, Fluent VOF自适应, Fluent重叠网格自适应]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.2.1.3–§38.2.1.5
    lines: "#L109391-#L109580"
related: ["[[Fluent网格细化与粗化设置流程]]", "[[Fluent自适应预定义准则-边界层与气动速查]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent网格自适应实例]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自适应预定义准则-燃烧VOF与重叠网格速查

> 覆盖：《Ansys Fluent User's Guide》§38.2.1.3（#L109391-#L109465）、§38.2.1.4（#L109467-#L109539）、§38.2.1.5（#L109541-#L109579）。页型：P-04 查表页（附操作入口）。

## 查询对象与口径

三种预定义准则分别位于 Manual/Automatic Mesh Adaption 对话框的 Predefined Criteria 下拉中：**Combustion... → Flame Indicator**、**Multiphase... → Volume of Fluid / VOF-to-DPM [Generic] / VOF-to-DPM [Advanced]**、**Overset**。前两者生成 cell registers 与/或 named expressions 并需核对；Overset 不使用 cell registers，由重叠网格专用工具在一步内标记并自适应（《Ansys Fluent User's Guide》#L109393、#L109469、#L109543）。

## 燃烧自适应：Flame Indicator（§38.2.1.3）

| 项 | 内容 | 行号 |
|:---|:---|:---|
| 用途 | 细化推进中的火焰前锋网格：按所用模型采用温度、涡量、组分、DPM 浓度等准则；另可选在瞬态计算前细化球形点火花（spark）区域，并在指定时间后粗化回原始网格 | #L109393 |
| 前提 1 | 启用燃烧模型：`Setup → Models → Species Edit...` | #L109395-#L109397 |
| 前提 2 | 确保能量方程开启：`Setup → Models → Energy On` | #L109399-#L109401 |
| 前提 3 | 设置仿真并初始化及/或运行计算生成数据 | #L109403 |
| 入口 | `Domain → Adapt → Manual...` 或 `Automatic...`→Predefined Criteria 下拉选 **Combustion... → Flame Indicator** | #L109405-#L109415 |
| Include Vortex Indicator | **默认启用**：涡量大小（magnitude of vorticity）计入细化与粗化准则 | #L109423 |
| Spark Region Refinement | 启用后在仿真开始细化临时球形火花区，随后粗化回原网格；**Time**=对该区域应用细化的最长时间；**Centroid X, Y, Z**=火花区中心坐标；**Radius**=球形火花区半径 | #L109425-#L109431 |
| 自动默认频率 | 每次 2 iterations 或 time steps；可调 | #L109439 |
| 其他设置 | 由预定义准则定义；点 General Adaption Controls 检查是否合适 | #L109441 |
| 生成对象 | Named expressions（如 `flame_refinement_1`，`Setup → Named Expressions → flame_refinement_1 Edit...`）；Named expressions 可能使用同时生成的 cell registers（如 `temperature_refinement`，`Solution → Cell Registers → temperature_refinement Edit...`） | #L109443-#L109457 |

## VOF 自适应（§38.2.1.4）

| 项 | 内容 | 行号 |
|:---|:---|:---|
| 适用 | 使用 VOF 多相模型（含或不含 VOF-to-DPM 模型转换机制）；Fluent 以第二相体积分数为基础，自动生成基于场变量的 cell registers 与/或 named expressions 用于细化/粗化 | #L109469 |
| 前提 | 启用 VOF 多相模型：`Setup → Models → Multiphase Volume of Fluid`；设置 VOF 仿真并初始化/运行计算生成数据 | #L109473-#L109477 |
| 入口 | Manual 或 Automatic 对话框→Predefined Criteria 下拉选 **Multiphase...**→三选一（见下） | #L109479-#L109488 |
| Volume of Fluid | 适合标准 VOF 仿真 | #L109489 |
| VOF-to-DPM [Generic] | 适合使用 VOF-to-DPM 模型转换机制；生成的准则由相当直接的 cell registers 定义 | #L109491 |
| VOF-to-DPM [Advanced] | 适合 VOF-to-DPM 模型转换机制；准则由更复杂的 expressions 定义，使用 cell registers 以及需要用户定义的参数 | #L109495 |
| Information 对话框 | 会提示必须在 refinement/coarsening criterion expression 中定义额外设置或参数；按提示在同时打开的 Adaption Criteria Settings 对话框完成设置 | #L109501 |
| 自动默认频率 | 每次 2 iterations 或 time steps；可调 | #L109507 |
| 其他设置 | 预定义准则已定义；点 General Adaption Controls 核对 | #L109509 |
| 生成对象 | Named expressions 与 cell registers；例 `Setup → Named Expressions → vof_refinement_1 Edit...`，其所用寄存器 `Solution → Cell Registers → gradient_vof_refinement Edit...` | #L109517-#L109533 |

## 重叠网格自适应：Overset（§38.2.1.5）

| 项 | 内容 | 行号 |
|:---|:---|:---|
| 目的 | 去除 orphan cells、缩小 donor 与 receptor 单元尺寸不匹配、按需增加间隙（gaps）内网格分辨率（防止 orphan）；受益者通常是运动/动态网格（难以预先建兼顾全程需求且计算高效的初始网格） | #L109543 |
| 与其他准则的区别 | 不使用 cell registers；重叠网格专用自适应工具分析初始化后的 overset interface，在一步内完成标记与自适应；默认合适 3D 棱柱单元在 orphan adaptive 与/或 gap adaptive 中做各向异性细化以减少单元数 | #L109543 |
| 入口 | 仅 **Automatic Mesh Adaption**：`Domain → Adapt → Automatic...`→Predefined Criteria 下拉选 **Overset** | #L109547-#L109553 |
| 前提 | 设定重叠网格仿真并定义 overset interface | #L109547 |
| Orphan Adaption | 启用后尝试移除 orphan cells（Marking for Orphan Adaption，p.1219） | #L109565 |
| Size Adaption | 启用后缩小 donor 与 receptor 单元尺寸不匹配（p.1219）；可定义 Maximum Length Scale Ratio 阈值 **$R_l$**，据 donor-receptor 尺寸差标记待自适应单元；默认 **3** | #L109567-#L109571 |
| Gap Adaption | 启用后按需提高间隙中网格分辨率（防止 orphan，p.1219）；可定义标记 gap adaptive 的目标（最小）**Gap Resolution**；默认 **4** | #L109573 |
| Coarsening | 启用后当不再需要细化时粗化网格 | #L109575 |
| 保存与附加设置 | 点 OK 保存；更多自动重叠网格自适应设置在 TUI `define/overset-interfaces/adapt/set` 菜单查看/调整（Overset Adaption Controls，p.1221） | #L109577-#L109579 |

## 例外 / 未定项

- 原文本段大量插图为 GUI 对话框与整页截图（Figure 38.14–38.23 等），Orient/参数示例以界面截图呈现，正文未给文字数值，不补造（#L109417、#L109435、#L109449、#L109455、#L109461、#L109463、#L109497、#L109503、#L109523、#L109531、#L109537、#L109557、#L109561）。
- VOF-to-DPM [Advanced] 需要用户补填的参数名在正文中未列，仅在 Information 对话框提示（原文未给清单）（#L109501）。
- Spark Region 的细化/粗化具体算法与默认时间数值正文未给（#L109425-#L109431）。

## 相关

- [[Fluent网格细化与粗化设置流程]]
- [[Fluent自适应预定义准则-边界层与气动速查]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent网格自适应实例]]
- [[Ansys Fluent User's Guide]]
