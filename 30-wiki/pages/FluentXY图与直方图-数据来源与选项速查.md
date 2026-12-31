---
type: concept
title: FluentXY图与直方图-数据来源与选项速查
question: Fluent 的 XY 图、直方图、残差图与周向平均图分别从哪里创建，各有哪些数据来源和关键选项？
description: 按创建入口、数据来源、坐标与节点取值、Axes/Curves 设置、XY 文件格式与直方图参数，汇总 §40.11 的 XY 图、残差图、直方图及周向平均图选项。
aliases:
  - XY Plot
  - Histogram
  - Residual Plot
  - Plot Data Sources
  - XY Plot File Format
  - 周向平均XY图
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.11
    lines: "#L115631-#L116214"
related:
  - "[[FluentXY图-节点值与单元值的选择判据]]"
  - "[[Fluent累积力与力矩图-类型方向与切片口径速查]]"
  - "[[Fluent迹线导出-FieldView与EnSight格式]]"
  - "[[Fluent周向平均Profile-生成条件与选项]]"
  - "[[Fluent色标-Colormap分类与刻度设置速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentXY图与直方图-数据来源与选项速查

> 覆盖：《Ansys Fluent User's Guide》§40.11（#L115631-#L116214）。页型：P-04 查表页。

## 查询对象与口径

本页按功能入口汇总 XY 图（解数据、外部数据、Data Sources、Profile、周向平均）、残差图、直方图以及坐标轴/曲线外观设置；节点值与单元值的取舍另见 [[FluentXY图-节点值与单元值的选择判据]]。

## 入口

| 功能 | 入口 |
|---|---|
| XY 图（解数据） | Results→Plots→XY Plot→New... |
| 多数据源 XY 图 | Results→Plots→Data Sources |
| Profile XY 图 | Results→Plots→Profile Data→Set Up...；插值 profile：Results→Plots→Interpolated Data→Set Up... |
| 周向平均 XY 图 | TUI：`plot→circum-avg-radial` 或 `plot→circum-avg-axial` |
| 残差图 | Solution→Monitors→Residuals→Edit...，在 Residual Monitors 对话框点 Plot |
| 直方图 | Results→Plots→Histogram→Edit... |
| 坐标轴/曲线外观 | XY Plot 对话框内 Axes... / Curves...（§40.11.9–§40.11.10） |

## 增强交互绘图（§40.11.1）

- 默认启用增强绘图（Preferences→Enhanced Plots）。
- 交互：点图例色块开关曲线；悬停读值（Residual/Report Plot 曲线的悬停值非插值）；滚轮缩放；左键框选（左上→右下放大，反向缩小）；Ctrl+MMB 拖拽平移；Ctrl+A 适配窗口；双击坐标轴编辑属性；双击图例后可移动/缩放图例。
- Preferences→Appearance 提供 Legend visibility、Alignment 与回退标准绘图的阈值字段。
- 限制：Annotations 不兼容增强绘图；2D 增强图的 Solution animations 不兼容 HSF 图像格式；Fonts 中的 Writing Systems 不支持增强绘图。

## XY 图变量与坐标（§40.11.2）

- 变量组合：Position on X Axis + Y Axis Function；Position on Y Axis + X Axis Function；或关闭两者直接选变量-变量。
- 位置 = 数据坐标向量与 Plot Direction 向量的点积；方向分量填在 Direction Vector / Plot Direction。例：沿 x 变化用 (1,0,0)；用 (0,1,0) 时所有点投影到同一位置。
- **Curve Length**：曲面须分段线性且至多含一条闭合曲线（整圆不适用）；Plot Direction 选 Default（曲线长度增加方向）或 Reverse；Show 勾选后以蓝点标起点、红点标终点并画箭头。并行时 Curve Length 仅支持曲面完全位于单一分区。
- 选曲面后点 Plot；选曲线长度时只能选一个曲面。
- 右键绘图：Plot / Plot in / Add to（Add to 由用户保证各图单位一致）。
- 加注释须先禁用增强绘图。

### 外部数据（§40.11.2.2.1）

- 外部数据必须为 XY 文件格式；Load File... 读入后出现在 File Data 列表；Free Data 移除。

### 保存绘图数据（§40.11.2.2.3）

- 勾选 Write to File 后 Plot 按钮变为 Write...；输入文件名后按 XY 格式写出。
- Order Points 仅在 Write to File 启用时可用，按 x 升序排列点。

## Plot Data Sources（§40.11.3）

