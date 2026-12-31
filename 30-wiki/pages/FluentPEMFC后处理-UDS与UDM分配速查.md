---
type: concept
title: FluentPEMFC后处理-UDS与UDM分配速查
question: Fluent PEMFC 附加模块默认分配了哪些 UDS 和 UDM，后处理时为何要用对应场变量而不是直接查 UDM？
description: 依据 §32.1.9：列出 PEMFC 的 UDS 0–4（电势、质子电势、毛细压力、水含量、流道液饱和度）与 UDM 0–18（电流密度分量及模、欧姆/反应热源、过电位、相变与传递源项等）；应用对应场变量后处理、用 list_pemfc_udf 查列表，CFD-Post 需导出 .cdat，旧 case 需复核监视器 UDS 名。
aliases: [PEMFC UDS UDM, PEMFC后处理变量, list_pemfc_udf, PEMFC UDM编号]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.9
    lines: "#L99895-#L99969"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]", "[[FluentUDF与表达式已知限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC后处理-UDS与UDM分配速查

> 覆盖：《Ansys Fluent User's Guide》§32.1.9（#L99895-#L99969）

## 查询对象与口径

本表查 §32.1 PEMFC 附加模块加载后的默认 **UDS（用户自定义标量）** 与 **UDM（用户自定义内存）** 分配及后处理规则。编号仅适用于 PEMFC；§32.2 的 Fuel Cell and Electrolysis 用另一套编号（见对照页），§32.3 SOFC 只定义单个 UDS-0。原文未给单位的 UDM 项本表不擅自补单位。

## UDS 分配（Table 32.2）

| UDS | 含义 | 原文单位 | 出处 |
|:--|:--|:--|:--|
| UDS 0 | Electric Potential（固相电势） | V | `#L99903` |
| UDS 1 | Protonic Potential（膜相电势） | V | `#L99904` |
| UDS 2 | Capillary Pressure | 原文未列 | `#L99908` |
| UDS 3 | Water Content | 原文未列 | `#L99910` |
| UDS 4 | Liquid Saturation in Channels | 原文未列 | `#L99911` |

## UDM 分配（Table 32.3）

| UDM | 含义 | 原文单位 | 出处 |
|:--|:--|:--|:--|
| UDM 0 | X Current Flux Density | A/m² | `#L99917` |
| UDM 1 | Y Current Flux Density | A/m² | `#L99918` |
| UDM 2 | Z Current Flux Density | A/m² | `#L99919` |
| UDM 3 | Current Flux Density Magnitude | A/m² | `#L99920` |
| UDM 4 | Ohmic Heat Source | W/m³ | `#L99921` |
| UDM 5 | Reaction Heat Source | W/m³ | `#L99922` |
| UDM 6 | Overpotential | V | `#L99923` |
| UDM 7 | Evaporation to Vapor Phase Change Source | kg/(m³·s) | `#L99924` |
| UDM 8 | Osmotic Drag Coefficient | 原文未列 | `#L99925` |
| UDM 9 | Water Activity | 原文未列 | `#L99926` |
| UDM 10 | Equilibrium Water Content | 原文未列 | `#L99927` |
| UDM 11 | Absorption from Vapor phase change source | kg/(m³·s) | `#L99928` |
| UDM 12 | Absorption from Liquid Phase Change Source | kg/(m³·s) | `#L99929` |
| UDM 13 | Transfer Current | A/m³ | `#L99930` |
| UDM 14 | Liquid Saturation in Porous Media | 原文未列 | `#L99931` |
| UDM 15 | GDL Liquid Removal | kg/(m³·s) | `#L99932` |
| UDM 16 | Osmotic Drag Source | kg/(m³·s) | `#L99933` |
| UDM 17 | Capillary Pressure | Pa | `#L99934` |
| UDM 18 | Pressure Gradient Source | kg/(m³·s) | `#L99935` |

## 后处理规则与边界

- **查看清单**：在 `Execute On Demand` 选 `list_pemfc_udf`，或直接在 TUI 输入 `list_pemfc_udf`；首次加载 PEMFC case 时控制台也会列出（`#L99937-#L99945`）。
- **使用场变量**：对存放在 UDM 中的场变量，应使用对应的场变量做后处理，**不推荐直接后处理 UDM 本身**（`#L99949`）。
- **CFD-Post**：涉及 UDM 或 UDS 的结果，先在 Fluent 导出 CFD-Post 兼容的 `.cdat` 文件，再载入 CFD-Post（`#L99951`）。
- **旧 case 监视器**：把旧 PEM Fuel Cell case 载入新版 Fluent 时，若用 volume 或 surface monitor 监视 UDS，必须重新打开相应监视器对话框，核对使用了正确的 UDS 名称（`#L99955`）。
- **额外 Species 变量**（可用 Species 类别图形/文本报告）：`N2 crossover` 是 N₂ 穿膜质量传递速率 $J_{N_2}$，仅启用 N2 Crossover 时可用（`#L99959-#L99961`）；`Ice formation rate` 是冰相生成速率 $S_{ice}$，仅在启用 Ice Phase 且为湍流模拟时可用（`#L99963-#L99965`）；原文另有一条同名的 `Ice formation rate`，实际描述冰体积分数 $s_{ice}$，同样仅在启用 Ice Phase 的湍流模拟中可用（`#L99967-#L99969`）。名称重复是原文排印，按公式符号区分。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：Model 选项卡开关与这些场变量可用性的关系。
- [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]：§32.2 的 UDS/UDM 编号对照，编号与 PEMFC 不同。
- [[FluentUDF与表达式已知限制]]：UDF 与自定义变量后处理的通用边界。
- [[Ansys Fluent User's Guide]]：原书 §32.1.9。
