---
type: concept
title: Fluent水密工作流-线性网格阵列创建流程
question: Fluent 水密几何工作流中 Add Linear Mesh Pattern 如何从 CAD 对象创建线性阵列，以及自定义编号和自定义 pattern 怎么启用？
description: 依据 Fluent 2024 R2 用户指南 §3.23，列出任务插入位置、对象选择、轴与 pitch 估计、单位总数、预览与对齐高亮、自定义编号字段的命名行为，以及 Share Topology 和限制。
aliases: [Add Linear Mesh Pattern, linear mesh pattern, 线性网格阵列, 电池网格阵列]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.23
    lines: "#L14266-#L14507"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent线性网格阵列-自定义图案脚本规则速查]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-线性网格阵列创建流程

> 覆盖：《Ansys Fluent User's Guide》§3.23 Adding Linear Mesh Patterns（#L14266-#L14507）

## 目标与前提

目标：基于一个或多个 CAD parts 创建线性排列的网格阵列，简化电池等需要多个线性等距部件的几何网格化（#L14268）。

前提与插入位置：须在 Generate Surface Mesh 任务之后、Describe Geometry 任务之前添加；但若需要被选中的对象会在表面网格末尾被合并，则必须在执行 Generate Surface Mesh 之前就把本任务插入工作流，以避免对象被合并（#L14272）。后续还需要 Shared Topology 任务来保证阵列单元正确连接（#L14334）。

## 有序步骤

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 填 Name 或默认名 | 新网格阵列的名称（#L14274） |
| 2 | 选要阵列的 object(s) | 选中的 parts 在图形窗高亮（#L14276） |
| 3 | 设 Estimate Both Axis and Pitch? | 可选只估计 Pitch（默认）或同时估计轴方向与 pitch；估计只发生一次（在选择对象或改变该选项时）（#L14286-#L14290） |
| 4 | 填 Axis Direction | 归一化的 X、Y、Z 分量（#L14292） |
| 5 | 填 Pitch | 阵列单元间的位移因子/间距（#L14294） |
| 6 | 填 Total Number of Units | 阵列要创建的总单元数（#L14296） |
| 7 | 点 Preview Pattern | 预览只包含拟定单元数的轮廓、轴向与间距；可反复调整并重预览（#L14298） |
| 8 | 设 Highlight Unit Alignment? | 添加后高亮单元间界面，便于检查对齐；错位可导致电池单元 share topology 失败（#L14304） |
| 9 | 若要自定义编号/图案：设 Invoke Custom Numbering or Pattern? | 选 yes 展开 First Unit First Number、First Unit Second Number、Use Custom Pattern? 等字段（#L14306-#L14320） |
| 10 | 点 Add Linear Mesh Pattern | 阵列出现在图形窗；之后可 Revert and Edit → Update 或 Cancel（#L14322-#L14330） |

## 自定义编号字段行为

| 字段 | 规则与示例 |
|:---|:---|
| First Unit First Number | 追加到第一个单元 meshing 对象名末尾（#L14308） |
| First Unit Second Number | 也追加到第一个单元名末尾，并决定阵列对象的标签递增步长；Fluent 内部根据这两个数计算重复 cell 数（#L14312-#L14316） |
| 两数均为 1 | 所选 part 名 `cellpart` → 第一个单元 `cellpart_1`，后续 `cellpart_2`、`cellpart_3`…（#L14318） |
| Second Number = 4 | 表示一个单元内 4 个电池；第一单元名为 `cellpart_1` 并追加后缀按步长递增为 `cellpart_1-4`，后续单元为 `cellpart_5-8`、`cellpart_9-12`…（#L14318） |
| Use Custom Pattern? | 选 yes 可在下方输入字段填入自定义 pattern；语法与键值规则见 [[Fluent线性网格阵列-自定义图案脚本规则速查]]（#L14320） |

## 完成判据与限制

- 成功判据：点 Add Linear Mesh Pattern 后网格阵列出现在图形窗，可用 Highlight Unit Alignment? 检查单元界面是否对齐（#L14322、#L14304）。
- 阵列单元要正确连接，必须同时使用 Shared Topology 任务（#L14334）。
- 不能基于已经用于现有 mesh pattern 的对象再创建新的线性阵列（#L14338）。
- 不能对含 voids 的 parts/objects 建 pattern；也不能用已用于另一个 pattern 的 part（#L12084-#L12086）。
- 自定义 pattern 脚本可同时定义多个 pattern；其键值表与命名规则见配套速查页（#L14344、#L14356）。
- 原文自定义 pattern 的语法模板在 OCR 抽取中缺失（#L14360 附近只出现参数释义），本页只写文字明确说明的参数语义，不编造示例语法。

## 相关

- [[Fluent线性网格阵列-自定义图案脚本规则速查]]：自定义 pattern 脚本的键值与规则。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：阵列之后用共享拓扑连接单元。
- [[Fluent水密工作流-任务限制速查]]：pattern 与体网格相关限制索引。
