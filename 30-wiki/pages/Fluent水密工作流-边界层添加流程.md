---
type: concept
title: Fluent水密工作流-边界层添加流程
question: Fluent 水密几何工作流中 Add Boundary Layers 任务如何选择偏移方法、设置层数与增长参数，并处理锐角和无效法向？
description: 依据 Fluent 2024 R2 用户指南 §3.13，按顺序说明边界层任务开关、prism control 文件限制、四种 Offset Method Type 的专属参数、layers/add-in/grow-on 设置以及锐角忽略和无效法向的球半径、切向度与重划选项。
aliases: [Add Boundary Layers watertight, Offset Method Type, invalid normals Fluent, 水密工作流边界层]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.13
    lines: "#L13344-#L13487"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Fluent水密工作流-多区控制与网格生成流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent边界层-无效法向超万时的修改开关判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-边界层添加流程

> 覆盖：《Ansys Fluent User's Guide》§3.13 Adding Boundary Layers（#L13344-#L13487）

## 目标与前提

目标：沿指定区域和表面生成边界层（prism）网格；任务可按需加入多次（#L13346）。

前提：Add Thin Volume Meshing Controls 必须位于本任务之前（#L13202）。若目标区域属于薄体积区域，它会被过滤掉、无法生 boundary layer（#L13200）。

## 有序步骤

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 设置 Add Boundary Layers? | no：不加边界层，Update 后进入下一任务；yes：在本任务内配置；yes, using prism control file：读取单个 `.pzmcontrol` 并填充字段（仅当本任务尚无其他边界层设置时）（#L13348-#L13354） |
| 2 | 填 Name | 默认名取决于 Offset Method Type（#L13364） |
| 3 | 选 Offset Method Type 并填相应参数 | 见下表（#L13368-#L13386） |
| 4 | 设 Number of Layers | 边界层最大层数（#L13388） |
| 5 | 设 Add in | 选择施加到 fluid-regions、solid-regions 或 named-regions（列表中也会列 body labels）（#L13390-#L13400） |
| 6 | 设 Grow on | only-walls（仅壁面）/ all-zones（所有表面或 zones）/ solid-fluid-interface（仅流固界面）/ selected-zones / selected-labels（#L13402-#L13412） |
| 7 | （可选）配置 Advanced Options | 锐角处忽略边界层、无效法向处修改表面网格/重划（见下节）（#L13416-#L13478） |
| 8 | （可选）Draw Regions 并提交 | 显示全部或仅流体区域；点 Add Boundary Layers；可 Revert and Edit → Update（#L13482-#L13486） |

## Offset Method Type 与专属参数

| 方法 | 含义 | 需设置的参数 |
|:---|:---|:---|
| aspect-ratio | 控制由 base boundary zone 拉伸的 prism cell 长宽比；AR 定义为 prism base length 与 prism layer height 之比（#L13370、#L13384） | First Aspect Ratio（#L13384）；Growth Rate（#L13386） |
| uniform | 每个新（子）节点初始到其父节点距离相同（#L13372） | Growth Rate（#L13386） |
| last-ratio | 控制由 base boundary zone 拉伸的 prism cell 长宽比，首层由 First Height 指定（#L13374、#L13382） | First Height；Transition Ratio（#L13380）；不填 Growth Rate（#L13382、#L13386） |
| smooth-transition | 用局部四面体单元尺寸计算每个局部 initial/total height，使体积变化率平滑；每个被膨胀三角形 initial height 按其面积在节点平均（#L13376） | Transition Ratio；Growth Rate（#L13380、#L13386） |

公共参数口径：
- **Transition Ratio**：最后一层膨胀高度与体积填充第一个单元高度之比（#L13380）。
- **First Height**：边界层第一层单元高度（#L13382）。
- **First Aspect Ratio**：第一个膨胀层的长宽比（局部膨胀底面尺寸与膨胀层高度之比）（#L13384）。
- **Growth Rate**：相邻膨胀层相对厚度；每远离壁面一层，厚度约为前一层的 growth rate 倍（#L13386）。
- **Prism control file 限制**：可读一个控制文件并追加任意多个控制，但文件不支 advanced options（锐角、无效法向等）；文件与手动控制之间的冲突系统不检查（#L13358-#L13360、#L12114）。Prism control 文件也可以在 Generate the Volume Mesh 中写出（#L13362）。

## Advanced Options：锐角与无效法向

| 选项 | 作用与规则 |
|:---|:---|
| Ignore Boundary Layers at Acute Angles? | 是否在锐角处自动忽略边界层；若尖角邻近其他带 BL 的区域，可能导致那些相邻区域的部分 BL 被移除（#L13418-#L13420） |
| Acute Angle Buffer Layers | 在 Yes 时可用；围绕被忽略的边界层面增加缓冲区层数；数值越大，被忽略的面越多（#L13422） |
| Modify Surface Mesh at Invalid Normals? | 是否在检测到 invalid normal 面时自动修改表面网格；非共形网格（Describe Geometry 启用 non-conformal）时不支持（#L13424-#L13428） |
| 无效法向的可视化 | 边界层要沿远离边界的正确方向生长需要边界表面节点有有效法向；无效法向在图形窗以球标示（#L13430-#L13454） |
| Sphere Radius Factor at Invalid Normals | 球的基准半径 = 无效位置邻近网格平均边长的一半；默认因子 0.8，使球略小于该一半边长（#L13458-#L13462） |
| Allowed Tangency at Invalid Normals | 控制无效法向面的切向度；全为 90° 角时 tangency = 1；略偏如 0.98 仍按 invalid normal 处理（#L13464） |
| Remesh at Invalid Normals? | 是否围绕无效法向区域重划；启用时用本地、非 size-function 的重划，获得球周围相近尺寸并合理过渡到周边网格（#L13466-#L13474） |

- 当 verbosity 开启时，控制台会打印每个无效法向的 x、y、z 位置（#L13478）。
- 其他全局边界层设置（Merge BL cells in regions、Gap Factor、Max/Min Aspect Ratio、Keep First Boundary Layer Height、Adjacent Attach Angle、stair-step handling、Stairstep Exposed Quads）位于 Generate the Volume Mesh（#L13480、#L13850-#L13868）。
- 多区网格中边界层不如非结构网格灵活（无 stair-stepping/gap factors，局部收缩不可预测）；建议先在无边界层下测试，再从 uniform 边界层开始，若 only-walls 不满意改试 all-zones（#L13682-#L13688）。

## 完成判据与注意

- 点 Add Boundary Layers 后生成相应边界层，可 Draw Regions 检查区域（#L13482-#L13484）。
- 读 prism control file 后仍可追加手动控制，但冲突需自行核对（系统不检查）（#L13360）。
- 若无效法向很多（>10000）且启用了 Modify Surface Mesh at Invalid Normals?，可能导致体网格生成问题；此时宜把该选项设为 No（#L12130）。

## 相关

- [[Fluent水密工作流-任务限制速查]]：边界层相关限制索引。
- [[Fluent水密工作流-体网格生成与改进流程]]：全局边界层设置与实际体网格生成。
- [[Fluent水密工作流-多区控制与网格生成流程]]：多区边界层策略。
