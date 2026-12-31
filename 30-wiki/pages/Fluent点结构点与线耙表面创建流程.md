---
type: concept
title: Fluent点结构点与线耙表面创建流程
question: Fluent 中 Point、Structural Point、Line/Rake 表面如何创建，点坐标怎样选取，Line Tool 怎样平移、旋转、缩放和重置？
description: Point 表面：Create→Point... 输坐标或用鼠标在网格显示中取点；显示可选 Node Values 与 Cell Values；Point Tool 交互创建并保存。Structural Point：仅在启用结构模型且点位于结构单元区时可用。Line/Rake：由起点、终点坐标与 Number of Points 定义 Line 或 Rake，可在绘图与报告中引用。
aliases: [Point Surface, Structural Point Surface, Line/Rake Surface, Line Tool, Fluent点表面, Fluent线耙表面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.4–§39.1.6
    lines: "#L109971-#L110192"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent区域分区与压印表面创建流程]]", "[[Fluent平面表面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent点结构点与线耙表面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.4–§39.1.6（#L109971-#L110192，含 Point Tool 与 Line Tool）。页型：P-02 操作流程。

## A. Point Surface（#L109971-#L110021）

**用途与取值口径**：监测域内某一位置的变量/函数（如显示某点结果）。显示节点值时，显示的值为**邻近节点值的线性平均**；显示单元值时，显示**点所在单元**的值（#L109973）。

**步骤**
1. 入口：`Domain → Surface → Create → Point...`（Point Surface 对话框 p.5616）。
2. 可选：在名称框输入自定义名；**名称须以字母开头**，否则被拒（#L109991-#L109993）。
3. 指定点位置，三法任选（#L109995-#L110013）：
   - **鼠标探针**：在域内右键指定点（点工具栏探针按钮后左键也可）；点工具按 **Snap on Probe Click** 选项自动吸附到最近 **Node** 或 **Cell Center**。
     - Note：可启用 TUI 命令 `surface/closest-point-search`，把点吸附到域内最近的有效位置，避免 TUI/GUI 创建点表面失败（#L110003-#L110005）。
     - 当 Snap on Probe 设为 Cell Center 时，Fluent 有时可能吸附到邻近单元的中心（#L110007）。
   - **点工具**：把点工具（图 39.7）移到域内目标位置，详见下节。
   - **Coordinates**：直接输入 (x, y, z)。
4. 点 **Create**。在 Outline View 的 **Results → Surfaces** 分支查看/管理（#L110017）。
- Note：并行运行 Fluent 时若可视化点表面有困难，联系支持代表（#L110019-#L110021）。

## B. Using the Point Tool（#L110023-#L110051）

- 可在图形窗口直接拖动点工具定位（#L110025）。
- 移动：左键按住任一带箭头坐标轴沿轴向移动；点中间球体自由移动；可显示网格面以确认点工具在域内（#L110033）。
- 可选：点工具栏 **Front Faces Transparent** 图标，使点工具进入模型内部后仍可见（图 39.8 不引，#L110037-#L110039）。
- Note（#L110043-#L110051）：
  - 2D 情形点工具吸附要求活动窗口显示带 faces 的 cell zone；只显示 “default-interior” 不提供吸附所需信息。
  - 点工具三轴大小可在 Preferences→Graphics 的 **Graphics triad tool size** 控制；改后需**重启 Fluent** 才生效。
  - 手动输入落在域外的 x/y/z 时，点工具会移到该位置但**失去交互性**。

## C. Structural Point Surface（#L110053-#L110095）

**用途与前提**：在采用 structural model 的仿真中，报告固体 zone 特定单元内一点的数据（如双向 intrinsic FSI 中固体单元移动/变形的位移）。**点必须位于 solid cell zone**；且须启用结构模型，Structural Point Surface 对话框才可用（相关 FSI 见 p.3261）（#L110055、#L110077-#L110079）。取值口径与 Point 相同：节点值为邻近节点线性平均，单元值为点所在单元值（#L110055）。

**步骤**
1. 入口：`Domain → Surface → Create → Structural Point...`（对话框 p.5657）。
2. 可选输入名；名称须字母开头（#L110067-#L110071）。
3. 指定位置：右键探针自动吸附最近 Node/Cell Center；用点工具拖动；或 Coordinates 输入 (x, y, z)（#L110075-#L110087）。
4. 点 **Create**；Outline View 的 Results→Surfaces 查看（#L110089-#L110095）。
- 点 **Center** 把点工具与坐标移到当前图形窗口视图中心（#L110093）。

## D. Line and Rake Surfaces（#L110097-#L110141）

**概念**：线和耙用于释放粒子、获取与风洞数据对比的数据等。**Rake** 由指定数量的点组成，这些点在两端点间**等距**分布；**Line** 是延伸到并包含两端点的线；§39.1.6 称数据点位于线与单元面相交处，故**可能不等距**（#L110099；§39.1 总览 #L109823 则说数据点在所穿单元的单元中心，两处口径并存待核）。

**步骤**
1. 入口：`Domain → Surface → Create → Line/Rake...`（Line/Rake Surface 对话框 p.5548）。
2. **Type** 下拉选 **Line** 或 **Rake**。
3. 若建 **Rake**，填 **Number of Points**（两端点间等距点数）。
4. 指定位置（三法，端点坐标会自动同步到 End Points）（#L110119-#L110127）：
   - 在 **End Points** 输入首点 (x0, y0, z0) 与末点 (x1, y1, z1)；
   - 点 **Select Points With Mouse**，用鼠标探针在活动图形窗口点选两端点（鼠标按键功能见 p.4054）；
   - 用 **Line Tool** 交互定位（可由上述两法或默认端点起步；见下节）。
5. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `line-5`、`rake-6`）；输入名与已有表面同名时自动改用默认名；名称须字母开头（#L110129-#L110137）。
6. 点 **Create**；点 **Manage...** 打开 Surfaces 对话框管理（#L110139-#L110141）。

## E. Using the Line Tool（#L110143-#L110192）

- 作用：以图形交互微调线/耙定义；从初始线出发，可平移、旋转、缩放，直到位置、方向、长度满意（如把耙放到入口内侧）；可显示网格面辅助定位（#L110145）。
- **Important**：必须先在 Preferences→Navigation 中把 **Probe** 分配给相应鼠标操作（如 Shift RMB Drag 或类似拖动+按键组合），Line Tool 才工作（#L110147-#L110149）。
- **初始化**：启用 Line Tool 前先给 End Points 设定合适起点（手动输入或 Select Points With Mouse）；常用做法是先显示入口/等值面网格，在该网格上选两点定初始位置；然后勾选 Line Tool，工具出现在图形窗口（图 39.11 不引）（#L110151-#L110161）。
- **平移**（#L110163-#L110171）：沿红轴（纵向）平移——鼠标探针键（默认右键）点在工具“线”部分任意处并拖动，绿箭头示运动方向；**不要点带箭头的坐标轴**（那些用于旋转），只能点线身（两端带矩形标识）。横向平移（垂直红轴平面内任一轴）——按住 **Shift** 再用探针键拖线身，出现两组绿箭头（2D 只有一组）；透视干扰可在 Camera Parameters 对话框（p.5311，由 Views 对话框 p.5306 打开）关闭。
- **旋转**（#L110173-#L110183）：用探针键点带箭头的**白色轴**；此时绿色环带圈住另一带箭头轴（旋转轴）；沿环拖动旋转，环由绿变黄。**不要点红轴**旋转。
- **缩放**（#L110185-#L110187）：建 rake 时可拖长/缩短工具——探针键点线身两端白色矩形并拖动；绿箭头示拉伸/收缩方向。
- **重置**（#L110189-#L110191）：丢失工具或想复位时，点 **Reset** 回默认位置，或关掉工具后按前述方法重新初始化；默认位置下线工具位于域各方向尺寸中部并横跨域范围。

## 例外 / 未定项

- 原文 Figure 39.7/39.8/39.11（点工具、透明前面、线工具）及界面截图不引（#L110027、#L110035、#L110157）。
- 线表面数据采样位置在两处原文表述不一致（#L109823 vs #L110099），已并列记录，需以实际版本/官方帮助核对（OCR 待核）。
- 点工具默认线位于域“the midline along the and lengths of the domain”处，原文 OCR 缺轴名（#L110191）。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent区域分区与压印表面创建流程]]
- [[Fluent平面表面创建流程]]
- [[Ansys Fluent User's Guide]]
