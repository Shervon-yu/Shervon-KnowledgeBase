---
type: concept
title: Fluent粒子历史数据-稳态导出步骤与格式
question: 稳态 DPM 粒子轨迹历史数据怎样从 Fluent 导出为 CFD-Post、FieldView 或 EnSight，EnSight 的 .new.encas 文件为什么必须读新文件？
description: 说明 File→Export→Particle History Data 的步骤：可选 File Type（CFD-Post、FieldView、EnSight、Geometry…
aliases: [Fluent粒子历史数据导出, Fluent Particle History Data, Fluent Export Particle History, Fluent DPM轨迹导出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.16 Exporting Particle History Data for a Steady Solution
    lines: "#L33231-#L33284"
related:
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Fluent后处理导出-一般限制与节点力口径]]"
  - "[[Fluent多相流模型设置流程与体积分数格式]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent粒子历史数据-稳态导出步骤与格式

> 覆盖：《Ansys Fluent User's Guide》§3.16（#L33231-#L33284）。页型：P-02 操作流程页。

## 目标与前提

`File → Export → Particle History Data...` 把粒子轨迹历史数据导出供后处理查看（《Ansys Fluent User's Guide》§3.16，#L33231-#L33235）。该入口用于导出**稳态解**或**单个瞬态粒子步**；瞬态计算过程中的自动导出另见 [[Fluent瞬态计算-自动导出设置与限制]]（#L33235-#L33241）。


## 有序步骤
### 操作步骤（图 3.11 界面截图不引）

| 步骤 | 操作与可选值 | 出处 |
|:---|:---|:---|
| 1. File Type | 可选 **CFD-Post**、**FieldView**、**EnSight**、**Geometry**（`.ibl`）；启用 Unsteady Particle Tracking 时 Geometry 不可用。选 EnSight 前须先用 `File → Export → Solution Data...` 写好 EnSight Case Gold 文件 | #L33237-#L33247 |
| 2. Injections | 从预定义 injections 列表选择要导出的粒子来源 | #L33249-#L33251 |
| 3. Exported Particle Variables... | 在 Reporting Variables 中选要导出的粒子变量；**Particle Residence Time 不在可选列表但总是导出**；若启用了 Color by 变量，选其分类与变量 | #L33251-#L33257 |
| 4. Skip | 只想保留部分轨迹时设置 Skip 以跳过轨迹、减小文件 | #L33257-#L33261 |
| 5. Coarsen | 减小粒子轨迹点数；**仅对稳态粒子轨迹有效**；导出到 EnSight 时该值减小跟踪期临时文件大小、对最终轨迹精度影响小，最终导出到 EnSight 的每轨迹步数由 Number of Particle Time Steps 决定 | #L33261-#L33269 |
| 6. Particle File Name | 输入文件名（必要时含路径）或 `Browse...` 选择 | #L33271-#L33273 |
| 7. EnSight Encas File Name | 仅 EnSight：输入或 Browse 选 Solution Data 导出的 `.encas`；Fluent 生成新文件名为原文件名 root 加 `.new`（`test.encas` → `test.new.encas`），**应读取这个新文件**；若不指定则须手工创建合适的 `.encas` | #L33273-#L33281 |
| 8. Number of Particle Time Steps | 仅 EnSight：导出稳态粒子轨迹时输入粒子时间步数 | #L33277-#L33283 |
| 9. Write | 执行导出；EnSight 时同时写 `.mpg` 和 `.mscl` 文件 | #L33283-#L33284 |
| 10. Close | 关闭对话框 | #L33283-#L33284 |


## 完成判据与注意

- **瞬态自动导出**粒子历史数据用 Automatic Export 的 `Particle History Data Export...`，命名、Separate Files 与 `.encas` 联动规则见 [[Fluent瞬态计算-自动导出设置与限制]]。
- Coarsen 仅对稳态轨迹有效；瞬态粒子步导出时不能靠它压缩（#L33261-#L33269）。
- 导出粒子轨迹属于 DPM 后处理；DPM 模型与稳态/瞬态追踪的适用条件见 [[Fluent多相流模型设置流程与体积分数格式]]。
- 与 Solution Data 导出的通用限制（平台、节点力等）分属不同入口，见 [[Fluent后处理导出-一般限制与节点力口径]]。


## 相关

- [[Fluent瞬态计算-自动导出设置与限制]]：瞬态自动导出粒子历史数据的定义步骤。
- [[Fluent后处理导出-一般限制与节点力口径]]：导出数据的通用限制。
- [[Fluent多相流模型设置流程与体积分数格式]]：DPM/多相流设置基础。
- [[Ansys Fluent User's Guide]]：§3.16 原文。