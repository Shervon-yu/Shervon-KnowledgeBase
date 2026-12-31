---
type: concept
title: FluentWrapping-算法步骤与适用边界
question: Wrapper 为什么能从不干净 CAD 自动生成水密表面？六步机理与适用边界是什么？
description: 依据 §7.7.1：Wrapping 用粗笛卡尔网格覆盖所选对象并细化、标相交单元、沿非相交区域边界抽界面、把节点投影到原几何、再平滑交换后处理，得到水密面片表面。
aliases: [Wrapping六步, 包裹算法, watertight surface]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1
    lines: "#L24600-#L25135"
related: ["[[FluentWrapping-几何恢复等级与分辨率因子]]", "[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[Fluent对象表面网格-两条建网工作流]]"]
supersedes: []
updated: 2026-12-31
---

# FluentWrapping-算法步骤与适用边界

> 覆盖：《Ansys Fluent User's Guide》§7.7.1（`#L24600-#L25135`）

## 单点断言

Wrapping 在带间隙与重叠的输入几何上覆盖笛卡尔网格，沿包围材料点的非相交区域边界抽取并投影，得到连接良好的**水密面片表面**，从而免去大量手工清理（`#L24600-#L24610`、`#L24648-#L24650`）。

## 六步机理（`#L24650-#L24666`）

1. 在所选对象（含间隙、重叠）上覆盖粗笛卡尔网格成连续区域，自动清理几何并建立水密表示。
2. 按尺寸函数细化该笛卡尔网格。
3. 计算笛卡尔网格与输入几何的交集，识别并标记相交单元。
4. 在包围材料点的非相交笛卡尔区域边界抽取界面，并沿相交单元边界生成面片。
5. 把面片节点投影到输入几何的面与特征边；压印边、按原几何对象恢复并划分 zones。
6. 后处理改进表面质量：平滑、交换、删除退化边与孤岛边、按需相交重划、按尺寸函数/尺寸场重新划表面。

## 边界

- 以阶梯状笛卡尔网格近似再投影，薄间隙需更细单元（`#L24688`）。
- 目标可为 Individually（每对象各自协调表面）或 Collectively（合并为单一连通 mesh object）；只抽流体体时可给流体体加一个材料点，再在外部加材料点消除内部 void（`#L25006-#L25018`、`#L25032`）。
- face zones 很多时包装明显变慢，可先按相同边界条件合并（`#L25052`）。
- 尺寸与孔洞硬约束见互链页。
- [[FluentWrapping-FixHoles孔洞探测与修补选项]]
- [[FluentWrapping-几何恢复等级与分辨率因子]]
