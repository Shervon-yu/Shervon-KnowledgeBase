---
type: concept
title: FluentEulerian相间非曳力作用力速查
question: Fluent Eulerian 的恢复系数、升力、壁面润滑、湍流弥散、表面张力、虚拟质量等非曳力相间作用力有哪些模型、默认值与限制？
description: Eulerian 非曳力相间力速查：恢复系数默认 0.9；升力、壁面润滑、湍流弥散、表面张力与黏附、虚拟质量（默认 0.5 及隐式选项）的模型、参数、默认值与适用限制。
aliases: ["Eulerian升力", "壁面润滑", "湍流弥散", "虚拟质量", "恢复系数"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.2.5.2
    lines: "#L89570-#L89817"
related: ["[[FluentEulerian相间曳力模型选型]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[FluentEulerian模型湍流与传热设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian相间非曳力作用力速查

> 覆盖：《Ansys Fluent User's Guide》§26.5.2.5.2–§26.5.2.5.8（#L89570-#L89817）。页型：P-04 查表页。

## 查询对象与口径
查询键 = 相间作用力类别 + 模型选项 + 默认值/参数。所有力均在 `Phase Interaction` 的 `Forces` 标签设置；除恢复系数（颗粒相间）与表面张力（`Surface Tension` 标签）外，模型下拉通常只在**次相-主相**对上给出，次相-次相对不设升力/壁面润滑/湍流弥散（#L89590、#L89618、#L89706）。`none` 均表示关闭。

## 键值表

### 1. 恢复系数 Coeff. of Restitution（§26.5.2.5.2，仅颗粒流）
| 项目 | 取值/默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| 适用 | 颗粒流；Eq14.292 e_ls、Eq14.345 e_ss | 既要给不同颗粒相之间的碰撞恢复系数，也要给同相颗粒碰撞恢复系数 | #L89570-#L89572 |
| 设置位置 | `Phases` 列表选 granular phase pair | 对每对颗粒相输常数 `Restitution Coefficient` | #L89576-#L89580 |
| 默认值 | 所有恢复系数默认 **0.9** | 常数 | #L89580 |

### 2. 升力 Lift Coefficient（§26.5.2.5.3）
颗粒/液滴/气泡受主相速度梯度产生升力 $ec F_{lift}$（Eq14.298）。多数情况相对曳力可忽略；相分离迅速时可能显著。**适用于大颗粒更明显，但模型假设粒径远小于颗粒间距，故密堆积颗粒或极小颗粒不宜启用**（#L89584-#L89588）。仅次相-主相对设置。
| 选项 | 模型/数据 | 适用 | 出处 |
|:---|:---|:---|:---|
| `none` | 忽略升力（默认） | — | #L89592 |
| `constant` | 常数升力系数 | 需在文本框输值 | #L89594 |
| `moraga` | Moraga 升力模型 | 球形固体颗粒、液滴和气泡 | #L89596 |
| `saffman-mei` | Saffman-Mei 模型 | 球形固体颗粒，以及未明显变形的液滴/气泡 | #L89598 |
| `legendre-magnaudet` | Legendre-Magnaudet 模型 | 小直径球形流体颗粒；可用于未变形液滴/气泡；计入颗粒周围流动与液滴内部回流之间动量传递（界面摩擦/应力） | #L89600 |
| `tomiyama` | Tomiyama 模型 | 椭球区/球帽区较大可变形气泡；显著特点：预测气泡尺寸跨越点处升力符号反转 | #L89602 |
| `hessenkemper-et-al` | Hessenkemper et al. 模型 | 小直径球形流体颗粒 + 椭球区/球帽区大型可变形流体颗粒 | #L89606 |
| `user-defined` | UDF 给升力系数 | 见 Customization Manual | #L89608 |
| `Shaver-Podowski Lift Correlation` | 全局选项（Global Options 组） | 启升力后可勾选；改善壁面附近空泡峰值预测精度及同时用湍流弥散与壁面润滑时稳健性 | #L89610-#L89612 |

### 3. 壁面润滑 Wall Lubrication（§26.5.2.5.5；Eq14.194 $ec F_{wl}$）
液-气鼓泡流（Eulerian）中把气泡推离壁面，近壁小距离显著。仅次相-主相对。
| 选项 | 模型/条件 | 参数 / 备注 | 出处 |
|:---|:---|:---|:---|
| `none` | 关闭（默认） | — | #L89620 |
| `lubchenko` | Lubchenko 模型 | **仅当湍流弥散选 burns-et-al 或 lopez-de-bertodano 时可用**；如启升力应使用 shaver-podowski 升力修正 | #L89622 |
| `antal-et-al` | Antal et al. 模型（Eq14.320） | 可编辑参数 `Cw1`、`Cw2`（常数或 DEFINE_EXCHANGE_PROPERTY UDF） | #L89624-#L89638 |
| `tomiyama` | Tomiyama 模型（Eq14.322） | **仅管道几何适用**；参数 `Hydraulic Diameter D (m)`，**必须以 m 输入** | #L89640-#L89654 |
| `frank` | Frank 模型（Eq14.324） | 参数 `Cwc`（截断系数 C_wcr）、`Cwd`（阻尼系数 C_wd）、Power-law Index `m`（常数或 UDF） | #L89656-#L89674 |
| `hosakawa` | Hosokawa 模型（Eq14.325） | `Formulations` 选 Frank 或 Tomiyama；`Hosokawa Coefficient`（Eotvos 数系数）；并输所选公式对应参数 | #L89678-#L89696 |
| `user-defined` | UDF 定义壁面润滑系数 | DEFINE_EXCHANGE_PROPERTY | #L89698 |

### 4. 湍流弥散 Turbulent Dispersion（§26.5.2.5.6，Eulerian 湍流）
对分散相起湍流扩散作用（$ec F_{td}$，Eq14.194、14.332、14.334、14.337、14.340）。仅次相-主相对。
| 选项 | 模型 | 参数 / 限制 | 出处 |
|:---|:---|:---|:---|
| `none` | 关闭（默认） | — | #L89708 |
| `lopez-de-bertodano` | Lopez de Bertodano 模型 | `Model Constant` C_TD；`Limiting Function` 选 none / 标准限制函数 / DEFINE_EXCHANGE_PROPERTY UDF | #L89710-#L89722 |
| `simonin` | Simonin 模型 | `Model Constant` C_TD；`Limiting Function` 同上 | #L89724-#L89740 |
| `burns-et-al` | Burns et al. 模型 | `Model Constant` C_TD；`Limiting Function` 同上 | #L89742-#L89758 |
| `diffusion-in-vof` | Diffusion in VOF 模型 | `VOF Diffusion Coefficient` σ_q（Eq14.340）；`Limiting Function` 同上 | #L89760-#L89774 |
| `user-defined` | UDF（DEFINE_VECTOR_EXCHANGE_PROPERTY） | — | #L89776 |

### 5. 表面张力与壁面黏附（§26.5.2.5.7）
- 重要性由毛细数 Ca（Eq14.32）或 Weber 数 We（Eq14.33）判定；Ca 或 We 足够大时可忽略表面张力（原文此处不等式 OCR 缺失，判据取 Theory Guide）。
- **网格建议**：表面张力显著区域用四边形/六面体网格计算更准确；不能全域用则局部混合网格（受影响区用 quad/hex）；还可选"用节点处 VOF 梯度计算曲率"提高精度（#L89784-#L89786）。
- 设置入口：`Including Surface Tension and Adhesion Effects`（p.3045）/ `Surface Tension` 标签；模型与黏附过程见相关页 [[FluentVOF相设置与表面张力黏附]]（#L89788）。

### 6. 虚拟质量力 Virtual Mass（§26.5.2.5.8，Eq14.343 $ec F_{vm}$）
次相相对主相加速时产生；**次相密度远小于主相密度时显著**（如瞬态气泡柱）。颗粒流与非颗粒流均可启用（#L89790-#L89792）。
| 项目 | 可选值 / 默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| 系数方法 | `none`、`constant`、`user-defined` | constant 的默认常用值 **0.5**；user-defined 用 DEFINE_EXCHANGE_PROPERTY UDF | #L89796-#L89808 |
| 隐式方法 | 可启 `Virtual Mass Implicit` | 稳态耦合计算推荐（改善收敛）；`Default` 用 Eq14.343 完整项，`Option 2`/`Option 3` 在检测到散度处用局部截断形式；推荐先用 Option 2 收敛到基本流场，再切回 Default 计入完整虚拟质量项 | #L89810-#L89816 |

## 易错点与停止边界
- `lubchenko` 与湍流弥散选项联动（仅 burns-et-al/lopez-de-bertodano），且升力修正建议 shaver-podowski；`tomiyama` 壁面润滑只对管道几何、水力直径要 m 输入（#L89622、#L89654、#L89640）。
- 壁面润滑 `hosakawa` 的 Formulations 选 Frank 或 Tomiyama 决定后续参数组；不要漏选。
- 虚拟质量默认系数 0.5 是 `constant` 方法典型值；选 `none` 则显式关闭。稳态耦合用隐式选项，先用 Option 2 再回 Default。
- 升力对密堆积/极小颗粒不适用（假设粒径≪颗粒间距）；表面张力网格精度依赖 quad/hex 或节点梯度选项。
- 原文 OCR 缺少数处符号（如升力 Eq14.298 的上箭头、Ca/We 判据不等号、部分方程下标），不影响模型名/默认值/设置路径。

## 相关
- [[FluentEulerian相间曳力模型选型]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[FluentEulerian模型湍流与传热设置]]
- [[Ansys Fluent User's Guide]]
