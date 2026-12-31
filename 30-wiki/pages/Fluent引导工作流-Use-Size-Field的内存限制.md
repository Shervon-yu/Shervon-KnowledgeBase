---
type: concept
title: Fluent引导工作流-Use-Size-Field的内存限制
question: Fluent 引导工作流生成体网格时，为什么启用 Use Size Field 后内存需求会随处理核数增长并受机器规模限制，关闭后有什么好处？
description: 用户指南 §4.23：启用 Use Size Field 时，尺寸场因未正确分布式存储而在每个处理核上被复制，核数越多额外内存越大并受机器规模限制；关闭后内存需求更少，可在有限内存下使用更多核，从而更快生成体网格。
aliases: [Use Size Field memory, size field replicated each core, 体网格生成内存, 尺寸场内存限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.23
    lines: "#L17265-#L17360"
related: ["[[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]", "[[Fluent引导工作流-Global-Minimum默认值的推导规则]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent并行网格生成-AutoPartition适用与线程控制]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Use-Size-Field的内存限制

> 覆盖：《Ansys Fluent User's Guide》§4.23 Generating the Volume Mesh（#L17265-#L17360）

## 定义

**Use Size Field** 是 Generate the Volume Mesh 任务中的开关，决定生成体网格时是否使用尺寸场（size fields）（《Ansys Fluent User's Guide》§4.23，`#L17307`）。关闭后，体网格尺寸由 Octree/Boundary Size Ratio、Buffer Layers、Tet/Poly Growth Rate 等参数控制（`#L17309-#L17321`，键值见 [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]）。

## 单点断言：尺寸场按核复制，核数越多越耗内存

**启用 Use Size Field 时，尺寸场没有以正确分布的方式存储，而是在每个处理核上被复制；因此核数增加会带来额外内存需求，并可能受机器规模限制；关闭尺寸场后内存需求更少，可以在有限内存下使用更多核，从而更快生成体网格**（`#L17307`）。

| 状态 | 内存与核数的关系 | 结果 | 依据 |
|:--|:--|:--|:--|
| **Use Size Field 开启** | 生成体网格可能要求额外内存，因为处理核数增加时尺寸场在每个核上复制（未正确分布式存储） | 使用尺寸场受机器规模限制 | `#L17307` |
| **Use Size Field 关闭** | 不使用尺寸场时内存需求更少 | 在有限内存下仍可使用更多核，从而更快生成网格 | `#L17307` |

**依据**：原文说明生成体网格时若使用尺寸场，因 size field 未 proper distribution 而在每个 processing core 上 replicated；核数增加时内存需求随之增加，使用尺寸场受机器规模限制；不使用尺寸场时内存需求减少，可以在有限 RAM 下使用更高核数，因而网格生成更快（`#L17307`）。

## 适用范围与边界

- **适用环节**：§4.23 **Generate the Volume Mesh** 任务的 Use Size Field 选项（`#L17307`）；与前面选择/计算尺寸场的字段不同，见 [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]（P-05）。
- **无定量公式**：原文只给出“每核复制、核数越多内存越大、受机器规模限制”的定性关系，没有给出内存估算公式或具体核数阈值；本页不编造数值。
- **关闭后不是没有尺寸要求**：关闭尺寸场后改用 Octree/Boundary Size Ratio、Buffer Layers、Tet/Poly Growth Rate 三组参数，其默认值与适用条件见 P-04 [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]（`#L17309-#L17321`）。
- **默认值未在原文写明**：Use Size Field 自身在摘录中未写出默认开关状态；本页只断言其内存机制与关闭后的收益（`#L17307`）。
- **同任务其它选项不在本页**：Enable Parallel Meshing for Fluids、Quality Improve Limit、Quality Method、Octree Peel Layers、Tet-Prism Stairstep Exposed Quads 等属参数查值，不并入本页单点结论（`#L17269-#L17347`）。

## 相关

- [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]：关闭 Use Size Field 后的体网格参数与默认值（P-04）。
- [[Fluent引导工作流-Global-Minimum默认值的推导规则]]：全局最小值默认值如何由尺寸控制推导（P-01）。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：wrap/target 尺寸场的分工与三种计算范围（P-05）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：边界层方法选型及并行化背景（P-05）。
- [[Fluent并行网格生成-AutoPartition适用与线程控制]]：并行网格生成与核数控制背景。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：尺寸场基本概念。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
