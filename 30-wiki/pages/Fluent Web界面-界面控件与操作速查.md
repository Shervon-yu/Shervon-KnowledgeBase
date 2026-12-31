---
type: concept
title: Fluent Web界面-界面控件与操作速查
question: Fluent Web 界面的主菜单、Outline/View Arc/View Arc、Console/Python、属性面板和 Setup/Solution 分支各在哪里、能做什么？哪些操作在 Pro 许可或计算中受限？
description: 依据用户指南 §47.3：速查 Web 界面 Main menu/Outline/Graphics Window/View Arc/Status Bar/Stage Navigator/Console/Results Arc/Plots View 的控件、快捷键与行为，Setup 与 Solution 分支控件，属性面板即改即生效、单位、表达式与 Multi-Edit。
aliases: [Fluent Web Interface overview, Fluent web Outline View, Fluent web Console Python, Fluent web View Arc Results Arc, Fluent web property panels]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3.1
    lines: "#L126968-#L127494"
  - book: Ansys Fluent User's Guide
    section: §47.3.2
    lines: "#L127495-#L127620"
  - book: Ansys Fluent User's Guide
    section: §47.3.3
    lines: "#L127621-#L127742"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent Web界面-结果后处理与报告]]"
  - "[[Fluent Web界面-Pause与Interrupt的停止语义]]"
  - "[[Fluent Web界面-批处理空闲超时与远程文件规则]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-界面控件与操作速查

> 覆盖：《Ansys Fluent User's Guide》§47.3.1 Overview（`#L126968-#L127494`）、§47.3.2 Setup（`#L127495-#L127620`）、§47.3.3 Solution（`#L127621-#L127742`）。

## 查询对象与口径

本页把 Web 界面的控件、所在位置与可用动作列成速查表。界面最终呈现的字段受 **Pro 许可**功能集限制（`#L127068-#L127072`）；`Browse…` 看到的是 **Fluent 主机的远程文件系统**，不是浏览器本机（`#L127044`、`#L127050`）；属性面板**输入即保存**（`#L127420`），少数对话框另有显式保存。

## 控件速查

| 区域 | 位置/入口 | 能做什么/注意 |
|:---|:---|:---|
| Main menu | 左上菜单 | Read/Write/Import/Browse；Show Configuration；Preferences；Disconnect/Shutdown |
| Read | Main menu → Read | 打开 mesh、case、case settings、data、case and data、field functions、injections、profiles 等 |
| Write | Main menu → Write | 保存 case、data、case and data；替换 mesh；启停 transcript 文件 |
| Import | Main menu → Import | 导入 Chemkin、Functional Mock-up Unit（FMU）等 |
| Preferences | Main menu → Preferences… | Theme（默认深/浅）；Show mesh on connection；Show all available settings (beta)（仅 Enterprise）；Show Ansys logo |
| Outline View | 左侧树 | 简化版 Fluent Outline；有 data→默认打开 Results，仅 case→Solution，无 case/data→Setup（`#L127084`）；支持右键重命名/新建/复制粘贴/显示/复制/删除/改 Type/List Details |
| Graphics Window | 图形区 | 显示 mesh/contour/pathline 等；旋转/缩放/平移；色标可移动缩放，`Shift+r` 恢复原位；鼠标探针显示位置/表面/场值，Ctrl 可加多个持久探针，Esc 关闭（`#L127148`） |
| View Arc | 图形区旁工具弧 | Mesh display；鼠标左键模式（选择/旋转/平移/缩放/探针；旋转时 Ctrl 绕指定点）；视图方向（等轴测、±X/±Y/±Z 等）；Fit to window；Filter Selections；保存到剪贴板/文件 |
| Status Bar | 底部 | 会话/求解信息与进度 |
| Stage Navigator | 阶段箭头 | 在 Solution、Results 等阶段间切换；Outline 随之变化 |
| Console 标签 | 下方/Console | transcript、进度、警告、错误；按 information/warning/error/output 过滤；Search 搜索；Ctrl-A 全选复制 |
| Python 标签 | Console/Python | 仅 **Enterprise 或 Premium** 许可可查看并输入 Python 命令调用 Fluent Pythonic 接口；Pro 不可用（`#L127280-#L127284`）；Run 执行输入框，Clear 清空 |
| Output 标签 | Console/Output | 求解器基本输出消息；同样有命令输入/Run/Clear |
| Results Arc | 图形工具弧 | contour/vector/pathline/XY plot 新建显示、mirror plane；Calculate 初始化/启动；Interrupt/Pause/Resume（语义见专页） |
| Plots View | 结果图区 | 残差图、报告定义图、XY 图；Download plot as png、Zoom、Pan、Zoom in/out、Auto-scale、Reset Axes |
| Property Panels | 属性区 | 类似任务页/对话框；设置一输入即保存；某些对话框有显式保存 |
| Units / Expressions | Outline General/属性下拉 | 逐属性单位下拉；也可在 General 统一管理；表达式编辑器可从材料属性/边界条件下拉打开 |
| Multi-Edit | 右键所选同类对象 | 同时对多个对象编辑公共属性，或把某对象属性应用到其他对象；空白属性旁信息图标可取所选对象值（`#L127469-#L127493`） |

