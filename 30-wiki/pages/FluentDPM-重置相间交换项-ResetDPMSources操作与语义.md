---
type: concept
title: FluentDPM-重置相间交换项-ResetDPMSources操作与语义
question: Fluent 中 Reset DPM Sources 在什么情况下使用，它会重置哪些相间源项，选择后是否要求确认？
description: 依据 Fluent 2024 R2 用户指南 §24.8.2，已做耦合计算而产生后续不需要的相间动量、热量和/或质量源汇时，可在 Solution→Initialization 选择 Reset DPM Sources 立即将源项清零且不弹确认。
aliases: [Reset DPM Sources, resetting interphase exchange terms, zero DPM sources]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8.2
    lines: "#L82463-#L82469"
related: ["[[FluentDPM-相间交换项欠松弛默认值与线性增长]]", "[[FluentDPM-耦合两相流计算设置流程]]", "[[FluentDPM-非耦合与耦合追踪计算的选择]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-重置相间交换项-ResetDPMSources操作与语义

> 覆盖：《Ansys Fluent User's Guide》§24.8.2（`#L82463-#L82469`）

## 结论

**Reset DPM Sources** 用于将先前耦合计算产生的非零相间源项清零。适用情形：已经做完耦合计算，并产生了后续计算不想要的相间**动量、热量和/或质量**源/汇；可将这些源项重置为零（`#L82465`）。

## 操作与行为

| 项目 | 原文规定 | 出处 |
|:--|:--|:--|
| 路径 | Solution → Initialization → Reset DPM Sources | `#L82467` |
| 重置对象 | 相间的动量、热量和/或质量源/汇（interphase sources/sinks） | `#L82465` |
| 生效方式 | 选择后源项**立即重置为零** | `#L82469` |
| 确认 | **不需要任何进一步确认**（no further confirmation） | `#L82469` |

## 使用边界

- 该操作无二次确认，误点即生效；执行前确认后续计算确实不再需要原有相间源项（`#L82469`）。
- 本命令仅按原文字面清零相间源项，并非随机数重播种开关；随机化开关见 [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]（`#L82471-#L82527`）。

## 相关

- [[FluentDPM-相间交换项欠松弛默认值与线性增长]]：控制相间源项更新步调与振荡。
- [[FluentDPM-耦合两相流计算设置流程]]：耦合计算总流程。
- [[FluentDPM-非耦合与耦合追踪计算的选择]]：何时需要耦合计算更新相间交换项。
