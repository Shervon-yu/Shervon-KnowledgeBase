---
type: concept
title: Fluent透平叶栅求解自适应细化流程
question: 书中以二维可压缩湍流透平叶栅为例，求解自适应细化的示范步骤是什么？
description: 示例流程：显示压力等值线定细化阈值→标记阈值内单元建细化 register→用马赫数梯度重复压力步骤→用总压等值线标记边界层/尾迹→细化 register 内单元。初始叶片表面网格已足够细以解析边界层，粗的进/出口与周期边界经自适应变细。
aliases: [Turbine Cascade Adaption Example, 透平叶栅自适应示例, Fluent adaptive mesh turbine cascade]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.1.1
    lines: "#L108985-#L109011"
related: ["[[Fluent求解自适应网格使用准则与适用边界]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent网格细化与粗化设置流程]]", "[[Fluent等值面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent透平叶栅求解自适应细化流程

> 覆盖：《Ansys Fluent User's Guide》§38.1.1（#L108985-#L109011）。页型：P-02 操作流程页。

## 目标与前提

- 对象：二维透平叶栅中的可压缩湍流流动（《Ansys Fluent User's Guide》#L108987）。
- 初始网格：叶片周围网格细，表面节点分布足以定义叶片几何并使湍流边界层无需再自适应即可正确解析；入口、出口与周期边界网格相对粗（#L108987）。
- 目标：使叶片通道内流动得到适当解析；虽为可压缩流示例，**一般步骤也适用于不可压缩流**（#L108987-#L108999）。

## 有序步骤（原文 5 步）

| 步 | 操作（原文） | 说明 / 依据 |
|:---:|:---|:---|
| 1 | 显示压力等值线，确定合适的细化阈值 | Display contours of pressure to determine a suitable refinement threshold（#L109001） |
| 2 | 标记阈值内的单元，创建细化 register | Mark the cells within the refinement threshold, creating a refinement register（Field Variable，p.3889）（#L109003） |
| 3 | 用马赫数梯度作细化准则，重复步骤 1、2 | Repeat steps 1 and 2 using gradients of Mach number（#L109005） |
| 4 | 用总压等值线作准则在尾迹区细化 | Use isovalues of total pressure；会标记边界层与尾迹内单元，因为二者都是总压损失高的区域（Field Variable，p.3889）（#L109007） |
| 5 | 细化 register 中的单元 | Refine the cells contained in the register（Refining and Coarsening，p.3811）（#L109009） |

## 结果与完成判据

- 细化效果：叶片前缘前方及叶片通道内网格更细；尾迹区网格更细来自总压等值线自适应（#L109011）。
- 原示例使用两个图：Figure 38.1 Turbine Cascade Mesh Before Adaption（p.3808，整页图，不引）、Figure 38.2 Turbine Cascade Mesh after Adaption（#L108995）：自适应前网格 vs 自适应后（#L108987-#L109011）。

## 注意

- 示例流程按具体流动不同而变化，但通用步骤（阈值→register→细化）可迁移（#L108999）。
- 与自适应准则（表面网格须细、先得合理收敛解、不要过度细化、选合适变量）配套使用，见 [[Fluent求解自适应网格使用准则与适用边界]]。

## 相关

- [[Fluent求解自适应网格使用准则与适用边界]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent网格细化与粗化设置流程]]
- [[Fluent等值面创建流程]]
- [[Ansys Fluent User's Guide]]
