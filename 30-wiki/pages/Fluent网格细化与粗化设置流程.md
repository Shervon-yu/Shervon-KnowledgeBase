---
type: concept
title: Fluent网格细化与粗化设置流程
question: 在 Fluent 中怎样用手动/自动网格自适应细化或粗化网格，哪些通用控制项、三维方法与预定义准则可用？
description: §38.2：Domain→Adapt 下选 Manual/Refine/Coarsen，用自定义或预定义准则；General Adaption Controls 设几何重构、Adaption Interval、Min/Max Cell Count、网格质量限值与缩放；Automatic Adaption 设触发条件；Skip Until、Adapt、Use Solution Data 等。
aliases: [Refining and Coarsening, Fluent网格自适应设置, Manual Mesh Adaption, Automatic Mesh Adaption]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.2
    lines: "#L109047-#L109580"
related: ["[[Fluent网格细化与粗化设置流程]]", "[[Fluent自适应预定义准则-边界层与气动速查]]", "[[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]", "[[Fluent自适应通用控制与几何重构参数]]", "[[Fluent求解自适应网格使用准则与适用边界]]", "[[Fluent网格自适应实例]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格细化与粗化设置流程

> 覆盖：《Ansys Fluent User's Guide》§38.2（#L109047-#L109580）。页型：P-02 操作流程页。

## 目标与前提

- 可基于 cell registers（p.3885）、named expressions（p.1054）或表达式，用 Manual/Automatic Mesh Adaption 对话框细化或粗化网格（《Ansys Fluent User's Guide》#L109049）；重叠网格自适应见 p.1219。
- 手动/自动对话框均支持预定义准则与通用自适应控制；自动准则可管理、跳过最初若干次。

## 有序步骤（§38.2）

| 步 | 操作 / 入口 | 要点与依据 |
|:---:|:---|:---|
| 1 | （3D）选自适应方法：TUI `mesh → adapt → set → method` | 可选默认多面体非结构自适应 **PUMA**、**2.5D PUMA**（适合一个单元厚度的网格）、**hanging node** 法；细节与限制见 Theory Guide Adaption Process（#L109053-#L109055） |
| 2 | 开对应对话框：手动 `Domain → Adapt → Manual...`；自动 `Domain → Adapt → Automatic...` | 图38.3/38.4 为界面截图不引（#L109057-#L109073） |
| 3 | （自动）输 Name；设 Frequency=两次自动自适应间需经过的迭代或时间步数 | 仅自动自适应（#L109077） |
| 4 | （可选）Predefined Criteria 下拉选常用准则 | 可替代或配合后续步骤；适配：边界层细化、含激波/误差指标显著变化的气动流、燃烧模型、VOF 多相、受 orphan 与 donor-receptor 单元尺寸差影响的重叠网格；详见 [[Fluent自适应预定义准则-边界层与气动速查]]、[[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]（#L109079-#L109091） |
| 5 | （可选）Cell Registers 下拉建所需寄存器 | 见 [[Fluent区域寄存器与边界寄存器创建流程]]（#L109093） |
| 6 | 指定 Refinement Criterion | 可选已有 cell register 或 named expression，或直接给表达式（#L109095） |
| 7 | 指定 Coarsening Criterion | 同上（#L109097） |
| 8 | （可选）启用 Prismatic Adaption（各向异性劈裂，仅沿特定方向） | 典型用于含边界层的网格（可用 boundary layer 预定义准则、boundary register 或 Yplus/Ystar register 标记）（#L109099） |
| 9 | 点 General Adaption Controls 设通用设置 | 适用于所有自适应准则，见下表（#L109121） |
| 10 | （可选）点 List Criteria | 控制台打印已识别为待细化、待粗化或两者皆有的单元数（#L109183） |
| 11 | （可选）点 Display Options / Display | 自定义被标记单元的显示方式并检查被标记单元（#L109185-#L109187） |
| 12 | 手动：点 Adapt；自动：点 OK 保存准则，按需另建准则（可从 Manual 点 Copy to Automatic Adaption 复制设置） | #L109189-#L109195 |
| 13 | （自动，可选）跳过前若干次自适应：TUI `mesh → adapt → manage-criteria → edit` 后输准则名与 `skip-until` 正整数 | 默认 1=第一次迭代/时间步即执行、不跳过；例：skip-until=40、frequency=20→跳过第 1、20 次，第 40 次开始；即使第 30 次停止重启，仍按控制台打印的迭代计数跳过到重启后第 10 次才执行。Pressure Hessian/Mach Hessian/Combined Hessian Indicator 三预定义准则自动置 2（首个迭代结果通常无用）。add 命令也可设 skip-until（#L109199-#L109213） |
| 14 | （自动）用 Manage Adaption Criteria 检查：`Domain → Adapt → Manage...` | 选准则看 Properties；Edit 修改、Deactivate/Activate 启停、Delete 删除；运行计算后按固定间隔自动执行（#L109215-#L109225） |

## 各向异性劈裂（Prismatic Adaption）的限制与方向（#L109099-#L109119）

- 仅 **3D** 网格；必须用 **PUMA** 方法（#L109103-#L109105）。
- 只有与边界相邻层内、沿劈裂方向上下表面节点数相同的棱柱单元（六面体、楔形或多面体）才各向异性细化；其余单元各向同性细化（#L109107）。
- 对应 TUI：手动 `mesh/adapt/set/prismatic-adaption?`；自动 `mesh/adapt/manage-criteria/add` 的 `prismatic?` 设置（#L109111）。
- 默认劈裂比 0.5（两等份）；劈裂方向默认垂直邻接边界 zone；某些单元默认有多个方向，可用 TUI `mesh → adapt → set → prismatic-boundary-zones` 指定边界 zone 以减少方向数（#L109115-#L109119）。

## General Adaption Controls（#L109121-#L109181）

| 控制项 | 含义 / 默认与限制 |
|:---|:---|
| Maximum Refinement Level | 控制自适应劈分单元的细化级数；**0=不限制**；默认 **2**（多数问题良好起点）；过大很快导致单元数激增；本质是防无限细化（#L109129） |
| Maximum Cell Count | 网格总单元数近似上限，Fluent 用于确定何时停止标记细化；**0=不限制单元数**；仅 **PUMA** 方法可用（#L109131） |
| Minimum Edge Length | 限制被考虑细化的单元尺寸：即使被标记，3D 单元体积 < 该值³ 或 2D 单元面积 < 该值² 则不细化；**默认 0=不限制**（#L109133） |
| Show Advanced Controls → Additional Refinement Layers | 仅瞬态：自动自适应可细化的附加层数；新标记单元仍受 Maximum Refinement Level 与 Minimum Edge Length 限制；全局设置，可按准则用 `mesh/adapt/manage-criteria/edit` 单独调整；效果见 Figure 38.6（#L109137-#L109145） |
| Prismatic Split Ratio | 当启用 Prismatic Adaption 时可改；默认 **0.5**；劈裂比 =（从基面到劈裂点的高度）/（原边高度）（#L109147-#L109149） |
| Minimum Cell Orthogonal Quality | 希望自适应后单元尽量保持的正交质量（接近 1 越好、接近 0 越差）；**不保证达到**（否则拖慢求解）；2D 或选悬挂节点法时不可用（#L109151-#L109155） |
| Zones | 多 cell zone 时可只让选定 zone 自适应；默认对所有 cell zone 执行；可排除已足够细的 zone（#L109157） |
| Reconstruct Geometry（PUMA） | 壁面网格粗且壁面有曲面/尖角时用基于几何的自适应，把新节点投影到辅助几何（Managing Auxiliary Geometry Definitions，p.1791）；先定义辅助几何，再勾 Reconstruct Geometry→Manage...→Manage Geometry-Based Adaption 对话框选 Wall Zone 与 Auxiliary Geometry Definition→Add（须确保壁面已有节点已贴合该几何）；一壁面只能配一个几何定义，一个定义可配多壁面；可用 Edit/Delete/Close（#L109159-#L109171） |
| 位移向边界层传播的 exponent（TUI） | 默认只移动壁面表面节点；可对相应 geometry-based adaption zone 设正非零 exponent，使位移按程度作用到邻接棱柱边界层；值越小传播越远，0 完全禁用；建议从 **0.01** 起调整（#L109173） |

## 预定义准则（§38.2.1，概览）

- Manual 与 Automatic 对话框均有 Predefined Criteria 下拉；选中后 Fluent 自动生成必要的 cell registers 与/或 named expressions 及关联设置，并可能要求必填项（如 Minimum Cell Length Scale）（#L109229）。
- 五个方向：边界层（按单元到边界距离，§38.2.1.1）、气动（激波/误差指标，§38.2.1.2）、燃烧（§38.2.1.3）、VOF（§38.2.1.4）、重叠网格（orphan 与尺寸差，§38.2.1.5）。逐项取值见 [[Fluent自适应预定义准则-边界层与气动速查]]、[[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]。
- 悬挂节点法的基于几何自适应须用另一对话框，见 [[Fluent悬挂节点法几何自适应流程]]（#L109179）。

## 完成判据与注意

- 手动：点 Adapt 即执行；自动：准则 OK 保存后在计算中按 Frequency 自动执行，可在 Manage Adaption Criteria 查看与启停（#L109189-#L109225）。
- 基于几何的自适应（PUMA）需辅助几何；悬挂节点法见 [[Fluent悬挂节点法几何自适应流程]]（#L109165、#L109179）。

## 相关

- [[Fluent自适应预定义准则-边界层与气动速查]]
- [[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]
- [[Fluent自适应通用控制与几何重构参数]]
- [[Fluent求解自适应网格使用准则与适用边界]]
- [[Fluent网格自适应实例]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
