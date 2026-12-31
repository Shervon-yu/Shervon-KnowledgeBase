---
type: concept
title: FluentDPM-DEM碰撞模型-设置与限制
question: Fluent DPM 的 DEM Collision 模型怎样设置碰撞对与接触力律，Adaptive Collision Mesh Width 默认如何取碰撞网格宽度，数值推荐自动改哪些项，有哪些使用限制？
description: 依据 Fluent 2024 R2 用户指南 §24.2.5.13，说明 DEM 碰撞适合高体积分数颗粒物料；Adaptive Collision Mesh Width 默认启用并取最大包裹直径乘 Edge Scale Factor；
aliases: [DEM Collision, Discrete Element Method, collision partner, contact force law, Adaptive Collision Mesh Width, friction-dshf-rolling]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78482-#L78630"
related: ["[[FluentDPM-碰撞聚并与破碎选项的联动]]", "[[FluentDPM-二维parcel直径与堆积因子]]", "[[FluentDPM-Parcel释放方法与粒子数公式]]", "[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-DEM碰撞模型-设置与限制

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义与适用

DEM 碰撞模型适合**颗粒体积分数高、颗粒-颗粒相互作用重要**的颗粒物料模拟（§24.2.5.11，`#L78482-#L78484`）。在 Physical Models 页 Options 勾 **DEM Collision** 启用（`#L78494`）。

## 设置要点

1. **DEM Collision Model 设置**（`#L78504-#L78510`）：
   - **Adaptive Collision Mesh Width 默认启用**：碰撞网格宽度自动取**最大包裹直径 × Edge Scale Factor**；若禁用，须给定固定静态碰撞网格宽度（长度单位）（`#L78506`）。
   - **Maximum Particle Velocity** 把颗粒最大速度限制在物理合理范围（`#L78510`）。
2. **注射**：Set Injection Properties 的 DEM Collision Partner 下拉选碰撞伙伴（默认建议用颗粒材料名）；选 none 表示该注射颗粒不参与 DEM 碰撞（`#L78516-#L78520`）。若使用滚动摩擦，须勾 **Particle Rotation**（`#L78522`）。
3. **边界**：反射边界（Boundary Cond. Type = reflect）时从 DEM Collision Partner 选碰撞伙伴（壁面材料名，带 `dem-` 前缀）；若为 none，壁面像普通 DPM 颗粒那样按 Normal/Tangent 离散相反射系数反射，适用于不按 DEM 碰撞的颗粒（如无质量颗粒）（`#L78524`）。
4. **碰撞对之间的相互作用**：点 DEM Collisions... 管理碰撞伙伴（Create/Copy/Rename/Delete/List），在 DEM Collision Settings 中对每一对碰撞伙伴选接触力律并输常数（`#L78532-#L78590`）：
   - 法向接触力律：**spring、spring-dashpot、hertzian、hertzian-dashpot**，或选 none 排除（`#L78552-#L78564`）。
   - 切向摩擦律：**friction-dshf** 或 **friction-dshf-rolling**（后者为前者扩展，含滚动摩擦）（`#L78566-#L78570`）。
   - 碰撞力律的选择与碰撞对中两伙伴的顺序无关；**未为某碰撞对指定力律即表示相应颗粒不会碰撞**；滚动摩擦只在相应 DEM 注射勾选 Particle Rotation 时才计入（`#L78592-#L78598`）。
5. **并行优化**：并行计算可启用 DPM 的 hybrid optimization method 优化 DEM 碰撞（机间均衡 + 机内 hybrid 并行多线程均衡）（`#L78600`）。

## 数值推荐（自动设置）

为在碰撞中更好保持能量，启用 DEM 碰撞后 Fluent 自动设置 Numerics 页（`#L78620-#L78630`）：

1. **禁用 Accuracy Control**，确保 DEM 时间步保持小；
2. **禁用 Automated**（Tracking Scheme Selection 下）；
3. **Tracking Scheme 选 implicit**。

## 使用限制

以下情形不能使用 DEM 碰撞模型（`#L78604-#L78618`）：轴对称几何；动网格运动；Eulerian wall film 模型；壁面剪应力边界条件；壁面 Marangoni 应力边界条件；**DEM 颗粒接触时不发生颗粒间传热**。

## 相关

- [[FluentDPM-碰撞聚并与破碎选项的联动]]：随机碰撞/聚并与破碎选项。
- [[FluentDPM-二维parcel直径与堆积因子]]：2D/3D 同质量包裹以共用弹簧-阻尼参数。
- [[FluentDPM-追踪数值格式与AccuracyControl]]：DEM 自动禁用的数值选项。
