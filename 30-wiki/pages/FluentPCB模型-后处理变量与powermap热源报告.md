---
type: concept
title: FluentPCB模型-后处理变量与powermap热源报告
question: PCB 模型后处理可用的导热系数变量是哪几个、在什么坐标系下，powermap 分布如何在 Flux Reports 中查看？
description: 依据 §16.6.3，PCB 模型新增后处理变量 Thermal Conductivity X、Y、Z，这些正交各向异性导热系数均在全局坐标系下计算；powermap 分布可像任意体积用户能量源一样在 Results→Reports→Fluxes... 的 Total Heat Transfer Rate 通量报告中查看，总 powermap 热源出现在 User Source 项下。
aliases: [Thermal Conductivity X PCB, powermap postprocessing, User Source powermap]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.6.3 Postprocessing for the PCB Model
    lines: "#L67947-#L67967"
related:
  - "[[FluentPCB模型-材料subst物性口径与设置保存]]"
  - "[[FluentPCB模型-ECAD文件工作流程]]"
  - "[[FluentPCB模型-板配置文件工作流程]]"
supersedes: []
updated: 2026-12-31
---

# FluentPCB模型-后处理变量与powermap热源报告

## 导热系数变量（`#L67947-#L67957`）

- 新增后处理变量：`Thermal Conductivity X`、`Thermal Conductivity Y`、`Thermal Conductivity Z`（`#L67949-#L67955`）。
- **坐标系**：这些正交各向异性导热系数均在**全局坐标系**下计算（`#L67957`），与 PCB Model 中设置的局部参考系（Orientation）不同；查看 X/Y/Z 分量时要注意轴的定义。

## Powermap 分布的报告（`#L67959-#L67967`）

- 功率图分布可像任意体积用户能量源一样在 Flux Reports 对话框中后处理（`#L67961`）。
- 入口：`Results → Reports → Fluxes...`（`#L67963`）。
- 在 `Total Heat Transfer Rate` 通量报告中，总 powermap 热源出现在 `User Source` 项下（`#L67965`）。
- 通量报告生成细节见 Generating a Flux Report（`#L67967`）。

## 相关

- [[FluentPCB模型-材料subst物性口径与设置保存]]
- [[FluentPCB模型-ECAD文件工作流程]]
- [[FluentPCB模型-板配置文件工作流程]]
