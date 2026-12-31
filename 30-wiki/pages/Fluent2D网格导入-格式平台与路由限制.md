---
type: concept
title: Fluent2D网格导入-格式平台与路由限制
question: Fluent 2D meshing workflow 的 CAD 导入支持哪些格式，各 Import Route 与 .scdoc/.pmdb 有哪些平台限制？
description: 依据 §5.1.1：支持 .scdoc/.dsco/.agdb/.fmd/.pmdb；.scdoc 仅 Windows 并生成伴随 .pmdb，Linux 用 .pmdb；SCDM 路由仅 Windows，DSCO 路由要求安装 Discovery，Workbench 路由 Linux 支持格式更少。
aliases: [2D meshing workflow CAD import, Import Route, .scdoc, .pmdb, .dsco]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.1
    lines: "#L17775-#L17825"
related: ["[[Fluent2D网格工作流-CAD单位选择原则]]", "[[Fluent2D网格工作流-边连通性着色规则]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent2D网格导入-格式平台与路由限制

> 覆盖：《Ansys Fluent User's Guide》§5.1.1（#L17775-#L17825）

## 查询对象与口径

查询 Load CAD Geometry 任务的**文件格式、Import Route、平台**三项限制。原文口径为 Windows/Linux 与安装组件；2D CAD 不能从 SpaceClaim（或 Discovery）会话内直接连接/传输进 2D meshing workflow（#L17781）。

## 键值表

### 文件格式与 .pmdb

| 键 | 对应行为/限制（#L17785-#L17795） |
|---|---|
| SpaceClaim `.scdoc` | 支持，但仅 Windows；在 meshing mode 导入时 Fluent 生成伴随 `.pmdb` 中间文件，应始终与 `.scdoc` 同目录；SpaceClaim 几何变更并重新导入时原 `.pmdb` 被覆盖；只要 `.scdoc` 未变，读取 `.pmdb` 更快更易，可优先用 `.pmdb` |
| Linux 上用 `.scdoc` | 不支持 `.scdoc`；可把中间 `.pmdb` 当几何文件用于 workflow。Windows 导入时在 Import Options 启用 `Save PMDB (Intermediary File)`，把生成的 `.pmdb` 移到 Linux 使用 |
| Discovery `.dsco`、Workbench `.agdb`、`.fmd`、`.pmdb` | 列为支持的文件类型 |

### Import Route（工作流用 `.fmd` 提取并持久化 CAD 信息；可用路由随文件与平台而变，#L17801-#L17823）

| 键：Import Route | 取值/行为 | 平台/条件 |
|---|---|---|
| Native | 将 CAD 文件原生载入 FM，内部生成 `.fmd` 再载入 workflow | 对 `.fmd`、`.fmdb`、`.stl` 可用；默认设置下 Windows 与 Linux 的 CAD 数据相同（#L17805-#L17809） |
| SCDM | 用 ANSYS SpaceClaim Direct Modeler 读 CAD 并内部生成 `.fmd` | 仅 Windows，Linux 不可用；需注意已设置的 SpaceClaim 文件选项（#L17811-#L17815） |
| DSCO | 导入 Discovery `.dsco` | 仅安装 Discovery 时可用（#L17817） |
| Workbench | 用 Ansys Workbench CAD readers/plug-ins 附加或载入文件并生成 `.fmd` | Windows 与 Linux 均可用，但 Linux 支持格式不如 Windows 多；第三方 add-on 可能使导入数据略异（如名称、装配层级）（#L17819-#L17823） |

- 默认 Import Route 在多数情况下推荐保留，但应核对 CAD 配置，因为它们可能在导入时被考虑（#L17799）。

## 未定项

- 原文未逐一列出 Linux 下 Workbench 路由支持/不支持的完整格式清单；只说“不如 Windows 全部支持”（#L17823）。
- 原文未给 `.agdb` 各平台路由表或 `.fmd`/`.fmdb` 之外的隐藏路由；不要从 Native 行外推（#L17805）。

## 相关

- [[Fluent2D网格工作流-CAD单位选择原则]]：导入时 Units 的选择原则。
- [[Fluent2D网格工作流-求解器自动米制缩放]]：写入求解器前的单位缩放。
- [[Fluent2D网格工作流-边连通性着色规则]]：导入/更新任务后的边着色。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent 网格与文件 IO 总体边界。
- [[Ansys Fluent User's Guide]]：§5.1.1 原文。
