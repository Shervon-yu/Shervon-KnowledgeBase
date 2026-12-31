---
type: concept
title: Fluent瞬态计算-自动导出设置与限制
question: Fluent 瞬态计算时如何让 Solution Data 或粒子历史数据按时步/流动时间自动导出，文件命名、Separate Files 与 EnSight .encas 有哪些必守规则？
description: 说明 Calculation Activities→Automatic Export→Create 的 Solution Data Export 与 Particle History Data Export 两条定义：Name、File Type/变量/选项、Export Data Every（Time Steps 或 Flow Time…
aliases: [Fluent Automatic Export, Fluent自动导出, Fluent瞬态自动导出, Fluent Particle History Data Export]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.17 Automatic Export of Transient Data
    lines: "#L33285-#L33422"
related:
  - "[[Fluent粒子历史数据-稳态导出步骤与格式]]"
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent联动导出-CFD-Post与EnSight并行]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent瞬态计算-自动导出设置与限制

> 覆盖：《Ansys Fluent User's Guide》§3.17（#L33285-#L33422）。页型：P-02 操作流程页。

## 目标与前提

**Automatic Export** 是 Calculation Activities 任务页中的自动导出功能：在计算前预先定义，让瞬态计算按指定间隔把解数据或粒子历史数据写成文件（《Ansys Fluent User's Guide》§3.17，#L33285-#L33289）。定义列表列在 Automatic Export selection list，可编辑、删除（#L33287-#L33289）。


## 有序步骤
### 一、Solution Data Export（3.17.1）

入口：General 中 Time 设为 `Transient`；`Calculation Activities → Automatic Export → Create → Solution Data Export...`（图 3.12/3.13 界面截图不引，#L33291-#L33299）。

| 步骤 | 内容 | 出处 |
|:---|:---|:---|
| 1 Name | 给自动导出定义起名 | #L33301-#L33303 |
| 2 选项 | 选 File Type、Cell Zones、Surfaces、Interior Zone Surfaces、Quantities、Analysis、Structural Loads、Thermal Loads、Location、Delimiter、Format、Heat Transfer Coefficient 等；各格式含义见 §3.15 | #L33303-#L33305 |
| 3 Export Data Every | 设定频次，按 **Time Steps** 或 **Flow Time** | #L33305-#L33307 |
| 4 Separate Files（EnSight Case Gold） | 此选项默认启用并**推荐启用**，可防计算中断丢失全部数据；禁用则 `.scl1` 与 `.vel` 各自合并为单文件 | #L33307-#L33311 |
| 5 CDAT for CFD-Post & EnSight | 默认每个 `.cdat` 都保存相应的 legacy `.cas`（按所设 Frequency）；启用 `Only if Case/Mesh Changes` 可省空间；瞬态导出还会写单个 `.cst` | #L33311-#L33315 |
| 6 File Name 与追加 | 输入文件名前缀（不需扩展名，可含目录路径或用 `Browse...` 指定）；Append File Name with 选按时步号或 flow time 追加；导出 EnSight 时此选择不可用：选 EnSight Case Gold 且 Separate Files 启用时总追加时步号，否则不追加数字；按 flow time 追加时 Decimal Places in File Name 默认 6 | #L33315-#L33325 |
| 7 OK | 保存定义 | #L33325-#L33325 |

#### Important 限制

- 多个瞬态模拟导出的文件要成套使用时，必须在同一平台、相同处理器数下导出（#L33325-#L33327）。
- **EnSight Case Gold** 瞬态计算开始后新建 cell zone 或 surface 时（如 in-cylinder 算例）不支持导出（#L33327-#L33331）。


### 二、Particle History Data Export（3.17.2）

前提：在 DPM 对话框中启用 **Unsteady Particle Tracking**（#L33333-#L33337）。入口：`Calculation Activities → Automatic Export → Create → Particle History Data Export...`（图 3.14 界面截图不引，#L33335-#L33339）。

| 步骤 | 内容 | 出处 |
|:---|:---|:---|
| Name | 不可与其他 Automatic Export 定义重名 | #L33339-#L33341 |
| File Type | CFD-Post、FieldView、EnSight（无 Geometry） | #L33341-#L33345 |
| EnSight 前置 | 若导 EnSight，须先把 Solution Data 自动导出设为 EnSight，且某些设置须两定义对应 | #L33343-#L33345 |
| Injections | 选预定义 injections | #L33345-#L33347 |
| Exported Particle Variables | 选导出粒子变量；Particle Residence Time 总是导出；Color by 选 Quantity | #L33347-#L33349 |
| Export Data Every | 瞬态按 Time Step 或 Flow Time；稳态按 DPM Iteration | #L33349-#L33353 |
| Skip | 跳过部分粒子轨迹/步以减小数据 | #L33353-#L33357 |
| Separate Files（EnSight） | 默认启用并推荐；禁用则 `.mscl`/`.mpg` 合并；**此选项须与 Solution Data 的 EnSight 自动导出定义一致**（同时启用或同时禁用） | #L33357-#L33359 |
| Particle File Name | 含路径的文件名；须确保文件名不同于其他 Automatic Export 定义以防覆盖 | #L33359-#L33363 |
| `%t`（仅 FieldView） | File Type 为 FieldView 时粒子文件名可含 `%t`，导出时替换为当前时步号，生成文件可由 FieldView 14 或更新版处理 | #L33363-#L33365 |
| EnSight Encas File Name | 填与 Solution Data 自动导出相同的名字/路径（对应 `.encas`）；Solution Data 导出的 `.encas` 会被修改并重命名为新文件（原 root + `.new`，如 `test.encas` → `test.new.encas`），其中包含所有相关粒子文件（geometry、velocity、scalars、particle、particle scalar），读这个新文件；不指定则须手动构建 `.encas` | #L33365-#L33375 |
| OK | 保存定义；计算过程中粒子数据随生成导出；EnSight 时同时写 `.mpg` 与 `.mscl` | #L33375-#L33379 |


## 完成判据与注意

- 自动导出的各格式详细选项就是 §3.15 的 Export 对话框选项，见 [[Fluent后处理数据导出-各格式选项与限制]]。
- **稳态/单步**粒子历史数据导出走 `File → Export → Particle History Data...`，见 [[Fluent粒子历史数据-稳态导出步骤与格式]]。
- Automatic Export 与 Autosave 是两条并行机制；Autosave 的 `Maximum Number of Data Files` 与 `.flprj` 规则见 [[Fluent自动保存-命名与保留规则]]。
- CFD-Post 自动导出与并行 EnSight 专用流程见 [[Fluent联动导出-CFD-Post与EnSight并行]]。


## 相关

- [[Fluent粒子历史数据-稳态导出步骤与格式]]：手工导出粒子历史数据的步骤。
- [[Fluent后处理数据导出-各格式选项与限制]]：各格式的导出选项。
- [[Fluent自动保存-命名与保留规则]]：与自动导出并行的 Autosave 规则。
- [[Fluent联动导出-CFD-Post与EnSight并行]]：CFD-Post 与并行 EnSight 导出。
- [[Ansys Fluent User's Guide]]：§3.17 原文。