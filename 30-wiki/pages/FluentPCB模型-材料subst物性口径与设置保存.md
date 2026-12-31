---
type: concept
title: FluentPCB模型-材料subst物性口径与设置保存
question: PCB 模型自动创建的固体材料 subst 的密度、比热、导热系数分别怎样定义，为什么比热取 1，PCB 设置保存在哪里？
description: 依据 §16.6.1.1 与 §16.6.2.1 的相同说明，Fluent 自动创建固体材料 subst 并默认赋给 PCB cell zones：密度由 PCB 模型自动设置的 UDF 定义；比热被赋为常数 1，因为密度 UDF 本身已乘过比热；导热系数定义为 orthotropic（正交各向异性），
aliases: [subst PCB material, PCB density UDF specific heat 1, orthotropic conductivity PCB subst]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.6.1.1 Using the PCB Model with ECAD File
    lines: "#L67821-#L67847"
  - book: Ansys Fluent User's Guide
    section: §16.6.2.1 Using the PCB Model with Board Configuration File
    lines: "#L67907-#L67933"
related:
  - "[[FluentPCB模型-ECAD文件工作流程]]"
  - "[[FluentPCB模型-板配置文件工作流程]]"
  - "[[FluentPCB模型-后处理变量与powermap热源报告]]"
supersedes: []
updated: 2026-12-31
---

# FluentPCB模型-材料subst物性口径与设置保存

## subst 物性定义（`#L67833-#L67847`、`#L67919-#L67933`）

Fluent 在 PCB 工作流完成后自动新建固体材料 `subst`，默认赋给全部 PCB cell zones（`Setup → Materials → Solid → subst`，图 16.91/16.94）：

| 物性 | 定义方式 | 口径说明 |
|:---|:---|:---|
| Density（密度） | 由 PCB 模型自动设置的 UDF 定义 | 密度函数**本身已乘以比热** |
| Specific Heat（比热） | 赋常数 **1** | 因密度 UDF 已含比热因子，比热置 1 避免重复计入 |
| Thermal Conductivity（导热系数） | 定义为 **orthotropic**（正交各向异性）；Conductivity 0、1、2 均由 PCB 模型的 UDF 自动定义 | 点 Edit... 打开 Orthotropic Conductivity 对话框（图 16.92/16.95）查看 |

## 保存与重启（`#L67849-#L67851`、`#L67935-#L67937`）

- PCB 设置保存在 Fluent `.cas` 文件中，并在**运行初始化时**施加；因此重启案例时不需要随附任何 ECAD 文件或板配置文件。
- 材料定义完成后即可初始化并运行（`#L67847`、`#L67933`）。

## 相关

- [[FluentPCB模型-ECAD文件工作流程]]
- [[FluentPCB模型-板配置文件工作流程]]
- [[FluentPCB模型-后处理变量与powermap热源报告]]
