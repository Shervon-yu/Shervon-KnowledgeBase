---
type: concept
title: Fluent支持的第三方软件与耦合边界
question: Fluent 2024 R2 按软件或格式名查支持版本是什么，LSF/SGE、GT-POWER/WAVE 耦和 Workbench 的平台边界是什么？
description: 依据用户指南 §1.4 与表 1.2 的查表页：LSF 集成不支持 Windows、SGE 仅 Linux；WAVE 与 GT-POWER 耦合仅限独立 Fluent、不可在 Workbench；逐项列 Abaqus、CGNS、EnSight、Fieldview、HDF5、MPI、Tecplot 等受支持版本。
aliases: [third-party software, supported versions, 第三方软件版本, GT-POWER coupling, Fluent compatibility matrix]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.4
    lines: "#L8254-#L8293"
related: ["[[Fluent启动命令行关键选项与默认值]]", "[[Fluent批处理运行与ExitOnError]]", "[[Fluent求解模式与分析能力范围]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent支持的第三方软件与耦合边界

## 查询对象与口径

本页按“软件/格式名 → 支持版本”及“功能项 → 平台/工作流限制”查 2024 R2 的兼容性边界。版本表只列手册声明兼容的版本；未列版本不自动兼容。

## 键值表

### 软件或格式→支持版本

| 软件/格式 | 支持的版本 |
|:--|:--|
| Abaqus | 6.14；ODB Library 6.14.5 |
| Altair HyperMesh | 5.1 |
| CGNS | 4.3 |
| EnSight 6 | EnSight 6（TUI only） |
| EnSight Case Gold | 10.1.6 |
| FAST | 1.3 |
| Fieldview | 16.0 |
| GT-POWER | 2022.3 |
| HDF5 | 1.12.2 |
| HOOPS | 23.00-1 |
| Intel MPI | Linux 2021.11；Windows 2021.8 |
| libpng | 1.6.18 |
| LSTC-DYNA | 970.0 |
| Microsoft MPI | 10.1 |
| MPCCI | 3.0.5 |
| NASTRAN | Bulk 文件：MSC.NASTRAN 2010；OUTPUT2 文件：NX/NASTRAN 10 |
| NIST | 10.0 |
| Open MPI | 4.0.5 |
| Sundials | 2.5.0 |
| Tecplot | Tecplot 文件格式 11.2 |
| VKI | 4.4.6.r1 |
| WAVE | 2020.2 |
| zlib | 1.2.8 |

### 功能项→平台或工作流限制

| 功能项 | 限制 |
|:--|:--|
| Platform LSF 集成 | 不支持 MS Windows 平台 |
| SGE 集成 | 仅 Linux 平台 |
| WAVE 耦合 | 仅独立版 Ansys Fluent；Workbench 环境不可用 |
| GT-POWER 双向耦合 | 仅独立版 Ansys Fluent；Workbench 环境不可用 |

## 例外与未定项

- 版本表是输入/输出/耦合兼容性边界；即便版本匹配，§1.3 仍列有格式级已知缺陷（如 Red Hat 8.8 的 CGNS、Windows 导出 CGNS >2 GB、Tecplot 不支持 Tecplot360 文件格式）。
- 耦合可用性还受平台与许可限制；本页不判定许可。
- 具体格式缺陷与规避见 [[Fluent文件IO网格与FluentMeshing限制]]。

## 相关

- [[Fluent启动命令行关键选项与默认值]]：`-scheduler`、`-mpi`、`-p<ic>` 等启动选项。
- [[Fluent批处理运行与ExitOnError]]：独立运行与批处理。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
