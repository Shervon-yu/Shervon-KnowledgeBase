---
type: concept
title: Fluent涡轮性能-TurboPerformance与命名表达式适用边界
question: Fluent 的 Turbo Performance 工具可定义哪些性能表达式，EfficiencyIsentropic/EfficiencyPolytropic、MassFlowAveAbs、MassFlowInt 各用于什么，效率命名表达式受哪些流体模型与边界类型限制？
description: §14.10.6：Turbo Performance 可定义效率、总压/总温比、进出口质量流量并生成 Named Expressions 供报告监视；效率函数仅适用于理想气体、单组分真实气体或 Wet Steam 的可压流，位置限指定边界/内部面/切面/等值面；多个进出口化为单一平均流股。
aliases: [Turbo Performance, EfficiencyIsentropic, EfficiencyPolytropic, MassFlowAveAbs, MassFlowInt, 涡轮性能命名表达式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.6 Calculating Turbomachine Performance
    lines: "#L61237-#L61331"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent泵压气机与透平效率-计算公式]]", "[[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]", "[[Fluent涡轮后处理-平均云图2D云图与平均XY图设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮性能-TurboPerformance与命名表达式适用边界

## 工具与可定义量（§14.10.6 #L61237-#L61243）

Turbo Performance 用 **Named Expressions** 定义并评估涡轮性能特性，包括效率、总压比、总温比以及进出口质量流量。入口：`Domain → Turbomachinery → Turbo Performance...`，或 TUI `/define/turbo-model/performance`。

## Turbo Performance 对话框步骤（§14.10.6.1 #L61255-#L61275）

1. 从对应表面列表选 **Inlets** 与 **Outlets**（列表只筛出受支持类型）。
2. **Efficiency Type**：Isentropic 或 Polytropic。
3. **Process**：Expansion 或 Compression。
4. **Efficiency Ratio**：Total to Total、Total to Static、或 Static to Static。
5. 选择要定义表达式的性能特性；默认名称可改（自动追加整数）；点 **Define** 生成命名表达式；在 Expression Manager… 查看/编辑。
6. 点 **Report Definitions…** 打开对话框，对已定义表达式进行监视、打印、写文件、绘图（Expression Report Definition）。
7. 点 **Display** 显示所选表面。

## 效率命名表达式（§14.10.6.2 #L61277-#L61297）

在 `User Defined → User Defined → Named Expressions → New...` 中创建；效率两类函数位于 `Functions → Reduction`：**EfficiencyIsentropic** 与 **EfficiencyPolytropic**。

- **Inlets** 可为一个或多个、类型可混合；多个入口仍按**单一流股（single-stream inlet）**处理，属性为所有所选位置的平均；该平均入口作为效率计算起点。**Outlets** 对应终点。
- **Process**（Expansion/Compression）指定从入口到出口流动膨胀或压缩。
- **Ratio**（TotaltoTotal、TotaltoStatic、StatictoStatic）决定效率所用参数口径。
- 可用位置：可渗透边界（inlets、outlets、interfaces 等）、cut-planes、iso-surfaces 及表面组（groups of surfaces）。

### 适用流体与位置限制（§14.10.6.2.1 #L61291-#L61297）

- **效率仅可评估**：可压流动的（1）理想气体、（2）单组分真实气体、（3）凝结水蒸气（Wet Steam model）。
- **仅支持的位置**：Pressure Inlet、Pressure Outlet、Mass-Flow Inlet、Mass-Flow Outlet、Velocity Inlet、Pressure-far-field、Inlet Vent、Outlet Vent、Intake Fan、Exhaust Fan、Interior、Interface、Cut-plane、Iso-surface，以及上述表面的 Groups。其他边界类型不能直接作为效率函数位置。
- 多个入口或出口位置统一化为**一个**流股，以所有所选位置平均后的流动属性计算；不会逐个喷口分别给效率。

## 用 Turbo Report 计算效率（§14.10.6.3 #L61299-#L61315）

定义涡轮拓扑后，`Results → Model Specific → Turbo Post → Report...` 的 Turbo Report 对话框也可计算效率。**默认** Turbo Report 按 Total-to-Total 计算等熵与多变效率，并假设比热容 $C_p$ 与比热比 $\gamma$ 为**常数**。可用 TUI `/report/efficiency/use-in-turbo-report?` 切换到 EfficiencyIsentropic/EfficiencyPolytropic 所实现的更通用方程。

手册边界说明：对 $C_p$ 为常数的理想气体，两种方法结果几乎相同；对其它情况，**只有 EfficiencyIsentropic/EfficiencyPolytropic 通用表达式方法能给出合适的效率值**（#L61313-#L61315）。公式定义见 [[Fluent泵压气机与透平效率-计算公式]]。

## 总压比与总温比（§14.10.6.4 #L61317-#L61323）

Turbo Performance 用 **MassFlowAveAbs** 函数计算总压比与总温比。已核实的调用口径：

- 第一个参数 `Field` 为 `TotalPressure` 或 `TotalTemperature`。
- Expansion 过程：第二位置参数 `['location_1']` 为所选入口区列表，`['location_2']` 为出口区列表。
- Compression 过程：位置参数对调——`['location_1']` 为出口区列表，`['location_2']` 为入口区列表。
- 函数位于 Named Expressions 对话框的 `Functions → Reduction`。

**OCR 缺项**：原手册该处给出的完整 Named Expression 写法（如分子/分母的括号形式）在 Markdown 中缺失，本页不重建其完整公式；需按函数名与上述参数顺序在 GUI 中核对。

## 质量流量（§14.10.6.5 #L61325-#L61331）

Turbo Performance 用 **MassFlowInt** 函数计算进出口质量流量。已核实：其位置参数 `['locations']` 为 Turbo Performance 对话框中所选的入口或出口 zone 列表；函数位于 `Functions → Reduction`；详见 Fluent Expressions Language。

**OCR 缺项**：该处完整命名表达式同样未显示在 Markdown 中；本页不杜撰其精确写法。

## 适用范围与边界

- 本页是 Turbo Performance/命名表达式工具口径；数值公式页为 [[Fluent泵压气机与透平效率-计算公式]] 与 [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]。
- 效率命名表达式不同于 Turbo Report 的默认效率：后者默认常数 $C_p$、Total-to-Total；前者支持更一般热力学关系，但受上述流体模型、位置类型及单流股平均限制。
- 原手册 §14.10.6.4 与 §14.10.6.5 的完整表达式在 OCR 中缺失，已列为待核缺项，不能把截图/常识替代为原文。

## 相关

- [[Fluent泵压气机与透平效率-计算公式]]
- [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]
- [[Fluent涡轮后处理-Fourier系数变量与相位谱设置]]
- [[Ansys Fluent User's Guide]]
