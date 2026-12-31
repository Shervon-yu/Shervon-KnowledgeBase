---
type: howto
title: Fluent双单元换热器-设置流程
question: 在 Fluent 中启用并配置双单元换热器模型的步骤、需准备的区域与各标签页要填什么？
description: 依据 §16.5.2.2，先读网格：如无主/辅重叠芯体则用 mesh→modify-zones→copy-move-cell-zone 复制芯体 zone，辅助流每一 pass 分离为独立 zone、进出口为两个独立 zone；启用能量后 Setup→Models→Heat Exchanger Edit... 勾 Dual Cell Model 并 Define...；
aliases: [Using the Dual Cell Heat Exchanger Model, Set Dual Cell Heat Exchanger dialog, dual cell setup]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.2.2 Using the Dual Cell Heat Exchanger Model
    lines: "#L66869-#L67055"
related:
  - "[[Fluent双单元换热器-限制条件]]"
  - "[[Fluent换热器-双单元与宏模型选型流程]]"
  - "[[Fluent换热器-后处理报告与TUI]]"
supersedes: []
updated: 2026-12-31
---

# Fluent双单元换热器-设置流程

## 步骤（§16.5.2.2，`#L66869-#L67055`）

1. **读网格并准备区域**（`#L66873-#L66887`）：
   - 若网格中没有主流与辅助流重叠的芯体，用 TUI `mesh → modify-zones → copy-move-cell-zone` 复制代表芯体的 zone（复制网格见 Copying Cell Zones，`#L66875-#L66879`）。
   - 辅助流网格须分成独立 zone，**每个 pass 一个**：`Domain → Zones → Separate → Cells...`（`#L66881-#L66885`）。
   - 换热器入口与出口必须是两个独立 zone（`#L66887`）。
2. 启用能量方程（Energy 对话框）（`#L66889`）。
3. `Setup → Models → Heat Exchanger Edit...` 打开 Heat Exchanger Model 对话框（图 16.62）：勾 `Dual Cell Model`，点 `Define...`（`#L66895-#L66909`）。
4. 在 Dual Cell Heat Exchanger 对话框（图 16.63）点 `New...` 新建换热器（`#L66915-#L66923`）。
5. 在 Set Dual Cell Heat Exchanger 对话框（图 16.64，`#L66923-#L67035`）逐项填写：
   - **Name**：可用默认名，多台换热器时自动递增后缀 `-1`（`#L66931`）。
   - **Fluid Zones 标签**（`#L66933-#L66941`）：填写 Number of Passes；选择代表芯体的 Primary 与 Auxiliary Fluid Zone，**两套 zone 必须在物理空间重叠**（`#L66939-#L66941`）；辅助流各 zone 须按 pass 顺序选择（Pass 1、Pass 2……）（`#L67031-#L67033`）。
   - **Heat Rejection 标签**（图 16.65，`#L66943-#L66961`）：
     - `Fixed Heat Rejection`：输出为固定换热量、由 Fluent 求辅助流入口温度；填 Heat Rejection Targeted（目标换热量）、Inlet Zone for Temperature Updates（允许 Fluent 改变该入口 zone 温度以匹配目标换热量）、Temperature Update Under-Relaxation（控制收敛的欠松弛因子）、Iteration Interval Between Temperature Updates（控制发散）（`#L66951-#L66959`）。
     - `Fixed Inlet Temperature`：输出为总换热量（`#L66961`）。
   - **Performance Data 标签**（图 16.66，`#L66963-#L66993`）：二选一——
     - `Raw Data`：效能按用户表格给出的主辅流体换热量与当前流动工况最大可能换热量之比计算，再用错流关系式把每个主/辅流率组合换成 NTU（`#L66971`）；需点 `Heat Transfer Data...` 输入实验数据表（`#L66977-#L66981`），`Effectiveness-NTU Relation` 选 `cross-flow-unmixed`、`parallel-flow` 或 `counter-flow`（`#L66987`），并填 Auxiliary Fluid Temperature 与 Primary Fluid Temperature 两个入口参考温度（`#L66989-#L66991`）。
     - `NTU Data`：点 `NTU Table...` 直接输入 NTU 表；若厂家用考虑剖面非均匀或部分掺混的方法评估 NTU，或数据取自接近实际非理想工况的文献表，NTU Data 可能更准确（`#L66973`、`#L66993`）。
   - **Frontal Area 标签**（图 16.68，`#L66997-#L67003`）：直接填主/辅流体芯体迎风面积，或由面 zone 计算；多 pass 布置时只需填单个 pass 的迎风面积（适用于协助流、主流或二者，视流动布置而定）（`#L67001`）。
   - **Coupling 标签**（图 16.69，`#L67007-#L67033`）：要耦合各 pass 时才设。默认把 Pass 1 出口的**质量加权平均温度**作为 Pass 2 入口温度，依此类推（`#L67029`）；也可在 Boundary Conditions 用 `Profiles...` 或 UDF 定义相应入口温度，此时 Coupling 标签 Temperature 下拉须选 `none`（`#L67029`）。示例（图 16.70 四程换热器：空气主流横向冲刷，冷却液在管内蛇形）：网格须含 1 个主流 cell zone、4 个相邻辅助 cell zone（每 pass 一个，之间由耦合或非耦合壁隔开、各有进出口 zone）、主辅四区在物理空间重叠（`#L67021-#L67027`）。
   - 点 `Apply` 保存（`#L67035`）。
6. 点 `Plot NTU` 可绘制所选换热器在不同辅助流率下 NTU 随主流流率变化的性能曲线（数据来自 Performance Data 标签）（`#L67037-#L67039`）。关闭对话框后换热器名出现在列表中，可 `Modify...`、`Copy`（除 name、主流区、辅助流区外全部复制）、`Delete`（`#L67041-#L67055`）。

## 相关

- [[Fluent双单元换热器-限制条件]]
- [[Fluent换热器-双单元与宏模型选型流程]]
- [[Fluent换热器-后处理报告与TUI]]
