---
type: concept
title: Fluent网格修改-相邻Zone识别重命名与域重排序速查
question: Fluent 的 Adjacency 对话框怎样识别并显示与 cell zone 相邻的 face zone，有哪几种重命名方式，多进程读入网格时域重排序用什么算法？
description: 依据 §6.12.12–§6.12.13：Adjacency 按 cell zone 查相邻 face zone 并可显示；重命名有按邻接、通配符、Fluent 命名约定、前后缀四种，按邻接仅限 face zone；读入时自动用 Reverse Cuthill-McKee 重排 cells 与 faces。
aliases: [Adjacency Dialog Box, Managing Adjacent Zones, Renaming Zones Using the Adjacency Dialog Box, Reordering the Domain, Reverse Cuthill-McKee]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.12–§6.12.13
    lines: "#L40477-#L40628"
related: ["[[Fluent网格修改-分离融合周期与开缝的判据与容差]]", "[[Fluent网格修改-分离融合周期与开缝的硬限制]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格修改-相邻Zone识别重命名与域重排序速查

> 覆盖《Ansys Fluent User's Guide》§6.12.12 Managing Adjacent Zones（`#L40477-#L40620`）与 §6.12.13 Reordering the Domain（`#L40621-#L40628`）。界面截图（Figure 6.101）不引。

## 一、Adjacency 对话框：识别并显示相邻 face zones

| 操作 | 说明 | 源行 |
|---|---|---|
| 打开 | Domain → Zones → Adjacency... | `#L40483` |
| 选 cell zone 填充相邻面列表 | 在 Cell Zone(s) 下选择 zone，Adjacent Face Zones 列表随之列出；可用 Toggle Tree View 按类型分组；若 Multiple Cell Zones 选项被禁用，一次只能选一个 cell zone | `#L40495` |
| 显示面 | 在 Adjacent Face Zones 中选要看的 face zones，点击 Display Face Zones | `#L40499` |
| 辅助显示网格 | 启用 Draw Default Mesh 会打开 Mesh Display 对话框选择显示区；这些区永久显示，其余区仍按 Adjacent Face Zones 列表当前选择显示；用于在陌生复杂网格中定位 | `#L40501` |
| 进入重命名 | 启用 Rename Face Zones 可清理易混淆的名称 | `#L40503` |

## 二、重命名方式（先启用 Rename Face Zones 和/或 Rename Cell Zones）

| 方式 | 规则与限制 | 源行 |
|---|---|---|
| Rename by Adjacency（按邻接） | **仅适用于 face zones，不能重命名 cell zones**；把相邻 cell zone 名追加到所选 face zone 名上，如选 fluid 与 interior 得 `interior-fluid`；若新名已被占用，再追原 zone ID 以保持唯一；建议避免过长的 cell zone 名 | `#L40509`、`#L40531-#L40535` |
| Rename by Wildcard（通配符） | 用 From 模式匹配所选 zone 名，把匹配子串替换为 To 的字面串。`*` 只在 From 的开头或结尾受支持：匹配开头/结尾零个或多个字符且重命名时保留这些字符，其余部分替换为 To；`*` 用在其他位置不受支持且结果可能不可预测。`?` 恰好匹配一个字符，且该字符属于被替换的串；多个 `?` 可匹配多字符子串 | `#L40561-#L40567` |
| Fluent Naming Convention | 把所选 surface 重命名为“surface 类型 + surface ID”；cell zone 则重命名为“zone 类型 + zone ID” | `#L40589` |
| Add Suffix and/or Prefix | 把 Suffix 或 Prefix 字段中的文本加到所选 surface 或 cell zone 名的末尾或开头：Add Suffix 加末尾，Add Prefix 加开头 | `#L40613` |

两个附加选项（部分重命名技术可用）：

- **Exclude Custom Names**：排除自定义名（不符合可识别模式或不匹配任何默认名的名字），避免误改想保留的命名；禁用后按所选方式无条件重命名所有所选 zone，自定义名永久丢失（`#L40617`）。
- **Abbreviate Types**：把 zone 类型缩写，如 `vi` 表示 velocity inlet、`int` 表示 interior、`ifc` 表示 interface 等（`#L40619`）。

## 三、读入时的域重排序（§6.12.13）

- 使用多个进程的 Fluent 会话在**读入网格时自动重排序** mesh domain，以提高内存访问效率（`#L40623`）。
- 重排序使用 **Reverse Cuthill-McKee 算法**（原文引用 [35]），作用于 **cells 和 faces**（`#L40623`）。
- **Bandwidth（带宽）** 定义为 zone 中相邻单元索引的最大差值：把 zone 单元列表依次编号，再比较相邻单元索引之差（`#L40627`）。原文说读入重排序会输出典型信息，但 OCR 文本未包含该输出块，本页不补写具体数字。

## 相关

- 网格修改总体流程与容差见 [[Fluent网格修改-分离融合周期与开缝的判据与容差]]。
- 修改的硬限制见 [[Fluent网格修改-分离融合周期与开缝的硬限制]]。
- 多面体转换后建议手动 `mesh/reorder/reorder-domain` 的语境见 [[Fluent网格多面体转换-三种路线与限制速查]]。
