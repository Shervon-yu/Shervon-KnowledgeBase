---
type: concept
title: Fluent网格区替换删除-格式与数据限制
question: 在 Fluent 中替换 cell zone、全局 Replace Mesh、停用/激活/删除 zone、复制 cell zone、边界层再分布与按寄存器删单元的完整步骤是什么，输入文件、数据插值与数据保留如何选择？
description: 依据 §6.12.8–§6.12.11、§6.12.18–§6.12.19：Replace Zone/Replace Mesh 只接受 legacy .msh/.cas；Replace Mesh 默认同名 zone 插值；Deactivate 把内部面拆 wall/shadow；Delete Cells 用 cell register 且不可撤销。
aliases: [Replace Zone workflow, Replace Mesh workflow, Deactivate zone, Activate zone, copy-move-cell-zone, delete-cell-by-mark]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.8–§6.12.11
    lines: "#L40283-#L40476"
  - book: Ansys Fluent User's Guide
    section: §6.12.18–§6.12.19
    lines: "#L40955-#L40991"
related: ["[[Fluent网格区替换删除-格式与数据限制解析]]", "[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Fluent网格修改-分离融合周期与开缝的判据与容差]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格区替换删除-格式与数据限制

## 目标与操作前准备

目标：用 §6.12.8–§6.12.11、§6.12.18–§6.12.19 的工具延伸/替换/停用/复制 zone、重分布边界层、按寄存器删单元。准备：备份 case/data（Delete Cells 与替换不可逆）；确认文件是 legacy `.msh`/`.cas` 而非 CFF `.h5`；确定是否需要保留/插值已有数据。

## 操作步骤

1. **拉伸 face zone 延伸求解域（§6.12.8）**：确认 3D、边界非 hanging、非多边形；TUI `mesh/modify-zones/extrude-face-zone-delta` 按位移列表，或 `extrude-face-zone-para` 按总距离+参数坐标列表（从 0.0 到 1.0；例 0.0, 0.5, 1.0 生成两层等距层）；并行不可用（`#L40283-#L40317`）。
2. **替换 cell zone（§6.12.9.1）**：准备单 cell zone 的替换网格（zone 类型相同、边界几何与现有区协调）→ `Domain → Zones → Replace Zone...` → Browse 选替换网格 → 在 Existing Zones 选被替换区、Replace with 选替换区 → 若已有数据决定是否 **Interpolate Data**（几何不同或 zone 属于 overset interface 时关闭）→ Replace → 为新边界重设 BC → 检查同名边界 BC 是否迁移（`#L40325-#L40373`）。
3. **删除 zone（§6.12.9.2）**：`Domain → Zones → Delete...` 永久删除选中 cell zones（连同 cells/faces/nodes）；原与邻区相邻的 interior 面自动变 wall（`#L40379-#L40385`）。
4. **停用 zone（§6.12.9.3）**：`Domain → Zones → Deactivate...`；内部面区（fan/interior/porous-jump/radiator）被拆为 wall+shadow，zone 从网格与求解循环移除；求解初始化前不能停用含 mesh interfaces 的 cell zone（`#L40391-#L40407`）。
5. **激活 zone（§6.12.9.4）**：`Domain → Zones → Activate...` 选先前停用 zone → 恢复数据 → **核对 wall 与 wall-shadow 对的 BC 已恢复为停用前设置**；若以后还要激活，不要修改停用时拆出的 face zones（Adaption 允许）（`#L40411-#L40423`）。
6. **复制 cell zone（§6.12.10）**：TUI `mesh → modify-zones → copy-move-cell-zone`，给平移距离或旋转角/原点/轴；检查新副本边界面全为 wall、cell data 为常数、未复制 non-conformal interfaces 与 dynamic zones；要连通须融合边界或建非共形 interface（`#L40427-#L40435`）。
7. **全局替换网格（§6.12.11）**：`Domain 功能区 Zones 组 → Replace Mesh...` → Select File 选 legacy 网格（`.msh` 或仅用网格的 `.cas`；不得 CFF；.cas 须先删非共形 mesh interfaces）→ 已有数据时自动插值，默认同名 zone 对插值；确认是否需 `Interpolate Data Across Zones`（仅必要时用）及两网格缩放口径一致 → Replace → 检查按名映射的 BC 与无匹配 zone 的默认 BC（`#L40437-#L40475`）。
8. **边界层再分布（§6.12.18）**：仅 hex/wedge 边界层；TUI `mesh/redistribute-boundary-layer`，输入一个与该边界层区相邻的 face zone 与期望增长率；检查重布在域边界、zone 变化或单元类型变化处停止（`#L40955-#L40967`）。
9. **按寄存器删单元（§6.12.19）**：先用 cell register 标出待删单元（field variable 寄存器须先初始化）→ TUI `mesh → modify-zones → delete-cell-by-mark` → 检查每个 cell zone 中删除边界生成了 symmetry 边界 zone，名称打印在控制台（`#L40969-#L40981`）。

## 完成判据

- Replace Zone/Mesh 后：被替换区规模/类型正确，BC 按名迁移或已重设，数据插值在需要的区有效；Replace Mesh 的并行自动跨区插值提示已留意。
- Deactivate/Activate 后：wall/shadow 对存在且 BC 正确；Copy 后副本边界全 wall；Delete Cells 后 symmetry zone 名称已记录。
- 操作前后有独立 case 备份（不可逆操作）。

## 注意

- 文件格式、可逆性、并行插值与不可用网格的硬限制见 [[Fluent网格区替换删除-格式与数据限制解析]]。

## 相关

- [[Fluent网格区替换删除-格式与数据限制解析]]
- [[Fluent网格变换-缩放平移旋转的生效时机与限制]]
- [[Ansys Fluent User's Guide]]
