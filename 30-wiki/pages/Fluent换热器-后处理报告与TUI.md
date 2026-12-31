---
type: concept
title: Fluent换热器-后处理报告与TUI
question: Heat Exchanger Report 对话框的各报告选项、总换热量体积报告的字段、双单元重叠区后处理禁忌与宏换热器 TUI 报告命令分别是什么？
description: 依据 §16.5.4–16.5.5：报告项含 Computed Heat Rejection、Inlet/Outlet Temperature、Mass Flow Rate、Specific Heat；体积报告选 Temperature 与 Heat Exchanger Source；Iso-Surface 不同选主流与辅助流向；TUI 含 heat-exchanger-macro-report。
aliases: [Heat Exchanger Report dialog, Total Heat Rejection Rate, heat-exchanger-macro-report, report-connectivity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.4 Postprocessing for the Heat Exchanger Model
    lines: "#L67569-#L67709"
  - book: Ansys Fluent User's Guide
    section: §16.5.5 Useful Reporting TUI Commands
    lines: "#L67711-#L67721"
related:
  - "[[Fluent双单元换热器-设置流程]]"
  - "[[Fluent宏换热器-非分组模型设置流程]]"
  - "[[Fluent换热器-双单元与宏模型选型流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent换热器-后处理报告与TUI

## 查询对象与口径

查询 §16.5.4–§16.5.5：按键（Heat Exchanger Report 选项、体积报告字段、TUI 命令）查对应可报告量、字段写法、行为与限制（`#L67569-#L67721`）。报告入口 `Results → Reports → Heat Exchanger Edit...`（`#L67589`）；报告变量为 Computed Heat Rejection、Inlet Temperature、Outlet Temperature、Mass Flow Rate、Specific Heat（`#L67591-#L67601`）。表中“双单元/宏模型”指 §16.5 的两类换热器模型。

## 键值表

### Heat Exchanger Report 选项（§16.5.4.1）

| 键（报告选项） | 取值 / 操作 | 对应行为与显示差异 | 出处 |
|:---|:---|:---|:---|
| Computed Heat Rejection | 选选项 → 选 Heat Exchanger → Compute；可 Write... 存报告文件（图 16.84） | 报告换热器计算换热量 | `#L67603-#L67619` |
| Inlet/Outlet Temperature | 选选项 → 换热器 → Fluid Zone 选 Auxiliary 或 Primary → 选边界 zone 与报告类型 → Compute（图 16.85） | 仅双单元模型有辅助 cell zone 可选边界；报告辅助入口/出口温度时宏模型不显示 Boundary/Report Type | `#L67631-#L67645` |
| Mass Flow Rate | 选选项 → 换热器 → Auxiliary 或 Primary → 边界与报告类型 → Compute（图 16.86） | 报告辅助质量流量时宏模型不显示 Boundary 字段 | `#L67657-#L67671` |
| Specific Heat | 选选项 → 换热器 → Auxiliary 或 Primary → Compute（图 16.87） | 若比热为温度函数，报告的是 cell volume 平均值 | `#L67675-#L67689` |

### 总换热量体积报告与 TUI 命令（§16.5.4.2、§16.5.5）

| 键（入口 / 命令） | 取值 / 写法 | 对应行为与限制 | 出处 |
|:---|:---|:---|:---|
| Volume Report → Sum... | `Solution → Reports → Definitions → New → Volume Report → Sum...`（图 16.88）；Field Variables 依次选 `Temperature` 与 `Heat Exchanger Source`，选择相应 Cell Zones，OK | 报告总换热量（体报告）；宏换热器只有主流作为 cell zone 可选，双单元模型可选主流或辅助流 | `#L67695-#L67699`、`#L67709` |
| `define → models → heat-exchanger → macro-model → heat-exchanger-macro-report` | 随后指定要查询信息的流体 zone | 宏换热器结果报告 | `#L67713-#L67717` |
| `(report-connectivity)` | — | 查看换热器组连接 | `#L67719-#L67721` |

## 未定项与边界

- **双单元重叠区后处理禁忌**（`#L67571-#L67577`）：用 Heat Exchanger Report 以外的对话框后处理双单元模型时，换热器区域存在重叠 cell zones（`#L67573`）：
  - Iso-Surface 对话框的 `From Zones` 列表**绝不要同时选主流与辅助流 zone**；不选则默认全选（`#L67575`）。
  - Contours 对话框 `Surfaces` 列表不要同时选空间重合的主流面与辅助流面（`#L67577`）。
- **未定项**：原文未列出各报告变量的 TUI 等价命令或 Write... 存盘文件格式；本表只记录原文可核实的控件、字段与命令。
- 两类换热器模型的启用与设置步骤见 [[Fluent双单元换热器-设置流程]]、[[Fluent宏换热器-非分组模型设置流程]]；模型选型见 [[Fluent换热器-双单元与宏模型选型流程]]。

## 相关

- [[Fluent双单元换热器-设置流程]]
- [[Fluent宏换热器-非分组模型设置流程]]
- [[Fluent换热器-双单元与宏模型选型流程]]
