---
type: concept
title: Fluent自适应预定义准则-边界层与气动速查
question: Fluent 预定义自适应准则中，边界层（按单元距离）与气动（激波、Hessian、目标型误差）各有哪些选项、适用条件、默认频率与生成对象？
description: §38.2.1.1–.2：边界层准则含基于 y+ 的单元尺寸与边界单元距离两类，输入 y+ 阈值、层数、增长率等；气动准则含 Pressure Coefficient、Total Pressure、Mach Number、密度梯度等误差指标与阈值，可设 Min/Max 与频率。给出 Adaptive Criteria 面板设置步骤与适用场景。
aliases: [Boundary Layer Adaption Based on Cell Distance, Aerodynamics Adaption, Fluent边界层自适应准则, 气动自适应准则]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.2.1.1–§38.2.1.2
    lines: "#L109245-#L109390"
related: ["[[Fluent网格细化与粗化设置流程]]", "[[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自适应预定义准则-边界层与气动速查

> 覆盖：《Ansys Fluent User's Guide》§38.2.1.1（#L109245-#L109287）、§38.2.1.2（#L109289-#L109390）。页型：P-04 查表页（附操作要点）。

## 查询对象与口径

Predefined Criteria 下拉在 Manual Mesh Adaption 与 Automatic Mesh Adaption 对话框中均可用：选中后 Fluent 自动生成必要的 cell registers 与/或 named expressions，并定义相关设置；预定义选择可能要求补填必填设置（如 Minimum Cell Length Scale），视算例而定（《Ansys Fluent User's Guide》§38.2.1 #L109229）。

## 边界层自适应：基于单元距离（§38.2.1.1）

| 项 | 内容 | 行号 |
|:---|:---|:---|
| 用途 | 按单元到一个或多个边界的距离手动自适应边界层网格；Fluent 自动生成所需细化寄存器，并在可能时启用 prismatic adaption 使单元只沿特定方向劈裂 | #L109247 |
| 网格前提 | 读入网格；若要 prismatic adaption：须为 3D 网格且相关边界 zone 邻接棱柱单元（相对劈裂方向上下表面节点数相同的六面体/楔形/多面体） | #L109251 |
| 方法前提 | 若要 prismatic adaption，用 TUI `mesh → adapt → set → method` 选中 PUMA | #L109253-#L109255 |
| 对话框入口 | `Domain → Adapt → Manual...`；Predefined Criteria 下拉选 **Boundary Layer... → Cell Distance** | #L109257-#L109261 |
| 必填设置 | Adaption Criteria Settings 对话框：选 Boundary Zones，定义 Cell Layers to Split，点 OK | #L109269 |
| 各向异性劈裂默认 | PUMA 下 Prismatic Adaption 默认启用，尽量各向异性细化；单元只沿垂直于所选边界 zone 的方向劈裂；可用 General Adaption Controls 的 Prismatic Split Ratio 精确控制劈裂位置 | #L109275 |
| 自动生成寄存器 | 名为 `boundary_cell_distance` 的 cell register，并在 Refinement Criterion 字段中被选中；用 `Solution → Cell Registers → boundary_cell_distance Edit...` 在 Boundary Register 对话框检查 | #L109279-#L109281 |
| 替代距离法 | Boundary Register 对话框可在 Cell Distance 不合适时切换到 **Volume Distance** 方法 | #L109285 |
| 执行 | 在 Manual Mesh Adaption 对话框点 **Adapt** | #L109287 |

## 气动自适应（§38.2.1.2）：五种指标与适用条件

| 指标（下拉：Aerodynamics...） | 基于什么 | 适用与限制 | 行号 |
|:---|:---|:---|:---|
| Shock Indicator and Density-based | 密度梯度 | 用于考虑激波的自适应；启用了 Density-Based solver 时始终可用；Pressure-Based solver 下仅当流体材料在 Create/Edit Materials 对话框 Density 下拉选中 **real-gas** 或 **ideal-gas** 模型时可用 | #L109291、#L109317-#L109319 |
| Error-based and Pressure Hessian Indicator | 压力分布 Hessian（二阶导矩阵）近似的解误差 | 考虑显著压力变化；可同时捕获不同强度激波与尾迹、拉伸棱柱层单元误差等各向异性特征；**非常光滑的解不推荐**（可能针对大范围区域→过度细化）；细化/粗化寄存器按指示标记 | #L109321-#L109327 |
| Error-based and Mach Hessian Indicator | 马赫数 Hessian | 考虑马赫数变化；比 Pressure Hessian 适用更宽马赫数范围；只用单个标量输入场（Combined 用多流场）；**仅当流体材料密度用 ideal gas law 或 real gas model 定义时可用** | #L109329-#L109339 |
| Error-based and Combined Hessian Indicator | 多个流场（压力、温度、速度、密度，适用时含湍流）的 Hessian | 考虑多流场变化；适用一定马赫数范围，可针对多种尺度/流动现象的关键区域 | #L109341-#L109343 |
| Error-based and Goal-Based Error Indicator | 伴随计算中网格细化对可观测量的影响 | 目标：减小网格细化对观测量（observable）的影响；选中后打开 Adaption Criteria Settings 对话框自定义该算例的自适应设置（p.5420） | #L109345-#L109347 |

## 气动自适应的操作顺序与配套设置

- 常规流程：设置气动仿真并初始化/运行计算生成数据→打开 Manual 或 Automatic 对话框→Predefined Criteria→Aerodynamics...→选上述指标→（若 Goal-Based）在 Adaption Criteria Settings 中配置（#L109295-#L109347）。
- **伴随观测量自适应**（Goal-Based）：先定义观测量（Defining Observables，p.4549），初始化并计算伴随解；算完后可显示 `Goal based error indicator (Raw)` 场变量（Sensitivities... 类别）以识别哪些区域自适应对观测量影响大：高值区受益于细化，低值区可能受益于粗化；设置准则后、计算常规流场解前，可先为观测量与单元数设 solution monitors，以观察自适应过程中观测量变化与总单元数（#L109297-#L109349）。
- 自动自适应的默认 Frequency 表（可在需要时调整，如留更多收敛间隔避免区域细化/粗化振荡）（#L109363-#L109375）：

| 预定义准则 | 默认 Frequency（时间步 / 迭代） |
|:---|:---|
| Density-based | 2 time steps / 20 iterations |
| Pressure Hessian Indicator | 20 time steps / 20 iterations |
| Mach Hessian Indicator | 100 time steps / 100 iterations |
| Combined Hessian Indicator | 100 time steps / 100 iterations |
| Goal-Based Error Indicator | 100 time steps / 20 iterations |

- 对 Mach Hessian 或 Combined Hessian 应比梯度寄存器用更长频率：这些指标对微小变化更敏感，否则局部波动会导致不必要的自适应（#L109375）。
- skip-until：使用 Pressure Hessian、Mach Hessian 或 Combined Hessian 的自动自适应，skip-until 自动设为 **2**（初始化后/首个迭代通常无有用结果）（#L109355）。
- 自动生成的寄存器：如 `gradient_density_refinement`（`Solution → Cell Registers → gradient_density_refinement Edit...`），在 Field Variable Register 对话框核对（#L109377-#L109381）。
- Mach/Combined Hessian 生成的 cell registers 使用 **Hessian derivative option**（见 Field Variable，p.3889）；改动设置后已有此类指标可能失效，须调整或重生成（#L109387）。
- Pressure Hessian Indicator 后处理：在 Derivatives... 类别选 `Pressure Hessian Indicator` 场变量；该场变量在自适应预定义准则创建的寄存器中按 **global average** 缩放（相对量）（#L109389）。

## 例外 / 未定项

- 原文 OCR 中部分行含 `10004 1000` 等伪标题残留与整页图（Figure 38.9–38.13），后者为界面截图不引；图中参数示例未作文字说明，不补造（#L109265、#L109271、#L109283、#L109309、#L109359、#L109383）。
- 各 Hessian 指标的理论计算见 Theory Guide / Approaches For Deriving Field Values（p.3889），本书此节未给公式（#L109323、#L109335、#L109343）。

## 相关

- [[Fluent网格细化与粗化设置流程]]
- [[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Ansys Fluent User's Guide]]
