---
type: concept
title: FluentDPM-File注射的稳态与非稳态格式规则
question: Fluent DPM 的 File 注射如何由文件头判定稳态/非稳态模式，稳态文件用于非稳态追踪、非稳态文件用于稳态追踪各会怎样，Start Flow-time in File 与 Repeat Interval in File 如何计算和循环？
description: 依据 Fluent 2024 R2 用户指南 §24.3.13，说明稳态文件两模式均可用、非稳态文件仅非稳态追踪可用且用于稳态追踪会报错；无文件头按稳态兼容、期望格式文件头决定模式；稳态文件在非稳态追踪中每行每个注射时间步生成新包裹，第10/11列只作质量一致性检查；非稳态文件两行头、每行含 flow-time（第13列），严格递增，到对应流时间只注入一个包裹一次；
aliases: [file injection, steady file format, unsteady file format, Start Flow-time in File, Repeat Interval in File]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-瞬态注射与瞬态Profile文件规则]]", "[[FluentDPM-注射物性-曳力律的可用条件与必填参数]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-File注射的稳态与非稳态格式规则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 两种模式与判定

File 注射按文件格式分两种模式（§24.3.13，`#L79727-#L79745`）：

- **稳态文件（steady file）**：稳态与非稳态颗粒追踪均可用。
- **非稳态文件（unsteady file）**：**仅非稳态颗粒追踪可用；用于稳态颗粒追踪会报错**。
- **文件头决定模式**：文件无文件头时为向后兼容按稳态文件处理；含期望格式文件头时由文件头信息决定稳态或非稳态模式。
- 非稳态文件可按下述数据化简方法转成稳态注射文件（§24.3.13 引 Data Reduction of Samples，`#L79735`）。

## 稳态文件格式规则

- 文件形式为若干行带括号的数值条目，所有数值用科学浮点记法、**SI 单位**；括号必填，名称可选；每行对应一次注射（`#L79749-#L79751`）。
- 稳态颗粒追踪采样生成的文件格式相似，可直接用作稳态注射文件；可带可选的**两行文件头**（采样自动生成），首行可把 `z=4` 换成任意不含空白的标签，其余头内容不得改，元素间可加空白（`#L79753-#L79759`）。
- **用于非稳态追踪**：对文件每一行条目，在**每个注射时间步**按常规生成一个新颗粒包裹；注射时间步默认等于全局流体流动时间步，可在 DPM 对话框改（`#L79761`）。
- **第 10、11 列（mass 与 frequency）不用于生成颗粒**，只用于与第 9 列指定颗粒质量做一致性检查；不检查颗粒质量与第 7 列粒径的一致性；把第 10、11 列设为零可抑制该检查（`#L79763-#L79765`）。

## 非稳态文件格式规则

- 必须有两行文件头（首行同样可换 `z=4` 标签，其余不改）；该头由 Fluent 自动写入每个非稳态颗粒追踪采样文件（`#L79767-#L79771`）。
- 每行条目含时间戳（**flow-time 在第 13 列**）；在相应模拟流时间 Fluent **只注入单个颗粒包裹一次**；整个时间跨度内产生的包裹数等于文件数据行数（`#L79775`）。
- 数值 SI 单位、括号必填、名称可选；Fluent 非稳态采样写出的文件可直接作非稳态注射文件（`#L79777`）。
- 第 10、11 列（mass 与 n-in-parcel）不用于生成颗粒，仅作与第 9 列颗粒质量的一致性检查；不检查质量与第 7 列粒径一致性；设零可抑制检查（`#L79779-#L79785`）。
- 可含额外列，用 `DEFINE_DPM_INJECTION_INIT` UDF 处理（`#L79787`）。
- **所有条目必须按模拟 flow-time（第 13 列）严格升序排列**；用 Fluent 非稳态颗粒采样生成该文件时必须选 Sort Sample Files（`#L79789-#L79791`）。

## 用户输入（Point Properties 页）

| 输入 | 含义 |
|:--|:--|
| **Start Time / Stop Time** | 开始/停止从该注射注入颗粒的模拟时间 |
| **Start Flow-time in File** | 可选；指定从文件哪一行开始读，flow-time（第 13 列）小于该值的行全跳过；其余行的释放时间 = Start Time + flow-time − Start Flow-time in File；**默认 0**，即从第一行开始读 |
| **Repeat Interval in File** | 可选；把非稳态注射置于时间周期模式：读完指定时间周期后回卷文件并从起始行重读，循环直至 Stop Time；可用短时间详细数据近似更长时段的稳态；**默认 0 表示时间上不重复** |

（`#L79793-#L79815`。）注意：**对稳态注射文件，Start Flow-time in File 与 Repeat Interval in File 被忽略**（`#L79817-#L79819`）。

## 相关

- [[FluentDPM-注射类型与初始条件概述]]：注射类型概览。
- [[FluentDPM-瞬态注射与瞬态Profile文件规则]]：用 .ttab 瞬态 profile 给点属性。
- [[Ansys Fluent User's Guide]]：本书 sources 页。
