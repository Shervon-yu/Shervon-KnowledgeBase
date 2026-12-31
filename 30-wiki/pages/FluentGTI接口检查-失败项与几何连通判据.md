---
type: concept
title: FluentGTI接口检查-失败项与几何连通判据
question: Fluent 的 Turbo Interface Check 会报告哪些项目，周向周期边界接触检查或 ghost link 检查失败说明什么？
description: §14.3.3：Interface Check 输出节距类型、叶片排配置、节距比、面积、总相交百分比与周期性、ghost link、face ordering 等检查；总相交百分比通常应接近 100%，ghost link 检查失败可能导致求解器无法成功运行。
aliases: [Interface Check, Total intersection percentage, Ghost link check, Face ordering check, Turbo Interface Check]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.3（整节）
    lines: "#L58468-#L58959"
  - book: Ansys Fluent User's Guide
    section: §14.3.3 Creating and Editing General Turbo Interfaces
    lines: "#L58658-#L58784"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentGTI节距变化模型-PS-NPS-MP适用范围]]", "[[FluentLegacy混合平面-启用前提与不兼容模型]]", "[[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGTI接口检查-失败项与几何连通判据

## 定义

在 Create/Edit Turbo Interfaces 对话框中选中接口后，点击 **Interface Check**，Fluent 会在控制台输出该接口的节距、连通性与 ghost cell 检查信息（§14.3.3 #L58740-#L58782）。该检查用于在计算前确认 GTI 两侧拓扑可正确传递变量。

## 检查项与判据

| 检查项 | Fluent 输出/检查内容 | 判读与失败处置 |
|---|---|---|
| Interface name / options | 接口名；选项栏显示 Pitch-Change Type | 核对是否为目标 PS/NPS/MP |
| Blade-row-interaction configuration | 显示 sector-to-sector、360-to-sector 或 360-to-360 | 核对叶片排扇区连接方式与模型一致 |
| Interface zone pitch；Pitch ratio | 两侧界面区节距；节距比定义为 larger pitch / smaller pitch | 结合 PS 仅适用 pitch-ratio<2 判读 |
| Zone/side names；area | 两侧 zone 名称与面积 | 核对配对的界面区域 |
| Total intersection percentage | 总相交百分比 | 手册指出通常应 **close to 100%** 才表示完整界面连通 |
| Periodic boundary touching zone/side check | 检查周期边界与构成 GTI 的 zone/side 是否共享边 | 失败提示需修正几何，使 periodic boundary 与构成 GTI 的 side/zone 相接触 |
| Ghost link check | 检查 ghost cell 与其关联 real cell 之间是否存在合适 link | 失败表示 Fluent 求解器可能无法成功运行 |
| Face ordering check | 检查 ghost cell 上的面是否与 real cell 上的面按相同顺序创建 | 按检查结果核对网格面序 |

（#L58740-#L58782）

## 相关概念与操作注意

- **Ghost cell**：域内 real cell 的平移/旋转副本；GTI 在不同 cell zone 间或 phase-lag 方法在同一 cell zone 的周向传递流动变量时使用 ghost cell 方法；**ghost link** 即 ghost cell 与关联 real cell 之间的链接（#L58774-#L58776）。
- 运行中删除并重建 turbo interface，或首次运行为初始运行设置 turbo interface 时，求解前必须初始化流场（#L58728-#L58730）。
- 接口检查外，还可使用 **Display** 在图形窗口检查界面区域位置；删除接口时其创建时额外生成的 zones 也会被删除（#L58732-#L58738）。
- 多选接口可批量编辑/删除/显示/检查，但只能将多选接口统一转换为单一 Pitch-Change type（#L58720-#L58722）。

## 适用范围与边界

- 本页用于诊断 GTI 的 Interface Check 输出，不替代网格质量检查；总相交百分比“接近 100%”是手册的经验判据，未给统一数值容差。
- Ghost link/face ordering 检查针对 GTI 的 ghost-cell 变量传递；失败原因可能来自几何、界面配对或网格，需结合 Display 和网格本身定位。

## 相关

- [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]
- [[FluentLegacy混合平面-启用前提与不兼容模型]]
- [[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]
- [[Ansys Fluent User's Guide]]
