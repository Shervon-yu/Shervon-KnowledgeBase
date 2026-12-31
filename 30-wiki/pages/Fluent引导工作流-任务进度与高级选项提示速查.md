---
type: concept
title: Fluent引导工作流-任务进度与高级选项提示速查
question: Fluent 引导工作流任务更新时在哪里显示进度与消息，Advanced Options 中的属性为何隐藏、展开后图标如何变化？
description: 依据 §2.8–§2.9：任务更新进度与相关消息显示在 Fluent 窗口底部，并出现进度条；Advanced Options 收纳高级用户/功能相关且任务实际会使用的隐藏属性，展开时“+”图标变为“−”图标。
aliases: [Monitoring Task Updates, Accessing Advanced Options, Advanced Options, 任务更新进度条, 折叠高级选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.8
    lines: "#L11804-#L11811"
  - book: Ansys Fluent User's Guide
    section: §2.9
    lines: "#L11812-#L11819"
related: ["[[Fluent引导工作流-任务树右键操作与对象预览速查]]", "[[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-任务状态图标与含义速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-任务进度与高级选项提示速查

> 覆盖：《Ansys Fluent User's Guide》§2.8 Monitoring Task Updates（#L11804-#L11811）、§2.9 Accessing Advanced Options（#L11812-#L11819）。页型：P-04 查表页。

## 查询对象与口径

- **键**：任务执行/更新时界面上的进度反馈项；以及任务面板中 Advanced Options 区域的属性语义与图标状态。
- **值**：显示位置、进度反馈形式、属性为何默认隐藏，以及展开前后的图标变化。
- **口径**：2024 R2；§2.8–§2.9 原文均为界面行为说明，不涉及任何具体 Advanced Options 参数的默认值；具体参数见相应任务的专页。

## 键值表

| 查询键 | 对应值/行为 | 出处 |
|:---|:---|:---|
| **任务进度（task progress）** | 随着任务在工作流中推进和更新，可在 **Fluent 窗口底部**跟踪进度；该处显示相关消息与进度条（messages and a progress bar） | #L11806 |
| **Advanced Options 中列出的属性** | 面向高级用户或功能（appropriate for advanced users or features）的设置；这些属性**由任务实际使用**，但因多数应用不常需要更改而被隐藏在 Advanced Options 下 | #L11814 |
| **Advanced Options 展开后的图标** | 隐藏/折叠时显示 **“+”** 图标；暴露（展开）后变为 **“−”** 图标 | #L11816 |

## 例外与未定项

- §2.8 只给出进度反馈位置与形式（窗口底部的相关消息 + 进度条），未给出进度百分比算法、错误文本列表或取消入口；不补写。
- §2.9 未列出具体任务的 Advanced Options 字段名、默认值或展开状态是否跨会话保存；本页不推断。
- §2.9 原文 Markdown 行含 OCR 重复词（“Advanced Options advanced options are exposed…”），语义仍明确为展开后 `+` 变 `−`；本页以清楚的行为表述记录。
- 本节两张原书图为界面截图（图 2.3 消息与进度条、以及 Advanced Options 展开示意），按规则不嵌入；无曲线/云图/流程示意图类必需配图。

## 相关

- [[Fluent引导工作流-任务树右键操作与对象预览速查]]：§2.5 任务树右键菜单与悬停预览入口。
- [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：任务更新、up-to-date/out-of-date 与编辑语义。
- [[Fluent引导工作流-其他首选项与默认值速查]]：工作流其余首选项与默认值查值。
- [[Fluent引导工作流-任务状态图标与含义速查]]：§2.4 四种任务状态图标。
- [[Ansys Fluent User's Guide]]：§2.8–§2.9 原文。
