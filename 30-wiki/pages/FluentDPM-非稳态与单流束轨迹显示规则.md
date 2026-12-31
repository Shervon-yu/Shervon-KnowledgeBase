---
type: concept
title: FluentDPM-非稳态与单流束轨迹显示规则
question: Fluent 在同一求解状态重复显示轨迹时随机轨道为何相同；非稳态颗粒追踪下 Display 显示什么、为何推荐 point 样式且不能用 Pulse；只显示单条颗粒流时稳态与非稳态各显示哪些颗粒？
description: 依据 Fluent 2024 R2 用户指南 §24.9.1（P-01 单点断言）：同一求解状态多次显示轨迹得到完全相同的随机轨道，因为采用同一种子，便于在同一轨迹上后处理不同变量；非稳态追踪点击 Display 只显示颗粒当前位置，推荐 Track Style 选 point，且 Pulse 不可用；
aliases: [unsteady particle tracks display, Track Single Particle Stream, identical random tracks, same seeding]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82623-#L82655"
related: ["[[FluentDPM-轨迹绘图选项与样式速查]]", "[[FluentDPM-逐步行轨迹报告设置流程]]", "[[FluentDPM-非稳态当前颗粒位置报告与样本格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态与单流束轨迹显示规则

> 覆盖：《Ansys Fluent User's Guide》§24.9.1（#L82591-#L82833）。页型：P-01 断言页。

## 单点断言

**同一求解状态多次显示轨迹会得到完全相同的随机轨道（相同种子），而非稳态追踪的 Display 只显示颗粒当前位置、不能 Pulse，单流束显示的是该注射流的全部颗粒而非单个颗粒时间历程**（§24.9.1，`#L82625-#L82655`）。

## 依据

1. **重复显示一致性**：Displaying tracks multiple times at the same solution state will result in identical random tracks，原因："same seeding is used"，以便在同一颗粒轨迹上后处理不同变量（`#L82625`）。
2. **单颗粒流选项**：勾选 **Track Single Particle Stream** 并填 **Stream ID** 可只显示单条颗粒流；Stream ID 可用 Injections 对话框列出注射颗粒流（List Injection Initial Conditions），控制台打印数据第一列为流 ID（`#L82629-#L82633`）。
   - 非稳态追踪时，该注射流相关的**全部颗粒**都会被显示；显示数据**不对应单个颗粒的时间历程**（`#L82635`）。
3. **非稳态显示**：非稳态颗粒追踪模拟点击 **Display** 只显示颗粒当前所在位置；因显示的是单个位置，通常应在 Track Style 下拉中选 **point**；**Pulse 按钮选项对非稳态追踪不可用**（`#L82653-#L82655`）。
4. **稳态脉冲**：Pulse 在稳态可用，动画中按钮变 Stop !；可启用 Save Pulse Animation 保存视频/图片（`#L82641-#L82649`）。Pulse 适用样式见 [[FluentDPM-轨迹绘图选项与样式速查]]。

## 相关

- [[FluentDPM-轨迹绘图选项与样式速查]]：样式、属性、导入与过滤。
- [[FluentDPM-非稳态当前颗粒位置报告与样本格式]]：非稳态 Current Position 文件报告。
- [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：随机数重播种开关。
