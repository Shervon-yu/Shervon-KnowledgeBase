---
type: concept
title: Fluent网格统计-规模内存与分区信息
question: Fluent 求解模式 Domain→Mesh→Info 的 Size、Memory Usage、Zones、Partitions 各报告哪些字段，Linux 与 Windows 的内存口径分别是什么？
description: 依据 §6.10：Size 报节点/面/单元/分区数；Memory Usage 报对象数量、array 内存与进程内存（Linux static+dynamic、Windows physical+virtual）；Zones 报各 zone 面/单元数/类型/ID；Partitions 报分区 cells/faces/interfaces/neighbors。
aliases: [Reporting Mesh Statistics, Mesh Size, Memory Usage, Mesh Zone Information, Partition Statistics, 网格统计信息]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.10
    lines: "#L39668-#L39757"
related: ["[[Fluent网格检查-负体积零面积与右手系判据]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格来源与多网格合并导入]]", "[[Fluent多面体网格-前置条件与单元数优势]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格统计-规模内存与分区信息

## 查询对象与口径

- 对象：求解模式 `Domain → Mesh → Info` 下四类统计报告（`#L39670`）：Size（§6.10.1）、Memory Usage（§6.10.2）、Zones（§6.10.3）、Partitions（§6.10.4）。统计的是网格规模/占用/分区，不是质量检查。

## 键值表

| 报告/入口 | 输出字段与含义 | 口径/备注 | 出处 |
|:---|:---|:---|:---|
| Info → Size | 节点数、面数、单元数、partition（分区）数 | 分区是为并行处理从网格分离出的一片区域；逐 zone 分布看 Info → Zones；density-based coupled explicit 下按每个 grid level（FAS 粗化层）打印 | `#L39684-#L39698` |
| Info → Memory Usage | 已用 vs 已分配：节点、面、单元、边、mesh 与 graphics 通用对象指针数量；array memory（surface scratch memory）；求解器进程内存 | 见下平台口径 | `#L39702-#L39704` |
| Linux 进程内存 | static ≈ 代码本身大小；dynamic=已分配堆（网格与求解变量）；total=static+dynamic | | `#L39716-#L39720` |
| Windows 进程内存 | physical=当前驻留 RAM 的已分配堆；virtual=已换入页面文件的已分配堆；total=physical+virtual；**不含 static（code）memory** | 更完整信息可用 Windows Task Manager；映像例子 `cx2420.exe`（Cortex）、`fl2420.exe`（solver host）、`fl_mpi2420.exe`（solver node） | `#L39726-#L39738` |
| Cortex 堆 | 独立进程，其 heap 只反映网格与求解变量存储 | | `#L39734-#L39736` |
| Info → Zones | 总节点数；每个 face zone 或 cell zone 的 face/cell 数、单元类型（3D 还含面类型如 triangular/quadrilateral）、边界条件类型、zone ID | Outline 选 boundary 右键 Info 或 Setup → Boundary Conditions → <Boundary Type> Info 可看某类边界的面数 | `#L39692-#L39696`、`#L39742-#L39746` |
| Info → Partitions | 每个分区的 cells、faces、interfaces、neighbors 数目 | 解读见 *Interpreting Partition Statistics*（p.4373） | `#L39752-#L39756` |

## 未定项

- 原文未给出各报告的具体示例数值；各统计字段的完整解释（尤其 partitions）指向并行处理章节，本页不补写。
- memory 报告为瞬时值，随求解状态变化；本页只给字段口径。

## 边界

- 网格质量检查（负体积、零面积、右手系、修复）见 [[Fluent网格检查-负体积零面积与右手系判据]]；多面体转换对 node-based 梯度内存的影响见 [[Fluent多面体网格-前置条件与单元数优势]] 与 [[Fluent网格转为多面体网格-三种转换与限制]]。

## 相关

- [[Fluent网格检查-负体积零面积与右手系判据]]
- [[Fluent网格拓扑与网格类型选择]]
- [[Fluent网格来源与多网格合并导入]]
- [[Ansys Fluent User's Guide]]
