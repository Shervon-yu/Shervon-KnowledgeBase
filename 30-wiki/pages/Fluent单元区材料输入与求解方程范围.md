---
type: concept
title: Fluent单元区材料输入与求解方程范围
question: Fluent 的 fluid zone 与 solid zone 各求解哪些方程、唯一必需输入是什么，材料在哪里指定？
description: fluid zone 求解全部激活方程、唯一必需输入是流体材料；solid zone 不求解流动方程、只解热传导或 FSI 位移与应力。多相材料在 phases 中指定、species 用 Species Model 的 mixture，不同材料类型的 fluid zones 不得相邻；全 solid 域仍会访问 flow/turbulence 方程。
aliases: [fluid zone required input, solid zone equations, 单元区材料输入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: "§7.2（整节）"
    lines: "#L41501-#L43408"
  - book: Ansys Fluent User's Guide
    section: §7.2.1
    lines: "#L41519-#L41543"
  - book: Ansys Fluent User's Guide
    section: §7.2.2
    lines: "#L41639-#L41643"
related: ["[[Fluent单元区与边界区类型分类及改型规则速查]]", "[[Fluent流体区LaminarZone的作用与设置]]", "[[Fluent固体区ZoneMotion选项与限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元区材料输入与求解方程范围

> 覆盖：《Ansys Fluent User's Guide》§7.2（#L41501-#L43408）中的 §7.2.1–§7.2.2（#L41519-#L41643）

## 定义

Cell zones 由 fluids 与 solids 组成；porous zones 与 3D fans 在 Fluent 中按 fluid zones 处理（《Ansys Fluent User's Guide》§7.2 #L41503）。

- **fluid zone**：一组对其求解所有激活方程的 cell；唯一必需输入是其流体材料类型，用于取相应材料物性（§7.2.1 #L41521）。
- **solid zone**：一组不求解流动方程的 cell；流体模拟中只解热传导问题，intrinsic FSI 模拟中计算位移与应力张量分量。该材料实际可能是流体，但被假定无对流。唯一必需输入是固体材料类型（§7.2.2 #L41641）。

## 判据/计算

| 情形 | 材料输入位置/规则 | 出处 |
|:---|:---|:---|
| 多相流 | 不在 fluid zone 指定材料，在定义 phases 时选相材料 | §7.2.1 #L41525 |
| species transport / combustion | 可选 mixture 或 fluid；mixture 材料必须与启用模型时 Species Model 对话框中所填一致 | §7.2.1 #L41529 |
| 不同材料类型 | 不同材料类型的 fluid zones 不得相邻（must not be contiguous） | §7.2.1 #L41529 |
| species / multiphase | Fluid 对话框的 Material Name 下拉不出现（species 用 Species Model 的 mixture；多相在 phases 指定） | §7.2.1.1.1 #L41561 |
| DO 辐射 | fluid/solid 均可用 Participates in Radiation 指定是否参与辐射 | §7.2.1 #L41535-#L41539、§7.2.2.1.6 #L41769 |

注意：即使域内全部 cell zones 都是 solid、没有 fluid zone，求解器迭代时仍会访问激活方程（含 flow 与可能的 turbulence 方程）；仅当域内只有 solid cell zones 且流体物性不重要时，可手动停用 flow/turbulence 方程以提升求解器性能（§7.2.2 #L41643）。

## 适用范围与边界

- fluid zone 可选输入：sources / fixed values（mass、momentum、heat/temperature、turbulence、species、其他标量）、zone motion、旋转周期边界相邻时的 rotation axis、Laminar Zone（§7.2.1 #L41531）、DO 辐射是否参与（#L41535）。
- solid zone 可选输入：volumetric heat generation（heat source）、fixed temperature、zone motion、旋转周期边界相邻时的 rotation axis、DO 辐射是否参与（§7.2.2 #L41641）。
- 一般不推荐对 fluid zones 关闭 Participates in Radiation，可能产生错误结果；仅多 fluid zones 中辐射可忽略的区域可关闭以省时（§7.2.1 #L41539）。
- porous zones 与 3D fan zones 的细节分别见 §7.2.3、§7.2.4（§7.2.1 #L41543）。

## 相关

- [[Fluent单元区与边界区类型分类及改型规则速查]]
- [[Fluent流体区LaminarZone的作用与设置]]
- [[Fluent固体区ZoneMotion选项与限制速查]]
- [[Ansys Fluent User's Guide]]
