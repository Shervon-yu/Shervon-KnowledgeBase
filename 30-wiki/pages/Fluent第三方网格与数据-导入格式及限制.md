---
type: concept
title: Fluent第三方网格与数据-导入格式及限制
question: Fluent 可以从哪些第三方格式导入网格或结果，CGNS 导入有哪些变量映射与操作顺序要求？
description: 汇总 File→Import 支持的外部格式（ABAQUS、CFX、CGNS、EnSight、GAMBIT、HYPERMESH、NASTRAN、PLOT3D、Tecplot、METIS 分区、CHEMKIN 机理）及扩展名/是否含数据/许可证标记；重点说明 CGNS 的导入顺序、变量映射表与区域一致性要求。
aliases: [Fluent Import, Fluent导入网格, Fluent CGNS导入, Fluent第三方格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.13 Importing Files
    lines: "#L32383-#L32638"
related:
  - "[[Fluent网格读入-格式选择与替换规则]]"
  - "[[Fluent模型兼容性限制]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent边界网格-写出用途与入口]]"
supersedes: []
updated: 2026-12-31
---

# Fluent第三方网格与数据-导入格式及限制

> 覆盖：《Ansys Fluent User's Guide》§3.13（#L32383-#L32638）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

`File → Import` 菜单用于把第三方前处理/求解器的网格、模型数据集或结果数据导入 Fluent（《Ansys Fluent User's Guide》§3.13，#L32383-#L32419）。标注 `*` 的格式需要 **VKI license**（#L32385-#L32409）。导入任何第三方文件后，都应确认生成的边界 zone 与 cell zone 设置符合预期（#L32419）。

### 支持格式一览

| 格式 | 文件后缀/入口 | 读入内容与备注 | 出处 |
|:---|:---|:---|:---|
| ABAQUS | `.inp`（Input File，文本）、`.fil`（Filbin）、`.odb`（ODB） | `.inp` 仅导入模型数据集、不产生结果数据集；`.fil`/`.odb` 含模型与结果 | #L32421-#L32431 |
| CFX | `.def`（Definition）、`.res`（Result） | `.def` 取网格；可借 `Create Zones from CCL Physics Data` 由物理数据对象或原始网格区域对象建 zone；**仅支持 3D case** | #L32433-#L32445 |
| CGNS（*） | Mesh... / Mesh & Data... / Data... | 支持结构与非结构 CGNS 网格；**不能导入 CGNS Structured Zones 上的 data**；详见下文 | #L32447-#L32499 |
| EnSight（*） | `.encas`/`.case` | 支持非结构与结构数据；只读网格，任何 data 被丢弃 | #L32499-#L32505 |
| GAMBIT | 中性文件，`File → Import → GAMBIT...` | 读 GAMBIT 网格 | #L32507-#L32511 |
| HYPERMESH ASCII（*） | `.hm`/`.hma`/`.hmascii` | ASCII 格式 | #L32513-#L32517 |
| NASTRAN（*） | Bulkdata（`.nas*`/`.dat*`/`.bdf*`）、Op2（`.op2`） | Bulkdata 只读网格；Op2 二进制输出数据读输出数据 | #L32519-#L32525 |
| PLOT3D（*） | Grid... `.p3d`/`.bin`/`.x`/`.xyz`/`.grd` | 可格式化、非格式化或二进制 | #L32527-#L32533 |
| Tecplot（*） | `.plt` 二进制 | 只读网格、丢弃数据；支持多面体；支持 Tecplot 7.1–11.2 生成的文件，但 **11.0 不支持** | #L32535-#L32541 |
| METIS 分区 | `File → Import → Partition → Metis...`；`Metis Zone...` | 对未分区网格做 METIS 分区；`Metis Zone...` 可对每个 cell zone 单独分区 | #L32543-#L32551 |
| CHEMKIN 机理 | `File → Import → CHEMKIN Mechanism...` | 导入体积动力学 CHEMKIN 机理（详见 §19.5） | #L32553-#L32638 |

> 原文首段清单另列 Mechanical APDL（`.inp`/`.cdb`/`.rst`/`.rmg`*），其详细小节不在本段；是否含数据以原文表格/相应章节为准（#L32385-#L32409）。

### CGNS 导入

#### 操作顺序（Important）

1. **先只导入网格**，设好边界条件（例如把读成 outlet 的 `pressureoutlet` 改为 `pressure-outlet`）（#L32475-#L32483）。
2. 选择合适模型：Fluent 读入 CGNS 网格后默认黏性模型为 **Laminar**，且数据导入只选择性读取当前模型所需量；若要导入 Epsilon 等湍流量，先切换到对应模型（如 k-epsilon）（#L32483-#L32491）。
3. 再用 `Data...` 读数据；新旧网格必须有相同 zone 且按相同顺序编号，否则会警告，不一致会给边界条件带来问题（#L32489-#L32495）。
4. 在 Linux 上导入 CGNS 前，启动环境中的 `LC_NUMERIC`/`LC_ALL` 必须未设置或设为 `en_US`（#L32495-#L32499）。

#### Table 3.1 CGNS 变量映射（#L32453-#L32473）

| CGNS 名称 | Fluent 名称 |
|:---|:---|
| Pressure | `pressure` |
| ReynoldsStressXX / XY / XZ / YY / YZ / ZZ | `uu-stress` / `uv-stress` / `uw-stress` / `vv-stress` / `vw-stress` / `ww-stress` |
| Temperature | `temperature` |
| TurbulentDissipation | `epsilon` |
| TurbulentDissipationRate | `omega` |
| TurbulentEnergyKinetic | `k` |
| VelocityX / VelocityY / VelocityZ | `x-velocity` / `y-velocity` / `z-velocity` |

### 适用范围与边界

- 导入格式与 Fluent 原生 CFF/legacy 读入不同；原生 `.msh.h5`/`.msh` 读入见 [[Fluent网格读入-格式选择与替换规则]]。
- 含 `*` 的格式需要 VKI 许可证，与基础求解许可不同；许可分层见 [[Fluent许可等级与功能边界]]。
- 导入后需核对 zone 类型与模型兼容性，见 [[Fluent模型兼容性限制]]。
- 导出侧的限制与格式（另一条链路）见 [[Fluent后处理导出-一般限制与节点力口径]] 与 [[Fluent后处理数据导出-各格式选项与限制]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent网格读入-格式选择与替换规则]]：Fluent 原生网格读入。
- [[Fluent模型兼容性限制]]：导入/换网格后模型与 zone 的约束。
- [[Ansys Fluent User's Guide]]：§3.13 原文。