---
type: concept
title: Fluent Web界面-结果后处理与报告
question: Fluent Web 界面可创建哪些类型的 surface、graphics object、XY/统计图与 scene？各类 surface 的数据取值规则是什么？Results→Reports 有哪些报告类型，网页端点击 OK 时如何计算并写文件，Parameters 区能做什么？
description: 依据用户指南 §47.3.4：速查 Web 端 Surfaces 十类、Graphics Objects（Mesh/Contour/Vector/Pathline/Mirror Plane）、XY/统计/残差/报告定义图与 Plots 布局、Scenes、Reports 面板与 Parameters；各主题拆至独立 P-01 断言页。
aliases: [Fluent web surfaces, Fluent web graphics objects, Fluent web plots, Fluent web reports, Fluent web parameters]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3
    lines: "#L126968-#L128248"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent Web界面-界面控件与操作速查]]"
  - "[[Fluent Web界面-Surface构造与Vector仅cell-center限制]]"
  - "[[Fluent Web界面-结果报告OK即计算与写文件规则]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent二次曲面-Type对应方程与系数写法速查]]"
  - "[[Fluent报告定义-Average Over滑动平均口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-结果后处理与报告

> 覆盖：《Ansys Fluent User's Guide》§47.3 全节范围（`#L126968-#L128248`，`sources` 按整节登记）；本页正文详述 §47.3.4 Interacting with the Results of Your Simulation 与 §47.3.5 Working With Parameters（具体为 `#L127743-#L128248`）；§47.3.1–§47.3.3 的界面控件、求解设置与监控操作见 [[Fluent Web界面-界面控件与操作速查]] 及各 P-01 页。

## 定义

Fluent Web 界面可在求解器运行期间创建、编辑、分析结果：[§47.3.4] 提供 surfaces、graphics objects、XY/统计图、scenes 与 reports；[§47.3.5] 的 Parameters 区集中查看/修改输入输出参数（`#L127743-#L128248`）。

## Surfaces（§47.3.4.1）

原文列出十类可创建的 surface：points、lines、rakes、planes、iso-surfaces、iso-clips、transform surfaces、plane slices、sphere slices、quadric surfaces；数值会插值到平滑后的边界线上（`#L127761`）。

| Surface | 构造与取值规则 | 路径与输入 |
|:---|:---|:---|
| Point | 单个点，用于查看域中某位置变量/函数值。显示 node-value 数据时，取**相邻节点值的线性平均**；显示 cell-value 数据时，取点所在单元的值 | Results → Surfaces → Point New；输入坐标 (x,y,z) |
| Line | 含两个指定端点的线段；数据点位于线与 cell faces 的交点处，因此**间距可能不均匀** | Results → Surfaces → Line New；P0 起点、P1 终点 |
| Rake | 两端点之间**等间距**指定数量的点 | Results → Surfaces → Rake New；P0、P1、Number of points |
| Plane（仅 3D） | 沿任意平面切过求解域。三类：① 坐标系基面：在 YX、ZX 或 XY 方向的平面，由域范围限定边界；② Point and normal：由一点和该平面的法向定方向，范围取域边缘；③ Three points：由三点限定方向与范围 | Method 选 yz、xz、xy 后给对应 X、Y 或 Z 值（原文亦列点+法向、三点两类） |
| Iso-Surface | 在指定变量取常值的单元上显示结果，可基于 x/y/z 坐标或压力等变量生成；可从已有 surface 或整个域生成，并可限定到某个 cell zone | Results → Surfaces → Iso-Surface New；Field（要查看的场）、可选 Surface、可选 Zone、Min/Max 范围、Iso-Value（多个值以空格分隔） |
| Iso-Clip | 把已有 surface 在指定标量场的两个等值之间裁剪，得到只含该子范围内场值的点的新 surface | Results → Surfaces → Iso Clip New；`Clip to Values of` 指定标量，并给一个或多个 `Clip Surfaces`，点 Display |
| Transform Surface | 对已有 surface 旋转和/或平移生成新数据表面（如把复杂叶轮叶片表面旋转后画叶栅间区域），也可生成与原表面法向距离为常数的表面 | Results → Surfaces → Transform Surface New；Surface、所需旋转/平移属性，点 Display |
| Plane Slice | 输入定义平面函数的系数生成平面切片；输入 `ix`、`iy`、`iz` 与 `Distance`（线/平面到原点的距离），点 Display | Results → Surfaces → Plane Slice New（原文在 ix/iy/iz 后的“coefficient of…”变量符号处有 OCR 空缺，**待核**） |
| Sphere Slice | 球面方程 $(x-x0)^{2}+(y-y0)^{2}+(z-z0)^{2}=r^{2}$ 上所有点；输入球心 x0、y0、z0 与半径 r | Results → Surfaces → Sphere Slice New；Center 属性与 Radius，点 Display |
| Quadric Surface | 一般二次曲面函数零点集；输入二次函数各项系数（原文列出的项中有空缺，`xy、yz、zx、x、y、z` 与常数项可见，**OCR 待核**） | Results → Surfaces → Quadric Surface New；Attributes（系数项）与 Value，点 Display |

