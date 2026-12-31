---
type: concept
title: FluentEulerian模型相定义与相间作用力
question: Fluent Eulerian 相定义、颗粒物性、界面面积浓度参数有哪些默认值，相间作用力如何开启？
description: Eulerian 相定义（非颗粒/颗粒 Granular、Packed Bed、颗粒温度模型、默认物性）与 IAC 输运参数，相间作用力选项总览；曳力与非曳力细节见专页。
aliases: ["Eulerian相定义", "Eulerian界面面积浓度", "Eulerian相间作用力"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5
    lines: "#L89144-#L90950"
related: ["[[FluentEulerian相间曳力模型选型]]", "[[FluentEulerian相间非曳力作用力速查]]", "[[FluentEulerian模型湍流与传热设置]]", "[[Ansys Fluent User's Guide]]", "[[FluentEulerianMulti-FluidVOF设置与曳力限制速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian模型相定义与相间作用力

> 覆盖：《Ansys Fluent User's Guide》§26.5（#L89144-#L90950）。页型：P-04 查表页。

## 查询对象与口径
查询键为相/颗粒物性、界面面积浓度模型及参数默认值，相间作用力入口。

## 键值表


### 定义

Eulerian 模型逐相求解动量与连续方程并强耦合，计算费用高。§26.5.1 先给简化建议，§26.5.2 给相定义、界面面积浓度与 Phase Interaction > Forces 中全部相间作用力设置（《Ansys Fluent User's Guide》§26.5.1–§26.5.2 `#L89144-#L89817`）。

### 计算简化建议（§26.5.1，`#L89172-#L89188`）

计算量与输运方程数和耦合程度强相关。先尽量把问题化简：用六面体/四边形网格（而非四面体/三角形）；减少相数；先以简单近似起步逐步加复杂度。

### 相定义（§26.5.2，`#L89190-#L89348`）

主相定义步骤与 VOF 相同（§26.3.1）。**非颗粒次相（§26.5.2.2 `#L89198`）**：Phases 标签选 phase-2 → 给 Name → Phase Material 选材料 → 设物性 → 给 Diameter（常数或 UDF）→ Apply。

**颗粒次相（§26.5.2.3 `#L89220-#L89348`）**：选相 → 命名 → 选材料（须在 fluid materials 类别；只需密度，其余物性不用）→ 勾 **Granular** → 可选 Packed Bed（冻结颗粒相速度场：所有内部单元区该相各速度分量用固定速度 0；固定非零径向速度会因通量不平衡破坏质量守恒）→ 选 Granular Temperature Model（默认 Phase Property 或偏微分方程）→ 给 Diameter（常数或 UDF）→ 设 Granular Properties（所用物性均可用 UDF）→ Apply：

| 属性 | 选项与要点 |
|:--|:--|
| Granular Viscosity | constant、syamlal-obrien（式 14.364）、gidaspow（式 14.365）算动力部分、碰撞部分按式 14.363；UDF 须同时返回动力+碰撞；Drag Coefficient 选 filtered 时自动置 filtered |
| Granular Bulk Viscosity | 固相体积黏度 $\lambda_q$：constant（默认）、lun-et-al（式 14.366）、UDF；filtered 时自动为 0 |
| Frictional Viscosity | 黏塑性剪切黏度：none（默认）、constant、schaeffer（式 14.367）、UDF |
| Angle of Internal Friction | Schaeffer 式中的 $\phi$，仅 schaeffer 或 UDF 时相关 |
| Frictional Pressure | none、johnson-et-al（式 14.371）、syamlal-obrien（式 14.268）、based-ktgf；靠近堆积极限时固压趋于大值；UDF 需挂钩 |
| Frictional Modulus | $G=\partial P_{friction}/\partial\alpha_{friction}$，$G\ge0$，derived 或 UDF（式 26.20） |
| Friction Packing Limit | 摩擦机制占优的阈值体积分数，默认 **0.61** |
| Granular Conductivity | syamlal-obrien（式 14.375）、gidaspow（式 14.376）、UDF；代数颗粒温度模型不需要它（忽略式 14.374 的对流与扩散） |
| Granular Temperature | 代数、常数、dpm-averaged（仅 DDPM 可用）、UDF；filtered 时自动为 0 |
| Solids Pressure | lun-et-al、syamlal-obrien、ma-ahmadi、none、UDF；filtered 时自动 filtered |
| Radial Distribution | lun-et-al、syamlal-obrien、ma-ahmadi、arastoopour、UDF；filtered 时自动 filtered（因过滤双流体模型非动能理论，模拟中取 0） |
| Elasticity Modulus | $G=\partial P_s/\partial\alpha_s$，$G\ge0$（式 26.21） |
| Packing Limit | 颗粒相最大体积分数：单分散球默认 **0.63**；多分散时小球填入大球空隙，可调高 |

### 界面面积浓度（§26.5.2.4，`#L89350-#L89434`）

可求解界面面积输运方程（允许次相直径分布），或用代数模型。求解步骤：Phase Interaction > Interfacial Area 标签 → 选相 → Phase Setup 命名/选材料/设物性 → 勾 **Interfacial Area Concentration**（须关闭 Granular 才可见）→ Diameter（常数或 UDF；推荐 **sauter-mean**，以考虑 IAC 对相间质量、动量、传热的影响）→ Interfacial Area Concentration Properties：

- **Coalescence Kernel 与 Breakage Kernel**：none、constant、hibiki-ishii、ishii-kim、yao-morel、UDF；三模型参数由 TUI `/define/phases/iac-expert/hibiki-ishii-model`、`ishii-kim-model`、`yao-morel-model` 调（Table 26.13：Hibiki-Ishii 的 $\Gamma_c,K_c,\Gamma_b,K_b,\alpha_{max}$；Ishii-Kim 的 $C_{rc},C_{we},C,C_{ti},\alpha_{max}$；Yao-Morel 的 $K_{c1},K_{c3},K_{b1},\alpha_{max}$）。
- **Nucleation Rate**：constant、UDF；启用 Boiling Model 时还可选 yao-morel。
- **Critical Weber Number**：破碎核选 ishii-kim 或 yao-morel 时必给。
- **Dissipation Function**：constant、wu-ishii-kim、fluent-ke、UDF（用于 hibiki-ishii 与 ishii-kim 模型）。wu-ishii-kim 的耗散率：$\varepsilon=f_{TW}\frac{1}{2D_h}v_m^3$（式 26.22），$f_{TW}=0.316/[(1-\alpha)Re_m]^{0.25}$，$Re_m=\rho_m v_m D_h/\mu_m$；此时额外给 Hydraulic Diameter。
- **Min/Max Diameter**：IAC 模型适用的次相最小/最大直径，防止计算异常扩散失控。

**Note**（`#L89434`）：稳态问题 UARF 首选 **1.0**（沸腾模型的界面面积方程已用局部伪时间步隐式松弛）；仅界面面积输运方程严重收敛困难时显式松弛因子设小于 1；也可用 `define/phases/iac-expert/iac-pseudotime-step` 把仅界面面积方程的局部伪时间步设为小于 1。

### 相间作用力（§26.5.2.5，`#L89436-#L89817`）

在 Phase Interaction > Forces 标签的 Global Options 与 Force Setup 组设置。颗粒流与非颗粒流都要选曳力函数，还可设升力、壁面润滑力（仅非颗粒流）、湍流弥散力、表面张力、虚拟质量力；颗粒流还须给碰撞恢复系数。

### 曳力函数（§26.5.2.5.1，`#L89448-#L89554`）

| 选项 | 适用与说明 |
|:--|:--|
| ishii | 流体-流体曳力（式 14.516），仅启用沸腾模型时可用 |
| schiller-naumann | 默认，通用流体-流体计算（式 14.215）；均相 PBM 时可选 schiller-naumann-pb（界面面积直接由 PBM 变量算） |
| morsi-alexander | 最完整、在宽 Re 范围频繁调整（式 14.219），但稳定性可能不如其他模型 |
| symmetric | 次相在域内某区转为主相时推荐（如底部注气的水容器，式 14.225）；Multi-Fluid VOF 默认 |
| grace | 气泡可为球形/椭球形/球帽形的气液流（式 14.230）；首次选中弹出 Grace Swarm Correction：$C_{exp}$ 常数或 UDF；稀疏分布取 0（默认）；稠密小气泡因有效黏度上升升速降，取负（Ishii-Zuber 用 −1，亦常用 −0.5）；大气泡被尾迹拖带升速升，取正（Ishii-Zuber 用 2，亦有用 4） |
| tomiyama | 与 grace 类似的气液多形状气泡（式 14.236） |
| ishii-zuber | 自动计及高气含率下气泡群，气液多形状气泡推荐 |
| anisotropic | Multi-Fluid VOF 自由面建模推荐（式见 Theory Guide Multi-Fluid VOF）；法向曳力大、切向小 |
| universal-drag | 气泡-液体/液滴-气体，域特征尺度远大于气泡/液滴平均尺寸且形状多样（式 14.247）；须给 Surface Tension Coefficient（作用于主相与次相） |
| wen-yu | 稀相液固/流-固（式 14.282），次相总含率显著低于主相；PBM 时可用 wen-yu-pb |
| gidaspow | 稠密流化床（式 14.284） |
| syamlal-obrien | 推荐与 Syamlal-O'Brien 颗粒黏度配套（式 14.269） |
| syamlal-obrien-para | 参数化形式（式 14.279），针对床层膨胀预测偏差；首次选中弹 Syamlal Obrien Model：给最小流化条件下的 Void Fraction 与 Minimum Fluidization Velocity，点 Validate/Apply 算 $c_1,d_1$（式 14.280）并打印所用物性供核对；改材料物性或次相直径后须先初始化或至少迭代 1 步再算 $c_1,d_1$；仅适用 Geldart Group B 颗粒且仅单个次相 |
| syamlal-obrien-symmetric | 固-固曳力（式 14.292），用于固相之间 |
| huilin-gidaspow | 式 14.286，从稠密堆积到稀相混合函数更好 |
| gibilaro | 式 14.288，循环流化床 |
| emms | 式 14.290，气固非均匀介尺度结构主导、商业尺度流化床粗网格无法分辨时；仅单分散两相颗粒流、无轴对称旋流；非颗粒流不可用 |
| filtered | 粗网格气固流（式 14.290、14.488）；Apply 后自动把 Granular Viscosity、Solids Pressure、Radial Distribution 设为 filtered、Granular Bulk Viscosity 与 Granular Temperature 置 0；收敛困难先用均相曳力再切过滤模型；仅单分散气-颗粒两相、无轴对称旋涡，适合流化床流动预测 |
| constant / user-defined / none | 常数曳力；UDF；none 临时忽略两相作用 |

**Drag Modification（§26.5.2.5.1.1，`#L89556-#L89568`）**：Eulerian 或 Mixture 中可对所选曳力律加修正乘子（逐主-次相对独立，默认 none）：constant；brucato（Brucato et al. 关联式，适用稀相气液与固液）；wall-drag-enhancement（近壁曳力增强，改善近壁滑移速度与沸腾流预测）；user-defined（DEFINE_EXCHANGE_PROPERTY）。

### 其余相间作用力

- **恢复系数（§26.5.2.5.2 `#L89570-#L89580`）**：颗粒流中选颗粒相对，逐对给常数 Restitution Coefficient（颗粒间 $e_{ls}$ 式 14.292、同相 $e_{ss}$ 式 14.345），全部默认 **0.9**。
- **升力（§26.5.2.5.3 `#L89582-#L89608`）**：通常远小于曳力；对较大颗粒更显著，但模型假设粒径远小于间距，故不适用于紧密排列或极小颗粒。仅对主-次相对设置：none（默认）、constant、moraga（球形固粒/液滴/气泡）、saffman-mei（球形固粒、未显著变形液滴/气泡）、legendre-magnaudet（小直径球形流粒，计颗粒周围流动与内部回流间动量传递）、tomiyama（椭球/球帽大尺度变形气泡，可预测升力换向的临界气泡尺寸）、hessenkemper-et-al（小直径球形流粒及椭球/球帽大变形流粒）、UDF。启用升力时可加 **Shaver-Podowski Lift Correlation**（§26.5.2.5.4 `#L89610-#L89612`，Global Options）：配合湍流弥散与壁面润滑改善近壁空隙率峰值精度与鲁棒性。
- **壁面润滑力（§26.5.2.5.5 `#L89614-#L89698`）**：仅液-气气泡流、仅主-次相对：none（默认）、lubchenko（仅 Turbulent Dispersion 选 burns-et-al 或 lopez-de-bertodano 时可用；若计升力应用 Shaver-Podowski 修正）、antal-et-al（参数 $C_{w1},C_{w2}$ 常数或 UDF）、tomiyama（仅管道几何，Hydraulic Diameter 必须以 **m** 输入）、frank（$C_{wc}$ cutoff、$C_{wd}$ damping、幂指数 $m$）、hosakawa（Formulations 选 Frank 或 Tomiyama，Hosokawa Coefficient 为 Eotvos 数系数）、UDF。
- **湍流弥散力（§26.5.2.5.6 `#L89702-#L89776`）**：仅主-次相对：none（默认）、lopez-de-bertodano（$C_{TD}$；Limiting Function：none/standard/UDF）、simonin（$C_{TD}$；Limiting Function）、burns-et-al（$C_{TD}$；Limiting Function）、diffusion-in-vof（VOF 扩散系数 $\sigma_q$；Limiting Function）、UDF（DEFINE_VECTOR_EXCHANGE_PROPERTY）。极限函数见 Theory Guide。
- **表面张力与壁面黏附（§26.5.2.5.7 `#L89780-#L89788`）**：是否重要由毛细数 $Ca$（式 14.32）或 Weber 数 $We$（式 14.33）判断，$Ca$ 或 $We$ 足够小可忽略（原文条件符号缺失，**OCR 待核**）。表面张力显著区域用四边形/六面体网格更准，不能全域用时用混合网格；曲面计算可用节点 VOF 梯度选项；设置同 VOF 章。
- **虚拟质量力（§26.5.2.5.8 `#L89790-#L89816`）**：次相相对主相加速时存在，次相密度远小于主相时显著（如瞬态气泡柱）。逐相对选 Virtual Mass Coefficient $C_{vm}$：none、constant（典型默认 **0.5**）、UDF（DEFINE_EXCHANGE_PROPERTY）。可启用 **Virtual Mass Implicit**：Default 用式 14.343 完整项；Option 2、Option 3 在检测到发散处用局部截断形式；稳态耦合计算推荐 Virtual Mass Implicit；推荐先用 Option 2，基本流场收敛后切回 Default 计入完整项。

## 相关
- [[FluentEulerian相间曳力模型选型]]
- [[FluentEulerian相间非曳力作用力速查]]
- [[FluentEulerian模型湍流与传热设置]]
- [[Ansys Fluent User's Guide]]
