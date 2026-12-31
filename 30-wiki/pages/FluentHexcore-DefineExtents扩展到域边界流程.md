---
type: concept
title: FluentHexcore-DefineExtents扩展到域边界流程
question: 何时需要用 Define Hexcore Extents 让六面体核心延伸到计算域边界，操作前提、Snap 判据与告警阈值是什么？
description: 依据 §7.11.3.4（P-02）：仅 Cartesian 可让核心延伸到远场边界；可按盒或轴向对齐平面边界，间隙小于包围盒尺寸 20% 会告警；Boundary Extents 需独立、平面、轴向对齐边界，Snap 成功才可生长，Auto Align 可能永久变形几何。
aliases: [Define Hexcore Extents, Boundary Extents, hexcore延伸到边界, hexcore 20%告警]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.11.3.4
    lines: "#L27569-#L27661"
related: ["[[FluentHexcore-Cartesian与Octree选型对照]]", "[[FluentHexcore-四边形边界与前界面延伸规则]]", "[[FluentHexcore-两种Type与BufferPeel层默认值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentHexcore-DefineExtents扩展到域边界流程

> 覆盖：《Ansys Fluent User's Guide》§7.11.3.4（`#L27569-#L27661`）

## 适用前提

- 仅 **Cartesian** Type 可用；Octree 不支持把 hexcore 一直划到边界（`#L27521`、`#L27657-#L27661`）。
- 目的：让六面体核心直接延伸到计算域边界（远场/外流），边界处不再生成四面体层；可指定盒子范围或一组轴向对齐的平面边界（`#L27569-#L27573`、`#L27591`）。
- 外流问题（如外气动）远场不需边界贴合时最适用，也有助提高六面体单元数量（`#L27591`）。

## 操作流程

1. 在 Cartesian Hexcore 设置中确定计算域范围：给盒子，或给一组轴向对齐的平面边界（`#L27569-#L27573`）。
2. 如需在已拆分为独立 boundary zones 的边界上压印 quad 面，进入 **Boundary Extents** 设置。
3. Boundary Extents 只对**已拆分为独立 boundary zones、平面且轴向对齐**的边界生效；设好后 hexcore 盒坐标会**自动 snap 到所选边界**（`#L27599-#L27637`）。
4. 检查 snap 结果：若未 snap，说明核心不能生长到该边界（`#L27637`）。
5. 平面或轴不对齐时，可先用 **Auto Align** 对齐后再设；但 Auto Align 可能**永久变形几何**，须谨慎选边界（`#L27599-#L27637`）。
6. 生成后检查新 quad face zones 是否沿用原 zone 名（`#L27643`）。

## 完成判据与注意

- **Snap 判据**：hexcore 盒坐标成功 snap 到所选边界，才算可生长到该边界；未 snap 即不可达（`#L27637`）。
- **告警阈值**：若用户定义域边界与几何边界之间的间隙小于含几何包围盒尺寸的 **20%**，会显示告警（`#L27579-#L27581`）。
- **报错条件**：若几何完全位于域内部却尝试使用该选项，会报错（`#L27649`）。
- Local Refinement Regions 仅在 Cartesian 下可用且目前只支持可定向盒子（`#L27657-#L27661`）。

## 相关
- [[FluentHexcore-两种Type与BufferPeel层默认值]]
- [[FluentHexcore-四边形边界与前界面延伸规则]]
