---
type: concept
title: FluentROM结果导出-通过WriteProfile写ROM的cellfunctions
question: 在 Fluent 中如何把已评估 ROM 的标量结果导出为 Profile 文件，Workbench 内与独立 Fluent 的入口有何不同？
description: §35.3：用 Write Profiles（Write Profile）对话框把 ROM 标量值导出为 Profiles。Workbench 内的 Fluent 走 File→Export→Profile...，stand-alone Fluent 走 File→Write→Profile...；在 Values 与 Surfaces 列表选择 ROM cell functions 及施加表面。
aliases: [ROM导出Profile, Write Profile ROM, Export ROM results, ROM cell functions profile]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §35.3 Exporting Reduced Order Model (ROM) Results from Fluent
  lines: "#L103300-#L103323"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentROM定义-启用插件到选择变量区域流程]]", "[[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]", "[[FluentROM评估-从WorkBench导入到Fluent评估流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentROM结果导出-通过WriteProfile写ROM的cellfunctions

## 目标与前提

目标：把 ROM 求解/评估得到的标量值导出为 Fluent Profile 文件，供其它工具或后续分析使用（§35.3 #L103300-#L103322）。前提：ROM 已在 Fluent 中评估（或 ROM 已求解并加载进 Fluent），使 `ROM Cell Functions` 可用（#L103302）。

## 有序步骤

| 步 | 操作 | 入口/取值 | 注意 | 出处 |
|:---|:---|:---|:---|:---|
| 1 | 打开 Write Profiles 对话框 | **Workbench 内启动的 Fluent**：File → **Export → Profile...**；**stand-alone Fluent**：File → **Write → Profile...** | 两种启动方式入口不同，按所处环境选 | #L103304-#L103308 |
| 2 | 选择要导出的 ROM 变量与表面 | 在 **Values** 与 **Surfaces** 列表选择 **ROM cell functions** 及施加表面 | 只有 ROM 评估/求解后的 cell functions 可导出为 ROM 标量 | #L103310-#L103318 |
| 3 | 写出 Profile 文件 | 在 Write Profiles 对话框确认写文件 | 得到包含所选 ROM 标量在所选表面上的 Profile 数据 | #L103300-#L103322 |

## 完成判据与边界

- 完成判据：Write Profiles 对话框执行后生成 Profile 文件，其中变量来自 ROM cell functions，表面为步骤 2 所选表面（#L103310-#L103318）。
- 该导出只针对 ROM 标量值；ROM 评估后不能继续求解、解数据不含 snapshot 数据、Flux/Force Reports 及 report definitions 不能用于 ROM 评估变量，详见 [[FluentROM评估-从WorkBench导入到Fluent评估流程]] 与 [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]（#L103278-#L103284、#L103324-#L103358）。
- 手册摘录未展开 Profile 文件的内部格式，本页不补写未在原文出现的字段名。

## 相关

- [[FluentROM定义-启用插件到选择变量区域流程]]
- [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]
- [[FluentROM评估-从WorkBench导入到Fluent评估流程]]
- [[Ansys Fluent User's Guide]]