## Outline 选择与分组

- 多选：Ctrl 选不相邻项、Shift 选相邻项；鼠标移到树顶部出现 pan 光标可拖动重定位 Outline。
- 顶层 cell zones 与 boundary conditions 支持 `Group By`：cell zone 可用 List View/by Name/by Zone Type；boundary 另有 by Adjacency（默认 by Zone Type）。上下文菜单中 `Type` 可重新指定单元区/边界条件类型；`Copy to Clipboard`/`Paste from Clipboard` 可在同一或不同会话间复制同类型 report definitions/graphics objects 等。

## Setup 分支（`Outline → Setup`）

| 路径 | 可查看/修改内容 |
|:---|:---|
| Setup → General | 求解器类型、工作条件（如重力加速度）、单位设置 |
| Setup → Models | 能量、湍流（Viscous）、组分（Species）、离散相（Discrete Phase）等模型 |
| Setup → Materials | 新建/修改 fluid、solid（及适用的 mixture）材料：密度、比热、导热系数、分子量等；访问材料数据库 |
| Setup → Cell Zone Conditions | fluid/solid 单元区条件：指派、参考系、孔隙率、运动、源项等；可创建新对象 |
| Setup → Boundary Conditions | 创建、查看、修改 inlet/outlet/wall 等已有边界条件 |
| Setup → Reference Values | 新建/修改面积、密度、焓、长度、压力等参考值 |
| Setup → Reference Frames | 新建/修改参考系（运动、初始状态等） |
| Setup → Named Expressions | 新建命名表达式、创建/查看表达式图、查看/修改已有命名表达式 |

计算推进中禁止读 case/data、启动另一计算、改模型设置、改求解/初始化设置（`#L127499-#L127509`）。

## Solution 分支（`Outline → Solution`）

| 路径 | 功能 |
|:---|:---|
| Solution → Methods | 查看/修改压力、动量等离散格式（§47.3.3.1） |
| Solution → Methods（原文所印路径） | 查看/修改松弛因子、方程、limits 等求解控制（§47.3.3.2）；原文路径与 §47.3.3.1 同为 `Solution → Methods`，**待核**，不擅改 |
| Solution → Report Definitions | 新建/查看/修改 mesh、surface、volume、force、lift、drag、moment、flux、user-defined、single-valued expressions 等报告定义（§47.3.3.3） |
| Solution → Monitors | 新建/查看/修改 residual、report file、report plot、convergence condition 等解监视器（§47.3.3.4） |
| Solution → Initialization | 初始化类型、参考系、各项默认求解设置等（§47.3.3.5） |
| Solution → Run Calculation | 时间步设置、迭代次数、报告间隔等运行设置（§47.3.3.6） |

对应标准 Fluent 任务页：General p.4718、Models p.4730、Materials p.4919、Cell Zone Conditions p.4992、Boundary Conditions p.5025、Reference Values p.5188、Reference Frame p.5626、Expression Manager p.5502、Solution Methods p.5191、Solution Controls p.5197、Report Definitions p.5628、Initialization p.5213、Run Calculation p.5241。

## 未定项与边界

- §47.3.3.2 菜单路径疑同印，保留原文并标待核。
- Web 与桌面设置不同步、求解中禁令与许可详见 [[Fluent Web界面-桌面与Web不同步及求解中禁令]]、[[Fluent Web界面-支持许可边界与功能范围]]。
- 结果后处理与报告见 [[Fluent Web界面-结果后处理与报告]]；Pause/Interrupt 见 [[Fluent Web界面-Pause与Interrupt的停止语义]]；批处理超时见 [[Fluent Web界面-批处理空闲超时与远程文件规则]]。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：启动与连接。
- [[Fluent Web界面-结果后处理与报告]]：surfaces/graphics/plots/reports/parameters 查表。
- [[Fluent Web界面-Pause与Interrupt的停止语义]]：暂停与中断。
- [[Fluent Web界面-批处理空闲超时与远程文件规则]]：批处理与空闲超时。
- [[Fluent偏好设置-作用范围与存储位置]]：偏好存储。
- [[Ansys Fluent User's Guide]]：本页出处章。
