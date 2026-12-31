---
type: concept
title: Fluent参数化研究-更新流程与数据初始化
question: 在 Fluent 2024 R2 中更新 Base DP 和后续设计点应按什么顺序执行？每个设计点如何选择初始化数据来源，何时可以复用已加载 case？
description: 依据用户指南 §46.6.7–§46.6.8：有序说明 Update Mesh Morphs、首次更新 Base DP、其余 DP 更新与数据来源（Case Settings/Base Data/Previous Updated）、Read Case=No 三前提、更新后改动三选一分支及串行报告状态文件限制。
aliases: [Fluent design point update workflow, Initialize Design Point Data, Previous Updated, Read Case Before Each Design Point Update, Fluent Update Mesh Morphs]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.2
    lines: "#L125110-#L125114"
  - book: Ansys Fluent User's Guide
    section: §46.6.7
    lines: "#L125895-#L125920"
  - book: Ansys Fluent User's Guide
    section: §46.6.8（含 §46.6.8.1–§46.6.8.4）
    lines: "#L125921-#L126087"
related:
  - "[[Fluent参数化研究-更新方式与并行更新]]"
  - "[[Fluent参数化研究-入门流程与功能区]]"
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Fluent网格Morpher-变形参数单位口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-更新流程与数据初始化

> 覆盖：《Ansys Fluent User's Guide》§46.6.7 Updating Mesh Morphs（`#L125895-#L125920`）与 §46.6.8 Design Point Update Workflow（`#L125921-#L126087`）；另引 §46.2 串行报告状态文件限制（`#L125110-#L125114`）。

## 目标与前提

**目标**：从已初始化、已设置好报告模板的研究出发，完成 Base DP 首次更新，再派生并更新其余设计点，使每个 DP 得到各自的 case/data 与报告数据。

**前提**：研究已 Initialize；所有要比较的后处理对象、绘图与报告设置已在更新前纳入并保存（§46.1）；要用的输入/输出参数已定义。更新调度方式（顺序/并行）另在 [[Fluent参数化研究-更新方式与并行更新]] 选择。

## 有序步骤

### 步骤 1：决定是否在更新中执行网格变形（§46.6.7）

- 在 Parametric Ribbon → **Update Options** 勾选 `Update Mesh Morphs`，启用 Design Ribbon 的 **Parameterize and Explore** 所配置的 morphing definitions。
- 当存在绑定到 morphing 定义的输入参数时，变形在**应用输入参数值之后、解初始化之前**执行。
- **互斥**：网格变形只能在使用该勾选框或使用 `Calculation Activities` 任务页的 `Automatically Initialize and Modify Case` 中二选一，不能同时启用。变形参数单位见 [[Fluent网格Morpher-变形参数单位口径]]。

### 步骤 2：首次更新 Base DP（§46.6.8）

1. Fluent 创建当前 case 的**副本**作为 base case，并保留该 Base DP 的 simulation report template 供 reset 使用。
2. 更新前在 base 上做的改动（添加 contours/参数、改设置）会被所有后续设计点**捕获**；因此必须在首次更新前完成设置。
3. 打开 transcript 窗口，并把当前工作目录切到初始 DP 目录。
4. 按请求求解并完成计算。
5. 写 case/data（若右键 `Use Base Data` 已启用，还把该 DP 的数据赋给 base case）；按 `Capture Simulation Report Data` 列捕获报告数据；关闭 transcript。

### 步骤 3：更新其他设计点（§46.6.8）

1. 首次更新其他 DP 时，Fluent 检查**当前加载的 case**在求解后是否被改动。若有改动，提示三选一：`Create a new study`、`Discard changes`、`Reset the study and design points and use changes`（使所有 DP 基于一致设置）。
2. 加载 base case → 应用该 DP 的新输入参数 → 按所选初始化来源初始化或读入 Base DP 数据 → 继续计算。
3. 完成后按 `Capture Simulation Report Data` 与 `Write Data` 捕获报告/写数据，更新状态，关闭 transcript。
4. 需要多个 DP 时重复：先将目标 DP 设为 current，再触发更新。

### 步骤 4：选择初始化数据来源（§46.6.8.1）

在 Parametric Study View 右键选择初始化来源：

| 来源 | 含义 | 执行顺序/备注 |
|:---|:---|:---|
| **Case Settings** | 每个设计点用 case 设置初始化 | 默认式起点；无前一个 DP 时 Previous Updated 也回退到此处 |
| **Base Data** | 用 Base DP 的数据作为其他 DP 的初始数据 | Base 数据须已生成 |
| **Previous Updated** | 用上一个已更新设计点的数据 | 顺序与并发的“上一个”定义不同，见下 |

