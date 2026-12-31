---
type: concept
title: FluentDPM报告定义-报告类型与适用条件速查
question: Fluent 的 DPM Report Definition 提供哪几种报告类型，各自统计什么，哪些只适用于非稳态颗粒追踪或壁膜边界？
description: §41.2.1.7：DPM 报告有 Injected Mass、Mass in Domain、Mass in Fluid、Mass in Film、Escaped Mass、Evaporated Mass、Penetration Length；前两类及 Fluid/Film/Penetration 限非稳态追踪，Fluid/Film 还需 wall-film 边界。
aliases: [DPM Report Definition, DPM报告类型, Injected Mass, Escaped Mass, Evaporated Mass, Penetration Length]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.1.7 DPM Report Definition
  lines: "#L117162-#L117220"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]]", "[[FluentDPM与流体质量流输入-按1米深度缩放口径]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]", "[[FluentDPM-蒸发质量扩展汇总报告启用流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM报告定义-报告类型与适用条件速查

入口：**Solution → Reports → Definitions → New → DPM Report**（§41.2.1.7 #L117182）。以下类型与适用条件均取自 §41.2.1.7（#L117162-#L117220）。

## 报告类型速查

| 报告类型 | 统计对象 | 适用条件/说明 |
|---|---|---|
| **Injected Mass** | 注入计算域的总 DPM 质量 | **仅非稳态颗粒追踪**；非稳态下可改报质量流率/变化率（见下） |
| **Mass in Domain** | 当前存在于计算域内的总 DPM 质量 | **仅非稳态颗粒追踪**；可选 Show Mass Flow/Change Rate |
| **Mass in Fluid** | 当前以自由流颗粒形态存在于域内的全部 DPM 质量 | **仅非稳态颗粒追踪**；且仅在使用 **wall-film DPM 边界条件**时可用 |
| **Mass in Film** | 当前存在于拉格朗日壁膜中的全部 DPM 质量 | **仅非稳态颗粒追踪**；且仅在使用 **wall-film DPM 边界条件**时可用 |
| **Escaped Mass** | 从选定边界逃出计算域的 DPM 质量 | 用 Boundaries 列表选逃逸边界；可逐 injection 统计（需先启用 TUI 命令，见下） |
| **Evaporated Mass** | 所选 injection(s) 的总蒸发 DPM 质量 | 既包括完全蒸发颗粒的质量，也包括其他颗粒已蒸发的全部质量；非稳态追踪时还包括仍在域内的颗粒所蒸发的部分 |
| **Penetration Length** | 总穿透长度（单位 m） | **仅非稳态颗粒追踪**；可设 Particles Mass Fraction，并可启用 User-Specified Origin and Direction 指定坐标 |

## 创建步骤与选项（#L117190-#L117220）

1. 在 DPM Report Definition 对话框选择或确认 DPM 报告类型（#L117192）。
2. **Escaped Mass** 若要按 injection 分别计算逃逸质量，先启用 TUI 命令 `report/dpm-zone-summaries-per-injection`；启用后 Injections 选择列表才会出现在对话框中（#L117194-#L117202）。该命令的时机限制见 [[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]]。
3. 在 **Injections** 列表选择本报告要统计的 injection(s)；对 Escaped Mass 仅当启用了逐 injection 计算时这一步才相关（#L117198-#L117202）。
4. 对 **Escaped Mass**，在 **Boundaries** 列表中选择注入颗粒离开计算域所经过的边界（#L117204）。
5. 对 **Penetration Length**，可指定 **Particles Mass Fraction**，并可启用 **User-Specified Origin and Direction** 来指定原点与方向（#L117206）。
6. **非稳态颗粒追踪**时，对 Injected Mass、Mass in Domain、Mass in Fluid、Mass in Film、Escaped Mass、Evaporated Mass 六类报告，可勾选 **Show Mass Flow/Change Rate**（默认选中）来报告质量流率/变化率，而不是总质量（#L117210）。
7. 点 **OK** 保存；保存后若要修改某个报告定义，在树中双击该报告定义即可（#L117212-#L117214）。

## 相关

- [[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]]
- [[FluentDPM与流体质量流输入-按1米深度缩放口径]]
- [[FluentDPM-蒸发质量扩展汇总报告启用流程]]
- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
