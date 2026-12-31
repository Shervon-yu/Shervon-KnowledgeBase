---
type: concept
title: Fluent引导工作流-几何准备参数速查
question: Fluent 引导工作流中 Extract Edges 的 auto/yes/no 三种模式与 Feature Extraction Angle 默认值是什么，多孔区域 Nonrectangular 的 Mesh Size、Thickness、Number of Layers、Feature Extraction Angle 与 Buffer Size 默认值各是多少？
description: 用户指南 §4.2、§4.10 键值速查：Extract Edges auto 在 meshing objects 少于 10,000 时提取，yes 始终、no 不提取；Feature Extraction Angle 默认 40°；多孔区 Nonrectangular 的 Mesh Size、Thickness、Buffer Size 默认 8 mm，Number of Layers 3。
aliases: [Extract Edges, Feature Extraction Angle, Nonrectangular, porous region defaults, Mesh Size, Buffer Size]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.2
    lines: "#L14924-#L15808"
  - book: Ansys Fluent User's Guide
    section: §4.10
    lines: "#L16275-#L16366"
related: ["[[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]", "[[Fluent多孔区域-缓冲层的作用与厚度]]", "[[Fluent引导工作流-Gap-Cover参数速查]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-几何准备参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.2（#L14924-#L15808）、§4.10（#L16275-#L16366）

## 查询对象与口径

本页是 P-04 查表页，汇集容忍网格工作流几何准备阶段两组按控件/参数名查值的条目：

- **Extract Edges 相关的模式与角度**：用于 CAD 导入后的 Meshing Model / Object Settings（§4.2，`#L15330`、`#L15402`）；键值为模式行为或角度默认值，角度单位为度。
- **多孔区域 Nonrectangular 的默认参数**：用于 Create Porous Regions 任务选择 Nonrectangular 时（§4.10，`#L16343-#L16355`）；长度默认值以 mm 给出，层数为整数。

## 键值表

### Extract Edges 与特征提取角

| 键 | 取值/含义 | 行为或默认值 | 出处 |
|:--|:--|:--|:--|
| Extract Edges | `auto` | meshing objects 数量**少于 10,000** 时从 CAD 几何提取边；数量超过该上限时不提取任何边 | `#L15330`、`#L15392-#L15398` |
| Extract Edges | `yes` | 不论 meshing objects 数量多少，始终提取边 | `#L15330`、`#L15392-#L15398` |
| Extract Edges | `no` | 不提取任何边 | `#L15330`、`#L15398` |
| Feature Extraction Angle | 角度字段 | 默认 **40 degrees** | `#L15402`（图注示例 Angle = 40 degrees 见 `#L15338`） |

### 多孔区域 Nonrectangular 参数默认值

| 键 | 含义 | 默认值 | 出处 |
|:--|:--|:--|:--|
| Name | 多孔区名称 | `porous-region` | `#L16345` |
| Mesh Size | 多孔区网格尺寸 | **8 millimeters** | `#L16347` |
| Thickness | 多孔区厚度 | **8 millimeters** | `#L16349` |
| Number of Layers | 沿厚度方向的层数/分割数 | **3 layers** | `#L16351` |
| Feature Extraction Angle | 多孔区特征提取角 | **40 degrees** | `#L16353` |
| Buffer Size | 多孔区缓冲层尺寸 | **8 millimeters** | `#L16355` |

## 例外与未定项

- `Extract Edges = auto` 恰好在 meshing objects = **10,000** 时的行为原文没有说明（只写 less than 10,000 与 exceeds this limit），属未定项（`#L15330`）。auto 的阈值单点解读另见 [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]。
- 多孔区 Nonrectangular 表中各默认值取自原文 “or use the default value of …”；**Buffer Size Ratio 的默认值未在 §4.10 该段给出**，本页不补猜（`#L16347-#L16355`）。缓冲层的作用与厚度示例见 [[Fluent多孔区域-缓冲层的作用与厚度]]。
- Feature Extraction Angle 在 §4.2 的默认 40° 与 §4.10 多孔区默认 40° 分属不同任务字段，本表分行列出，不互相替代（`#L15402`、`#L16353`）。
- 表中未列的控件（如 Refacet 的 Deviation/Normal Angle/Max Size、其它多孔区 Method）不在本表查询范围，见原文对应段（`#L15352-#L15362`、`#L16343`）。

## 相关

- [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]：auto 阈值 10,000 的单点断言与边界（P-01）。
- [[Fluent多孔区域-缓冲层的作用与厚度]]：缓冲层的作用与可薄至 1~2 mm 的示例（P-01）。
- [[Fluent引导工作流-Gap-Cover参数速查]]：Gap Cover 任务的 Method 与各参数键值（P-04）。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：局部加密自动生成 soft/BOI 的取值示例。
- [[Fluent对象表面网格-两条建网工作流]]：object-based 表面网格建网工作流背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