- 步骤：Load... 载入 report files 或 `.xy`；Add XY Plot... / Add Report Plot... 把曲线加入 Curve Information 列表；在数据源中勾选/取消 Y 变量、Data Sets 即增删曲线；Remove 移除曲线；可改用图例名；Axes.../Curves... 调整外观；设 Title、Legend Label、X/Y Axis Label；Plot；Remove Data Source 移除数据源。
- **Plot Data Sources 创建的图始终以 SI 单位显示**（§40.11.3.1，#L115899）。

## Profile XY 图（§40.11.4）

- 原始 profile 数据：选 profile、Y Axis Function（profile 字段）、X Axis Function（x, y, z, r, time），点 Plot。
- 插值 profile 数据：先读 profile、在边界条件对话框选 profile 字段并初始化；Results→Plots→Interpolated Data→Set Up...；选 zone（仅设过 profile 参数的 zone）；Y Axis Function 选该参数名；X 选 x、y（3D 可加 z）；Plot 得到边界面上的单元面值。

## 周向平均 XY 图（§40.11.5）

- TUI 按提示输入变量名（回车列出可用变量）与曲面名（回车不列出，可用 Mesh Display 对话框查看列表）。
- 2D 应用 interior volume 构造环形带，而不是外部 zone 表面：构造面无法向通量，质量加权平均将为 0；面积加权影响小。
- Number of Bands 默认 5；Fluent 按径向或轴向坐标对曲面 iso-clip 成等宽带，坐标取自 Reference Values 页面 Reference Zone 的旋转轴。
- 加权可选 Area-Weighted（默认）或 Mass-Weighted；每带按表面积分算平均，再对坐标作图。
- 自动生成新表面 `radial-bands` 或 `axial-bands`，可继续用于其他 XY 图。
- 自定义外观：先用 `plot-to-file` 文本命令指定输出文件名，再生成周向平均图（图显示且数据写入文件），然后在 Plot Data Sources 读入并用 Axes/Curves 修改。

## XY Plot 文件格式（§40.11.6）

- 文本含标题、横/纵坐标 label、各曲线的 Cortex 变量与成对 x y 值；ASCII 括号形式。
- `title " "` 与 `labels " "` 必须最先出现；每条曲线形如 `((cxvar value) x y x y ...)`。
- Cortex 变量可省略（导入实验数据时用默认变量）；Fluent 写出时带默认 Cortex 变量。

## 残差图（§40.11.7）

- 横轴为迭代数，纵轴为对数刻度的残差值，由 Residual Monitors 对话框的 Plot 生成。

## 直方图（§40.11.8）

- 横轴为所选解标量，纵轴为占单元总数的百分比。
- 选项：Histogram of（先选类别再选量）、Divisions（区间数，默认 10）、Zones（选 face/cell zone 或 Zone Types；Select all = 全域）、Compute（更新 Min/Max）。
- 范围：关 Auto Range 后 Min/Max 可编辑；关 Global Range 后按所选曲面计算 Min/Max，并在下次 Compute 时更新。
- 可 Print 或 Compute；勾选 Add to Simulation Report 后点 Add to Report 才计入报告（默认不计入）。

## 坐标轴（§40.11.9）

- Axes 对话框标题在 Axes 之后标明所属环境；每次只编辑 X 或 Y 一个轴，Apply 后切到另一轴再设。
- Axis Title 可改标题与字号 Size。
- Number Format：float（Precision = 小数位数）；exponential（Precision = 尾数小数位数）；general。
- Log 选项切换对数刻度；默认两轴 decimal，残差图 y 轴为 log。取对数时 Range 填指数：1~10000 填 1 与 4。
- 关 Auto Range 后可填 Minimum/Maximum。
- Major/Minor Rules 可设刻度线；Color 与 Weight 设线色/线宽（1.0 约 1 像素，2.0 加倍）。

## 曲线外观（§40.11.10）

- Curves 列表中 Curve # 从 0 起；仅一条曲线时不可编辑。
- Line Pattern：首项 blank 为不画线（仅标记）；center 为长划+短划；phantom 为长划+双短划；第二项四短划实际渲染为实线。
- 可设线色 Color、线宽 Weight（默认 1.0）。
- Marker Symbol：首项 blank 为无标记（仅连线）；其余为符号样式（如 `/*\` 上三角、`\*/` 下三角）。
- Marker Color、Size（1.0 约为屏幕高度 3.0%；"." 符号恒为 1 像素）。
- Sample 窗口预览；Apply 后修改在下一次绘图生效。

## 相关

- [[FluentXY图-节点值与单元值的选择判据]]
- [[Fluent周向平均Profile-生成条件与选项]]
- [[Fluent色标-Colormap分类与刻度设置速查]]