## Graphics Objects（§47.3.4.2）

Web 界面可新建、访问、显示与编辑在客户端定义的图形对象。默认用 `fieldvelocity color map` 显示（原文连写，**OCR 待核**）；**图形对象名即显示标题**；复杂图形渲染耗时过长时，可点进度条旁的 Stop 图标取消（`#L127911-#L127919`）。

| 对象 | 规则 | 路径 |
|:---|:---|:---|
| Mesh | 绘制整个或部分域的网格 | Results → Graphics → Mesh New，点 Display |
| Contour | 绘制等值线或轮廓；等值线是所选变量的等幅线（如 isotherms、isobars） | Results → Graphics → Contour New，点 Display |
| Vector | 可在整个域或所选 surface 上绘制。默认每个 cell 中心（或数据表面每个 facet 中心）画一个矢量，箭头长度与颜色表示速度大小；可改间距、尺寸、着色等；默认速度矢量，也可画其他矢量量。**始终使用 cell-center 值，不能画节点平均（node-averaged）值** | Results → Graphics → Vector New，点 Display |
| Pathline | 可视化无质量粒子在域内的流动；粒子从域中一个或多个 surface 释放 | Results → Graphics → Pathline New，点 Display |
| Mirror Plane | 镜像几何的视图相关特殊对象。可通过 Results Arc 或 Outline 创建：Results → Graphics → Views → Mirror Planes New，打开 New Mirror Plane 对话框，指定 Plane Coefficients 与 Plane Distance；Results Arc 中名称旁勾号表示显示；已有对象在 Results → Graphics → Views → Mirror Planes 访问；有多个镜像面时，用 Results → Graphics → Views Apply Mirror Planes 对话框勾选实际应用的镜像面 | 见左 |

（无图形 `-g` 模式下 Web 界面 pathlines 不可用，见 [[Fluent Web界面-启动连接与远程访问]]。）

## 绘图（§47.3.4.3）

Web 界面可生成 solution、file、profile、residual 数据的 XY 图；图窗可悬停顶部拖动重定位，非停靠时可拖底边/左边调整大小。悬停图形显示具体数值并提供绘图控件（`#L127396-#L127414`、`#L128135-#L128153`）：

- `Download plot as png`：保存为 PNG，提示选择文件名与位置；
- `Zoom`：鼠标框选放大；`Pan`：平移；`Zoom in` / `Zoom out`；
- `Auto-scale`：恢复原始尺寸与比例；`Reset Axes`：重置 X、Y 轴。

| 图类型 | 要点 | 路径与操作 |
|:---|:---|:---|
| XY Plot | 线/符号图，几乎任何已定义变量或函数都可画；点 Display 后在独立窗口显示；可交互深入查看数据 | Results → Plot → XY Plot New |
| Histogram | 条形分布图，柱宽代表组距、面积与频数成比例；可设 Auto Range、Number of Divisions、是否 All Zones 等；`Print` 在 Console 显示直方图数据细节，`Plot` 画图 | Results → Plot → Histogram |
| Cumulative | 分析力、力矩或系数在任意位置/方向上的累积发展；可设 Option（累积力/力矩或其系数）、一个或多个 Zones、Split Direction、Number of Divisions、Force Direction；点 Plot | Results → Plot → Cumulative |
| Residual Plot | 用 XY 图显示残差历史：横坐标为迭代次数，纵坐标为**对数刻度**的残差值 | 图见 §47.3.4.3.4 |
| Report Definition Plot | 有报告定义的仿真可在 Plot View 看到对应图；点图标题可切换显示其它报告定义图 | 见 §47.3.4.3.5 |
| 多图显示 | 可用 Plots View 的标题下拉逐张查看，或用右上角下拉选分块布局（如 1x3）平铺；各窗口显示哪些图及顺序可用下拉自定义 | §47.3.4.3.6 |

