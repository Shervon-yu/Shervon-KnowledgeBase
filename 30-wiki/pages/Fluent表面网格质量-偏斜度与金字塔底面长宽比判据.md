---
type: concept
title: Fluent表面网格质量-偏斜度与金字塔底面长宽比判据
question: Fluent 用 Face Limits 评估 3D 面网格质量时，默认度量是什么，最大/平均偏斜度多少算好，金字塔底面四边形长宽比阈值及超限处置是什么？
description: 依据 §6.3.3.1：生成体网格前 Report → Face Limits 默认度量 skewness；3D 面网格最大偏斜度 <0.9、平均 0.4 为 good；金字塔底面四边形 aspect ratio 须 <8，否则面高度偏斜，应回溯前处理器降 AR 或更缓增长重建 prisms。
aliases: [Face Limits, Report Face Limits, pyramid aspect ratio, 面网格质量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.1
    lines: "#L19792-#L19804"
related: ["[[Fluent网格偏斜度-取值分级速查]]", "[[FluentAspectRatio-边长度比定义与适用单元]]", "[[FluentAspectRatio-质心距离法与单位立方体1732]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]", "[[Fluent二面角-仅适用面且范围0到180]]", "[[Fluent边界单元质量-四面体最大偏斜度下界]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面网格质量-偏斜度与金字塔底面长宽比判据

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.1（#L19792-#L19804）

## 查询对象与口径

查询生成体网格**之前** `Report → Face Limits...` 的面质量限值：用于预判整体网格质量；默认质量度量为 **skewness**，也可报告 aspect ratio 或面 zone 的 size change 范围（#L19794-#L19796）。数值判据针对 **3D 面网格**。

## 键值表

| 键 | 判据 / 要求 | 出处 |
|---|---|---|
| 3D 面网格 skewness | maximum **< 0.9**、average **0.4** 为 good；最大值越低越好 | #L19794 |
| 默认质量度量 | skewness | #L19796 |
| 金字塔（pyramid）底面四边形 aspect ratio | 在生成 pyramid 单元层**之前**检查将构成底面的四边形；应 **< 8** | #L19796 |
| 底面 aspect ratio > 8 的后果 | 金字塔三角形面会高度偏斜（highly skewed） | #L19796 |
| 超限处置 A：四边形来自其他 preprocessor | 回到该前处理软件降低相关面的 aspect ratio | #L19800 |
| 超限处置 B：四边形在 prism 层构建中产生 | 用更渐进的 growth rate 重建 prisms | #L19802 |
| prism 面的附加检查 | 在即将生成 prism 的边界处检查三角面 skewness；生成后检查期间新建三棱面的 skewness | #L19804 |

## 未定项

- average 0.4 原文表述为 “a maximum of less than 0.9 and an average of 0.4 are good”；可确定 maximum <0.9 且越低越好，不要把 average 改写为其他不等式（#L19794）。
- 此处 aspect ratio 指面/单元最长边比最短边的一般定义；Fluent Aspect Ratio 的质心距离定义见 [[FluentAspectRatio-质心距离法与单位立方体1732]]（#L19996、#L20006、#L20138-#L20140）。
- 原文未给 Face Limits 的 aspect ratio/size change 具体合格阈值；本页只列上述 skewness 与 pyramid 底面判据（#L19794-#L19804）。

## 相关

- [[Fluent网格偏斜度-取值分级速查]]：skewness 的取值分级。
- [[Fluent网格偏斜度-等角偏差公式与适用单元]]：skewness 的归一化等角定义。
- [[FluentAspectRatio-边长度比定义与适用单元]]：一般 Aspect Ratio 定义。
- [[FluentAspectRatio-质心距离法与单位立方体1732]]：Fluent Aspect Ratio 定义与 1.732 示例。
- [[Fluent网格质量评价指标]]：求解器侧指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.3.3.1 原文。
