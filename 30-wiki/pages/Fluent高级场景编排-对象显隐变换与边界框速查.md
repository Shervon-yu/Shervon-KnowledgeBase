---
type: concept
title: Fluent高级场景编排-对象显隐变换与边界框速查
question: Fluent 的 Scene Description 对话框里，如何按对象改显隐/颜色/透明度、平移旋转缩放（是否累积）、改等值面值、删对象和加边界框？
description: 查表页：Advanced Scene Composition 的对象选择、显示属性、变换（不累积）、等值面取新值、路径线步数、删除对象与边界框设置要点。
aliases:
  - Scene Description dialog
  - Advanced Scene Composition
  - Display Properties dialog
  - Transformations dialog
  - Bounding Frame
  - Compose
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.9
    lines: "#L115251-#L115458"
related:
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Fluent光照-三种插值方法与平滑着色条件]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent关键帧动画-帧号插值与三种写出格式]]"
  - "[[Fluent显示状态与视图-镜像周期不随view保存]]"
  - "[[Fluent色标-Colormap分类与刻度设置速查]]"
supersedes: []
updated: 2026-12-31
---

# Fluent高级场景编排-对象显隐变换与边界框速查

> 覆盖：《Ansys Fluent User's Guide》§40.9 Advanced Scene Composition（#L115251-#L115458）。入口：`View → Graphics → Compose...`（#L115257）。Scene Description 对话框**不能**控制 XY 图与直方图显示（#L115267）。

## 对象选择与类型

- **Names 列表**列出当前场景中的全部几何对象（含不可见对象）；选中多个时任何操作作用于全部所选对象；也可在图形窗口用鼠标探针键（默认右键）点选；在 Names 列表再点对象名可取消选中（§40.9.1，#L115285-#L115289）。
- **Type** 字段报告所选对象类型：单个对象可为 mesh、surface、contour、vector、path、text（注释文字）；多选时显示 **Group**（#L115289）。
- 后续操作按钮：`Display...`（显示属性）、`Transform...`（变换）、`Iso-Value...`（等值面值）、`Pathlines...`（路径线属性）、`Delete Geometry`（删除）、`Frame Options...`（边界框）（#L115291-#L115457）。

## Display Properties（显示属性）

Visibility 组（#L115303-#L115329）：

| 选项 | 作用 |
|---|---|
| Visible | 关→对象不可见；开→恢复可见 |
| Lighting | 为所选对象单独开/关光照；对云图或矢量图开启后，图内颜色会与窗口左侧 colormap 不完全一致 |
| Faces | 切换 mesh/surface 对象的填充显示；等价于全局 Mesh Display 中开启 Faces |
| Outer Faces | 切换外表面显示；关闭后 slit wall 两侧在旋转时分别显示（默认一侧“渗出”到另一侧）；对两面都有流体/固体的 two-sided wall 有用 |
| Edges | 切换内/外边的显示 |
| Perimeter Edges | 切换对象轮廓线显示 |
| Feature Edges | 切换特征线（feature lines）显示 |
| Lines | 切换线对象（pathline、line contour、vector）显示 |
| Nodes | 切换节点显示 |

改完点 **Apply** 更新图形（#L115329）。

Colors 组（#L115331-#L115341）：

- Color 下拉可选 **face-color / edgecolor / line-color / node-color**，用 R/G/B 滑块改色，Apply 保存并刷新；可给填充面设定与边不同的颜色以同时看清网格线（#L115335）。
- 透明度：Color 选 **face-color**，拖 Transparency 滑块，Apply；**0 = 不透明，100 = 全透明**（#L115337）。
- 透明效果在软件缓冲（software buffer）隐藏面方法下全平台可用；若显卡支持透明，改用硬件缓冲更高效；在 Display Options 对话框中选择隐藏面方法（#L115337）。
- **保存带透明表面的图片时，Save Picture 的 File Type 不要设成 Vector**（#L115341）。

## Transformations（变换，**均不累积**）

选中对象后点 Transform...（§40.9.3，#L115345-#L115381）：

| 变换 | 字段 | 是否累积/复位 | 说明 |
|---|---|---|---|
| 平移 Translate | X、Y、Z 实数距离 | 不累积；三栏全填 0 复位 | 可用于把剖面云图/矢量图移出管道便于查看（#L115363） |
| 旋转 Rotate By | 绕 X、Y、Z 的整数角度（±任意可输入值）；默认原点 (0,0,0) | 不累积；三栏填 0 复位 | 要绕自身原点或其它点旋转，在 **Rotate About** 填该点 X/Y/Z 坐标（#L115367-#L115369） |
| 缩放 Scale | X、Y、Z 实数倍率 | 不累积；三栏填 1 复位 | 为避免形状畸变，三个方向填**相同**倍率（#L115373） |
| 子午面视图 Meridional | 启用开关 | — | **仅 3D 且定义了旋转轴**的模型（尤其叶轮机械）；把所选实体投影到常角坐标面，结果位于 (r,z) 平面（z 沿旋转轴、r 垂直于它）；投影角取该实体最小 (r,z) 角点对应值（#L115379-#L115381） |

## Iso-Value（改等值面值）

- **仅当** Names 列表中所选对象是等值面，或位于等值面上的对象（如等值面上的云图）时 `Iso-Value...` 才可用，否则置灰（§40.9.4，#L115383-#L115395）。
- 打开 Iso-Value 对话框填入新 **Value** 点 Apply；原先显示在旧等值面上的云图/矢量/路径线会在新等值面上重新显示（#L115395）。

## Pathline Attributes（路径线属性）

选路径线 → `Pathlines...` → 设置 **Max Steps** 新的最大步数 → Apply；所选路径线会按新步数重新计算并重绘（§40.9.5，#L115397-#L115409）。用途：制作路径线逐步前进的动画。

## 删除对象与边界框

- **Delete Geometry**：在 Names 列表选对象 → 点 Delete Geometry；仅从场景移除该对象，不影响其它对象；适合开启 Overlays 时生成错误变量云图后直接删除而不必重来（§40.9.6，#L115411-#L115415）。临时隐藏用 Visible 即可（#L115415）。
- **边界框 Bounding Frame**（§40.9.7，#L115417-#L115457）：
  1. Scene Description 对话框点 **Frame Options...** 打开 Bounding Frame 对话框。
  2. **Frame Extents** 选 **Domain**（包住整个计算域范围）或 **Display**（只包住当前显示部分）。
  3. **Axes** 区：点击示意方块上白色小方块选择要显示的包围平面（可用任意鼠标键；选中后变红）；点击示意盒的边指定测量标注所在边（选中后变红）；可先显示一两个平面找方位再选。
  4. 点 **Display** 预览；不满意改第 2/3 步再 Display。
  5. 满意后点 **OK** 关闭对话框并**保存框架设置**供以后显示使用。
  6. 若希望边界框出现在以后所有显示中：在 Scene Description 对话框启用 **Draw Frame** 并 Apply；不启用时边界框只出现在当前显示，下次新显示不再出现（除非开启了 overlays）。
  - 包围平面与轴标注会出现在 Names 列表，可像其它几何对象一样操作（如改面颜色或设为透明）。

## 相关

- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent光照-三种插值方法与平滑着色条件]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
