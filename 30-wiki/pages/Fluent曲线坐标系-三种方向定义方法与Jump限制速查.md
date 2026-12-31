---
type: concept
title: Fluent曲线坐标系-三种方向定义方法与Jump限制速查
question: Fluent 曲线坐标系新建对话框有哪些字段，Diffusion、Base Vector、Vector Projection 三种方法各填什么、Jump 限制清单有哪些？
description: Fluent 曲线坐标系新建对话框的字段与填法：Diffusion、Base Vector、Vector Projection 如何定义 Dir0/Dir1，Dir2 如何由叉乘得到，以及 Jump 的适用限制。
aliases: [Curvilinear Coordinate System dialog, CCS Jump, Diffusion direction, Vector Projection Alignment Vector]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.5
    lines: "#L37601-#L37725"
related: ["[[Fluent曲线坐标系-方向定义方法与限制]]", "[[Fluent局部参考系-创建字段与运动定义速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent曲线坐标系-三种方向定义方法与Jump限制速查

## 查询对象与口径

- 入口：Setup → Curvilinear Coordinate System → New...；先选作用 Cell Zones，再分别设 Dir0、Dir1（`#L37607-#L37617`）。
- 方向约定：Dir2 = Dir0 × Dir1，保证右手正交；一旦两方向确定，第三方向不需输入。

## 对话框字段与三种方法

| 字段/方法 | 取值或填写内容 | 适用情形 |
|:---|:---|:---|
| Name | 坐标系名称 | 必填 |
| Select Cell Zones | 选择应用 CCS 的 cell zones | 必填 |
| Direction 0 / Direction 1 | 各自独立选方法并配置；两者不得共线 | 必填 |
| Direction 2 | 由 `D0 × D1` 自动生成，只读 | — |
| Diffusion | Start face zone、End face zones；可为几何开放两端或闭合回路用 Jump 缝 | 适合沿几何走向平滑变化的开放/回路几何（`#L37626-#L37650`） |
| Base Vector | 输入常向量分量（X/Y/Z） | 方向不随空间变化；不贴合弯曲走向时勿用（`#L37651-#L37665`） |
| Vector Projection | 输入 Alignment Vector（X/Y/Z），投影到主方向法平面；**仅 Direction 1 可选** | 第二方向需贴合弯曲主方向（如线圈 Dir1 用 +Z 投影）（`#L37666-#L37686`） |
| Visualize Direction Vectors | 选项 Direction0/Direction1/Direction2、Auto Scale、Draw Mesh、Scale、Skip；Display 预览 | 保存前检查方向场；内部边界可能不显示（`#L37687-#L37701`） |
| Jump（闭合回路） | 在闭合回路开口处用 coupled wall 作为 Jump 边界；保持 Start/End 断开 | 仅闭合回路；开放端错误 |

## Jump 与 periodic 限制清单

- periodic face zones 不出现在可选 Start/End/Jump 列表中，不能选（`#L37703-#L37725`）。
- 每闭合回路至多一个 Jump；同一 thread ID 的 4 coupled walls 设一个 Jump 等同全部，破坏其它回路。
- 多闭合回路共享同一 thread ID 只能定义一个；不同 thread ID 可每回路各一个。
- 线圈示例：Dir0 用 Diffusion 的 Start/End 端面；Dir1 不能用 Diffusion，也不要用 Base Vector +Z（不贴曲率），应选 Vector Projection + Alignment Vector Z=(0,0,1)（`#L37666-#L37686`）。

## 未定项

- 原文方向场可视化图（6.30–6.38）为几何示意，不逐图转述；命令/复选框拼写以 `#L37601-#L37725` 原文为准。

## 相关

- [[Fluent曲线坐标系-方向定义方法与限制]]
- [[Fluent局部参考系-创建字段与运动定义速查]]
- [[Ansys Fluent User's Guide]]
