---
type: concept
title: FluentELES启用流程-从底层模型到RANS-LES接口
question: 在 Fluent 中启用 Embedded LES（ELES）需要按什么顺序设置底层模型、LES 区、亚格子模型与 RANS-LES 接口？
description: 用户指南 §15.15：ELES 底层可用 RANS（SA 除外）或 DES/SAS/SDES/SBES；先在 Fluid 单元区勾选 LES Zone，再选 Embedded Subgrid-Scale Model 与动量离散，最后把内部界面类型设为 rans-les-interface 并选扰动速度算法与涡数；接口应放在无回流处。
aliases: [ELES, Embedded LES, rans-les-interface, LES Zone, Vortex Method, Spectral Synthesizer, Fluctuating Velocity Algorithm, 嵌入大涡模拟, RANS-LES接口]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.15
    lines: "#L62705-#L62794"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[FluentLES亚格子模型与近壁处理速查]]", "[[FluentSDES与SBES启用条件与Update-Interval限制]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[FluentSRS时间步-CFL小于1的建议判据]]"]
supersedes: []
updated: 2026-12-31
---

# FluentELES启用流程-从底层模型到RANS-LES接口

> 覆盖：《Ansys Fluent User's Guide》§15.15（#L62705-#L62794）

## 目标与完成判据

ELES（Embedded LES，嵌入大涡模拟）只在指定区域解析大尺度湍流结构，其余区域保留 RANS。完成判据：底层模型与全局/局部区域模式明确；LES 区的 Embedded LES 子网格模型和动量离散已设定；RANS-LES 内部界面类型、扰动速度算法与涡数已设置（§15.15 `#L62705`–`#L62794`）。

## 操作流程

| 步骤 | 操作 | 关键分支 / 参数 | 出处 |
|:---|:---|:---|:---|
| 1 | 启用底层 RANS 或混合模型 | 示例用 k-ε、k-ω；或 DES/SAS/SDES/SBES。**唯一不兼容的 RANS 模型是 Spalart-Allmaras（SA）**，因为它不能提供湍流长度尺度。RANS 全局生效，但在 ELES 区内湍流变量被冻结，以向下游 RANS-LES 界面提供流动条件；因此需要全局 RANS 解较充分收敛。若外层 DES/SAS/SDES/SBES，则不被冻结而在 ELES 区内以背景模式运行 | `#L62707`–`#L62719` |
| 2 | 在 Fluid 单元区对话框中为指定流体区启用 **LES Zone**，出现 Embedded LES 选项卡 | 若已选全局 DES/SAS/SDES/SBES，步骤 2 和 3 可跳过，直接做步骤 4。ELES Zone 选项仅在选择了 Transient Solver 时出现；使用 RANS 时必须手动进入该区设置 | `#L62721`–`#L62731` |
| 3 | 在 Embedded LES 选项卡设置 **Embedded Subgrid-Scale Model** 与 **Momentum Spatial Discretization** | 子网格模型：Smagorinsky-Lilly、WALE、Dynamic Smagorinsky（即 Smagorinsky-Lilly + Dynamic Stress）、WMLES、WMLES S-Omega。**默认 WALE**；选 WALE 可设 Cwale，选 Smagorinsky-Lilly 可设 Cs。动量离散：Bounded Central Differencing 或 Central Differencing | `#L62733`–`#L62747` |
| 4 | 选择内部界面，在 `Setup → Boundary Conditions` 中把该 zone 的 Type 改为 **rans-les-interface** | 在 Fluid 区边界对话框中选中内部界面 zone，右键 Type 子菜单选择；弹出对话框中设 Zone Name、**Fluctuating Velocity Algorithm**（No Perturbations / Spectral Synthesizer / Vortex Method）与 **Number Of Vortices**。Number Of Vortices 是在面上随机分布并生成速度脉动的涡数，需足够大以免有未受影响的斑块；更大数量只略微增加 CPU，不损害结果。最小建议约为 LES 侧界面单元面数的 **四分之一** | `#L62749`–`#L62783` |

## 适用条件与边界

- **ELES 的物理前提**：RANS-LES 界面应放在**没有回流**的位置；若为非共形网格界面，可通过 Mesh Interfaces 对话框中的 List 按钮查找对应内部界面 zone 名称（`#L62785`–`#L62789`）。
- **不兼容模型**：SA 不能提供湍流长度尺度，是唯一不可作 ELES 底层的 RANS 模型；DES/SAS/SDES/SBES 作底层时可不手动建 LES 区（`#L62709`–`#L62731`）。
- **默认亚格子模型 WALE**；Dynamic Smagorinsky 本质是 Smagorinsky-Lilly 加 Dynamic Stress 选项（`#L62735`–`#L62745`）。
- §15.20 后处理提示：ELES 中 LES Subgrid Turbulent Viscosity 是局部代数亚格子涡黏性，而 Turbulent Viscosity 等可能指全局冻结的 RANS 模型，后处理时勿混用（§15.20 `#L63871`–`#L63891`）。
- 时间推进与统计采样参见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]；空间离散取舍参见 [[FluentSRS空间离散选型-CD与BCD]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.15 原文。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：ELES 在 SRS 家族中的定位。
- [[FluentLES亚格子模型与近壁处理速查]]：LES 本体模型选项对照。
- [[FluentSDES与SBES启用条件与Update-Interval限制]]：底层用 DES/SDES/SBES 时的全局选项。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：先走通用启用流程。
- [[FluentLES亚格子模型与近壁处理速查]]：ELES 子网格模型的来源。