## Scenes（§47.3.4.4）

`Results → Scene New` 新建 scene 后，在属性编辑器启用/禁用在同一窗口显示多个图形对象；可配置不同的图形结果与图组合。Scene 可含 mesh、contour、vector、pathline 等，各对象透明度可调。

## Reports（§47.3.4.5）

`Outline → Results → Reports`。报告可覆盖 fluxes、forces、projected areas、surface and volume integrals 等。面板各报告类型：

| 报告 | 可设置/报告的量 |
|:---|:---|
| Discrete Phase | 可出具 Histogram 与 Sample Trajectories。Histogram 的 Histogram Options 含 Auto Range、Correlation、Cumulative Curve、Diameter Statistics、Histogram Mode、Percentage、Logarithmic、Weighting；Histogram Parameters 设 Divisions。Sample Trajectories 打开属性编辑器设置离散相采样轨迹输出文件 |
| Fluxes | Mass Flow、Heat Transfer、Radiation Heat Transfer、Viscous Work（通量报告） |
| System | process、system、GPGPU、time statistics |
| Surface Integrals | Axes、Area Weighted Average、Vector Based Flux、Vector Flux、Vector Weighted Average、Facet Average、Facet Minimum、Facet Maximum、Flow Rate、Integral、Mass Flow Rate、Mass Weighted Average、Standard Deviation、Sum、Uniformity Index Area Weighted Average、Uniformity Index Mass Weighted Average、Vertex Average、Vertex Minimum、Vertex Maximum、Volume Flow Rate |
| Volume Integrals | Mass Average、Mass Integral、Mass、Sum、Minimum、Maximum、Volume、Volume Average、Volume Integral |

**关键执行差异**（Note，`#L128235-#L128237`）：

- Web 界面中，点击对应面板的 **OK 时 Fluent 即计算报告定义**（不是先配置后再另点计算）。
- 启用 **Write to File** 后点 OK，Fluent 会弹出对话框要求输入文件名与位置，然后写出书面报告。

（各报告对话框细则原文引用：Flux Reports p.5354、Surface Integrals p.5359、Volume Integrals p.5363、Trajectory Sample Histograms p.5367、Sample Trajectories p.5365；详见 [[Fluent后处理报告与图形对象已知限制]]。）

## Parameters（§47.3.5）

`Outline → Parameters` 区与标准 Fluent 类似，集中访问已定义的输入参数与输出参数；定义后可在此快速查看和/或修改其值（`#L128239-#L128247`）。

## 适用范围与边界

- §47.3.4 的 surfaces/graphics/plots/reports 是 Web 界面客户端的后处理能力，受 Pro 许可范围与浏览器性能限制；大网格/图形密集场景可能受浏览器与内存影响。
- Point surface 的 node-value 取相邻节点线性平均、cell-value 取所在单元值；Vector 图只支持 cell-center 值，节点平均不可用。这两条是取值口径边界，不要互推。
- Plane Slice 的系数变量符号与 Quadric Surface 的二次项列表在原文该处有 OCR 空缺，已标待核；不要在实现中照抄猜测的系数项。
- 报告定义在 Web 端点 OK 即计算；Write to File 勾选后才会提示文件名并写文件。
- Parameters 区只是参数值的集中访问/修改入口；输入/输出参数命名与输入参数表达式限制见对应专页。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：启动、连接、许可与同步规则。
- [[Fluent Web界面-界面控件与操作速查]]：§47.3.1–§47.3.3 的界面控件、Setup 与 Solution。
- [[Fluent Web界面-Surface构造与Vector仅cell-center限制]]：Surface 取值与矢量图限制专页。
- [[Fluent Web界面-结果报告OK即计算与写文件规则]]：Reports 的执行与写文件规则专页。
- [[Fluent后处理报告与图形对象已知限制]]：报告与图形对象通用已知限制。
- [[Fluent图片保存-格式选择与限制]]：图片导出格式限制。
- [[Fluent二次曲面-Type对应方程与系数写法速查]]：quadric/二次曲面方程的通用说明。
- [[Fluent报告定义-Average Over滑动平均口径]]：报告定义的面平均/滑动口径。
- [[Ansys Fluent User's Guide]]：本页出处章。
