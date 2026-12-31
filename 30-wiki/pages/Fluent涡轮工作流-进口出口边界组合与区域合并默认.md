---
type: concept
title: Fluent涡轮工作流-进口出口边界组合与区域合并默认
question: Fluent 的 Define Turbo Regions and Zones 任务提供哪三种进出口压力/质量流组合，各需哪些输入，Merge Zones 默认合并什么？
description: §14.1.8：三种组合为压力进口+压力出口、压力进口+质量流出口、质量流进口+压力出口；压力进口可设表压、总温与流向，质量流需选 Machine/Sector/Passage；默认合并所有单元区以及 inlet、outlet、hub、shroud。
aliases: [Define Turbo Regions and Zones, Merge Zones, 涡轮区域与分区, Radial Equilibrium Pressure Distribution]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.1（整节）
    lines: "#L57775-#L58431"
  - book: Ansys Fluent User's Guide
    section: §14.1.8 Defining the Turbomachinery Regions and Zones
    lines: "#L58183-#L58263"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]", "[[Fluent涡轮工作流-模型扇区限制与区域命名规则]]", "[[Fluent涡轮机械描述-所需信息与TUI命令]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮工作流-进口出口边界组合与区域合并默认

## 定义

`Define Turbo Regions and Zones` 任务指定涡轮机械仿真的总体区域/分区运行条件，包括流动类型、压力规格、是否合并 cell zones；默认合并区域以简化边界条件输入（§14.1.8 #L58183-#L58185）。

## 三种进出口组合

| Inlet/Outlet Type | 压力进口侧输入 | 压力出口侧输入 | 质量流侧输入 |
|---|---|---|---|
| Pressure Inlet + Pressure Outlet | Gauge Static Pressure；Total Temperature；Flow Direction | Gauge Pressure；可选 Radial Equilibrium Pressure Distribution | — |
| Pressure Inlet + Mass Flow Outlet | Gauge Static Pressure；Total Temperature；Flow Direction | — | Mass Flow Rate；按 Machine/Sector/Passage 指明给定口径 |
| Mass Flow Inlet + Pressure Outlet | — | Gauge Pressure；可选 Radial Equilibrium Pressure Distribution | Mass Flow Rate；按 Machine/Sector/Passage 指明给定口径；Flow Direction |

（#L58195-#L58245）

- **Flow Direction 选项**：默认 Normal to Boundary；也可选 Cartesian 的 X/Y/Z，或 Cylindrical 的 Radial/Tangential/Axial（#L58205、#L58223、#L58239）。
- **Radial Equilibrium Pressure Distribution**：仅在压力出口侧按需启用（#L58213、#L58245）。
- 高级设置（如 profile 支持）不能全部在此任务配置时，可直接在 Outline View 中访问并编辑（#L58191-#L58193）。

## Merge Zones 默认与效果

- 默认值：所有 **cells**，以及 **inlets、outlets、hubs、shrouds** 均合并（#L58247）。
- 可取消任意合并选项，或选择完全不合并 cells；合并后同一行的多个通道成为一个单 zone（如两条 blade passages 的两个 hub 面合并为一个 hub 面），便于统一设置边界条件（#L58247-#L58253）。
- 操作：点 **Define** 应用；需调整时点 **Edit** 改后 **Update**，或 **Cancel**（#L58255-#L58257）。
- 若已完成本任务而需修改 `Map Regions`，须先对 `Create CFD Model` 执行 **Revert and Edit**（#L58259-#L58261）。

## 适用范围与边界

- 本页是 `Define Turbo Regions and Zones` 的选项与默认值参考；质量流口径 Machine/Sector/Passage 的具体换算不在本节展开。
- 默认合并可简化 BC 设置，但会改变后续可见区域粒度；合并选择在任务应用时生效，后续任务依赖该状态。

## 相关

- [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]
- [[Fluent涡轮工作流-模型扇区限制与区域命名规则]]
- [[Fluent涡轮机械描述-所需信息与TUI命令]]
- [[Ansys Fluent User's Guide]]
