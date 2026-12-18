# Fluent 单相水瞬态流场 + Rocky 1-way 颗粒追踪：交付清单与操作流程

- 日期：2026-12-17（v3 原文复核：2026-12-18）
- 版本：v3（按 Ansys 2024 R2 原文复核修订；仅保留单相水瞬态滑移网格 → Rocky 1-way）
- 适用版本：Ansys 2024 R2
- 文档性质：知识库问答中间文档
- 主题：PTFE 湿法捣碎／搅拌系统的 Fluent + Rocky 单向耦合仿真

> 行号 `Lxxxx` 均指库内 `20-md/` 对应 2024 R2 原文 Markdown 的行号，不是 PDF 页码。

## 目录

- [结论](#结论)
- [v2 到 v3 的关键勘误](#v2-到-v3-的关键勘误)
- [① 库中依据](#库中依据)
- [② 我的判断](#我的判断)
  - [1. 先把装载量折算成能输入的数](#1-先把装载量折算成能输入的数)
  - [2. 单向 Fluent 流场 + Rocky 能交什么](#2-单向-fluent-流场--rocky-能交什么)
  - [3. Fluent 2024 R2 点击流程：单相水瞬态流场、滑移网格](#3-fluent-2024-r2-点击流程单相水瞬态流场滑移网格)
  - [4. Rocky 2024 R2 点击流程：1-way Fluent + 六个粒级](#4-rocky-2024-r2-点击流程1-way-fluent--六个粒级)
  - [5. 验收门槛（我的建议）与最后提醒](#5-验收门槛我的建议与最后提醒)

---

## 结论

**先说结论。**
按你最新确认的范围，**只停掉 VOF；保留单相水瞬态滑移网格 → Rocky 1-way**。Fluent 中 `Multiphase = Off`，计算域只有水一种连续相；不建空气相、不设水/空气体积分数。水相流场通过 F2R 单向传给 Rocky，Rocky 颗粒不反馈流场。
不能把它写成“PTFE 切割后粒度分布、切割效率或两向耦合预测”。按你确认的质量比 1:3、PTFE 有效密度 1.2 g/cm³、水密度 1.0 g/cm³，装料中的固相体积分数为 **21.74%**；Rocky 手册把 1-way 定位为极稀/低载荷工况。你的工况用于“看趋势、做对比、交阶段性结果”可以，定量切割必须明确标为筛选级。

以下按 **Ansys 2024 R2 英文界面**写；检索覆盖 Fluent User’s Guide、Tutorial Guide、Rocky User Manual、Rocky Tutorial Guide、CFD Coupling Technical Manual，以及库内 PTFE、搅拌书籍对应读页。库中没有 Fluent Meshing 手册，也没有 PTFE 的 Rocky 破碎标定参数；这两处不编。

---

## v2 到 v3 的关键勘误

下面这些是复核原文后确认要改的地方；比旧版更细的手册原文见下一节。

1. **F1 的 Scale 路径**：旧版 `Setup → General → Scale...` 少了一层；2024 R2 是 `Setup → General → Mesh → Scale...`（UG L40665）。
2. **F2 的按钮路径和引用**：`Operating Conditions...` 在 `Setup → Cell Zone Conditions → Operating Conditions...`（UG L43455；也可从 `Setup → Boundary Conditions → Operating Conditions...`）。旧版引的 `CFD Coupling Technical Manual §7.1–7.2.1` 应为 **§7.2.1**。先在 `General` 勾 Gravity（UG L43463），再到 Operating Conditions 里勾 **Specified Operating Density** 才能改 Operating Density；Reference Pressure Location 只对没有压力边界的连通流体区才有意义（UG L51748–51764）。`Operating Density = 0` 是 CM §7.2.1 的建议，不是 1-Way 的硬性要求。
3. **F3 的“和教程 16 同一组”**：Rocky Tutorial Guide 16 是多相（Per Phase）算例，用 Phase Coupled SIMPLE、First Order Implicit、2-Way；它只列了 k-epsilon (2 eqn)、Scalable Wall Functions、Production Limiter，**没有 Standard**。“Standard”是我们的起步选择，不是教程 16 的同款设置。教程 16 的水密度是 998.2 kg/m³；本清单用 1000 kg/m³ 是为与 1 g/cm³ 换算一致而做的简化，要写明。
4. **F4/F7 的预览顺序**：旧版先预览、跑 1 步、再存 initial case，这与 UG 的流程相反。正确顺序是：初始化 → 设好 Time Step Size → 写 **initial case 和 data** → Preview Mesh Motion → **读回**这对初始 case/data → 再 Calculate。预览会改变网格位置；只保存 case 不够，必须与 data 成对。Time Step Size 在写 case 时即使不点 Calculate 也会保存（UG L55099）。每次写 data 都要同时写 case（UG L55117）。
5. **F4 的转速字段和单位**：Fluid 的 Mesh Motion 页里字段是 **Rotational Velocity → Speed**（另有 Rotation-Axis Origin、Rotation-Axis Direction、Translational Velocity），不是 “Rotation Speed”。Speed 的显示单位随当前 Units 设置；手册截图可见 `rev/min`，教程正文用 `rad/s`。按界面括号里的单位输入，不要把 12 rad/s 直接填进 rev/min 框（12 rad/s = 114.59 rev/min）。
6. **F5 的壁面**：不能把旋转域里的随转壁面写成“保持 Stationary Wall（相对相邻网格无滑移）”。Check Case（UG L107668–107670）明确说 Moving Mesh/MRF 里的 wall zones 应设为 **Moving Wall**，且在 Momentum 页选 **Relative to Adjacent Cell Zone**；只有绝对静止的壁才是例外。逐壁面显式设 `Moving Wall → Relative to Adjacent Cell Zone`（Speed=0、Shear=No Slip）最稳；Case Check 应不再报壁面运动 warning。
7. **F7 的报告入口**：质量流量是 `Solution → Reports → Definitions → New... → Flux Report → Mass Flow Rate`，不是 `Surface Report → Mass Flow Rate`；Moment 要分别填 Moment Center 与 Moment Axis；Courant 用 `Volume Report → Max...` 后选 `Cell Convective Courant Number` / `Moving Mesh Courant Number`。残差是 `Solution → Reports → Residuals...`，不是 `Monitors → Residual`。Report File/Plot 的刷新步数要到 `Solution → Monitors → Report Files` / `Report Plots` 的 `Get Data Every` 改，不是 “Frequency” 字段。
8. **F8 的停止菜单与梯度**：停止是 `Record one-way transient data → Stop one-way transient export`，不是 `Rocky Export → Stop one-way transient export`。默认必导的变量是 Velocity、Pressure Gradient、Temperature、Fluid properties；**Turbulence 不在这四项里**，要用就在变量列表里确认并选。关键陷阱：Fluent 不把 pressure gradient 写进 case/data（CM L1890）；读回先前算过的 case 后不迭代就导出会没有压力梯度，需至少再做一次迭代，或算完立即导出。
9. **R1 的单位与导入**：单位入口是 `Options → Unit System Manager → Unit Management`，不是 Data panel 的 Project/Units；Rocky 默认 Mass Flow Rate 单位是 **t/h**，不是 kg/s（UM L8044）。导入墙面的路径是 `Data panel → 右击 Geometries → Import Wall`（Rocky Tutorial 16 用 CAS：`Mixing_Tank_B.cas.h5`，Import Unit=m）。
10. **R4/R7 的统计窗口**：旧版“所有统计先设 Particle Time Selection”不成立。`Particle Time Selection` 只筛粒子/几何，不适用于 Particle Trajectories、Cell Inspector、Eulerian Statistics（UM L28310）。`Time Statistics Properties` 才对部分对象提供时间窗，而且不适用于主 `Particles` 实体、1-Way Fluent、Contacts（UM L23690）。此外旧版漏了 `Inter-group Collision Statistics`；Eulerian Statistics 的默认分格是 10×10×10=1000 个 block，可在 Data Editors 里改 Divisions。

---

## ① 库中依据

- **《氟树脂及其应用》§3.2（悬浮聚合与后处理）**：PTFE 制备后处理有“捣碎、洗涤、干燥”；捣碎桶为立式搅拌桶，带冷却夹套，纯水低于约 30°C；PTFE 浮于水面；专门设计的叶片高速旋转，反复切碎不规则大颗粒；文献举例平均粒径可降至约 150 μm，叶端速度可到 3000 m/min（约 50 m/s）。说明“湿法捣碎”不是凭空设定，但这段讲的是制备工艺，不是 CFD 方法。
- **Fluent User’s Guide 2024 R2 §13.5.2–13.5.4（L55023–55179）**：滑动网格步骤为：General→Transient；Cell Zone Conditions 的流体域勾 **Mesh Motion**、填旋转；相邻界面 Type 改 **interface**；`Setup → Mesh Interfaces → New...`；`Run Calculation → Preview Mesh Motion...`；保存 case。原文明确：预览前先保存 **initial case 和 data**，预览后要读回初始文件才能恢复网格位置（L55107）；保存 data 要同时保存 case（L55117）；Time Step Size 不点 Calculate 也会存进 initial case（L55099）；周期判据举例 T=θ/Ω、相邻周期 <5%（L55125–39）；时均（Data Sampling for Time Statistics）必须在 time-periodic 之后开启并至少再跑一个周期（L55157），且在 moving cell zone 内的时均没有意义（L105640）。
- **同书 §7.4.15.4（L45721–45792）**：Wall → Momentum 页可选 Stationary Wall / Moving Wall；Moving Wall 的 Motion 可选 Relative to Adjacent Cell Zone / Absolute；相对本组相邻网格为零的速度，绝对速度随网格一起动（L45739）。滑移网格/MRF 若要壁面固定在运动系，手册推荐 Relative（默认），而不是 Absolute（L45743）。Rotational 可设 Speed 与 Rotation-Axis Origin/Direction（L45755）；Rotational 的切向速度只在 surface of revolution 上精确（L45757）；Shear Condition 默认 No Slip（L45781）。
- **同书 Check Case（L107668–107670）**：“All wall zones should be set to Moving Wall in the Momentum tab ... Relative to Adjacent Cell Zone. The exception ... walls are stationary in the absolute frame.” 也就是说，随转壁面应显式按此设置，否则 Case Check 会报 warning。
- **同书 §8.15（L51748–51764）**：Reference Pressure Location 给“没有 pressure boundary 的连通 cell zone group”用，有 pressure boundary 时 Fluent 不调整该区参考压力；默认位置 (0,0,0)。所以它不必须改，更不是 1-Way 必填。
- **同书关于报告与单位（UI 原文）**：报告定义在 `Solution → Reports → Definitions → New...`；`Flux Report → Mass Flow Rate`（内部 zone 需 Per Zone，否则 0）、`Force Report → Moment`（Moment Center X/Y/Z 与 Moment Axis X/Y/Z）、`Volume Report → Max... → Field Variable`（`Cell Convective Courant Number` / `Moving Mesh Courant Number`，L35351、35363、55077）。Report File/Plot 的刷新频率在 `Solution → Monitors → Report Files` / `Report Plots` 的 `Get Data Every`。`Solution → Reports → Residuals...` 可监控各方程残差。`Solution → General → Mesh → Scale...`（L40665）是缩放入口。Time Advancement：Type=Fixed、Method=User-Specified，设 Time Step Size 与 Number of Time Steps；隐式每步理想 5–10 次迭代（UG §36.13.1，L105522–534）。
- **Rocky CFD Coupling Technical Manual §7.2.1（L1858–1904）**：单相流也建议开重力并手动设 reference density 和 pressure location（原文的假设是 “no boundary conditions defining pressure references”）；把参考密度设 0 可使静水压进入压力解并传给 Rocky；稳定时也可把 Reference Pressure 设为 0，但不是必须（L1878）。**L1890：Fluent 不会把 pressure gradient 存入 case 或 data；若读入先前已算过的 case 后不迭代就导出，压力梯度和速度梯度不可用；须至少再做一次 CFD iteration，或算完立即导出。** §7.3（L1898）：1-way 适用于低颗粒载荷、近零耦合参数的工况。
- **Rocky User Manual 2024 R2 §2.3.8.6（1-Way Fluent）**：Fluent Launcher 设 **3D、Double Precision**，Pressure-Velocity Coupling 必须选 **SIMPLE**；1-Way 没有强制开 Multiphase，单相水可用 `Multiphase = Off`。§3.5.11.8.1：Rocky 只接收一次 Fluent 流场数据，并计算颗粒对它的响应，不回传 Fluent。Fluent 端子 `Rocky Export` 导出；Rocky 端 `CFD Coupling → Coupling Mode → Fluent (Fluid → Particle)` 导入 `.f2r`；瞬态导出是 `Record one-way transient data → Start one-way transient export`，停止用同子菜单的 `Stop one-way transient export`。F2R 默认始终导 Velocity、Pressure Gradient、Temperature、Fluid properties；可另选 Static Pressure 等。
- **Rocky User Manual：统计与时间窗**：`Time Statistics Properties` 可给 individual Particle set、Eulerian Statistics、individual Geometry component、1-Way LBM 等加时间区间与平均/最大/最小/求和（L23682–23749），不适用于主 Particles、1-Way Fluent、Contacts（L23690、L24019、L24053）；入口在 `Data Editors → Properties` 右上角 `Add and edit time statistics properties`。`Particles Time Selection` 是筛选粒子或几何的 process，不适用于 Particle Trajectories、Cell Inspector、Eulerian Statistics（L28310）。`Eulerian Statistics` 从 Cube/Cylinder user process 的右键 Processes 建立（L28444），默认 10×10×10=1000 blocks，在 Data Editors 的 Divisions 改（L28487）。统计模块清单在 L7499–7535，必须处理前启用；`Collect Contacts Data` 在 Contacts 处理前勾选（UM L4701）。`Boundary Collision Statistics` 默认收集碰撞频次、冲量、持续时间、滑移距离、应力和 FEM 力等（L4852）；`Inter-group Collision Statistics` 是不同 particle group/geometry 之间的成对能量耗散等统计，旧版漏列。
- **Rocky User Manual §2.4（Breakage Models）**：Ab-T10 的瞬时破碎模型只适用于多面体凸颗粒，不支持球形、圆滑、凹形等形状；Tavares 模型也要输入破碎参数；§3.4 的 Joint Breakage 是黏结颗粒元之间的断裂，不等于刀片切割。**没有参数标定，就不能把碎片 PSD 当预测结果。**
- **Rocky Tutorial Guide 16（Rocky 版本，不是 Fluent Tutorial Guide 16）**：液 density 998.2 kg/m³、viscosity 0.001003 Pa·s（L18697–18700）；湍流 k-epsilon (2 eqn)、Scalable Wall Functions、Production Limiter、Turbulence Multiphase Model = Per Phase（多相专属，L18753–60，原文还提醒模型依赖应用）；旋转区 Mesh Motion 12 rad/s，轴 (0,-1,0)（L18772–74）；轴壁面 Wall Motion=Moving Wall、Motion=Rotational、12 rad/s、同轴（L18786–89）。教程用 Phase Coupled SIMPLE 与 First Order Implicit（L18827–29），是三相多相教程，不能称“单相同款设置”。导入在 `Data panel → 右击 Geometries → Import Wall`，选 `Mixing_Tank_B.cas.h5`、Import Unit=m；导入后教程删除 `interface_mr`、`interface_tank`、`opening` 三个 CFD 面（L19095–97），保留实际碰撞面。
- **Rocky 单位**：默认 Mass Flow Rate 单位 t/h（UM L8044），长度 m、质量 kg、时间 s、密度 kg/m³、速度 m/s、温度 K、角速度 rad/s；单位入口 `Options → Unit System Manager → Unit Management`（UM L8082–86）。
- **《搅拌与混合设备设计选用手册》§2.1、§2.3**（库内 wiki 页转引）：搅拌剪切速率约 10¹–10⁴ s⁻¹，只是量级；完全离底悬浮的判据是颗粒在釜底停留 **不超过 1–2 s**；还有浓度方差、悬浮百分数等统计口径。
- **《气液搅拌釜γ-CT测量、成像与模拟》§7.6.4**：CFD 与 CT 的趋势可以接近，但绝对值不可信；误差来自破裂/聚并模型、相间力不全、标准 k-ε 抹平等。这与“结果只能作筛选”的定位一致。
- **库内缺口**：没有 Fluent Meshing 手册，没有 PTFE 的 Rocky 接触/破碎参数，也没有“Rocky 刀片切割 PTFE”的验证案例。

> 上一版把 Fluent Tutorial Guide 第 16 章当成 Rocky 16 来引。库内的 Fluent Tutorial Guide 第 16 章现在是组分燃烧，Rocky 16 才是搅拌罐。v3 的教程行号全部按 Rocky Tutorial Guide 16 引。

---

## ② 我的判断

### 1. 先把装载量折算成能输入的数

你确认 **1:3 是质量比**。按你给的 1.2 g/cm³ 作为含孔隙、被水浸润后的 PTFE 有效密度（不是致密 PTFE 的 2.2–2.3 g/cm³）计算：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\phi_s=\dfrac{w_s/\rho_s}{w_s/\rho_s+(1-w_s)/\rho_l}$ | （1-1） |
| **文字式** | $\text{固相体积分数}=\dfrac{\text{固相质量分数}/\text{固相密度}}{\text{固相质量分数}/\text{固相密度}+(1-\text{固相质量分数})/\text{液相密度}}$ |  |

$w_s=0.25$，$\rho_s=1.2\ \mathrm{g/cm^3}$，$\rho_l=1.0\ \mathrm{g/cm^3}$，得：

- 装料内固相体积分数 **21.74%**，水 **78.26%**；固液体积比约 1:3.6，不是 1:3。
- 水+固体占全釜 75%，所以全釜平均：固相 **16.30%**、水 **58.70%**。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $m_s=\phi_s\rho_s\times0.75V_T,\qquad m_l=(1-\phi_s)\rho_l\times0.75V_T$ | （1-2） |
| **文字式** | $\text{固相质量}=\text{固相体积分数}\times\text{固相密度}\times0.75\times\text{釜体容积},\qquad\text{液相质量}=(1-\text{固相体积分数})\times\text{液相密度}\times0.75\times\text{釜体容积}$ |  |

每 1 m³ 釜容对应 **195.6 kg PTFE、587.0 kg 水**，合计 782.6 kg；Fluent 的连续相水用 **1000 kg/m³**，Rocky 的 PTFE 颗粒密度填 **1200 kg/m³**，不要直接填 1.2。你只给了六个粒级、没给各级质量分数；六个 Particle set 都建，先按实测筛分填；若没有实测，只能采用“六个粒级等质量”的明确假设并写进报告，不能称它为实际配比。若要坚持 Tutorial 16 的 998.2 kg/m³，则上述天平数要随密度重算；本清单为与 1.0 g/cm³ 的体积核算一致，明确取 1000 kg/m³，这是选择不是“手册说水必须 1000”。

**Fluent 的单相水计算域口径：** 把“水+PTFE 装料”整体作为等效连续水相，Fluent 的计算域只取装料所占据的液相区（占全釜 **75% 体积**，到装料液位边界为止）；顶部 **25% 空气区不进入单相水求解域**，也不在 Fluent 里设置水/空气两相。Fluent 中只有 water 一种材料，**不设置固相体积分数**；上述 21.74%（装料内）和 16.30%（全釜平均）只用于 Rocky 的物料衡算和“单向筛选”的适用性说明。水相的实际体积 58.7% 也不作为 Fluent 相分数输入。报告里必须写明：这是把装料区视为等效单相水的筛选假设。

### 2. 单向 Fluent 流场 + Rocky 能交什么

**可以交：按粒级的输运/暴露统计。** 每一项都要写清定义、取样窗口和统计平均方式；单向时流场是给定输入，不受颗粒反馈。

| 目标量 | 在哪里取、怎么取 | 口径/注意事项 |
|---|---|---|
| 按粒级悬浮百分数 | Rocky 里六个 Particle set 分开；用颗粒位置与底部判定区的关系统计 | 定义必须写明“哪一部分算悬浮”，按粒级给时间平均 |
| 底部停留/离底时间 | Particle Trajectory、颗粒属性/时间统计 | 可与手册“釜底停留≤1–2 s”口径比较；底部层厚度要明示 |
| 颗粒云高度 | 颗粒位置分布、Eulerian Statistics 竖向分格 | 报时间平均、范围；不能只看某一帧 |
| 空间固相体积分数 CV | `Eulerian Statistics` 用 Cube/Cylinder 分格 | CV = 各采样格间的标准差/均值；用同一时间窗和同一组采样格 |
| 轨迹、停留时间 | Particle Trajectory；停留时间属性/时间统计 | 区分从投料到时刻的时间与在釜内停留时间 |
| 通过刀区频率、次数 | 用轨迹穿过自建几何截面/刀区扫掠体的方式统计 | 是“穿过刀区”，和“撞到刀面”不是一回事 |
| 撞击法向/切向速度、冲击角、接触力、冲量 | `Boundary Collision Statistics` 可给 Normal/Tangential Impact Velocity、Frequency、Intensities、Forces for FEM Analysis；单次接触力/冲量再从 `Contacts` 数据算 | 冲击角需由法向、切向速度后处理；Boundary Collision Statistics 不是逐次冲击角表 |
| 接触能量谱/碰撞能量谱 | `Particles Energy Spectra`、`Contacts Energy Spectra` 或从 Contacts 的碰撞能量后处理 | 先有能量阈值才可谈破碎/切割倾向 |
| 颗粒—颗粒、颗粒—壁碰撞 | `Inter-particle Collision Statistics`、`Boundary Collision Statistics`；不同粒级之间还要 `Inter-group Collision Statistics`；到 Contacts 取接触对数据 | 统计模块必须处理前启用，事后补不回来 |
| 颗粒对叶轮/壁面的扭矩 | 用 Contacts 力对轴取矩、按几何分区汇总 | 这是颗粒对壁面的力，不是 Fluent 叶轮水动力矩 |
| 液相对颗粒的力 | `CFD Coupling Particle Statistics` 开关下的 Drag、Pressure Gradient 等统计 | 拖曳力是单向流场给的，不是双向反馈 |

#### 最低交差包

- **报告正文**：目的与边界、假设、几何/网格、数值设置、结果图，加一句“本结果为单向耦合筛选，颗粒未反馈流场；未标定破碎模型，不预报 PSD”。
- **Fluent 文件**：case/data、报告定义导出的 CSV、收敛与守恒证据、6 类流场图。
- **Rocky 文件**：工程与结果、F2R 导出设置、六个粒级的表（悬浮百分数、底部停留、云高、CV、轨迹、撞刀/接触统计），以及这些统计的时间窗。
- **不能交**：切割后粒度分布、切割效率、颗粒对叶轮功率的影响、颗粒反馈造成的流场变化、两向耦合结果、优越性判断。

---

## 3. Fluent 2024 R2 点击流程：单相水瞬态流场、滑移网格

**从你已经有的网格开始。** 本流程的 Fluent 网格是**单相水计算域**：只包含装料占据的液相区（75% 釜容，到装料液位为止），不包含顶部 25% 空气区；若你现有 CFD 网格还把空气区一起划进来了，先在 Meshing 中截出液相区并重划/补网格。这个网格还必须已经分出：包围推进桨和刀片的**旋转流体域**，以及外部静止流体域；两侧有一对重合/非共形界面。库中没有 Fluent Meshing 手册，如果只有 CAD 还没有这样的网格，这里无法负责任地编 Meshing 的逐按钮步骤；下面从 `.msh` 开始。

### F1. 启动、读网格

1. Fluent Launcher：**Dimension = 3D**，**Solver Options = Double Precision**，设置 Solver Processes，点 **Start**。这也是 1-Way Fluent 手册的硬性要求之一。
2. 点 `File → Read → Mesh...`，选 `.msh` / `.msh.h5`，点 OK。
3. `Mesh → Check`。看 Console 的网格检查与体积范围；确认单位是 m；再 `Setup → General → Mesh → Scale...`（UG L40665），只在确实需要时放大缩小。
4. 上方菜单确认出现 **Rocky Export**（安装 Rocky 时勾选了 Ansys Fluent Coupling Support 才会有；没有就先装这个组件，可参考 Rocky User Manual p.803 的 Install Ansys Coupling Components）。

### F2. General、重力、参考压力

1. `Setup → General`：Solver 选 **Pressure-Based**，Time 选 **Transient**，Velocity Formulation 选 **Absolute**。
2. 在 `General` 任务页的 Gravity 区域勾 **Gravity**（UG L43463）。重力分量按你的轴：若釜轴为 Z、竖直向上，就设 `X=0, Y=0, Z=-9.81 m/s²`。
3. `Setup → Cell Zone Conditions → Operating Conditions...`（也可 `Setup → Boundary Conditions → Operating Conditions...`）。
   - 先勾 **Specified Operating Density**，再把 **Operating Density** 设为 **0 kg/m³**。这是 CFD Coupling Technical Manual §7.2.1（L1870）给 1-Way 的建议，不是 UG 的硬性规定。
   - **Reference Pressure Location** 可以保持默认 (0,0,0)；若你的模型没有压力边界，则改到静止水区内一点；若有压力出口，UG L51756 说该连通区不会自动调参考压力位置，默认即可。
   - Reference Pressure 可保持 101325 Pa；只有流场稳定时也可以按 CM L1878 改设 0 Pa，不是必须。点 OK。

> v2 在这里把路径写成“General 或 Cell Zone Conditions 面板上的 Operating Conditions...”，并且引了 `§7.1–7.2.1`；v3 用上面两个精确菜单入口和 §7.2.1。

### F3. 材料、湍流模型

1. `Setup → Materials → Fluid → Create/Edit...` → 点 **Fluent Database...** → 选 **water-liquid** → **Copy...** → Close。回到 Create/Edit 对话框，把 Density 设为 **1000 kg/m³**、Viscosity 设为 **0.001003 Pa·s** → Change/Create → Close。
2. `Setup → Cell Zone Conditions → Fluid → [静止流体域] → Edit... → Material List` 选 **water-liquid**，OK；旋转流体域同样再选一次 water-liquid。两个流体域都用同一种水。
3. 确认 `Setup → Models → Multiphase` 保持 **Off**（单相水不建空气相，也不打开 VOF/Eulerian）。
4. `Setup → Models → Viscous → Edit...`：选 **k-epsilon (2 eqn)** → **Standard**；Near-Wall Treatment 选 **Scalable Wall Functions**；勾 **Production Limiter**；点 OK。单相流不会出现多相专用的 `Per Phase` 选项。Energy、Radiation 等保持关闭。
   - 说明：Rocky Tutorial Guide 16 是多相教程，它写的是 k-epsilon (2 eqn)、Scalable Wall Functions、Production Limiter、Per Phase；它没有指定 Standard，也用了 Phase Coupled SIMPLE 和 First Order Implicit（多相）。这里选 Standard + SIMPLE 是单相起步的工程判断，不是“和教程同一组”。能量方程按你工况决定；纯水、不传热可用关闭。

### F4. 滑移网格（sliding mesh，不是 MRF）

按 `Fluent User guide §13.5.2` 的步骤，但**预览/计算要等到 F7 的“初始化、存初始、预览、回读”**，别把旧版 F4 的“先预览后存”照搬。

1. General 里已经选 Transient。
2. `Setup → Cell Zone Conditions` → 选旋转流体域（包住推进桨和刀片的那个 zone）→ `Edit...`。
3. 在 **Mesh Motion** 页勾 **Mesh Motion**；填 **Rotational Velocity** 组：
   - **Speed**：填你的转速；教程 16 用 `12 rad/s` 只是例值。单位的括号随当前 Units 变，若是 `[rev/min]`，12 rad/s 对应 114.59 rev/min；按你屏幕上的单位输。
   - **Rotation-Axis Origin**：X/Y/Z 填实际旋转轴上一点。
   - **Rotation-Axis Direction**：X/Y/Z 填轴方向（教程 16 是 `0, -1, 0`，换成你的实际轴）。
   - **Relative Specification → Relative To Cell Zone** 保持 `absolute`（滑动网格的旋转域相对惯性系转）。
   - **Translational Velocity** 按设计填；若只旋转，三个分量填 0。手册说同时加平移和旋转（或两个旋转）仅当同轴、同向且 origin fixed（UG L55041）。
   - 确认勾的是 **Mesh Motion**，不是 Frame Motion；点 OK。
4. `Setup → Boundary Conditions`：选界面两侧的 zone → Edit → 把 Type 改为 **interface**。不要改其他实际壁面。
5. `Setup → Mesh Interfaces → New...`：起名如 `rotor_interface`；Interface Zone 1 选一侧，Interface Zone 2 选另一侧。Options 里 `Periodic Repeats`、`Coupled Wall`、`Matching` 只有你确认几何/周期条件适用时才勾，普通非共形滑移界面保留默认即可。点 Create/OK。
6. 旋转方向是否正确由 F7 的 Preview 验证；反了就把轴方向符号反过来。若你的 CFD 网格只有一个流体域、没有旋转域和 interface：**不能直接做滑移网格**。你先去把旋转域切出来重划网格；退而用 Frame Motion(MRF) 只是把转子冻结在固定位置，不能得到真实刀片通过叶片区的瞬态；不要把 MRF 的 result 当作本流程的滑移网格结果。

### F5. 边界条件

1. `Setup → Boundary Conditions`。按你已经画好的几何设置边界：顶部若是压力出口，选它 → Edit，**Gauge Pressure = 0 Pa**；Turbulence 页的回流量按默认合理值。若顶部是封闭 wall，就保持 wall，不要硬造压力出口。单相水没有 Multiphase 页，不需要填任何相分数。
2. **逐个确认随旋转域转的壁面**（推进桨、刀片、轴等）：`Setup → Boundary Conditions → [壁面] → Edit... → Momentum`；`Wall Motion` 选 **Moving Wall**；`Motion` 选 **Relative to Adjacent Cell Zone**；相对 Speed = **0**；`Shear Condition` 保持 **No Slip**。相对速度 0 就是与相邻旋转网格无相对滑动，绝对切向速度来自网格运动；**不要在这里再填 12 rad/s**（那会成为相对运动，速度翻倍）。
   - 真正的绝对静止壁（槽壁等）可保持 **Stationary Wall**；这是 Check Case 文里说的例外。
   - 设定完，到 `Solution → Run Calculation → Check Case...` 看是否有 “wall motion relative to adjacent cell zone” 的 warning。Check Case 的原文规则是所有 Moving Mesh/MRF 区里的 wall 都应是 Moving Wall 且 Motion = Relative to Adjacent Cell Zone（UG L107668–107670）；若有 warning，回到本步重设。
   - 不要用 `Moving Wall → Absolute/Rotational` 的非零角速度去做非回转面（普通桨叶片）的旋转：UG L45757 说 rotational 的切向速度只在 surface of revolution 上精确。这里的旋转由 moving mesh 完成，壁面只设相对 0，正好绕开这个限制。
3. 若模型有入口/出口，按实际工艺填速度/质量流量或压力；不设相体积分数。
4. 确认 F4 的 mesh interface 已生效；不要把 interface 保留成普通 wall。

> 说明：UG §13.5.2 L55055 说“默认把壁面速度设为相对相邻网格为零，一般不用改”，而同书 Check Case L107668–107670 又说 Moving Mesh/MRF 的 wall 应设 Moving Wall 相对相邻网格。两处字面不一致。v3 采取能过 Check Case 的显式设置；若你的 Fluent 版本默认已把 Stationary Wall 视作相对零速，显式改仍不会引入相对滑移。

### F6. 求解设置、初始化

1. `Solution → Methods`：
   - Pressure-Velocity Coupling：**SIMPLE**（1-Way Fluent 手册硬性要求；不要选 Phase Coupled SIMPLE，那是多相用的）；
   - Gradient：**Least Squares Cell Based**；
   - Pressure：**Second Order**（强旋流也可用 PRESTO!，但 1-Way 不要求）；
   - Momentum、Turbulent Kinetic Energy、Turbulent Dissipation Rate：**Second Order Upwind**；
   - Transient Formulation：**First Order Implicit** 起步（稳定后可改高阶做对比）。
   单相流没有 Volume Fraction 方程，所以没有 Volume Fraction 格式这一行。
2. `Solution → Controls`：第一轮先不动欠松弛，先靠减小时间步保持稳定。
3. `Solution → Initialization → Standard Initialization`：速度设 0，点 **Initialize**；确认 Console 初始化完成。
4. 初始化后到 `Results → Graphics → Contours`，画 Velocity Magnitude 和 Static Pressure 检查全场有值。本流程不需要 Cell Register，也不需要 Patch。
5. 提醒：除 **SIMPLE** 外，本节的格式、欠松弛和初始化设置都是起步建议，不是 1-Way 的硬性要求。

### F7. 报告、时步、初始化、预览、试算

**这个顺序是 v3 改得最重的地方（UG §13.5.3，L55107 / L55099）：** 先 F6 初始化 → 建报告定义 → 设 Time Advancement 和 Time Step Size → `File → Write → Case & Data...` 保存初始文件 → Preview Mesh Motion → **读回初始 case 和 data** → 再 Calculate。预览会改变网格位置；不能“预览完直接跑”。

1. 报告定义（`Solution → Reports → Definitions → New...`，2024 R2 树中也显示为 Report Definitions）：
   - **Force Report → Moment**：选推进桨和刀片的壁面 zone；**Moment Center (X,Y,Z)** 和 **Moment Axis (X,Y,Z)** 都要填；Report Output Type 选原始 Moment（不要误选系数）。这就是叶轮水动力矩的时间曲线。
   - **Flux Report → Mass Flow Rate**：选入口/出口边界（不是 Surface Report → Mass Flow Rate；Flux Report 只能选边界，不能选 user-defined surface，UG L117080）。若选的是 interior zone，要勾 **Per Zone**，否则报表是 0（UG L117072）；若有入口/出口，用它做质量平衡。
   - **Volume Report → Max... → Field Variable**：选 `Cell Convective Courant Number`，再另建一个选 `Moving Mesh Courant Number`；选整个流体域。不要找不存在的“Courant Number”总名。
   - 创建时勾 **Report File** 和 **Report Plot**（创建后可在 `Solution → Monitors → Report Files` / `Report Plots` 看到）。要改刷新步数，到 `Monitors → Report Files → Edit...` 或 `Report Plots` 把 **Get Data Every** 设为 1 个时间步；Report Definition 对话框里没有可填的 Frequency 字段。
2. 残差：`Solution → Reports → Residuals...`（不是 Monitors → Residual）。确认每个方程都监控，残差目标先放到 1e-4 量级（起步建议）。
3. `Solution → Run Calculation`：
   - `Time Advancement` 把 Type 设为 **Fixed**，Method 设为 **User-Specified**（若默认不是，就切过去）；`Number of Time Steps`、`Time Step Size`、`Max Iterations/Time Step` 按下面填。
   - **Time Step Size** 起步建议每步转 1°–2°（转一圈 180–360 步）。这是工程建议，不是手册硬阈值。12 rad/s 时 1°≈1.45×10⁻³ s，2°≈2.91×10⁻³ s；先试 10 步。UG §36.13.1（L105522–534）的例子是转子/定子每叶片通过 20 步、涡脱落每周期 20 步，且说隐式每步理想 5–10 次迭代；这些是一般示例，不是你的几何的精度证明。
   - `Max Iterations/Time Step` 先填 20（是上限，不是必须跑满）。残差收敛困难、Courant 过大或监测曲线打滑时，先把时间步减半。
4. **先保存初始状态：** `File → Write → Case & Data...`，保存为 `case_initial.cas.h5` 和 `case_initial.dat.h5`。UG 说 initial case 的 Time Step Size 不点 Calculate 也会保存（L55099）；每次写 data 要同时写 case（L55117）。这一步必须在 Preview 之前。
5. `Solution → Run Calculation → Preview Mesh Motion...`：给少量步数（如 1 步，用你的 Time Step Size）→ Preview。看桨和刀片转向、界面是否正常；预览后网格位置已经被改。
6. **读回初始文件：** `File → Read → Case & Data...`，一起选 `case_initial.cas.h5` 和 `case_initial.dat.h5`。这样才回到预览前的网格位置；不要拿预览后的状态直接算。
7. 回到 `Run Calculation`，`Number of Time Steps = 10` 先试算，点 **Calculate**；看每步残差、力矩/流量、Courant。闪退就查 interface、时间步、Mesh Motion/壁面设置。
8. 稳定后续算：用叶轮力矩、出口流量等连续多个完整周期内无趋势作为统计窗口判据。UG 的 time-periodic 示例是相邻周期变化 <5%；二阶时变步长一次变化不要超过 20%，且最后几个周期不要改步长（L55125–39）。“至少 3–5 圈”只是我的建议，不是手册条文。
9. 至少做一组粗网格/细网格或整步长/半步长的敏感性对比（建议），报告差值。
10. 若交的是 Fluent 时均场：按 UG §13.5.4，要在流场达到 time-periodic 后才启用 `Run Calculation → Data Sampling for Time Statistics`，并至少再跑一个完整周期；但 UG L105640 明确说 moving cell zone（滑移网格区域内部）的 time statistics 没有意义，不要对旋转区内部用时均评判。**F2R 逐时导出不需要开这个；它也不是替代逐时 F2R 的开关。**

### F8. 导出 F2R、保存

1. 流场达到统计稳定并决定开始记录时，停止 Fluent 计算（Run Calculation 面板的 Stop）。
2. `Rocky Export → Configure one-way export`：`Select Directory to Export` 选空目录；`Select Variables to Export` 检查；默认 **Velocity、Pressure Gradient、Temperature、Fluid properties** 总是导出。需要时追加 **Static Pressure** 等变量；旧版写的 Turbulence 不在默认四项里，必须看列表选，不能假定它自动导出。
   - **pressure gradient 陷阱（CM L1890）：** Fluent 不把 pressure gradient 存进 case/data。若你读入一个先前算过的 case 后没有再做迭代就导出，压力和速度梯度不可用；要么导出前至少再做一次 CFD iteration，要么算完立即导出。F7 的流程在回读初始文件后会 Calculate，所以正式跑没有这个缺口；重启续算后要留意。
3. `Rocky Export → Set Output Frequency` → **F2R Time Step Multiplier = 1**（初算）；以后文件太大再加倍，但不能大到丢失叶片通过周期。
4. `Rocky Export → Record one-way transient data → Start one-way transient export`。
5. 回到 `Run Calculation → Calculate` 继续跑；记录你想要的一个完整时间窗（至少覆盖数个叶片通过周期，若可能多转几圈）。
6. 停算 → `Record one-way transient data → Stop one-way transient export`（不是 `Rocky Export → Stop...`）→ 确认；到导出目录看 `.f2r` 和相关文件是否生成。
7. 停后保存此刻状态：`File → Write → Case & Data...`（网格位置在 case 中；按 UG L55117，存 data 时必须同时存 case）。
8. **Smoke test：** 正式长跑前指定一个复制/试算算例，只跑 1–2 步，做一次“Record→Start→1 步→Stop”，拿生成的 F2R 去 Rocky 试导入一次。确认 3D 视图里有流体节点/速度、Motion Frame 自动生成；若导入报错先停，记录原文再排查。

---

## 4. Rocky 2024 R2 点击流程：1-way Fluent + 六个粒级

### R1. 新建工程和导入几何

1. 打开 Rocky 2024 R2，`File → New Project...`，命名后用 **Save** 保存工程。
2. **单位先看这里：** `Options → Unit System Manager → Unit Management` → 选单位制 → **Apply**（UM L8082–8086）。不要只在 Data panel 的 Project/Units 页找。Rocky 默认 Mass Flow Rate 单位是 **t/h**（UM L8044），不是 kg/s；到 R3 填质量流量前，先看当前单位，必要时在 Unit Management 里改用 kg/s 的自定义单位制，不要把 kg/s 的数直接填到 t/h 字段。
3. 从 `Data panel → 右击 Geometries → Import Wall` 导入三维墙/面（2024 R2 的教程入口；选 CAS 时用 `Mixing_Tank_B.cas.h5`）。在 Import File Info 对话框里设 **Import Unit = m**，并 Review Geometry Limits 后再 OK。
   - 导入后保留 **槽壁、推进桨、刀片、轴** 等实际碰撞面；
   - 如导入了教程的 CAS，把仅用于 CFD 的 `interface_mr`、`interface_tank`、顶部 `opening` 面删掉（Rocky Tutorial 16），它们不是物理碰撞面；不要删实际壁面。
4. 检查 3D 窗口的朝向/位置与 Fluent 一致。

### R2. Physics、材料、粒子

1. `Physics` 页置重力，与 Fluent 同向同值（如 `-Z, 9.81 m/s²`）；选 `Physics → Gravity` 条目后在 Data Editors 填 X/Y/Z。
2. `Materials` → **Default Particles** → 新建/编辑 PTFE 材料：**Density = 1200 kg/m³**。其余 Young’s modulus、Poisson ratio、恢复系数、静/动摩擦从你的材料数据填；没有就保持默认，但报告里写成“默认值假设”，不能说是 PTFE 实测。
3. `Materials Interactions`：建 PTFE–PTFE、PTFE–壁面 交互，按实测或默认填接触参数。
4. `Data panel → Particles` → 右键 → **Create Particle**，建六个：
   - `PTFE_50mm`、`PTFE_30mm`、`PTFE_20mm`、`PTFE_10mm`、`PTFE_5mm`、`PTFE_1mm`；
   - 在每组的 Data Editors → `Particle` 选球形/等效球；`Size` 页只留一行，直径分别 **0.05、0.03、0.02、0.01、0.005、0.001 m**，Percentage = 100%；不要每个 set 里再塞全部粒径。
   - 球形基线拖曳律用 **Schiller & Naumann**（手册只推荐它给球形）；若要做非球形，需要球形度/形状数据，才改用 Haider & Levenspiel 或 Ganser。

### R3. 投料入口（Particle Inlet）

1. `Data panel → Inlets and Outlets → 右键 → Create Particle Inlet`。教程 16 用的 Entry Point 是一个圆形/几何面；用你模型内的入口面，或者 `Geometries → Create Circular Surface` 在初始水区里建一个面作入口。
2. 在 Particle Inlet 的 Data Editors 里：
   - `Entry Point` 选你建好的面；
   - 添加六行，各对应一个 Particle set；
   - 每行填 **Mass Flow Rate** 以及停止时间。**先看当前 Mass Flow Rate 的单位**：Rocky 默认是 t/h（UM L8044）；本清单物料按 kg/s 算，若界面显示 t/h，就在 Unit System Manager 改成 kg/s 再填（或准确换算）。总料量按上面的 195.6 kg per m³ 釜容 × 你的釜容；若分尺寸质量分数未知，先用每个粒级各占总固相质量 1/6 的基线；
   - 入口放在初始水区内部、避开旋转刀片，不要从刀面上直接喷射。
3. 这样做是在启动段把料“装进去”；若需要更真实的初始堆积，可先用 Rocky 做一次不耦合的装料沉降预跑，再换成耦合工况。对这份筛选交付，短时投料即可，但报告必须写明投料阶段的处理方式。

### R4. 处理前必须打开统计模块、设对时间窗

在 `Data panel → Modules` 中，在**开始处理之前**勾选：

1. **CFD Coupling Particle Statistics** → 选该条目 → 在其 Data Editors 里勾 **Drag Force**、**Pressure Gradient Force**。可选虚拟质量力、升力、流体诱导扭矩；Turbulent Dispersion 只有在 F2R 带了对应变量时才有数据可用，导出前先确认。
2. **Boundary Collision Statistics** → 选条目，勾你要的：**Frequency、Normal Impact Velocity、Tangential Impact Velocity、Intensities** 等。若后面要单次接触力/冲量，还要在 Contacts 里勾 **Collect Contacts Data**（Contacts 处理前）。
3. **Inter-particle Collision Statistics** → 勾选需要的统计项。
4. **Inter-group Collision Statistics** → 勾选；它给不同 particle group（粒级）/geometry 之间的成对碰撞统计（能量耗散等），旧版漏了。
5. 若要能量谱：勾 **Particles Energy Spectra / Contacts Energy Spectra** 并设 Start Time（等稳定后开始记录）。这些模块都是处理时才开始记录，**事后不能补**。

**时间窗怎么设（v3 修正）：**

- `Time Statistics Properties` 只对部分对象开放：individual Particle set、Eulerian Statistics、individual Geometry component、1-Way LBM、基于非 Particles 实体的其他 User Process 可以加；**主 `Particles` 实体、1-Way Fluent、Contacts 不能加**（UM L23690、L24019、L24053）。给支持的对象进入 `Data Editors → Properties`，点右上角 **Add and edit time statistics properties** → Add，设 Start Time、Stop Time、Operation（Average/Max/Min/Sum）与属性；同一类对象共享该属性（UM L23702–23736）。
- **`Particles Time Selection` 不是全局统计的时间窗开关**，它只是筛粒子/几何的 process，而且不适用于 Particle Trajectories、Cell Inspector、Eulerian Statistics（UM L28310）。旧版“所有统计先设它”已删。
- 对时间窗外的数据：Eulerian Statistics、Geometry、单 Particle set 用上面的 Time Statistics Properties；Contacts 的数据请在导出表里按时间列自行筛选 `t_start–t_end`，或单独保存分段结果，别拿 0–t 全段冒充稳态。
- `Eulerian Statistics`：由 `Data panel → User Processes → Cube/Cylinder User Process` 的右键 `Processes → Eulerian Statistics` 建（UM L28444）；在 Data Editors 的 Divisions 填 X/Y/Z 分格数（默认 10×10×10=1000 blocks，可改）；它给本地 volume fraction、number of particles、grid block volume 等（UM L28487 起），可用于 CV、云高和竖向分布。

### R5. 导入 F2R、设 1-Way、分配运动帧

1. `Data panel → CFD Coupling → Data Editors → Coupling Mode` 选 **Fluent (Fluid → Particle)**。
2. 在文件对话框选 F2R（`.f2r`），Open。瞬态 F2R 可能要几分钟到几十分钟加载。
3. 回到 `Data panel → CFD Coupling`，选新建的 **1-Way Fluent** 条目，在 Data Editors：
   - **1-Way Fluent** 页：**Start Time** 填“你希望颗粒开始受流场作用的时刻”。手册对 transient 的说明是：到 Start Time 前无流场作用；之后按录制段瞬态；录制段结束后流场保持最后时刻常数；若希望颗粒投放出去时流场已稳，可把 Start Time 设为负值来向后偏移。
   - **Interactions** 页：选中六个 Particle sets（可多选）；选 **Drag Law = Schiller & Naumann**（球形基线）；有需要再开 Lift、Virtual Mass、Fluid Induced Torque；确认 **Turbulent Dispersion** 选项（只有在 F2R 带湍流变量时才有数据）。
4. 导入带瞬态的 F2R 后，若 Fluent 用了 Moving Meshes，Rocky 会为每个运动 cell zone **自动建立 Motion Frame**。到 `Data panel → Motion Frames` 查看，用它与 Fluent 的转速（rad/s）对照；F2R 自动生成的时候旋转字段通常锁定。
5. 把运动帧分配：`Data panel → Geometries → impeller → Data Editors → Wall → Motion Frame = movingregion Motion Frame`（名字会跟你 Fluent 的 zone 名一致）；轴、刀片也选同一帧；**只给转动件分配，静止槽壁不分配**。若没有自动出现（例如 Fluent 用 expression 定义运动），按 Fluent 数值手动建，两种转速/轴必须一致。

### R6. 求解与运行

1. 设 `Solver → Time` 的 Simulation Duration 和 Time Step；至少覆盖装料、颗粒被带起、进入统计稳态的时段；输出太密会占盘，适当增大输出间隔，但不要影响碰撞统计。
2. `Solver → Start`；检查 Simulation Summary（粒子数、耦合的流体是否已读入、模块是否启用）。
3. 运行到前段装料/启动结束，再留足够的统计窗口；后处理里把投料早期和启动瞬间剔除。
4. 运行中检查：颗粒是否被流场带着走、是否有粒子在入口/刀片附近卡住、是否有速度爆点、F2R 是否在结束时刻停止。

### R7. 后处理出数

- `Data panel → Particles` → 选各 Particle set → Properties/Curves：看速度、位置、角速度、停留时间等的分布，导出 CSV。
- `Eulerian Statistics`（从 `Cube/Cylinder User Process → Processes → Eulerian Statistics` 建）→ Data Editors 设 X/Y/Z 分格数 → 得到 volume fraction（固相体积分数） / number of particles 等，用来算 CV、云高和竖向分布。默认 1000 blocks；分格尺寸和统计窗写进报告。
- `Boundary Collision Statistics` → `Geometry → Properties/Curves`：按几何（刀面/槽壁）导出 Normal/Tangential Impact Velocity、Frequency、Intensities。
- `Contacts` → Contacts Data：逐次接触的力/时间/位置；由此后处理接触力峰值、冲量、冲量向量、冲击角、每颗粒通过刀区次数。
- `Particles Energy Spectra` / `Contacts Energy Spectra`：按 Start Time 后窗口给能量谱。
- `Particle Trajectory`：取三条五条典型粒径轨迹截图。
- **统计窗（v3 修正）**：能用 `Time Statistics Properties` 的（Eulerian Statistics、Geometry、单 Particle set）就在其 Data Editors→Properties 右上角添加 Start/Stop 窗口；主 Particles/Contacts 没有这个属性，不要把 `Particles Time Selection` 当全局开关（不适用于 Trajectory、Cell Inspector、Eulerian Statistics）。对 Contacts 导出的表按时间列筛选同一窗口；不要把 0–t 全段和“稳态时”混在一起。

---

## 5. 验收门槛（我的建议）与最后提醒

1. **Fluent 守恒**：有入口/出口时净质量流量误差 <1%（封闭域应约为 0）；用 `Reports → Volume Integrals → Mass` 检查总质量不随时间漂移；Moving Mesh Courant 没有异常尖峰。
2. **统计窗口**：叶轮力矩、出口流量、监测面均值的时间曲线在连续多个整圈内无趋势；报告里写明平均窗口的起点、终点、圈数。若要报告 time-periodic，按 UG L55125 的示例给出相邻周期变化 <5%；不要当作硬判据。
3. **网格/时间步**：至少一组粗中网格或步长减半的对照，说明主要结论是否稳定；网格质量、单元数、y+ 报告写清。
4. **单向结果**：只报“暴露/冲击统计”和按粒级排序；不能写“50 mm 被切碎多少、1 mm 剩多少”。若要预测碎片 PSD，下一步是先做 PTFE 切割/冲击试验，标定 Ab-T10、Tavares 或自己的破断准则；并且球形颗粒不适用 Ab-T10 的瞬时破碎模型，需要多面体凸颗粒或合适的黏结元模型。
5. **单向适用性**：Rocky 手册把 1-Way Fluent 定位为极稀颗粒流；本装料的固相体积分数 21.74%，不能把 1-way 结果写成定量预测或设计定型依据，只能当暴露/排序筛选。局部稠密区要两向耦合必须另开算例。
6. **单相等效边界**：Fluent 端的结果都建立在“装料液相区视为等效单相水（75% 釜容）、顶部 25% 空气不参与求解、PTFE 不反馈流场”的前提上；因此不能预测自由液面、卷气、颗粒-自由液面相互作用或颗粒反馈造成的流场变化。报告 Limitations 必须写这一条。
