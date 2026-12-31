---
type: howto
title: Fluent宏换热器-分组模型设置流程
question: 何时使用分组宏换热器（Macro Model Group），从哪个对话框进入，各标签（Model Data、Geometry、Auxiliary Fluid、Supplementary Auxiliary Fluid Stream）分别设置什么，组内单区可覆盖哪些项？
description: 依据 §16.5.3.3，要用多个流体域定义一个换热器或在多个换热器间串联辅助流路径时用分组模型：读网格且换热器进出口为独立 zone、启用能量后 Setup→Models→Heat Exchanger Edit... 勾 Macro Model Group 并 Define...；
aliases: [Using the Grouped Macro Heat Exchanger Model, Macro Heat Exchanger Group dialog, 分组宏换热器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.3.3 Using the Grouped Macro Heat Exchanger Model
    lines: "#L67413-#L67505"
related:
  - "[[Fluent宏换热器-分组连接与辅助流体初温]]"
  - "[[Fluent宏换热器-非分组模型设置流程]]"
  - "[[Fluent宏换热器-限制条件]]"
supersedes: []
updated: 2026-12-31
---

# Fluent宏换热器-分组模型设置流程

## 适用

- 用多个流体域定义**单个**换热器，或把辅助流路径在多个换热器之间连接（`#L67415`）。

## 步骤（§16.5.3.3，`#L67413-#L67505`）

1. 读网格，确认换热器入口、出口为两个独立 zone（`#L67417`）。
2. 启用能量方程：`Setup → Models → Energy ON`（`#L67419-#L67421`）。
3. `Setup → Models → Heat Exchanger Edit...`：勾 `Macro Model Group`，点 `Define...` 打开 Macro Heat Exchanger Group 对话框（图 16.79）（`#L67423-#L67427`）。
4. 在 Macro Heat Exchanger Group 对话框设置（`#L67435-#L67499`）：
   - **Name**：换热器组名称（`#L67435`）。
   - **Fluid Zones**：选择纳入组的流体区；组内各区辅助流并联；一个 zone 不能同时属于多个换热器组（`#L67437`、`#L67529`）。
   - **Model Data 标签**（`#L67439-#L67461`）：
     - Primary Fluid Flow Direction：Width、Height 或 Depth（`#L67441`）；
     - Connectivity：若存在上游组则选 Upstream heat exchanger group（`#L67443`）；
     - Heat Transfer Model：`ntu-model` 或 `simple-effectiveness-model`（`#L67447`）；
     - Core Porosity Model：用于计算组内 zone 多孔介质参数的核心模型（`#L67449`）；
     - ntu-model：用 Heat Transfer Data... 输入实验数据（图 16.80），并填 Auxiliary Fluid Temperature 与 Primary Fluid Temperature（取数据时的试验入口温度）（`#L67451-#L67457`）；
     - simple-effectiveness-model：用 Velocity Effectiveness Curve... 逐点设速度与效能（`#L67461`）。
   - **Geometry 标签**（图 16.81，`#L67463-#L67473`）：填 Number of Passes、Number of Rows/Pass、Number of Columns/Pass；输入 Auxiliary Fluid Inlet Direction 与 Pass-to-Pass Direction（`#L67469-#L67473`）；Update from Plane Tool 会将高度、宽度、深度设为所选流体区的平均值（`#L67545`）。
   - **Auxiliary Fluid 标签**（图 16.82，`#L67475-#L67483`）：Specific Heat 选常数或 user-defined-enthalpy；Auxiliary Fluid Flow Rate、Initial Temperature、Inlet Pressure 可为常数、多项式或分段线性时间 profile。
   - **Supplementary Auxiliary Fluid Stream 标签**（图 16.83，`#L67487-#L67495`）：可给补充辅助流质量流量与补充流温度，各自可为常数、多项式或分段线性时间 profile。
   - 点 `Create` 或 `Replace` 保存全部设置；Replace 修改 HX Groups 列表中已选组的参数（`#L67499`）。**创建或替换任何换热器组都会初始化所有 macro 先前已算出的温度与焓值**（`#L67503`）。
5. **组内单区覆盖**（`#L67505-#L67511`）：若组含多个流体区，可对某 zone 点 `Set...` 打开 Ungrouped Macro Heat Exchanger 对话框单独设该区；单个换热器默认继承组属性，可覆盖：
   - Number of Passes、Number of Rows/Pass、Number of Columns/Pass；
   - Auxiliary Fluid Inlet Direction 与 Pass-to-Pass Direction；
   - Core Porosity Model。

## 相关

- [[Fluent宏换热器-分组连接与辅助流体初温]]
- [[Fluent宏换热器-非分组模型设置流程]]
- [[Fluent宏换热器-限制条件]]
