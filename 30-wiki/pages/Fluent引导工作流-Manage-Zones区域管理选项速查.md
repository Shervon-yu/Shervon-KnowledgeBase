---
type: concept
title: Fluent引导工作流-Manage-Zones区域管理选项速查
question: Fluent 引导工作流后期 Manage Zones 任务有哪些 Type、过滤条件、Merge/Change Prefix/Rename 操作键和名称规则？
description: 用户指南 §4.28：体网格生成后可在 Manage Zones 任务追加 cell/face zones 重命名、前缀与合并操作。逐项列出 Cell/Face Zone、Type Filter、Volume/Area Filter、Merge（含相邻面合并与面标签限制）、Change Prefix、Rename 及重名自动加数字后缀规则。
aliases: [Manage Zones, Managing Zones, Change Prefix, Merge zones, Rename zone, Cell Zone, Face Zone, 相邻面合并]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.28
    lines: "#L17545-#L17602"
related: ["[[Fluent引导工作流-Add-Local-Sizing参数速查]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent引导工作流-体网格变换任务流程]]", "[[Fluent引导工作流-创建Overset网格界面的流程]]", "[[Fluent引导工作流-区命名模式与类型映射速查]]", "[[Fluent引导工作流-通配符语法速查]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Manage-Zones区域管理选项速查

> 覆盖：《Ansys Fluent User's Guide》§4.28 Managing Zones（#L17545-#L17602）

## 查询对象与口径

本页查 Fluent Meshing 引导工作流 **Manage Zones** 任务的界面键：`Type`、`Type Filter`、`Volume Filter`/`Area Filter`、`Operation`（`Merge`、`Change Prefix`、`Rename`）及名称/相邻面合并规则。该任务在体网格生成后、进入 Fluent 求解器前，对工作流已创建的 cell zones 与 face zones 做进一步调整（重命名、合并等）；适合区域众多的大型模型（《Ansys Fluent User's Guide》§4.28，`#L17547`）。流程顺序为：列举与选择 zones → 选择操作并设参数 → 点击 **Manage Zone** 应用 → **Draw Mesh** 检查或 Revert and Edit（`#L17599-#L17601`）。

**命名前提**：labels 与 bodies 不应同名，否则工作流出现歧义；名称包含字符串 `fluid` 的 body 会被自动指定为 fluid region，而 solids 不适用该自动规则（因为 `fluid` 通常是 SpaceClaim 和 DesignModeler 中任意 body 的默认名）（`#L17551`）。

## 键值表

| 键 / 控件 | 可选值或操作 | 含义、行为或依据 |
|:--|:--|:--|
| **Type** | `Cell Zone` / `Face Zone` | 选择要操作的是 cell zones 还是 face zones（`#L17555`）。 |
| **Type Filter**（cell zones） | `Fluid` / `Solid` / `All` | 按 cell zone 类型过滤列表（`#L17559`）。 |
| **Type Filter**（face zones） | `Internal` / `Fluid-Fluid` / `Solid-Fluid` / `Fluid-Solid` / `External-Solid` / `External-Fluid` / `External` | 按 face zone 类型过滤列表（`#L17561`）。 |
| **Volume Filter**（cell）/ **Area Filter**（face） | `All` / `Less than` / `More than` / `Equal to` | 按 cell zone 的 volume 或 face zone 的 area 过滤（`#L17565`、`#L17567`）。 |
| **Equal within a range of (%)** | 百分比数值；仅 `Equal to` 时可用 | 指定“等于”比较时的允许百分比区间；原文未给默认百分比（`#L17569`）。 |
| 列表额外过滤 | Filter Text / Use Wildcard（`*`、`?`、`[]`、`^`、`\|`、`&`） | 可用额外过滤选项与通配符缩小列表（`#L17571`；语法见 [[Fluent引导工作流-通配符语法速查]]）。 |
| **Operation** | `Merge` | 合并所选 regions/zones（`#L17575`）。 |
| `Merge` → **Name** | 指定被选区域要合并后的名称部分；可保持默认 | 任务会尝试采用合适的名称；若目标名称已存在，会自动追加数字后缀，例如 `my_label_1`、`my_label_2`（`#L17577`）。 |
| `Merge` → **Do you want to merge adjacent faces?** | `Yes` / `No` | 选择是否同时合并相邻面；合并 cell zones 时也允许合并其底层 face zone(s)（`#L17579`、`#L17581`）。 |
| `Merge` 的面标签限制 | 带 face labels（named selections）的 face zones **不支持**合并 | 原文明确：在 face merge 过程中，带 face labels（named selections）的 zones 不受支持（`#L17583`）。 |
| **Operation** → `Change Prefix` | `From prefix` / `To prefix` | 替换所选区域名称前缀；任务会尝试相应调整名称；若目标名称已存在则自动追加数字后缀，例如 `my_label_1`、`my_label_2`（`#L17589`）。 |
| **Operation** → `Rename` | **Name** | 把所选区域改为指定新名称；任务尝试采用合适名称；若目标名称已存在自动追加数字后缀（`#L17597`）。 |
| **Manage Zone** 按钮 | 点击执行 | 应用当前所设 zone 管理操作（`#L17599`）。 |
| **Draw Mesh** 按钮 | 点击显示 | 在图形窗口显示表面网格以检查 zone 变更效果（`#L17599`）。 |
| **Revert and Edit / Update / Cancel** | 修改或放弃 | 点 Revert and Edit 修改后点 Update；或点 Cancel 取消本任务更改（`#L17601`）。 |

## 未定项

- **重名后缀算法**：只举出 `my_label_1`、`my_label_2` 示例，未说明起始编号规则、是否检查已有后缀冲突或上限（`#L17577`、`#L17589`、`#L17597`）。
- **百分比过滤默认值**：`Equal within a range of (%)` 的默认值未给出（`#L17569`）。
- **通配符/过滤的细节**：本节只说可用额外过滤与通配符，语法与回放差异见专门页，不在此展开（`#L17571`）。
- **名称合法字符**：本节只指出 labels 与 bodies 不应同名以及 `fluid` 自动判区规则，未列完整非法字符表或大小写规则（`#L17551`）。

## 适用范围与边界

- 本页只适用于 §4.28 **Manage Zones** 任务（体网格生成后 → 求解器前）（`#L17545`、`#L17547`）；不改写为求解器内 zone 设置或边界条件设置。
- §4.28 原文没有命名 Figure 图号，只有任务界面与结果说明，故本页无原书图可引（`#L17545-#L17601`）。
- 本节给出的名称冲突自动加数字后缀规则只在本任务举例中出现；不把它外推为所有重命名/创建界面通用规则（`#L17577`）。
- 名称含 `fluid` 的 body 自动为 fluid region 的规则是本节特别说明，具体命名约定/映射另见 [[Fluent引导工作流-区命名模式与类型映射速查]]（`#L17551`）。

## 相关

- [[Fluent引导工作流-Add-Local-Sizing参数速查]]：体网格前局部尺寸控制键值（§4.15）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：边界名称/类型更新任务的键值（§4.19）。
- [[Fluent引导工作流-体网格变换任务流程]]：体网格生成后的变换任务（§4.26）。
- [[Fluent引导工作流-创建Overset网格界面的流程]]：体网格阶段创建重叠网格界面（§4.24）。
- [[Fluent引导工作流-区命名模式与类型映射速查]]：命名模式→区类型的映射表。
- [[Fluent引导工作流-通配符语法速查]]：列表筛选通配符语法。
- [[Fluent网格拓扑与网格类型选择]]：zone 拓扑与网格类型背景。
- [[Fluent引导工作流-可重复添加的任务]]：工作流任务重复添加规则（§2.3）。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
