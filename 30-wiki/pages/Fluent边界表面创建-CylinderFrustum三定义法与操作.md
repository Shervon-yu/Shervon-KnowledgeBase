---
type: concept
title: Fluent边界表面创建-CylinderFrustum三定义法与操作
question: Cylinder 对话框有哪几种定义圆柱/圆台的方法？Caps、Create Object 何时用，作为 body of influence 时为何不能勾？
description: 依据 §7.6.15.3：可由弧上三点、三点加高度点或轴两点加半径定义圆柱/圆台；Caps 可加端盖，Create Object 只有需要几何对象时勾选，用作 body of influence 时不要勾。
aliases: [Cylinder Frustum, 3 Arc Nodes, Create Object, MRF圆柱面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.15.3
    lines: "#L24248-#L24351"
related: ["[[Fluent边界表面创建-BoundingBox与Planar流程]]", "[[Fluent边界表面创建-Swept与Revolved流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界表面创建-CylinderFrustum三定义法与操作

> 覆盖：《Ansys Fluent User's Guide》§7.6.15.3（`#L24248-#L24351`）

## 适用场景与前提

Boundary → Create → Cylinder... 可在已有几何内生成圆柱面/圆台面，例如旋转叶片 MRF 区、封闭几何缺口的圆柱面（`#L24248`）。

## 三（组）定义方法与输入（`#L24252-#L24276`）

| 方法 | 输入 | 结果/注意 |
|:--|:--|:--|
| 3 Arc Nodes | 圆弧上三个点 + Radial Gap、Taper Angle、Axial Delta 1/2 | 由弧定半径/朝向，再按间隙、锥角、轴向偏移成形 |
| 3 Arc Nodes and a Height Node | 弧上三点 + 第 4 个高度节点 | 四点共面（高度为 0）时得到**平面环形面** |
| 2 Axis Locations 或 2 Axis Nodes | 圆柱/圆台半径 r1、r2 + 定义轴的两点 P1、P2 | 可手输坐标或节点 ID，也可 Select Points.../Select Nodes... 交互选点 |

## 对话框操作步骤（`#L24282-#L24306`）

1. 选定义方式并填对应参数/选点（上表）。
2. 输 **Edge Length**。
3. 需要圆形端盖时启用 **Caps**，与圆柱面一起生成。
4. 需要基于圆柱/圆台 face zones 建 geometry object 时启用 **Create Object**。
5. 点击 **Preview** 预览。
6. 满意后 **Create**；在 Object/Zone Prefix 对话框输 zone 名前缀，OK。

## 完成判据与边界

- 完成：生成圆柱/圆台面 zone（Caps 时带端盖；Create Object 时带几何对象）。
- **若圆柱/圆台用作设置尺寸函数时的 body of influence，不要勾选 Create Object**（`#L24300` 原文 Note）。
- Construct Geometry 工具也可建包围盒/圆柱/圆台（`#L24310`），其按钮级细节源文未列。
- [[Fluent边界表面创建-BoundingBox与Planar流程]]
- [[Fluent边界表面创建-Swept与Revolved流程]]
