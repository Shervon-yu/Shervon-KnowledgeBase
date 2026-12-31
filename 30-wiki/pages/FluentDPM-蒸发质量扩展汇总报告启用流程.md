---
type: concept
title: FluentDPM-蒸发质量扩展汇总报告启用流程
question: 当同时存在蒸发液滴与 Lagrangian 壁膜时，如何让 Fluent DPM 扩展汇总报告给出自由流颗粒与蒸发膜各自贡献的蒸发质量分数（Film 与 Freestream 两行及各壁面/流体区细分），启用与生成各要用什么 TUI 命令？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3.10（P-02 操作流程页）：①运行前发命令启用 DPM 蒸发质量明细收集（md 该命令原文缺失，仅留提示与说明：可指定收集哪些 zone 类型的蒸发质量信息）；②多注射时如要单注射汇总，先发 report/dpm-zone-summaries-per-injection?；③运行模拟；
aliases: [extended DPM summary, report/dpm-extendedsummary, evaporated mass report, Film Freestream mass]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83203-#L83243"
related: ["[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-热量能量与质量传递汇总字段]]", "[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]", "[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-蒸发质量扩展汇总报告启用流程

> 覆盖：《Ansys Fluent User's Guide》§24.9.3.10（#L83203-#L83243）。页型：P-02 操作流程页。

## 目标与适用前提

适用：模拟同时含**蒸发的液滴**与 **Lagrangian 壁膜**；目标是在扩展汇总报告中给出总蒸发量中来自自由流颗粒与来自蒸发膜的比例（`#L83205`）。前提：相应颗粒/壁膜模型已启用；采样的是已运行得到的 DPM 结果。

## 有序步骤

1. **运行前启用蒸发质量明细收集**：在运行模拟之前发 TUI 命令开启 DPM 蒸发质量详细信息收集（`#L83207`）。- 状态：该命令名在原文 md 中**缺失**（`#L83207-#L83209` 之间命令块为空，只剩提示说明），仅保留其交互说明："At the prompt shown above, you can specify for which zone types the information about DPM evaporated mass should be collected."（可指定为哪些 zone 类型收集 DPM 蒸发质量信息）。故本页不给出猜测的命令拼写，需在 Fluent 控制台用命令补全查找。
2. **（仅多条注射时）如需单条注射汇总**：先用 TUI **`report/dpm-zone-summaries-per-injection?`** 启用更详细的按注射信息收集（`#L83211`）。
3. **运行模拟**（`#L83213`）。
4. **生成扩展汇总**：使用 TUI **`report/dpm-extendedsummary`** 创建扩展离散相汇总报告（`#L83215`）。
5. **读结果**：质量传递、能量传递与多组分液滴汇总末尾会多出若干行（`#L83217`）。
   - 质量传递汇总新增 Mass (kg) 列，Initial/Final/Change；前两行分别为从全部液膜（**Film**）与自由流液滴（**Freestream**）蒸发的质量，随后按流体区（自由流液滴）与壁面区（液膜）细分（`#L83221-#L83238`）。

## 可选：只抑制打印、不关闭收集

- 若不想在 DPM 汇总中打印这些额外行，又不想禁用液膜数据的收集与存储，可用另一文本命令抑制打印（`#L83240-#L83242`）；该命令原文在 md 中同样缺失。

## 边界与不确定项

- 命令 1 与抑制命令的拼写、可选 zone 类型取值在 md 中缺失；confidence 定为 medium。`report/dpm-extendedsummary` 与 `report/dpm-zone-summaries-per-injection?` 两处拼写原文完整。
- 本页只涉蒸发质量扩展；普通汇总字段见 [[FluentDPM-热量能量与质量传递汇总字段]]。

## 相关

- [[FluentDPM-轨迹汇总报告设置与存储规则]]：普通 Summary 报告步骤。
- [[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]：其他附加报表内容。
- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：拉格朗日壁膜模型的总设置流程（§24.6）。
