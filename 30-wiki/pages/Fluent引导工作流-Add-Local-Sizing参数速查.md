---
type: concept
title: Fluent引导工作流-Add-Local-Sizing参数速查
question: Fluent 引导工作流 Add Local Sizing 任务的 Size Functions 有哪几种，各字段与默认行为是什么？
description: 用户指南 §4.15：Add Local Sizing 字段速查：Size Functions（curvature、proximity、soft、boi）、Min/Max Size、Growth Rate、Cells Per Gap（最小 0.01）、Curvature Normal Angle、Ignore Self、Scope Proximity To、Wrap 字段。
aliases: [Add Local Sizing, Size Functions, curvature, proximity, soft, boi, Cells Per Gap, Ignore Self, Show Wrap Settings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.15
    lines: "#L16623-#L16690"
related: ["[[Fluent引导工作流-识别构造面的任务流程]]", "[[Fluent引导工作流-边缘特征提取方法与参数速查]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent引导工作流-Manage-Zones区域管理选项速查]]", "[[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]", "[[Fluent尺寸函数-曲率与法向角]]", "[[Fluent尺寸函数-邻近间隙与面邻近选项]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent默认尺寸函数的缺省参数]]", "[[Fluent引导工作流-几何准备参数速查]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Add-Local-Sizing参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.15 Adding Local Size Controls（#L16623-#L16690）

## 查询对象与口径

本页查 Fluent Meshing 引导工作流 **Add Local Sizing** 任务对话框的字段键与取值口径。每创建一个 size control，它会被加入工作流并成为 Add Local Sizing 任务的 subtask（《Ansys Fluent User's Guide》§4.15，`#L16625`）。字段语义以本节为准；curvature/proximity/soft/boi 的通用算法细节不在此重讲，见相关页。本节没有给出各数值字段的默认数字（除 Cells Per Gap 最小值与 Ignore Self 默认行为外），本页不补猜。

## 键值表

| 键 | 允许值 / 默认 | 含义、行为或依据 |
|:--|:--|:--|
| **Name** | 用户输入；默认名随 `Size Functions` 设置变化 | 创建 mesh sizing control 的名称；原文只说明默认名依 Size Functions 而变化，未列出各函数的具体默认名字符串（`#L16629`）。 |
| **Size Functions** | `curvature` | 曲率尺寸函数：利用 edge/face 的 size 与 normal angle 参数计算其尺寸（`#L16633`）。 |
| **Size Functions** | `proximity` | 邻近尺寸函数：在 gaps 中利用指定的最少单元层数计算 edge/face 尺寸（`#L16635`）。 |
| **Size Functions** | `soft` | 软尺寸函数：在所选 zone 上设定最大尺寸，同时由所定义尺寸指定的 growth rate 影响相邻 zones 的尺寸（`#L16637`）。 |
| **Size Functions** | `boi` | body of influence 尺寸函数：为尺寸控制指定一个 refinement region（`#L16639`）。 |
| **Minimum Size** | 数值输入；仅 curvature 或 proximity 时使用 | curvature 或 proximity 类型下的最小尺寸（`#L16643`）。 |
| **Maximum Size** | 数值输入 | 尺寸控制的最大尺寸（`#L16645`）。 |
| **Growth Rate** | 数值输入 | 尺寸控制的增长率（`#L16647`）。 |
| **Cells Per Gap** | 实数；最小值 `0.01`；仅 proximity 时使用 | proximity 尺寸函数下每个 gap 的单元数，可为实数，最小允许值 0.01（`#L16649`）。 |
| **Curvature Normal Angle** | 数值输入；仅 curvature 时使用 | curvature 尺寸函数下的法向角参数（`#L16651`）。 |
| **Ignore Self** | 默认启用（enabled）；仅 proximity 时可取消勾选 | 启用时忽略同一 face zone 内两 facets 之间的 proximity，避免不必要的过度加密；如适用可取消勾选（`#L16653`）。 |
| **Scope Proximity To** | `edges` / `faces` / `faces-and-edges` | 邻近尺寸控制的作用范围；若选 `faces-and-edges`，只能选择 objects（`#L16655`）。 |
| **Select By** | `object` / `label` / `zone name` | 选择列表中对象的归类方式；支持 Filter Text 或 Use Wildcard，含 `?` 或 `*` 时自动选中匹配项，`^`、`|`、`&` 为 NOT/OR/AND（`#L16657-#L16659`）。 |
| **Show Size Box** | 勾选显示 | 在图形窗口以红色立方体显示该尺寸控制的最小/最大尺寸；当 Scope Proximity To 为 edges 时，size boxes 显示在 edge zones 上（`#L16661-#L16663`）。 |
| **Show Wrap Size Box** | 勾选显示 | 在图形窗口以红色立方体显示 wrap size control 的最小/最大尺寸（`#L16667`）。 |
| **Show Wrap Settings** 按钮 | 点击展开 | 在执行任务前显示额外的 wrap 专用控制字段（`#L16669`）：`Wrap Min Size`（Size Functions 为 curvature 或 proximity 时）、`Wrap Max Size`、`Wrap Growth Rate`、`Wrap Curvature Normal Angle`（仅 curvature）、`Wrap Cells Per Gap`（仅 proximity）、`Show Wrap Size Box`（`#L16671-#L16681`）。 |
| **Add Local Sizing** 按钮 | 点击执行 | 完成选择后点击，进入工作流下一任务（`#L16687`）。 |
| **Revert and Edit / Update / Cancel** | 修改或放弃 | 点击 Revert and Edit 修改后点 Update，或点 Cancel 放弃本任务更改（`#L16689`）。 |

**注**：`Size Functions` 四种取值是互斥的单选字段（“Choose an option”），不是多选组合（`#L16631-#L16639`）。

## 未定项

- **默认名**：`Name` 的默认字符串随 Size Functions 变化，但 §4.15 未列出四种函数各自的默认名；不可把其它任务的 `size-1` 等名称直接套用（`#L16629`）。
- **数值默认值缺失**：Minimum Size、Maximum Size、Growth Rate、Curvature Normal Angle 及 wrap 专用各数值字段，原文仅说“指定数值”，未给默认值；Cells Per Gap 只明确最小值 0.01（`#L16643-#L16681`）。
- **Wrap 相关默认值**：Show Wrap Settings 下的字段仅说明在何时显示，未给默认值或与 target 字段的自动比例关系；该关系见 [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]（`#L16669-#L16681`）。
- **单位**：数值字段的长度/角度单位未在抽取文本中显示；`Cells Per Gap` 为实数计数口径（`#L16649`）。

## 适用范围与边界

- 本页只针对 §4.15 Add Local Sizing 任务对话框的字段；`Minimum Size` 只在 curvature/proximity 出现，`Curvature Normal Angle` 只在 curvature 出现，`Cells Per Gap`/`Ignore Self`/`Scope Proximity To` 只在 proximity 语境下使用（`#L16643-#L16655`）。
- 这是一项 FTM/引导工作流的局部尺寸控制界面；其通用尺寸函数算法与默认参数需要交叉查看既有通用页，不能把本页当作通用 Size Functions 的完整理论页（`#L16641`、`#L16685`）。
- 本节仅含有 `整页图-p460_n` 等界面截图，没有命名的 Figure 图号，故本页不引图；原文未给出 Add Local Sizing 可添加的次数上限或尺寸控制间的优先级（`#L16623-#L16690`）。

## 相关

- [[Fluent引导工作流-识别构造面的任务流程]]：前序识别构造面任务（§4.7）。
- [[Fluent引导工作流-边缘特征提取方法与参数速查]]：被提取的 edge features 可施加尺寸控制（§4.8）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：后续边界更新任务的边界类型/操作键（§4.19）。
- [[Fluent引导工作流-Manage-Zones区域管理选项速查]]：区域过滤与操作键（§4.28）。
- [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]：孔洞大于初始局部尺寸控制时的泄漏处理流程（§4.12）。
- [[Fluent尺寸函数-曲率与法向角]]：curvature 尺寸函数的通用计算口径。
- [[Fluent尺寸函数-邻近间隙与面邻近选项]]：proximity 尺寸函数的 gap 与 Ignore Self 背景。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：soft/硬约束的优先级。
- [[Fluent默认尺寸函数的缺省参数]]：一般尺寸函数的缺省值。
- [[Fluent引导工作流-几何准备参数速查]]：Extract Edges auto 与多孔区默认值。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：wrap/target 尺寸场的关系。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
