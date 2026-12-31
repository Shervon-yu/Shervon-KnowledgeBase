---
type: concept
title: Fluent悬挂节点法几何自适应流程
question: 使用悬挂节点法（hanging node）在自适应时重建几何，具体步骤和参数是什么？
description: §38.4 基于几何的悬挂节点自适应：先读入或在网格工作流中生成基础网格；在 Adapt（Hanging Node）对话框设置投影层级 Levels of Projection Propagation、投影方向 Direction of Projection、Background Mesh 与 Disable 等参数；含启用条件、几何重构投影步骤与限制。
aliases: [Geometry-Based Adaption with the Hanging Node Method, Hanging Node Adaption, 悬挂节点几何自适应]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.4
    lines: "#L109707-#L109762"
related: ["[[Fluent网格细化与粗化设置流程]]", "[[Fluent自适应通用控制与几何重构参数]]", "[[Fluent求解自适应网格使用准则与适用边界]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent悬挂节点法几何自适应流程

> 覆盖：《Ansys Fluent User's Guide》§38.4（#L109707-#L109762）。页型：P-02 操作流程页。

## 目标与前提

- 目的：在边界上执行悬挂节点（hanging node）自适应时重建几何；概念见 Theory Guide 的 Geometry-Based Adaption（《Ansys Fluent User's Guide》#L109709）。
- 工具：Geometry Based Adaption 对话框（p.5525，Figure 38.37 为界面截图不引）（#L109719）。
- 与 PUMA 路径区别：PUMA 的几何自适应在 §38.2 General Adaption Controls → Reconstruct Geometry 中定义辅助几何并 Manage；悬挂节点法须用本节的 Geometry Based Adaption 对话框（§38.2 #L109179）。

## 有序步骤

| 步 | 操作 / 入口 | 参数与说明 |
|:---:|:---|:---|
| 1 | 启用悬挂节点法：TUI `mesh/adapt/set/method hanging-node` | 原文给出整串 TUI 命令（#L109723） |
| 2 | 打开 Geometry Based Adaption 对话框：`Domain → Adapt → More → Geometry...` | 对话框见 p.5525（#L109725-#L109727） |
| 3 | 勾选 **Reconstruct Geometry** | 启用几何重建（#L109733） |
| 4 | （可选）点 **Surface Meshes...** 读入用于几何的细表面网格 | 在 Surface Meshes 对话框（Figure 6.24，p.1160）按 Reading Surface Mesh Files（p.1159）读；**在 Select File 对话框务必选网格建模时使用的单位**（#L109735） |
| 5 | 在 **Wall Zones** 下选要自适应的 zone，点 **Set...** | 打开 Geometry Based Adaption Controls 对话框（p.5524）（#L109737） |
| 6 | 在该对话框设参数（见下表） | #L109745-#L109755 |
| 7 | 要禁用整个域的几何自适应：取消勾选 Reconstruct Geometry | 只对全域；单 zone 禁用见步 6 最后一项（#L109757） |
| 8 | 完成参数设置后，按 §38.2 Refining and Coarsening（p.3811）执行网格自适应 | 细化/粗化设置见 [[Fluent网格细化与粗化设置流程]]（#L109759） |

## Geometry Based Adaption Controls 参数

| 参数 | 含义 / 填写规则 | 行号 |
|:---|:---|:---|
| Levels of Projection Propagation | 要投影的节点层数（number of layers of the nodes you want to project） | #L109747 |
| Direction of Projection | 启用并指定节点要投影的方向；启用后显示 X、Y、Z 字段。要沿 X 方向投影节点则 X 填 **1**。**不启用**此选项时，节点投影发生在最近点（nearest point） | #L109749-#L109751 |
| Background Mesh（可选） | 若上一步已读入用于几何的细表面网格，可用 Background Mesh 选项把该表面网格作为背景网格加载；将依据背景网格投影节点并更准确地重建几何 | #L109753 |
| Disable Geometry Based Adaption for this Zone | 勾选则禁用该 zone 的几何重建 | #L109755 |

## 完成判据与注意

- 自适应仍由 §38.2 的细化/粗化流程实际执行（#L109759）；本节只规定几何重建参数。
- 未启用 Direction of Projection 时投影落在最近点（#L109751）。
- 读表面网格时单位选择错误会影响几何，原文特别提示（#L109735）。
- 悬挂节点法下多面体单元是否可用受其转换来源限制，见 [[Fluent求解自适应网格使用准则与适用边界]]（§38.1.2 #L109027-#L109033）。

## 相关

- [[Fluent网格细化与粗化设置流程]]
- [[Fluent自适应通用控制与几何重构参数]]
- [[Fluent求解自适应网格使用准则与适用边界]]
- [[Ansys Fluent User's Guide]]
