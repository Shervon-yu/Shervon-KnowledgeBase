---
type: concept
title: Fluent纤维注射属性-定义流程与单孔口径
question: 在 Fluent 中新建一个纤维注射后，Set Fiber Injection Properties 应按什么顺序设置哪些属性，注射点数与质量流量的口径有哪些易错点？
description: §34.6.1、§34.6.4：纤维组主输入含起点、每组纤维数、喷嘴直径、单喷嘴质量流率、温度、溶剂质量分数、收卷点及速度或力，并需网格参数。定义流程依次设名称、类型、起点、每组纤维数、直径、每孔流量、温度、溶剂分数、收卷点、边界条件与网格；每组数对整条注射统一生效，流量按单孔而非总流量。
aliases: [Set Fiber Injection Properties, 纤维注射属性定义, Number of Fibers in Group, Flow rate per Nozzle]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.6 Defining Fibers
  lines: "#L102338-#L102683"
- book: Ansys Fluent User's Guide
  section: §34.6.4 Defining Fiber Injection Properties
  lines: "#L102544-#L102600"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维模块加载-有效case前提交互应答与重载速查]]", "[[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]", "[[Fluent纤维模型-熔融纺干法纺及物理选项选型]]", "[[Fluent纤维传递系数-可选关联式与常数单位速查]]", "[[Fluent纤维材料-单一fluid口径与物性字段速查]]", "[[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]]", "[[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]", "[[Fluent纤维网格-四种GridType参数与加密方向速查]]", "[[Fluent纤维UDF-模板定制编译与属性启用流程]]", "[[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]]", "[[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]", "[[Fluent纤维并行-纤维迭代全在host进程执行]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维注射属性-定义流程与单孔口径

## 目标与前提

目标：在已加载纤维模块并完成 UDM/源项设置后（见 [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]），新建一个纤维注射并完整定义其起点条件、收卷边界与纤维网格（§34.6 #L102338、#L102544）。手册强调：每个纤维“组”（group）由一根被数值求解的纤维代表，用于计算对周围流场的源项；内存足够时可定义任意多个组（§34.6.1 #L102358-#L102382）。

## 主输入一览（§34.6.1）

| 输入 | 含义/口径 | 出处 |
|:---|:---|:---|
| 起点坐标 | 每根/每组纤维的起点位置 | #L102366 |
| Number of Fibers in Group | 每根被定义纤维代表的组内纤维数；**仅用于计算源项** | #L102368 |
| 喷嘴直径 d_f | 决定起始纤维直径 | #L102370 |
| 每喷嘴质量流率（mass flow rate per nozzle） | 用于计算纤维流体在喷嘴处的起始速度，作为纤维动量方程边界条件 | #L102372 |
| 喷嘴处纤维温度 T_f | 纤维能量方程入口条件 | #L102374 |
| 喷嘴处纤维流体溶剂质量分数 | 溶剂连续性方程的边界条件 | #L102376 |
| 收卷点（taken-up point）坐标 | 纤维终止位置 | #L102378 |
| 收卷点速度或力 | 纤维动量方程的第二个边界条件（式22.4） | #L102380 |
| 起点到收卷点间的网格参数 | 离散式22.1、22.4、22.11 所需，见 [[Fluent纤维网格-四种GridType参数与加密方向速查]] | #L102382 |

## 有序步骤（§34.6.4）

| 步 | 操作/字段 | 取值与口径 | 出处 |
|:---|:---|:---|:---|
| 1 | **Fiber Injection Name** | 给注射命名；多个注射时建议改默认名 | #L102560 |
| 2 | **Fiber Injection Type** | 下拉选类型；步骤文字列 single / line / matrix（file 类型见注射类型页） | #L102560 |
| 3 | Injection Point Properties 标签 → 起点坐标 | 按所选类型填坐标与点数键，见 [[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]] | #L102562 |
| 4 | **Number of Fibers in Group** | 每根被定义纤维代表的纤维数（如 400 孔喷嘴用 line 型 5 根纤维代表，则每根代表 80 根）；只数值求解 5 根，但源项按 80 根计 | #L102564-#L102572 |
| 5 | **Diameter** | 喷嘴直径 d_f（不是纤维当前直径） | #L102574 |
| 6 | **Flow rate per Nozzle** | 单个喷嘴的质量流率，用来算纤维流体起始速度；**不是整条注射/全部纤维的总流量** | #L102578 |
| 7 | **Temperature** | 喷嘴出口处纤维流体温度 | #L102582 |
| 8 | **Solvent Mass Fraction**（仅 Dry Spun） | 喷嘴处纤维流体的溶剂质量分数 | #L102586 |
| 9 | Takeup Point Properties 标签 → 收卷点坐标 | 同一注射的所有纤维都收于同一点，不同收卷点必须拆成多个注射 | #L102590-#L102594 |
| 10 | **Boundary Condition** | 选 `prescribed-velocity`（已知拉伸/收卷速度）或 `tensile-force`（自由下落纤维可取 0） | #L102596 |
| 11 | Grid Properties 标签 → 网格参数 | 按 Grid Type 填单元数、增长因子、精化点等，见网格页 | #L102598 |

## 完成判据与易错口径

- 完成判据：注射名称、类型、起点、组大小、直径、单孔流量、温度、（干法）溶剂分数、收卷点、边界条件与网格全部已填并确认（#L102556-#L102598）。
- **组大小统一适用整条注射**：同一注射内所有纤维的组大小相同；若各组代表数不同，须拆成多个注射（#L102568-#L102572）。
- **流量按单孔口径**：Flow rate per Nozzle 是每个喷嘴的流量，用以求起始速度，不是总流量（#L102578）。
- **所有纤维共用收卷点**：不同收卷点不能放在同一注射内（#L102590）。
- 本页不引用 Set Fiber Injection Properties 的界面截图。

## 相关（本注射属性为 Fiber 页面的枢纽）

- [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]
- [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]
- [[Fluent纤维模型-熔融纺干法纺及物理选项选型]]
- [[Fluent纤维传递系数-可选关联式与常数单位速查]]
- [[Fluent纤维材料-单一fluid口径与物性字段速查]]
- [[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]]
- [[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]
- [[Fluent纤维网格-四种GridType参数与加密方向速查]]
- [[Fluent纤维UDF-模板定制编译与属性启用流程]]
- [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]]
- [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]
- [[Fluent纤维并行-纤维迭代全在host进程执行]]
- [[Ansys Fluent User's Guide]]
