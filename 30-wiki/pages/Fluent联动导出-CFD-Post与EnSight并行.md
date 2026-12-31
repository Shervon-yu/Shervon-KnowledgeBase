---
type: concept
title: Fluent联动导出-CFD-Post与EnSight并行
question: Fluent 导出到 Ansys CFD-Post 时会自动做什么、何时只保存新 case，而并行导出到 EnSight 又只能从 Cell Zones 或 Surfaces 中怎样选择？
description: 说明 File→Export to CFD-Post 默认 Open CFD-Post 的行为（自动开会话、加载 case 与 .cdat）及手动加载步骤、仅在网格/case 变化时才写新 case 的存储规则；并给出并行 EnSight 导出仅在并行 Fluent 可用、需启用 EnSight Parallel 且 Cell Zones 与 Surfaces 二选一的限制。
aliases: [Fluent Export to CFD-Post, Fluent EnSight Parallel, Fluent并行导出EnSight, Fluent CFD-Post导出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.18 Exporting to Ansys CFD-Post
    lines: "#L33423-#L33452"
  - book: Ansys Fluent User's Guide
    section: §3.19 Parallel Exporting to Ansys EnSight
    lines: "#L33453-#L33488"
related:
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent联动导出-CFD-Post与EnSight并行

> 覆盖：《Ansys Fluent User's Guide》§3.18–§3.19（#L33423-#L33488）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

这两个入口把 Fluent 解数据交给 Ansys 后处理生态：`File → Export to CFD-Post...` 导出 CFD-Post（及 EnSight）兼容的 `.cdat` 与 case 并可直接启动 CFD-Post；`File → Export → Solution Data...` 中的 **EnSight Parallel** 选项则写出供并行 EnSight Enterprise 读取的 case/data（《Ansys Fluent User's Guide》§3.18–§3.19，#L33423-#L33457）。

### 一、Exporting to Ansys CFD-Post（§3.18）

入口：`File → Export to CFD-Post...` 打开 Export to CFD-Post 对话框（图 3.15 界面截图不引，#L33425-#L33433）。它把所选 cell zones 和/或 surfaces 的结果导出为 CFD-Post（与 EnSight）兼容文件（#L33423-#L33427）。

| 选项/情形 | 行为 | 出处 |
|:---|:---|:---|
| **Open CFD-Post**（默认启用） | 导出后自动打开 CFD-Post 会话 → 加载 case 与 `.cdat` → 显示结果 | #L33431-#L33443 |
| Open CFD-Post 禁用 | 手动开 CFD-Post，用 `File → Load Results` 加载 | #L33443-#L33445 |
| case 存储 | 仅当自上次保存后网格或 case 发生变化时才保存新 case 文件，以节省磁盘 | #L33445-#L33449 |
| 已知限制 | CFD-Post 读取在瞬态中网格拓扑变化和/或 zone 增删的 case 时可能有困难 | #L33449-#L33452 |

> `.cdat` 的格式选项（Binary/ASCII、`.cst`、legacy `.cas` 配套、imprinted surfaces 限制等）见 [[Fluent后处理数据导出-各格式选项与限制]]。

### 二、Parallel Exporting to Ansys EnSight（§3.19）

目的：在 Export 对话框启用 EnSight Parallel，保存供 **EnSight Enterprise**（并行 EnSight）后处理的解 case/data（#L33453-#L33459）。

#### 步骤（#L33459-#L33479）

1. 确保 Fluent 以**并行**方式运行（该导出仅并行 Fluent 可用）。
2. `File → Export → Solution Data...`。
3. File Type 选 **EnSight Case Gold**。
4. Location 选 **Node** 或 **Cell Center**。
5. 选择 Format。
6. 启用 **EnSight Parallel**。
7. 选择要导出的 **Cell Zones** 或 **Surfaces**（二者只能选一类，见下）。
8. 选择 Quantities。
9. 点击 `Write...` 并指定保存位置。

也可在 Automatic Export 对话框按相同步骤设置自动导出（#L33479-#L33481）。

#### 关键限制

- **Cell Zones 与 Surfaces 只能二选一**：不能同时从两者导出（Important，#L33481-#L33488）。
- 该功能仅并行运行可用；串行 Fluent 不提供 EnSight Parallel 导出（#L33459-#L33463）。

### 适用范围与边界

- EnSight Case Gold 单文件导出、多文件批量导出的完整选项见 [[Fluent后处理数据导出-各格式选项与限制]]；并行/串行、多面体、平台与文件成套限制见 [[Fluent后处理导出-一般限制与节点力口径]]。
- 瞬态计算期间自动触发 CFD-Post/EnSight 导出见 [[Fluent瞬态计算-自动导出设置与限制]]。
- CFD-Post 导出的 case 存储与 Autosave 共享“仅变化时才重写 case”的理念，Autosave 规则见 [[Fluent自动保存-命名与保留规则]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent后处理数据导出-各格式选项与限制]]：`.cdat`、EnSight Case Gold 详细选项。
- [[Fluent瞬态计算-自动导出设置与限制]]：Automatic Export 中的同项设置。
- [[Fluent自动保存-命名与保留规则]]：case 保存与项目文件规则。
- [[Ansys Fluent User's Guide]]：§3.18–§3.19 原文。