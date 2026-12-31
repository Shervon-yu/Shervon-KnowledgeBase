---
type: concept
title: FluentTurbo特定NRBC设置流程
question: Fluent 如何启用、初始化和设置 turbo-specific NRBC，隐式密度基求解器要注意什么，与 mixing-plane 和并行求解如何配合？
description: Turbo NRBC 仅密度基稳态理想气体、压力进出口；压力入口须 cylindrical coordinate flow specification；3D 进出面须结构 quad 网格；开启后 initialize，可 set under-relaxation 等；建议先收敛再加、发散降 CFL；并行时每个 NRBC zone 须同一 partition。
aliases: [Turbo NRBC设置, turbo-specific-nrbc, Fluent透平无反射边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1
    lines: "#L47624-#L47936"
related: ["[[Fluent声学边界无反射模型选型]]", "[[FluentTurboNRBC特征波与Fourier修正公式]]", "[[Fluent通用NRBC设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentTurbo特定NRBC设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.7.1（#L47624-#L47936）。页型：P-02 操作流程页。

## 目标与前提

Turbo-specific NRBC 基于边界解变量的 Fourier 变换，让压力波“穿出”边界而不产生伪反射；仅密度基（显式或隐式）、稳态可压缩、理想气体密度、压力入口/出口适用（《Ansys Fluent User's Guide》#L47642-#L47652）。前置限制（#L47656-#L47670）：
- 压力入口边界须设为 cylindrical coordinate flow specification 方法（Important,#L47656）。
- 3D 几何进出流边界须用 quad-mapped（结构化）面网格，三角/quad-paved 不允许；2D 可用非结构，3D 可仅在远离进出边界处用非结构（Important,#L47658-#L47662）。
- 进出边界不允许回流；强回流用 General NRBC。
- 不兼容组分输运模型，主要用于理想气体单组分。

## 有序步骤

| 步 | 操作/命令 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | 密度基隐式：先收敛原解 | 推荐先收敛再加 turbo-specific NRBC 再收敛；激活时 pressure-inlet/outlet 仅用近似 flux Jacobians，发散则降 CFL | #L47882 |
| 2 | TUI：`define → boundary-conditions → non-reflecting-bc → turbo-specific-nrbc → enable?` | 不确定是否开启用 `show-status` 子命令 | #L47886-#L47892 |
| 3 | 初始化：`initialize` 命令（原文此处命令名缺失/OCR，步骤称 NRBC initialization） | 成功打印 domain extent 摘要并设好 pressure-inlet/pressure-outlet 边界供 turbo NRBC 用；失败打印错误指明问题来源 | #L47894-#L47896 |
| 4 | 按需修改参数：`define → boundary-conditions → non-reflecting-bc → turbo-specific-nrbc → set` 的 under-relaxation / discretization / verbosity | 见下表 | #L47902-#L47922 |
| 5 | 计算 | mixing-plane/并行配合见下 | #L47926-#L47936 |

## 参数与判据

| 控件 | 取值与默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| under-relaxation | 式7.157 的 σ；默认值原文缺失（OCR） | 设置欠松弛因子 | #L47906-#L47908 |
| discretization | 默认用可用的更高阶重构 | 设置离散格式 | #L47910-#L47912 |
| verbosity | 0 silent；1 basic（默认）；2 detailed（仅调试） | 控制 NRBC 计算时 console 打印量 | #L47914-#L47922 |
| mixing-plane | mixing plane 界面须定义为 pressure-outlet 与 pressure-inlet zone 类型对 | 有回流跨 mixing-plane 时不应使用 turbo NRBC（Important） | #L47928-#L47932 |
| 并行 | 施加 NRBC 的每个 boundary zone 所有 cell 须位于/包含在同一 partition | 可手动分区网格（Partitioning the Mesh Manually and Balancing the Load, p.4353） | #L47936 |

## 完成判据（原文可观察行为）

- enable 后 show-status 可确认开启状态（#L47892）。
- initialize 成功打印 domain extent 摘要；失败打印错误并指出原因（#L47896）。
- verbosity 设 1 或 2 时 console 有相应量基本/详细输出（#L47914-#L47922）。

## 相关

- [[Fluent声学边界无反射模型选型]]
- [[FluentTurboNRBC特征波与Fourier修正公式]]
- [[Fluent通用NRBC设置流程]]
- [[Ansys Fluent User's Guide]]
