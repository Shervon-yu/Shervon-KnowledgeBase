---
type: concept
title: Fluent平面表面创建流程
question: Fluent 的 Plane Surface 有哪三种创建方法，坐标面法、点加法向量法、三点法各自怎么操作，命名、多平面间距与 Plane Tool 怎么用？
description: Surface→Create→Plane...。三种输入：指定坐标平面（YZ/ZX/XY 与坐标值）、面上一点与法向分量（Point and Normal）、三点坐标（Three Points）；输入为 SI。可设 Bounded 与采样点数/分辨率控制显示；Create 生成并按 plane-N 命名；修改参数后需重新 Create/Update。
aliases: [Plane Surface, Plane Tool, Fluent平面表面, YZ Plane Method, Point and Normal plane]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.7
    lines: "#L110193-#L110338"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent点结构点与线耙表面创建流程]]", "[[Fluent二次曲面表面创建流程]]", "[[Fluent等值面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent平面表面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.7（#L110193-#L110338，含 §39.1.7.1 Using the Plane Tool）。页型：P-02 操作流程。

## 目标与前提

在指定平面显示流场数据用 plane surface。3D 算例可沿**任意平面**切过求解域（3D cases only），并可一次创建多个平面（#L110195）。入口：`Domain → Surface → Create → Plane...`（Plane Surface 对话框 p.5614）。平面工具随 Plane Surface 对话框打开即出现在图形窗口；工具外观取决于所选 Method（#L110301）。

三种方法（#L110197-#L110203）：
- **Coordinate system-based**：沿 YZ、ZX、XY 方向、以域范围为界建面；用 plane tool 或被拖/输坐标移到目标位置（若用 YZ Plane 法，可沿 X 正/负方向拖动平面）。
- **Point and normal**：由一点及该点法向确定平面方向，范围到域边界；可用 plane tool 控朝向，或由某个 surface 计算法向。
- **Three points**：方向与范围由所选三点确定；可用 plane tool 直接调点与朝向。

**通用命名注意**：名称须以**字母开头**，其他字符或数字开头被拒（#L110219-#L110221、#L110241-#L110243、#L110261-#L110263）；若输入名与已有表面同名，Fluent 自动改用默认/唯一名（#L110245 附近说明）。

## A. YZ Plane / ZX Plane / XY Plane（#L110215-#L110235）

1. （可选）输入平面名；须字母开头。
   - 若一次创建多个平面，Name 字段更新为 **Name Format**，形如 `plane-x={x:+.6f}`，名反映平面坐标。例：建 3 个 YZ 平面、间距 0.05 m、从 X=2.325 m 起，名字为 `plane-x=+2.325000`、`plane-x=+2.375000`、`plane-x=+2.425000`。格式中 6 可改有效位数，`f` 表示浮点，把 `f` 改 `e` 则用指数表示（#L110223）。
2. 把平面工具拖到目标位置（图 39.13 不引）；或直接输入决定平面位置的坐标（如 YZ 平面的 X 坐标）；也可点 **Select with Mouse** 用探针（右键）在图形窗口选点（#L110225-#L110227）。
3. （可选）增大 **Surfaces** 个数以一次建多个面。
   - 指定 **Spacing**：直接输入或用工具把平面拖近/拖远（#L110229-#L110233）。
4. 点 **Create**（#L110235）。

## B. Point and Normal（#L110237-#L110255）

1. （可选）输入平面名，须字母开头。若一次建多个，Fluent 在平面名后追加递增值：例 New Surface Name 为 `plane-12`、建 3 个面、间距 0.01 m，则名 `plane-12=0`、`plane-12=0.01`、`plane-12=0.02`（#L110245）。
2. 拖 plane tool 到目标位置（图 39.14 不引）；或指定 **Point**（输坐标，或 Select with Mouse 用探针选点），再指定 **Normal**（输分量，或从某 surface、或从 view plane 计算法向）（#L110247-#L110249）。
3. （可选）增大 Surfaces 数，指定 **Spacing**（输值或拖平面工具）（#L110251-#L110253）。
4. 点 **Create**（#L110255）。

## C. Three Points（#L110257-#L110289）

1. （可选）输入平面名，须字母开头；多面时同样追加递增值（`plane-12=0`、`plane-12=0.01`、`plane-12=0.02`）（#L110265）。
2. 拖 plane tool 到目标位置（图 39.15 不引）；或指定 **Point 1、Point 2、Point 3**（输坐标，或 Select with Mouse 用探针点选）（#L110269-#L110271）。
3. （可选）进一步约束平面（#L110273-#L110281）：
   - **Bounded**：平面成为有界平行四边形，其中 3 个顶点由创建时指定的三点定义（第 4 点随之确定）。
   - **Sample Points**：在平面上指定均匀分布的数据点。
   - **Sample Density**：启用 Sample Points 时的点密度。
   - **Edge 1、Edge 2**：设置平面两方向的点密度（edge1 从点 0 到点 1，edge2 从点 1 到点 2）。
4. （可选）增大 Surfaces 数，指定 **Spacing**（#L110283-#L110285）。
5. 点 **Create**；新面加入 Outline View 的 Surfaces 分支（#L110287-#L110291）。

修改已有表面见 §39.1.13（[[Fluent表面分组编辑优先级与统计速查]]，#L110293）。

## D. Using the Plane Tool（#L110295-#L110338）

- 作用：用图形交互微调平面——从初始平面出发可平移、旋转、缩放直至位置/朝向/大小满意（如把平面放到不规则弯曲管道截面：先放附近，缩放、平移入管壁内，再转到正确朝向）；可显示网格面辅助定位（#L110297）。
- 当创建数 >1 时，窗口中出现相应数量的平面（图 39.16 不引）；工具用 **第一（首）与最后（末）平面**调位置与间距（#L110299、#L110329-#L110333）。
- **三轴点大小**：Preferences→Graphics 的 Graphics triad tool size；改后重启 Fluent 才生效（#L110307-#L110309）。
- **YZ/ZX/XY 法**：工具沿平面的垂直轴拖动（图 39.13，#L110305）。
- **Point and Normal 法**：用平面中央坐标三轴移动——可绕轴旋转、沿单轴移动，或“抓”三轴中心把点（及整个平面）重定位到域内任意处（图 39.14，#L110315）。
- **Three Points 法**：用中央坐标三轴与位于三个角的三组坐标轴操纵位置、朝向、范围——各轴可在单一平面内移动或抓中心自由移动；中央三轴还可旋转，从而带动其余三组角轴（图 39.15，#L110323）。
- **多平面**：拖动**第一个**平面会移动所有平面位置；拖动**最后一个**平面改变它们之间的间距（#L110329-#L110333）。

## 例外 / 未定项

- 原文 §39.1.7 未在此段说明 2D 算例的限制或替代方法；本页不扩充（OCR/原文覆盖范围如此）。
- 原文 Figure 39.12–39.16 为对话框/工具截图，不引（#L110211、#L110311、#L110319、#L110325、#L110335）。
- 公式式名称 `{x:+.6f}` 为格式说明，原文印刷为这种花括号写法（#L110223）。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent点结构点与线耙表面创建流程]]
- [[Fluent二次曲面表面创建流程]]
- [[Fluent等值面创建流程]]
- [[Ansys Fluent User's Guide]]
