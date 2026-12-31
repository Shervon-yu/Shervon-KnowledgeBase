---
type: concept
title: Fluent内禀FSI-完整设置流程
question: 在 Fluent 中完整设置一个内禀流固耦合（intrinsic FSI）算例，从 General、固体区、结构模型、材料、壁面位移边界到位移初始化与结果查看要依次做哪些步骤？
description: 用户指南 §28.2 的 17 步内禀 FSI 设置流程：双精度、固体区与结构模型、材料与热弹性、壁面位移边界、双向 FSI 动网格、求解参数与后处理。
aliases: [intrinsic FSI setup, Structural Model dialog, Wall Structure tab, Intrinsic FSI dynamic mesh zone, 内禀流固耦合设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.2
    lines: "#L93682-#L93991"
related:
  - "[[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]"
  - "[[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]"
  - "[[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]"
  - "[[Fluent内禀FSI-非协调界面仅支持流固界面]]"
  - "[[Fluent单精度与双精度求解器的选择]]"
  - "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-完整设置流程

> 覆盖：《Ansys Fluent User's Guide》§28.2（#L93682-#L93991）

## 定义

§28.2 只列出内禀 FSI 中与结构模型相关的设置步骤；其他材料属性、边界条件与模型仍按常规方式定义（《Ansys Fluent User's Guide》§28.2，#L93684）。原文 Important：所有内禀 FSI 模拟推荐使用 **Double Precision**（#L93688）。

## 设置流程（1–17 步）

1. **General（`Setup → General`）**：设定时间依赖——单向 FSI 可选 Steady 或 Transient，双向 FSI 必须 Transient；只有固体区变形显著到足以影响流体流动时才有必要建双向模型（#L93694）。如希望结构模型计入重力，启用 Gravity 并定义加速度坐标（#L93696）。
2. **定义固体区（`Setup → Cell Zone Conditions`）**：在 Solid 对话框中可按需启用 Frame Motion 并定义参考系旋转速度，使结构模型在计算固体变形时计入旋转力（#L93698-#L93702）。
3. **双向 FSI 先算流场**：推荐此时先运行计算得到流体的收敛解，然后再继续下面的结构模型设置与运行（#L93704）。
4. **选结构模型（`Setup → Models → Structure Edit...`）**（#L93706-#L93720）：
   - **Linear Elasticity**：内部载荷与节点位移线性成正比，结构刚度矩阵保持常数（#L93708）。
   - **Nonlinear Elasticity**：模拟几何非线性弹性，以处理固体区大变形（#L93710）。
   - **Thermal Effects**：可为线弹性或非线性结构模型启用热弹性（温度载荷对变形的影响）；热效应只在能量方程已启用、且选择线性或非线性结构模型时可用（#L93712-#L93718）。原文 thermoelasticity 的 TUI 命令在源 md 中为空（#L93714），本页不补造。
   - 对含膨胀的 Newman's P2D 电池算例可选线性或非线性弹性；选定弹性模型后 Battery Effects 自动启用且不能禁用（#L93720）。
5. **固体材料（`Setup → Materials`）**：在 Create/Edit Materials 的 Properties 组设置 Youngs Modulus 与 Poisson Ratio（#L93736）。热弹性还须为每种固体材料设置：
   - **Starting Temperature [K]**：默认是常数起始温度；若需非恒定起始温度，原文建议先做一次初始计算求解固体区内温度场，再用 TUI 命令把算出的温度场重新指定为非恒定起始温度；该 TUI 命令在源 md 中为空（#L93748）。出现提示 `Starting T-field re-initialization method (0 1) [0]` 时输入 `1` 执行结构分析起始温度场重初始化；之后可显示 Structure/Starting Structure Temperature 等值线；重初始化后 Materials 对话框不再提供起始温度（#L93744-#L93756）。
   - **Thermal Expansion [1/K]**（#L93758）。
   - Youngs Modulus、Poisson Ratio、Thermal Expansion 也可用 UDF 定义（#L93760）。
6. **体积力源项 UDF**：若计划对固体区以 UDF 定义体积力源项，解释或编译 `DEFINE_SOURCE_FE`（#L93762）。
7. **壁面节点位移/力 UDF**：若计划以 UDF 定义施加在紧邻固体区壁面节点上的位移或力，分别用 `DEFINE_WALL_NODAL_DISP` 或 `DEFINE_WALL_NODAL_FORCE`（#L93764）。
8. **壁面位移边界（Wall 对话框 Structure 标签）**：对每个紧邻固体区的壁面定义位移边界条件（#L93766-#L93768）。仅邻接固体的壁面为单侧；同时邻接固体与流体的为双侧（wall / wall-shadow 对）（#L93774），且 Structure 标签只对壁面对的一侧可用（#L93778）。X/Y（3D 还有 Z）方向位移边界条件从下列选项选（#L93780-#L93790）：
   - **Stress Free**：位移不受来自流体流动的应力载荷影响；
   - **Node X/Y/Z-Force**：位移来自施加在节点上的指定力（Node Force 场）；
   - **Node X/Y/Z-Displacement**：施加指定节点位移（Displacement 场）；
   - **Face Pressure**：位移来自施加在面上的指定压力载荷（Face Pressure 场）；
   - **Intrinsic FSI**：位移来自流体流动施加在面上的压力载荷；仅对属于 wall / wall-shadow 对的 zone 可用。

   节点力、节点位移与面压力都可用常数、输入参数、UDF 或表达式指定（#L93794）。可使用对称边界；若对称面与笛卡尔平面对齐，也可改用 wall 边界：例如对称面为 XY 平面时把 x、y 位移设为 Stress Free、z 位移设为 0（#L93802）。允许刚体运动的边界条件可能使结构问题病态（存在无应力位移可能）；Fluent 会分析设置并在边界不能阻止这种运动时给出警告（同一固体区内不连通区域除外）（#L93806）。
9. **双向 FSI 动网格（`Setup → Dynamic Mesh`）**（#L93808-#L93814）：
   - 启用 Smoothing，并在 Mesh Method Settings 中选 Diffusion、Linearly Elastic Solid 或 Radial Basis Function（#L93810）。
   - 强耦合情形（如流体与固体密度相当，或大变形）启用 Dynamic Mesh 任务页的 **Implicit Update** 并在其 Options 标签设置参数（#L93812）。
   - 为双侧壁面中紧邻流体单元区的那一侧（由 Adjacent Cell Zone 判断）创建 **Intrinsic FSI** 动网格区；对所有不变形边界创建 stationary 动网格区（#L93814）。
10. **瞬态结构时间积分**：在 Solution Methods 的 **Structure Transient Formulation** 下拉选择结构有限元半离散运动方程的 direct time integration 方法：Newmark（默认）或 Backward Euler（#L93818）。
11. **不满意默认值时调整求解控制**：包括线性求解器、数值阻尼、FSI 力、剪切锁定与 Rayleigh 阻尼等，详见 [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]（#L93822-#L93872）。
12. **残差收敛准则**：在 Residual Monitors 中按需修改 x、y（3D 还有 z）位移残差方程的默认收敛准则（#L93874）。
13. **结构点表面（可选）**：在固体区感兴趣位置创建 Structural Point 表面供监测/报告；双向 FSI 中结构点表面不一定固定在空间，而是随固体运动/变形继续代表其原始单元（#L93878）。路径 `Results → Surfaces New → Structural Point...`；要监测其场变量可建报告定义，例如对围绕该点的节点位移取 Vertex Average：`Solution → Report Definitions New → Surface Report → Vertex Average...`（#L93882-#L93888）。
14. **初始化（`Solution → Initialization`）**：标准初始化可指定初始 X/Y/Z Displacement（#L93892）。结构模型启用时，写 case 与 data 文件仅支持 CFF 格式（#L93900，详见 [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]）。
15. **动画（双向 FSI，可选）**：结果动画可观察流动与固体形状（节点位移/网格）随时间变化；应缩窄 min-max 范围，因为等值线变化可能很小（#L93904）。
16. **运行计算**：单向 FSI 若先在 Equations 对话框仅启用流体方程求解、再仅启用结构方程，总时间更快（#L93920）。单向或双向都建议先求解稳态流动问题，以便辨别并解决与 FSI 无关的收敛问题（#L93926）。
17. **查看结果**（`Results → Graphics → Contours New...`，位于 Structure... 类别，也可显示矢量）：Total Displacement、X/Y/Z Displacement、应力张量 Sigma XX/YY/XY/ZZ/YZ/XZ、von Mises Stress（用于材料失效分析，选中后自动计算）（#L93928-#L93936）。应确认应力载荷不超过固体材料屈服强度（#L93944）；Structure... 变量一般只在固体单元区显示，表达式/自定义场函数等值线、min/max 计算与 XY 图例外（#L93946）。

## 适用范围与边界

- 结构模型启用时写 case/data 仅 CFF（#L93900）；非紧邻固体区的其他壁面、其他模型与边界按常规设置（#L93684）。
- 源 md 缺失的 TUI 命令：thermoelasticity 命令（#L93714）、非恒定起始温度重指定命令（#L93748）；最大内迭代数修改命令（#L93828）亦空，本页不编造命令名。
- 流体-固体非协调界面有额外专门流程与限制，见 [[Fluent内禀FSI-非协调界面仅支持流固界面]]。
- 可用的单元类型、不可换网格、UDF 与平台限制见 [[Fluent内禀FSI-限制与不支持功能速查]]；双向/单向选择见 [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]。

## 相关

- [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]：何时单向/双向、稳态/瞬态。
- [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]：固体区网格能否用于结构模型。
- [[Fluent内禀FSI-限制与不支持功能速查]]：限制清单。
- [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]：第 11 步的求解器与稳定性控制表。
- [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]：第 14 步的文件格式限制。
- [[Fluent内禀FSI-非协调界面仅支持流固界面]]：非协调界面启用流程与限制。
- [[Fluent单精度与双精度求解器的选择]]：双精度推荐背景。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：extrinsic FSI 动网格对照。
- [[Ansys Fluent User's Guide]]：出处原书。
