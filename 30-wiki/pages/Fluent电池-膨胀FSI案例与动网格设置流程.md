---
type: concept
title: Fluent电池-膨胀FSI案例与动网格设置流程
question: 要模拟电池充放电膨胀的流固耦合，整体设置步骤是什么？结构模型与动网格（Smoothing/Linearly Elastic Solid、Intrinsic FSI 动态网格区）怎么设？
description: 仅列膨胀相关步骤，其余材料/边界/模型照常。1. Model Options 确保 Solution Method 为 MSMD 或 Circuit Network，E-chemistry 为 Newman P2D、NTGK/DCIR 或 ECM。
aliases: [Battery Swelling Case, Setting a Battery Swelling Case, Battery Effects, Intrinsic FSI, Linearly Elastic Solid]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98222-#L98266"
related: ["[[Fluent电池-经验膨胀模型参数设置]]", "[[FluentNewmanP2D模型-膨胀与电极层取向设置]]", "[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池-Venting模型设置与气体释放]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-膨胀FSI案例与动网格设置流程

> 覆盖：§31.2.3.8 Setting a Battery Swelling Case（#L98222-#L98266）；只列膨胀相关步骤，其他材料物性、边界与其他模型照常设置 #L98224。

## 步骤

1. **选择求解方法与电化学子模型**：在 Model Options 选项卡确保 Solution Method 为 **MSMD** 或 **Circuit Network**，E-chemistry Model 为 **Newman P2D Model**、**NTGK/DCIR Model** 或 **Equivalent Circuit Model** #L98226。
2. **指定电池膨胀模型参数** #L98228-#L98234：
   - NTGK 或 ECM：按 §31.2.3.6.6 的 [[Fluent电池-经验膨胀模型参数设置]] 设置；
   - Newman P2D：按 §31.2.3.4.5 的 [[FluentNewmanP2D模型-膨胀与电极层取向设置]] 设置；
   - 启用膨胀模型后，电池 active zone 材料的 **Young's modulus** 会自动设为膨胀模型输入中正极、负极与隔膜杨氏模量的平均值。
3. **建立结构模型**：按 Setting Up an Intrinsic Fluid-Structure Interaction (FSI) Simulation（p.3263）设置；**Structural Model** 对话框中 **Battery Effects** 选项会被自动选中 #L98236-#L98238。
4. **边界条件**：为所有电池壁面 zone 定义边界条件（详见内置 FSI 设置节）#L98240-#L98242。
5. **动网格（若要模拟膨胀变形后电池模组周围流场）** #L98244-#L98266：
   - 在 Dynamic Mesh 任务页 **Mesh Methods** 勾选 **Smoothing**；
   - 点 **Settings…** 打开 Mesh Method Settings，Smoothing 方法选 **Linearly Elastic Solid**；
   - 建动态网格区：点 **Create/Edit…** 打开 Dynamic Mesh Zones；对每个预计因电池膨胀显著变形的区域，**Type** 选 **Intrinsic FSI**；
   - 点 **Create**；其余设置可保持默认；建议为所有紧邻电池表面的流体 zone 都建动态网格区（Note）。

## 边界

- 本流程只覆盖膨胀相关设置；其余材料、边界与模型输入见对应章节 #L98224。
- 膨胀效果只在 NTGK/ECM 经验模型或 P2D 物理模型支持下可用；CHT/FMU-CHT/Circuit Network 的 E-chemistry 选项与要求见 Model Options 页 #L98226、#L97876-#L97880。

## 相关

- [[Fluent电池-经验膨胀模型参数设置]]
- [[FluentNewmanP2D模型-膨胀与电极层取向设置]]
- [[FluentMSMD电池模型-设置流程总览]]
