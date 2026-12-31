---
type: concept
title: Fluent网格读入-格式选择与替换规则
question: Fluent 的网格文件包含哪些内容、读入时按什么顺序找后缀，替换已有网格时有哪些选项要注意？
description: 说明网格文件只含节点/面/单元连接与 zone 类型编号而不含边界条件，读入时 .msh.h5→.msh.gz→.msh 的搜索顺序，以及替换网格时 Discard case 与 Show Scale Mesh Panel 选项。
aliases: [Fluent读网格, Fluent Read Mesh, Fluent网格格式, Fluent替换网格]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.2 Reading Mesh Files
    lines: "#L31701-#L31740"
related:
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent网格与求解模式切换限制]]"
  - "[[Fluent网格质量评价指标]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent边界网格-写出用途与入口]]"
supersedes: []
updated: 2026-12-31
---

# Fluent网格读入-格式选择与替换规则

> 覆盖：《Ansys Fluent User's Guide》§3.2（#L31701-#L31740）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

网格文件是 case 文件的一个子集，包含节点坐标、面/单元连接关系以及各面的 zone 类型与编号，**不包含边界条件和其他流动参数**（《Ansys Fluent User's Guide》§3.2，#L31703-#L31705）。网格可来自 Ansys Meshing、Fluent meshing mode/Fluent Meshing、GAMBIT、GeoMesh、PreBFC 及第三方 CAD/mesh 工具（#L31703-#L31703）。

### 读入操作与替换

| 操作 | 行为 | 出处 |
|:---|:---|:---|
| `File → Read → Mesh...` | 新建 case 方式读入网格 | #L31707-#L31711 |
| `File → Read → Case...` | 读入包含网格的 case；若已有 case 可选择替换网格 | #L31711-#L31715 |
| **Discard case** | 放弃当前 case 设置，仅保留新网格；适用于要用新网格重建设置 | #L31711-#L31715 |
| **Replace existing mesh** | 保留当前 case 的边界条件/模型设置，替换为读入的新网格（两者拓扑/zone 需兼容，见 [[Fluent模型兼容性限制]]） | #L31711-#L31715 |
| **Show Scale Mesh Panel After Replacing Mesh** | 替换网格后弹出 Scale Mesh 面板，建议启用以便确认单位/尺度 | #L31713-#L31715 |

### 格式与后缀搜索顺序

2024 R2 默认 CFF（HDF5）网格后缀为 `.msh.h5`（#L31717-#L31721）。

- 读网格时若文件已存在，Fluent 尊重所选文件；若省略后缀，搜索顺序为 **`.msh.h5` → `.msh.gz` → `.msh`**（#L31717-#L31721）。
- 默认选用 CFF：二进制、HDF5 容器、带压缩，不能用文本编辑器修改（#L31719-#L31723）。
- 读 legacy 网格：`File → Read → Mesh...` 把 `Files of type` 设为 `All Mesh Files` 后选 `.msh`；或 TUI 临时设 `file/cff-files? no`（仅本次会话）；或在 Preferences → General → `Default Format for I/O` 选 Legacy 永久切换，该偏好同时影响 case/data 读写（#L31723-#L31740）。
- 读入二进制/文本网格的判断见 [[Fluent文件读写-快捷约定与自动编号]]。

### 适用范围与边界

- 网格不含边界条件，读入后须逐项检查 zone 类型、边界条件和材料是否与预期一致（#L31703-#L31705）。
- 读第三方格式（ABAQUS/CFX/CGNS/NASTRAN 等）走 `File → Import`，见 [[Fluent第三方网格与数据-导入格式及限制]]。
- 求解模式（Pressure-Based/Density-Based）与网格的兼容性见 [[Fluent网格与求解模式切换限制]]。
- 网格质量判据见 [[Fluent网格质量评价指标]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件格式-CFF与legacy读写规则]]：`.msh.h5` 与 `.msh` 的容器、压缩与读写开关。
- [[Fluent网格与求解模式切换限制]]：网格类型对可用求解模式的限制。
- [[Fluent网格质量评价指标]]：读入后检查网格质量的依据。
- [[Ansys Fluent User's Guide]]：§3.2 原文。