**Previous Updated 的口径**：

- **Sequential**：依次用前一个已更新 DP 的数据（DP1→DP2→DP3…）；若没有前一个设计点，退回 case settings。
- **Concurrent Local**（同机共享内存）：由最近更新的 DP 为所有已提交的 DP 提供数据。
- **Concurrent Remote**（分布式集群）：设计点分批提交，每批使用**前一批中任一 DP** 的初始化数据文件；Fluent 在提交端点直接取该文件，找不到则退回 case settings；该模式**不显式从 base session 向端点传输数据文件**。
- **强制写数据**：只要启用 Previous Updated，无论 `Write Data` 列是否勾选，Fluent 都会写出各设计点数据供下一点使用。

### 步骤 5（可选）：复用已加载 case 时改初始化路径（§46.6.8.2）

右键切换 `Read Case Before Each Design Point Update`：`Yes`（默认）每次更新读 case；`No` 不额外读 case，复用当前已加载 case 并按初始化方法重置/继续。

**适用前提（三者同时满足）**：① 只能用于**顺序**更新；② 只有**操作条件（operating condition）**参数变化；③ 没有任何网格变化（不含 dynamic mesh、mesh morphing、mesh adaptation）。

| 初始化方法 | Read Case = Yes | Read Case = No |
|:---|:---|:---|
| Case Settings | Set current → 读 base case → 应用参数 → 初始化 → 求解 | Set current → 应用参数 → 初始化（即使已加载数据也重新初始化）→ 求解 |
| Base Data | Set current → 读 base case → 读 Base DP 数据 → 应用参数 → 求解 | Set current → 读 Base DP 数据 → 应用参数 → 求解 |
| Previous Updated | Set current → 读上一 case（仅并行更新需要；串行上一 case 已在会话）→ 读上一 data（仅并行）→ 应用参数 → 求解 | Set current → 应用参数 → 求解 |

### 步骤 6：处理更新期间/之后的 case 变更提示（§46.6.8.3–§46.6.8.4）

**触发条件**：已更新 Base DP 后新增/删除输入或输出参数；或修改了 case 设置后尝试把另一 DP 设为 current；或在更新某 DP 时对已更新 base case 做了除“通过 DP 表改输入参数值”外的显式改动。触发后同样三选一：`Create a new study`、`Discard changes`、`Reset the study and design points and use changes`。

- 若提示在**正在更新过程中**弹出，选择 `Create a New Study` 或 `Reset the Study` 时另有 `Automatically proceed with design point updates` 复选框。
- 以下两种场景虽弹同一提示但**没有**该自动继续选项：① Base DP 更新后增删输入/输出参数；② 改了一个或多个 case 设置后再把其他 DP 设为 current。

## 完成判据与注意

- **完成判据**：每个待更新 DP 的 Status 变为 Updated（或更细的收敛状态），并按列写数据/捕获报告；transcript 关闭。状态含义见 [[Fluent参数化研究-界面控件与状态]]。
- **路径要求**：给所有输入/导出文件使用**相对路径**，使其写入各设计点自己的当前目录；若用数据文件初始化（如 Automatic Solution Initialization and Case Modification 对话框的 `Use Solution Data From File`），参数化研究会重置 time step、iterations、residuals，但仍使用实际解数据。
- **串行报告文件副作用**：串行更新并捕获仿真报告数据时，报告相关状态文件写在项目当前 simulation 目录而非 report 文件夹，不注册到项目；无害，可忽略或删除（§46.2，`#L125110-#L125114`）。
- **复用边界**：Read Case = No 不适用于瞬态网格变形或参数化几何变形；Previous Updated 的强制写数据是无条件副作用，即使 Write Data 关闭也产生各 DP 数据文件（存储位置见 [[Fluent参数化研究-设计点工作目录切换与动画存储规则]]）。
- 并行更新时 base 会话、端点与队列的额外约束见 [[Fluent参数化研究-更新方式与并行更新]]；设计点报告保存时机见 [[Fluent参数化研究-设计点报告设置须早于更新]]。

## 相关

- [[Fluent参数化研究-更新方式与并行更新]]：顺序/并发调度、端点与 GPU。
- [[Fluent参数化研究-设计点表与CSV导入导出]]：Write Data/Capture 列与右键操作。
- [[Fluent参数化研究-界面控件与状态]]：更新状态与监控图。
- [[Fluent参数化研究-设计点工作目录切换与动画存储规则]]：DP 目录、动画与额外文件位置。
- [[Fluent网格Morpher-变形参数单位口径]]：morphing 定义的参数单位。
- [[Ansys Fluent User's Guide]]：本页出处章。
