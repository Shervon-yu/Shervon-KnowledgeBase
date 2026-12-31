---
type: concept
title: FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取
question: 侵蚀-动态网格耦合启动后每步按什么顺序交替侵蚀、网格变形、流动迭代和颗粒追踪，什么条件算运行完成，中断何时生效，结果在哪里读取？
description: 依据 Fluent 2024 R2 用户指南 §24.5，按顺序说明侵蚀模块算侵蚀率、动网格伪稳态变形、指定流动迭代、按条件追踪 DPM 并更新源项、循环至侵蚀总时间；中断先完成当前迭代，Accumulated Deformation 用于后处理。
aliases: [erosion dynamic mesh run sequence, Interrupt Simulation erosion, Accumulated Deformation, Elapsed Simulation Time]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.5
    lines: "#L81476-#L81494"
related: ["[[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]", "[[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]", "[[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取

> 覆盖：《Ansys Fluent User's Guide》§24.5（#L81476-#L81494）

## 目标与完成判据

在设置对话框点击 **Run...**（或经 TUI 入口）后，求解器进入侵蚀-动网格耦合循环。**完成判据**是运行至 Total Time of Erosion；完成时可用 `Accumulated Deformation` 做后处理（`#L81436`、`#L81480`、`#L81490-#L81494`）。

## 循环顺序

1. **算侵蚀率**：侵蚀模块计算壁面侵蚀率并交给动态网格模块（`#L81482`）。
2. **网格变形**：动态网格模块执行网格变形的伪稳态模拟（`#L81482`）。
3. **稳态流动迭代**：求解器执行设定数量（Iterations per Flow Simulation）的稳态流动计算（`#L81484`）。
4. **颗粒追踪**：若启用 Solve DPM during Flow Simulation，则流动计算期间按 DPM Iteration Interval 调用颗粒追踪器；否则在流动计算结束后追踪一次（`#L81484-#L81486`）。
5. **更新相间源项**：每次颗粒追踪都更新 DPM 源项（`#L81486`）。
6. **重复**：回到第 1 步继续下一动网格循环，直至达到 Total Time of Erosion（`#L81486`）。

## 读取运行状态与中断

- 控制台的输出、界面中的 **Time Step** 栏与 **Elapsed Simulation Time** 栏报告动网格时间步及模拟时间，用于确认循环正在推进（`#L81488`）。
- 使用 **Interrupt Simulation** 时，求解器会先完成当前正在执行的流动与侵蚀迭代，再停止；不会在迭代中途强停（`#L81488`）。

## 后处理

- 达到终止时间后，可在后处理中使用附加变量 **Accumulated Deformation**（Mesh... 类目）显示云图或生成数值报告，反映所有变形壁面的累积变形（`#L81490-#L81494`）。
- 若启用了 Automatic Mesh Deformation Report，还可直接查看自动创建的最大累积变形报告图，见 [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]（`#L81462-#L81474`）。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]：运行前后的准备、配置与后处理步骤。
- [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]：Total Time、流动迭代数与 DPM 开关。
- [[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]：哪些入口能启动该循环。
