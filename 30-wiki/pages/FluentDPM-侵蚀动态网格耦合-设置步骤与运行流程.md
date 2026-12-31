---
type: concept
title: FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程
question: Fluent 中如何从零启用并运行侵蚀-动态网格耦合模拟，准备、设置、启动、中断和后处理各有哪些必做步骤，怎样判断已成功运行到终止条件？
description: 依据 Fluent 2024 R2 用户指南 §24.5，从建 DPM 算例与求初场、壁面启用 erosion/accretion、打开耦合设置、配置模型与步长、选择专用入口运行，到读取动网格时间步与 Accumulated Deformation 的完整操作流程。
aliases: [erosion dynamic mesh coupling workflow, Erosion Dynamic Mesh Coupling Setup, run-simulation, Accumulated Deformation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.5
    lines: "#L81288-#L81495"
related: ["[[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]", "[[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]", "[[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]", "[[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]", "[[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程

> 覆盖：《Ansys Fluent User's Guide》§24.5（#L81288-#L81495）

## 目标与完成判据

本流程用于在 Fluent 中把壁面颗粒侵蚀率与动态网格变形耦合运行，使壁面网格随累积侵蚀而移动（`#L81290`）。

**完成判据**：① 流动为稳态；② 已通过 Erosion Dynamic Mesh Coupling Setup 对话框或专用 TUI 命令启动；③ 模拟运行到设定的 Total Time of Erosion；④ 控制台与 Time Step、Elapsed Simulation Time 栏已报告动网格时间步和累计模拟时间；⑤ 可用 `Accumulated Deformation` 查看累积变形（`#L81340-#L81342`、`#L81480-#L81494`）。

## 操作步骤

1. **准备 DPM 算例**：设置流体物性、边界条件和单元区条件，建立颗粒注射，建立报告定义监测所需流场变量，设置收敛判据与求解控制，然后初始化流场并求解。应计算大量颗粒轨迹，使侵蚀分布足够平滑；也可以在未初始化流场时先进行侵蚀估计，但先让流场收敛会加快后续侵蚀-动网格模拟（`#L81308-#L81332`）。
2. **在壁面启用侵蚀条件**：在受影响壁面启用 erosion/accretion；启用后 Setup → Models → Discrete Phase 树下出现 **Erosion Dynamic Mesh** 项。完成侵蚀率计算后，在 General 页 Solver 组选 **Steady**（`#L81334`）。
3. **打开耦合设置**：Setup → Models → Discrete Phase → Erosion Dynamic Mesh Edit...，勾选 **Enable Erosion Dynamic Mesh Coupling**（`#L81346-#L81348`）。
4. **配置侵蚀与动态网格**：设置 Reference Erosion Model、Wall Material Density、平滑步数、参与壁面与自动动态网格等；各项可选值、默认值和启用条件见 [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]（`#L81356-#L81406`）。
5. **配置运行控制**：选择定步长或变步长、节点位移上限与最小/最大时间步长，指定 Total Time of Erosion、每步流动迭代数、运行时是否追踪 DPM，以及自动保存文件和图形、自动建变形报告（`#L81416-#L81474`）。
6. **从专用入口运行**：点击设置对话框中的 **Run...**，或输入 TUI 命令 `define/models/dpm/erosion-dynamic-mesh/run-simulation`；不得从 Run Calculation 页或 `solve/iterate` 启动（`#L81342`、`#L81476`、`#L81480`）。
7. **监看运行并按需中断**：控制台与 Time Step、Elapsed Simulation Time 栏显示动网格时间步和模拟时间；用 Interrupt Simulation 中断时，求解器先完成当前流动与侵蚀迭代再停止（`#L81488`）。
8. **检查结果**：达到 Total Time of Erosion 后，用附加后处理变量 **Accumulated Deformation**（Mesh... 类目）生成图形或数值报告（`#L81436`、`#L81490-#L81494`）。

## 适用前提与常见误区

- 仅可用于**稳态流**；耦合内部按准稳态推进，见 [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]（`#L81340`）。
- 若要修改动态网格设置，须先关闭 **Enable Automatic Dynamic Mesh Setup**，否则自动设置会用默认值覆盖修改（`#L81386`、`#L81404`）。
- 仅当启用 Interaction with Continuous Phase 时才可在流动计算期间同步追踪 DPM；否则每次流动计算结束后追踪一次（`#L81442`、`#L81482-#L81486`）。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]：准稳态含义与单面位移式 24.13。
- [[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]]：为何不能用 Run Calculation/solve/iterate。
- [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]]：侵蚀、动网格和运行控件的选项与默认。
- [[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]：侵蚀、变形、流动与追踪的交替顺序。
- [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]：各侵蚀模型的参数与默认。
