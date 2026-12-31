---
type: howto
title: Fluent宏换热器-非分组模型设置流程
question: 如何用一个流体域建立非分组宏换热器模型，Model Data、Geometry、Auxiliary Fluid 各标签要填什么，Apply 报错如何排查？
description: 依据 §16.5.3.2，读网格并保证进出口为独立 zone、启用能量后 Setup→Models→Heat Exchanger Edit... 勾 Ungrouped Macro Model 并 Define...；在 Ungrouped Macro Heat Exchanger 对话框选代表芯体的 Fluid Zone，
aliases: [Using the Ungrouped Macro Heat Exchanger Model, Ungrouped Macro Heat Exchanger dialog, 非分组宏换热器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.3.2 Using the Ungrouped Macro Heat Exchanger Model
    lines: "#L67145-#L67237"
related:
  - "[[Fluent宏换热器-限制条件]]"
  - "[[Fluent宏换热器-辅助流体物性与工况输入]]"
  - "[[Fluent宏换热器-分组模型设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent宏换热器-非分组模型设置流程

## 前提

- 模型设置可用 `file/writesettings`、`file/read-settings` 写入/读出边界条件文件（`#L67145`）。
- 每个换热器芯体用一个流体 zone；多 zone 合成单个换热器或串联多个换热器时改用分组模型（`#L67239`）。

## 步骤（§16.5.3.2，`#L67145-#L67237`）

1. 读网格，确认换热器入口与出口是两个独立 zone（`#L67147`）。
2. 启能量方程（`#L67149`）。
3. `Setup → Models → Heat Exchanger Edit...`（图 16.71）：勾 `Ungrouped Macro Model`，点 `Define...` 打开 Ungrouped Macro Heat Exchanger 对话框（`#L67151-#L67159`）。
4. **Fluid Zone**：下拉选择代表换热器芯体的流体 zone（`#L67167`）。
5. **Model Data 标签**（图 16.72，`#L67169-#L67185`）：
   - 按需求选 `Fixed Heat Rejection`（由 Fluent 算辅助流入口温度）或 `Fixed Inlet Temperature`（由 Fluent 算总换热量）（`#L67169`）。
   - `Heat Transfer Model` 选默认 `ntu-model` 或 `simple-effectiveness-model`（`#L67171`）。
   - 可选 `Core Porosity Model`：让 Fluent 用压损系数函数自动计算（并更新）cell zone 条件中的多孔介质系数（`#L67173`）。
   - 若为 `ntu-model`：点 `Heat Transfer Data...` 进入 Heat Transfer Data Table 对话框输入换热量随流率变化的实验数据（`#L67177-#L67181`），并填 Auxiliary Fluid Temperature 与 Primary Fluid Temperature——取得该数据时的固定入口温度（`#L67183`）。
   - 若为 `simple-effectiveness-model`：点 `Velocity Effectiveness Curve...`，逐点输入速度与对应效能（`#L67185`）。
6. **Geometry 标签**（图 16.74，`#L67187-#L67201`）：
   - 填 Number of Passes、Number of Rows/Pass（沿辅助流方向即高度）、Number of Columns/Pass（沿 pass-to-pass 即宽度）（`#L67187`）。
   - 输入 Auxiliary Fluid Inlet Direction 与 Pass-to-Pass Direction；可把 Plane Tool 吸附到换热器入口或出口后点 `Update from Plane Tool`（平面工具须贴合准确且绿色箭头指向辅助流方向、蓝色箭头指向 pass-to-pass 方向）（`#L67191`）。
   - 精确吸附：把探测打印的三个角点精确坐标按顺序输入 plane tool（x0, x1, x2），x0→x1 为辅助流入口方向，x1→x2 为 pass-to-pass 方向（`#L67195`）。
7. **Auxiliary Fluid 标签**（图 16.75，`#L67209-#L67211`）：
   - `Auxiliary Fluid Properties Method` 选 `constant-specific-heat` 或 `user-defined-enthalpy`（`#L67209`）。
   - Auxiliary Fluid Flow Rate、Heat Rejection、Inlet Temperature、Inlet Pressure 可给为常数、多项式或分段线性时间 profile；选 user-defined-enthalpy 时还须填 Inlet Quality 与 Pressure Drop（`#L67211`）。
8. **点 Apply 结束设置**：Apply 时才由原始数据计算 NTU 矩阵，所以务必最后点（`#L67215`）。
   - 若报 NTU 计算不收敛类告警：检查数据输入是否正确、数值是否合理、辅助流流率工况是否远离传热数据适用范围（`#L67219-#L67225`）。
   - 若报某些 macro 未分到单元：检查芯体是否矩形、方向是否正确、两方向是否均匀间距单元、网格是否为结构化六面体或楔形（`#L67227-#L67235`）。
9. 对其他换热器流体 zone 重复 a–k（`#L67237`）。

## 相关

- [[Fluent宏换热器-限制条件]]
- [[Fluent宏换热器-辅助流体物性与工况输入]]
- [[Fluent宏换热器-分组模型设置流程]]
