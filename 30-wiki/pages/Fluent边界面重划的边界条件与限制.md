---
type: concept
title: Fluent边界面重划的边界条件与限制
question: Surface Retriangulation 重划边界面时，连续边 zone、多 zone、周期面、有特征边及共形重划各有什么限制？
description: 依据 §7.6.7.2–7.6.7.4：连续 edge zone 须先分离成非连续；一次只能选一个 face zone（共形重划除外）；周期面禁共形重划；关联 edge zones 不自动重划；重划结果总是三角形。
aliases: [Surface Retriangulation限制, 边界面重划条件, 共形重划前提]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.7.2–§7.6.7.4
    lines: "#L23750-#L23872"
related: ["[[Fluent特征边创建-FaceZone与FaceSeed选型]]", "[[Fluent边Zone-方向合并与分离限制]]", "[[Fluent边界面局部加密-RefineBoundaryZones七步]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界面重划的边界条件与限制

> 覆盖：《Ansys Fluent User's Guide》§7.6.7.2–§7.6.7.4（`#L23750-#L23872`）

## 查询对象与口径

边界三角化的输入约束、共形重划条件与输出（`#L23750-#L23872`）。

| 项目 | 规则 | 出处 |
|:--|:--|:--|
| 适用目标 | 提高面分辨率或把四边形面重划为三角 | `#L23756`、`#L23804` |
| 连续 edge zone | 不能直接重划；须先分离为至少两个非连续（有起终点）的 edge zones | `#L23798-#L23800` |
| 面选择数量 | 每次只能选一个边界面 zone；启用 Use Conformal Remesh 时例外 | `#L23834`、`#L23850` |
| 输入面形 | 三角或四边形 face zone 都可重划；**结果总是三角形** | `#L23834` |
| 关联 edge zones | 不会被隐式重划；存在特征边 zones 时须先重划边 zones，再重划面 | `#L23840-#L23842` |
| 共形重划（Use Conformal Remesh） | 仅当启用 Size Field 且 Reconstruction=None；要求已计算或读入 size field 文件 | `#L23852-#L23856` |
| 周期 face zones | **不能**使用共形重划 | `#L23858` |
| 多 zone 共享边界 | 仅当所有相关的 face zones 都被选中并启用共形重划时才可重划 | `#L23862-#L23864` |
| Corner Angle | 重划时保留的特征边之间的最小夹角 | `#L23860` |
| 保存 | 写网格文件时 edge zones 一并保存 | `#L23870-#L23872` |

## 未定项与边界

- Feature Modify 可按特征角分离 edge zone，多重连接节点会自动分离（`#L23788-#L23790`）；其对话框字段源文未全列。
- 重划不改变几何，只改面/边三角剖分；失败与限制应先检查上表前提。
- [[FluentBoundaryImprove-质量度量与三手段]]
- [[Fluent特征边提取的固定角判据]]
- [[Fluent边界连接-重划开关与重复面处置]]
