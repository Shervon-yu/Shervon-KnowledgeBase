---
type: concept
title: FluentDPM-离散相后处理功能总览
question: Fluent 完成离散相输入和（如需要的）耦合两相计算后，可以对颗粒轨迹做哪些图形与文字后处理，各功能位于用户指南 §24.9 的哪一小节，去哪里查具体做法？
description: 依据 Fluent 2024 R2 用户指南 §24.9（P-04 查表页，sources 覆盖整节 #L82529-#L84179）：离散相后处理含轨迹图形显示（Particle Tracks）、轨迹统计、汇总报告、逐步行报告、非稳态当前位置、相间交换项（Discrete Phase Sources）、颗粒/离散相变量、非稳态 DPM 统计、轨迹采样、样本直方图、采样面等值线、当前颗粒汇总 等。
aliases: [DPM postprocessing, discrete phase postprocessing, particle tracks reporting, §24.9 overview]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82529-#L84179"
related: ["[[FluentDPM-轨迹绘图选项与样式速查]]", "[[FluentDPM-轨迹归宿类型速查]]", "[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]]", "[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-离散相后处理功能总览

> 覆盖：《Ansys Fluent User's Guide》§24.9（#L82529-#L84179）。页型：P-04 查表页（功能—小节—去向索引）。

## 总则

完成离散相输入及所关心的耦合两相计算后，可显示并存储颗粒轨迹预测。Fluent 提供的图形与文字报告功能见下表（`#L82531-#L82555`）。**绘图或报告轨迹不会改变源项**（`#L82557`）。

## 功能索引

| 功能（§24.9 小节） | 行号锚点 | 去向页 |
|:--|:--|:--|
| 24.9.1 轨迹显示 Displaying of Trajectories | `#L82591-#L82833` | [[FluentDPM-轨迹绘图选项与样式速查]]、[[FluentDPM-非稳态与单流束轨迹显示规则]] |
| 24.9.2 颗粒追踪统计 Particle Tracking Statistics | `#L82835-#L82845` | [[FluentDPM-粒子追踪统计数字含义]] |
| 24.9.3 汇总报告 Summary Reports（宿命、时间、质量/能量传递、燃烧/多组分、再注入、蒸发质量） | `#L82847-#L83243` | [[FluentDPM-轨迹汇总报告设置与存储规则]]、[[FluentDPM-轨迹归宿类型速查]]、[[FluentDPM-热量能量与质量传递汇总字段]]、[[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]]、[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]、[[FluentDPM-蒸发质量扩展汇总报告启用流程]] |
| 24.9.4 逐步行轨迹报告 Step-by-Step Reporting | `#L83244-#L83296` | [[FluentDPM-逐步行轨迹报告设置流程]] |
| 24.9.5 非稳态追踪当前位置报告 | `#L83298-#L83347` | [[FluentDPM-非稳态当前颗粒位置报告与样本格式]] |
| 24.9.6 相间交换项（Discrete Phase Sources）报告 | `#L83348-#L83385` | [[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]] |
| 24.9.7 颗粒变量报告（表 24.7–24.12） | `#L83386-#L83559` | [[FluentDPM-颗粒变量-通用与传热传质查表]]、[[FluentDPM-颗粒变量-DEM旋转破碎与自定义查表]] |
| 24.9.8 离散相变量报告（单元平均/RMS） | `#L83562-#L83690` | [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]、[[FluentDPM-单元平均与RMS公式-事件时间加权]] |
| 24.9.9 非稳态 DPM 统计 | `#L83692-#L83766` | [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]] |
| 24.9.10 轨迹采样 Sampling of Trajectories | `#L83768-#L83812` | [[FluentDPM-轨迹采样操作与样本文件用途]] |
| 24.9.11 样本直方图报表 | `#L83814-#L83942` | [[FluentDPM-样本直方图-加权变量与显示选项]]、[[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]] |
| 24.9.12 采样面等值线图 | `#L83944-#L84008` | [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]] |
| 24.9.13 当前颗粒汇总报告 | `#L84012-#L84048` | [[FluentDPM-颗粒平均直径定义与常用Djk查表]]、[[FluentDPM-颗粒汇总与侵蚀率累积操作]] |
| 24.9.14 侵蚀/积聚率后处理 | `#L84050-#L84060` | [[FluentDPM-颗粒汇总与侵蚀率累积操作]] |
| 24.9.15 SCR 固体沉积风险 | `#L84062-#L84178` | [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]] |

## 边界

- 原文末项"exporting of trajectories to Fieldview and Ensight"只在功能列表中提及（`#L82553`），§24.9 正文未展开导出操作步骤，本批不为其单独建页。
- 各子节的前提、默认值与限制见对应去向页。

## 相关

- [[FluentDPM-非耦合与耦合追踪计算的选择]]：何时做耦合计算以更新相间交换项。
- [[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]]：Reset DPM Sources。
- [[FluentDPM-随机轨迹-使用随机数的模型清单]]、[[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]、[[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]、[[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：轨迹随机化的模型清单、播种规则与两个开关。
