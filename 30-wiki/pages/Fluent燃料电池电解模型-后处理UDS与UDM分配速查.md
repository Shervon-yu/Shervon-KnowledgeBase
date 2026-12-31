---
type: concept
title: Fluent燃料电池电解模型-后处理UDS与UDM分配速查
question: Fluent 的 Fuel Cell and Electrolysis 模型默认定义了哪些 UDS 与 UDM，后处理时为何应使用相应变量而不是直接查 UDM？
description: 依据 §32.2.10：列出 UDS 0–3（固相电势、膜相质子电势、水饱和度、水含量）与 UDM 0–14（电流密度分量与模、欧姆/反应热、过电位、相变源、渗透拖曳系数/源、膜水含量、质子电导率、反扩散质量源、传递电流）；用 list_pemfc_udf 查列表，直接后处理 UDM 不推荐，CFD-Post 需导出 .cdat，旧 case 须复核监视器 UDS 名。
aliases: [Fuel Cell Electrolysis UDS UDM, 燃料电池电解模型后处理, Fuel Cell UDM list]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.10
    lines: "#L100819-#L100877"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]", "[[FluentPEMFC后处理-UDS与UDM分配速查]]", "[[Fluent燃料电池电解模型-边界条件与UDS编号]]", "[[Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-后处理UDS与UDM分配速查

> 覆盖：《Ansys Fluent User's Guide》§32.2.10（#L100819-#L100877）

## 查询对象与口径

本表查 §32.2 Fuel Cell and Electrolysis 模型默认的 **UDS** 与 **UDM** 编号。只记录原文及表中明确给出的单位；Table 32.5 的许多单位单元格在源文件中为空白/丢失，本页不借用 §32.1 PEMFC 表的单位回填，也不推断。编号仅适用于 §32.2，不能与 §32.1（5 个 UDS、19 个 UDM）或 §32.3（1 个 UDS）混用。

## UDS 分配（Table 32.4）

| UDS | 含义 | 原文单位 | 出处 |
|:--|:--|:--|:--|
| UDS 0 | Electric Potential（固相电势） | V | `#L100827` |
| UDS 1 | Protonic Potential（膜相电势） | V | `#L100828` |
| UDS 2 | Water Saturation（液相饱和度） | 原文未列 | `#L100829` |
| UDS 3 | Water Content | 原文未列 | `#L100830` |

## UDM 分配（Table 32.5）

| UDM | 含义 | 原文可见单位 | 出处 |
|:--|:--|:--|:--|
| UDM 0 | X Current Flux Density | 单位栏空白 | `#L100836` |
| UDM 1 | Y Current Flux Density | 单位栏空白 | `#L100837` |
| UDM 2 | Z Current Flux Density | 单位栏空白 | `#L100841` |
| UDM 3 | Current Flux Density Magnitude | 单位栏空白 | `#L100843` |
| UDM 4 | Ohmic Heat Source | 单位栏空白 | `#L100844` |
| UDM 5 | Reaction Heat Source | 单位栏空白 | `#L100845` |
| UDM 6 | Overpotential | V | `#L100846` |
| UDM 7 | Phase Change Source | 单位栏空白 | `#L100847` |
| UDM 8 | Osmotic Drag Coefficient | 无单位标记 | `#L100849` |
| UDM 9 | Liquid Water Activity | 无单位标记 | `#L100850` |
| UDM 10 | Membrane Water Content | 无单位标记 | `#L100851` |
| UDM 11 | Protonic Conductivity | 1/(Ω·m) | `#L100852` |
| UDM 12 | Back Diffusion Mass Source | 单位栏空白 | `#L100853` |
| UDM 13 | Transfer Current | 单位栏空白 | `#L100855` |
| UDM 14 | Osmotic Drag Source | 单位栏空白 | `#L100856` |

## 后处理规则与边界

- **查清单**：打开 Execute On Demand 的 Function 下拉列表，调用 `list_pemfc_udf`；也可在首次加载 Fuel Cell and Electrolysis case 时看控制台列表，或在 TUI 输入 `list_pemfc_udf`（`#L100859-#L100865`）。
- **用场变量**：对存放在 UDM 中的场变量，应使用对应变量后处理，不推荐直接后处理 UDM 本身（`#L100869`）。
- **CFD-Post**：涉及 UDM 或 UDS 时，先把解导出为 CFD-Post 兼容的 `.cdat` 文件，再载入 CFD-Post（`#L100871`）。
- **旧 case 监视器**：旧 Fuel Cell and Electrolysis case 载入新版 Fluent 时，若用 volume 或 surface monitor 监视 UDS，须重新打开相应对话框核对正确的 UDS 名称（`#L100875`）。
- Table 32.5 的 `UDM 7/8/9/10/11/12/13/14` 存在空行分隔与单位缺失（OCR/排版）；本页只照录可读名称与明确单位，不补单位。

## 相关

- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：模型分支与开关。
- [[FluentPEMFC后处理-UDS与UDM分配速查]]：§32.1 PEMFC 的 UDS/UDM 编号对照（多出 UDS-4 与 UDM-15~18）。
- [[Fluent燃料电池电解模型-边界条件与UDS编号]]：入口 UDS-2 等边界与后处理变量的对应。
- [[Ansys Fluent User's Guide]]：原书 §32.2.10。
