# Fluent 水+空气 VOF 瞬态流场 + Rocky 1-way 颗粒追踪：交付清单与操作流程

- 日期：2026-12-17（v4 原文复核：2026-12-18）
- 版本：v4（按 Ansys 2024 R2 手册复核；撤销 v3 的“单相水”改稿，恢复水+空气 VOF 主线）
- 适用版本：Ansys 2024 R2
- 文档性质：知识库问答中间文档
- 主题：PTFE 湿法捣碎／搅拌系统的 Fluent + Rocky 单向耦合仿真
- 说明：本文行号 `Lxxxx` 均指库内 `20-md/` 对应 2024 R2 原文 Markdown 的行号，不是 PDF 页码。

## 目录

- [结论](#结论)
- [多相模型：为什么保留水+空气 VOF（v4 更正）](#多相模型为什么保留水空气-vofv4-更正)
- [v3 的界面与引用勘误（本版保留）](#v3-的界面与引用勘误本版保留)
- [① 库中依据](#库中依据)
- [② 我的判断](#我的判断)
  - [1. 先把装载量折算成能输入的数](#1-先把装载量折算成能输入的数)
  - [2. 只做 Fluent（水+空气 VOF）能交什么](#2-只做-fluent水空气-vof能交什么)
  - [3. 单向 Fluent 流场 + Rocky 能交什么](#3-单向-fluent-流场--rocky-能交什么)
  - [4. Fluent 2024 R2 点击流程：水+空气 VOF、滑移网格](#4-fluent-2024-r2-点击流程水空气-vof滑移网格)
  - [5. Rocky 2024 R2 点击流程：1-way Fluent + 六个粒级](#5-rocky-2024-r2-点击流程1-way-fluent--六个粒级)
  - [6. 验收门槛（我的建议）与最后提醒](#6-验收门槛我的建议与最后提醒)

---

## 结论

**先说结论。**
你现在能形成一个可交差的“筛选包”：**Fluent 水+空气 VOF 瞬态滑移网格流场 → F2R → Rocky 1-way 颗粒统计**。
不能把它写成“PTFE 切割后粒度分布、切割效率或两向耦合预测”。按你确认的质量比 1:3、PTFE 有效密度 1.2 g/cm³、水密度 1.0 g/cm³，装料中的固相体积分数为 **21.74%**；Rocky 手册把 1-way 定位为极稀/低载荷工况。你的工况用于“看趋势、做对比、交阶段性结果”可以，定量切割必须明确标为筛选级。

以下按 **Ansys 2024 R2 英文界面**写；检索覆盖 Fluent User’s Guide、Theory Guide、Tutorial Guide，Rocky User Manual、Tutorial Guide、CFD Coupling Technical Manual，以及库内 PTFE、搅拌书籍对应读页。库中没有 Fluent Meshing 手册，也没有 PTFE 的 Rocky 破碎标定参数；这两处不编。

---

## 多相模型：为什么保留水+空气 VOF（v4 更正）

**上一版把限制读错了，先更正。** “The Volume of Fluid model is not supported by Rocky in this version.” 在 Rocky User Manual 2024 R2 的 **§2.3.8.7 Two-Way Fluent** 里（L9677），而且那一段同时要求 2-Way 的多相用 Eulerian、所有 Eulerian Parameters 清空（含 Multi-Fluid VOF，L9679），并规定多相时只能 Phase Coupled SIMPLE。**§2.3.8.6 One-Way Fluent** 没有这句禁用说明；它给 Fluent 侧的硬性要求只有 **3D、Double Precision、SIMPLE**（L9525–9533），另外明确说：若用 Fluent Moving Meshes 定义运动，运动信息会随 F2R 导入 Rocky 并自动转成 Motion Frames（L9541；L19601 同）。Rocky 的术语表 L32654 更直接：**1-Way 和 2-Way Fluent 耦合仿真中的 multiphase 都指“两个或更多 CFD 流体相 + 一个 DEM 粒子相”**；1-Way Fluent 的 Fluid 属性页也说 multiphase 时报告 mixture density（L22776）。因此 v3 的“单相水”改稿作废，v4 恢复 **水+空气 VOF、瞬态滑移网格 → F2R → Rocky 1-Way**。

**按手册选多相模型（不是按个人偏好）。** Fluent Theory Guide §14.2.2 把模型分工写得很明确：VOF 是表面追踪（surface-tracking），面向有明确相界面的不互溶液体，适用于填充、晃荡、大泡、液-gas 界面追踪，并直接写“For stratified/free-surface flows, use the VOF model.”（L22266、L22284）；Mixture 把各相当作互穿连续介质、解 mixture momentum 和相对速度，面向低载荷 particle-laden、bubbly、sedimentation、cyclone（L22270）；Eulerian 解各相各自的动量/连续性，面向 bubble columns、particle suspension、fluidized beds（L22274）。手册说分散相体积分数高于 10% 可考虑 Mixture 或 Eulerian（L22280、L22298），指的是分散相在连续相里的混合/悬浮；你的工况是“上层空气、下层水，搅拌让水面整体下凹”，是有清晰宏观相界面的自由液面，不是空气弥散在水里。**主模型选 VOF，不是 Mixture，也不是不带 VOF 的 Eulerian。** 纯 Eulerian 也可以从数学上写两相，但手册没有把它列为自由液面的默认选择，还需相间拖曳等闭合；没有理由为绕开一条只针对 2-Way 的限制而换模型。至于“欧拉 + Multi-Fluid VOF”，它本身仍是 VOF 型界面模型，文件名就带 VOF，不是“停掉 VOF”；1-Way 下没有必要改成它。

**一个必须保留的实证边界。** 手册没有给“1-Way Fluent + VOF”的专门教程或算例；1-Way 的章节只列了它对 Fluent 侧的要求，没有逐项列出已支持的多相模型。所以该路线是“手册未禁止、按 1-Way 要求可导出”的路线，不是“手册认证过 VOF + 1-Way”的路线。第一次正式长跑前必须先做 1–2 步 F2R 的 smoke test；若 F2R 读入异常，记录错误原文再停。**不能把 2-Way 的禁用句写成 1-Way 的禁令，也不能把 1-Way 写成“必须单相水”。**

**VOF 模型对话框到底点哪一个（对应库内图 26.1，已看图）：**

- `Setup → Models → Multiphase → Edit...` → **Models** 页。Model 组里 `Volume of Fluid` 是 **单选钮**（不是方形勾选框），点在它左边；`Mixture`、`Eulerian` 不选。
- `Number of Eulerian Phases = 2`；`Volume Fraction Parameters → Formulation = Explicit`；`Volume Fraction Cutoff = 1e-06`（默认、也是推荐值）；`Courant Number = 0.25` 先保留默认。
- `Interface Modeling → Type`：本工况上下水-空气宏观界面清楚，选 **Sharp**（手册 L85144：distinct interface between the phases；仅 VOF/Multi-Fluid VOF 可选）；不要选 Dispersed（L85146 用于互穿相），也不选 Sharp/Dispersed（混合/ mildly sharp 界面用，L85150–85156）。选 Sharp 后可使用 Geo-Reconstruct（L85232）。
- `Coupled Level Set + VOF` **不勾**（图26.1 默认就是未勾）；`Open Channel Flow`、`Open Channel Wave BC` **不勾**；`Implicit Body Force` 在之后打开表面张力时再勾（见 F4）。
- `Apply` → `Close`。**先选择 Volume of Fluid 再点 Apply，界面才会按 VOF 更新**；手册 L85045 提醒在多相模型对话框的页签之间切换前先 Apply。

---

## v3 的界面与引用勘误（本版保留）

以下修订来自上一轮对 2024 R2 原文的逐条复核；本版恢复 VOF 后仍保留，避免重新用回旧错。逐条依据已并入下面的 ①/②。

1. **F1 的 Scale 路径**是 `Setup → General → Mesh → Scale...`（UG L40665），不是 `Setup → General → Scale...`。
2. **F2**：`Operating Conditions...` 在 `Setup → Cell Zone Conditions → Operating Conditions...`（UG L43455；也可从 `Boundary Conditions` 进）；先在 `General` 勾 Gravity（L43463），再到 Operating Conditions 勾 `Specified Operating Density` 才能改 Operating Density。`Operating Density = 0` 是 CFD Coupling Technical Manual §7.2.1 的 1-Way 建议，不是 1-Way 的硬性规定。Reference Pressure Location 只对“没有压力边界”的连通流体区有意义（UG L51748–51764）；VOF 有顶部压力出口时不要把它当成必须调整项；若无压力边界，才把它放在上层空气区。
3. **F3**：Rocky Tutorial Guide 16 是 Eulerian 多相 2-Way 教程（k-epsilon、Scalable Wall Functions、Production Limiter、Per Phase、Phase Coupled SIMPLE）。本清单的 VOF 不勾 Per Phase（VOF 用 mixture 湍流），并选 SIMPLE；Standard + Scalable Wall Functions + Production Limiter 是起步选择，不叫“和教程同一组”。
4. **预览顺序**：初始化 → 建报告定义 → 设 Time Advancement 和 Time Step Size → 写 **initial case 和 data** → Preview Mesh Motion → **读回 initial case/data** → 再 Calculate（UG L55099、L55107、L55117）。只存 case 不存 data 不够，且每次写 data 都要同时写 case。
5. **F5 的转速字段**：Mesh Motion 里叫 `Rotational Velocity → Speed`，不是 “Rotation Speed”；单位随当前 Units，12 rad/s 在 rev/min 框里是 114.59 rev/min（UG L55023–55043）；`Rotational Velocity` 还有 Rotation-Axis Origin/Direction 和 Translational Velocity。
6. **F6 的随转壁面**：不能写“所有壁面保持默认 Stationary Wall 即可”。Check Case 要求 Moving Mesh/MRF 里的 wall zones 为 `Moving Wall → Relative to Adjacent Cell Zone`（UG L107668–107670）；逐个设随转的推进桨、刀片、轴，绝对静止槽壁才保持 Stationary Wall。
7. **F8 的报告入口**：`Solution → Reports → Definitions → New...`；质量流量是 `Flux Report → Mass Flow Rate`（不是 Surface Report），内部 zone 要 Per Zone；Moment 填 Moment Center 和 Moment Axis；Courant 在 `Volume Report → Max...` 选 `Cell Convective Courant Number` / `Moving Mesh Courant Number`。残差在 `Solution → Reports → Residuals...`。Report File/Plot 的刷新步数到 `Solution → Monitors → Report Files / Report Plots` 的 `Get Data Every` 改。
8. **F9 的停止菜单和压力梯度**：停止是 `Record one-way transient data → Stop one-way transient export`；Fluent 不把 pressure gradient 写进 case/data（CM L1890），读回旧算例后不迭代就导出会缺压力梯度和速度梯度；需先至少再做一次迭代，或算完立即导出。默认导出项是 Velocity、Pressure Gradient、Temperature、Fluid properties；Turbulence 不在其中，需要时在变量列表另选。
9. **R1 的单位与导入**：`Options → Unit System Manager → Unit Management`；Rocky 默认 Mass Flow Rate 是 **t/h**（UM L8044）；导入墙面走 `Data panel → 右击 Geometries → Import Wall`（教程 16 选 `Mixing_Tank_B.cas.h5`，Import Unit=m）。
10. **R4/R7 的统计窗口**：`Particles Time Selection` 只是筛粒子/几何的 process，不适用于 Particle Trajectories、Cell Inspector、Eulerian Statistics（UM L28310）；`Time Statistics Properties` 才给部分对象提供时间窗，且不适用于主 Particles、1-Way Fluent、Contacts（UM L23690）。另补 `Inter-group Collision Statistics`；Eulerian Statistics 默认 10×10×10 个 block，可在 Data Editors 的 Divisions 改。

---

## ① 库中依据

- **《氟树脂及其应用》§3.2（悬浮聚合与后处理）**：PTFE 制备后处理有“捣碎、洗涤、干燥”；捣碎桶为立式搅拌桶，带冷却夹套，纯水低于约 30°C；PTFE 浮于水面；专门设计的叶片高速旋转，反复切碎不规则大颗粒；文献举例平均粒径可降至约 150 μm，叶端速度可到 3000 m/min（约 50 m/s）。说明“湿法捣碎”不是凭空设定，但这段讲的是制备工艺，不是 CFD 方法。
- **Fluent Theory Guide §14.2.2（L22266–22299）**：VOF 是 surface-tracking，适合两种及以上不互溶液体、关心相界面的流动（填充、晃荡、大泡、液-气界面），并直写“For stratified/free-surface flows, use the VOF model.”（L22284）；Mixture/Eulerian 是互穿连续介质模型，分别典型用于低载荷颗粒/气泡/沉降/旋流器与颗粒悬浮/流化床（L22270、L22274）。分散相积分数 >10% 时考虑 Mixture/Eulerian（L22280、L22298）指分散体系；本工况是宏观自由液面，选 VOF。
- **Fluent User Guide 2024 R2 §26.2–26.3（VOF）**：VOF 用一套动量方程求解多相，适合有明确相界面的流动；稳态 VOF 只适用于解不依赖初始条件、各相有独立入口的情形；搅拌釜的自由液面依赖初始水位，**必须做瞬态**（L85130–85132）。显式 VOF 只能瞬态，受 Courant 稳定性限制（L85122）；Geo-Reconstruct 是最准确的通用重构格式，优先用于质量差的网格（L85255）；Patch 用于设定初始相分布。`Interface Modeling Type`：Sharp 用于 distinct interface（L85142–85144），Dispersed 用于 interpenetrating（L85148），Sharp/Dispersed 为两者混合/ mildly sharp（L85150–85156）。
- **Fluent User Guide §13.5.2（设置滑移网格）**：手册步骤为：General→Transient；Cell Zone Conditions 的流体域里勾 **Mesh Motion**，填旋转；把相邻界面的边界类型改为 **interface**；`Setup → Mesh Interfaces → New...` 建界面；`Solution → Run Calculation → Preview Mesh Motion...` 预览；保存初始 case（不同时刻的 case 里保存不同网格位置）。
- **Rocky User Manual 2024 R2 §2.3.8.6（1-Way Fluent）**：要求 Fluent Launcher 设 **3D、Double Precision**，Solution Methods 的 Pressure-Velocity Coupling 必须选 **SIMPLE**；Fluent 端从 `Rocky Export` 导出，Rocky 端在 `CFD Coupling → Coupling Mode → Fluent (Fluid → Particle)` 导入 `.f2r`。瞬态导出是 `Record one-way transient data → Start one-way transient export`，停止后 `Stop one-way transient export`。
- **Rocky CFD Coupling Technical Manual，《What are the available DEM-CFD coupling modes?》**：1-Way Fluent 适用于“粒子对流场影响可忽略的极稀流”；2-Way Fluent 的相关力法适用于颗粒小于网格胞，Semi-Resolved 适用于颗粒尺寸远大于网格胞。1-way 的 F2R 不反馈流场。
- **Rocky User Manual §2.3.8.7（2-Way Fluent）原文**：“The Volume of Fluid model is not supported by Rocky in this version.”（L9677）；同段要求多相时选 Eulerian、清空所有 Eulerian Parameters（含 Multi-Fluid VOF，L9679）、Formulation=Implicit、Eulerian 相数 = 流体相数 + 1（多一个 particle phase）、多相用 Phase Coupled SIMPLE。**这些是 2-Way 专属要求。**
- **Rocky User Manual §2.3.8.6（1-Way Fluent）**：硬性要求仅 3D、Double Precision、SIMPLE（L9525–9533）；可用 Fluent Moving Meshes 定义平移/旋转，随 F2R 导入并自动转 Motion Frames（L9541）；1-Way 没有“VOF 不支持”或“必须单相”的句子。§3.5.11.8.1（L19537）“The fluid flow data files ... can include air, water, and other fluids”；术语表 L32654 把 multiphase 定义为 1-Way/2-Way 都适用的“两个及以上 CFD 流体相 + 一个 DEM 粒子相”；1-Way 的 Fluid 属性页说 multiphase 时报告 mixture density（L22776）。**推断（不是手册明说的验收结论）：1-Way + VOF 可按 1-Way 流程走；手册没有 VOF 专门算例/验证，所以先做 1–2 步 smoke test。**
- **Rocky User Manual §2.4（Breakage Models）**：Ab-T10 的瞬时破碎模型只适用于多面体凸颗粒，不支持球形、圆滑、凹形等形状；Tavares 模型也要输入破碎参数；§3.4 的 Joint Breakage 是黏结颗粒元之间的断裂，不等于刀片切割。**没有参数标定，就不能把碎片 PSD 当预测结果。**
- **《搅拌与混合设备设计选用手册》§2.1、§2.3**（库内 wiki 页转引）：搅拌剪切速率约 10¹–10⁴ s⁻¹，只是量级；完全离底悬浮的判据是颗粒在釜底停留 **不超过 1–2 s**；还有浓度方差、悬浮百分数等统计口径。
- **《气液搅拌釜γ-CT测量、成像与模拟》§7.6.4**：CFD 与 CT 的趋势可以接近，但绝对值不可信；误差来自破裂/聚并模型、相间力不全、标准 k-ε 抹平等。这与“结果只能作筛选”的定位一致。
- **库内缺口**：没有 Fluent Meshing 手册，没有 PTFE 的 Rocky 接触/破碎参数，也没有“Rocky 刀片切割 PTFE”的验证案例。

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

每 1 m³ 釜容对应 **195.6 kg PTFE、587.0 kg 水**，合计 782.6 kg；输入 Fluent/Rocky 时用 **1200 kg/m³、1000 kg/m³、1.225 kg/m³**，不要直接填 1.2。你只给了六个粒级、没给各级质量分数；六个 Particle set 都建，先按实测筛分填；若没有实测，只能采用“六个粒级等质量”的明确假设并写进报告，不能称它为实际配比。

**Fluent VOF 初始水区的口径要写清：** 计算域是整釜的 **水+空气** 两相 VOF（主相 air、次相 water-liquid）；初始把“水+PTFE 装料”占据的 **75% 釜容** 区域 patch 为 water 体积分数 1（空气 0），顶部 25% 为空气。这是把装料区当作等效连续液相的流场基线假设，不代表真实水量。严格按三相体积守恒时，水只占 **58.7% 釜容**、PTFE 占 16.3%；两种口径不要混用写进同一张表。Fluent 里不输入固相体积分数；**不要把 75% 这个初始水位当成 21.74% 的固相体积分数**。

### 2. 只做 Fluent（水+空气 VOF）能交什么

这是一份**载体流场/自由液面基线**，不能交颗粒悬浮或切割。建议固定输出：

1. **初始水分布**：水体积分数云图，0–1 范围；水体积分数 0.5 的等值面。检查水区体积是否正好占 75% 釜容。
2. **自由液面随时间**：不同时刻的液面形状、液面高度时间曲线、涡心凹陷深度，是否发生卷气。VOF 可看大尺度液面，但小气泡/卷气只能定性。
3. **速度场**：通过轴中心面的速度云图 + 速度矢量；推进桨排出流、循环回路、死区；必要时加叶片区局部放大。
4. **剪切/湍流**：湍动能、湍流耗散率、剪切应变率/涡量云图；叶片扫掠区单独放大。
5. **叶轮水动力**：叶轮+刀片壁面的力矩随时间曲线，换算为功率；报告功率波动、统计平均和取样时间窗。
6. **质量守恒与时间步证据**：残差历史、净质量流量误差、水体积积分随时间变化、Console 的 Global Courant Number（VOF 子步）和 Moving Mesh Courant 数。
7. **可选**：被动标量示踪的混合时间、示踪剂浓度 CV；液面达到统计周期的动画。

只做水+空气时，不要输出“固相悬浮百分数”“撞刀次数”“切割粒径”，这些数不属于 VOF。

### 3. 单向 Fluent 流场 + Rocky 能交什么

**可以交：按粒级的输运/暴露统计。** 每一项都要写清定义、取样窗口和统计平均方式；单向时流场是给定输入，不受颗粒反馈。

| 目标量 | 在哪里取、怎么取 | 口径/注意事项 |
|---|---|---|
| 按粒级悬浮百分数 | Rocky 里六个 Particle set 分开；用颗粒位置与底部判定区的关系统计 | 定义必须写明“哪一部分算悬浮”，按粒级给时间平均 |
| 底部停留/离底时间 | Particle Trajectory、颗粒属性/时间统计 | 可与手册“釜底停留≤1–2 s”口径比较；底部层厚度要明示 |
| 颗粒云高度 | 颗粒位置分布、Eulerian Statistics 竖向分格 | 报时间平均、范围；不能只看某一帧 |
| 空间固相体积分数 CV | `Eulerian Statistics` 用 Cube/Cylinder 分格 | CV = 空格间的标准差/均值；用同一时间窗和同一组采样格 |
| 轨迹、停留时间 | Particle Trajectory；停留时间属性/时间统计 | 区分从投料到时刻的时间与在釜内停留时间 |
| 通过刀区频率、次数 | 用轨迹穿过自建几何截面/刀区扫掠体的方式统计 | 是“穿过刀区”，和“撞到刀面”不是一回事 |
| 撞击法向/切向速度、冲击角、接触力、冲量 | `Boundary Collision Statistics` 可给 Normal/Tangential Impact Velocity、Frequency、Intensities、Forces for FEM Analysis；单次接触力/冲量再从 `Contacts` 数据算 | 冲击角需由法向、切向速度后处理；Boundary Collision Statistics 不是逐次冲击角表 |
| 接触能量谱/碰撞能量谱 | `Particles Energy Spectra`、`Contacts Energy Spectra` 或从 Contacts 的碰撞能量后处理 | 先有能量阈值才可谈破碎/切割倾向 |
| 颗粒—颗粒、颗粒—壁碰撞 | `Inter-particle Collision Statistics`、`Boundary Collision Statistics`；到 Contacts 取接触对数据 | 统计模块必须处理前启用，事后补不回来 |
| 颗粒对叶轮/壁面的扭矩 | 用 Contacts 力对轴取矩、按几何分区汇总 | 这是颗粒对壁面的力，不是 Fluent 叶轮水动力矩 |
| 液相对颗粒的力 | `CFD Coupling Particle Statistics` 开关下的 Drag、Pressure Gradient 等统计 | 拖曳力是单向流场给的，不是双向反馈 |

#### 最低交差包

- **报告正文**：目的与边界、假设、几何/网格、数值设置、结果图，加一句“本结果为一向耦合筛选，颗粒未反馈流场；未标定破碎模型，不预报 PSD”。
- **Fluent 文件**：case/data、报告定义导出的 CSV、收敛与守恒证据、6 类流场图。
- **Rocky 文件**：工程与结果、F2R 导出设置、六个粒级的表（悬浮百分数、底部停留、云高、CV、轨迹、撞刀/接触统计），以及这些统计的时间窗。
- **不能交**：切割后粒度分布、切割效率、颗粒对叶轮功率的影响、固体对自由液面的影响、两向耦合结果、优越性判断。

---

## 4. Fluent 2024 R2 点击流程：水+空气 VOF、滑移网格

**从你已经有的网格开始。** 这个网格必须已经分出：包围推进桨和刀片的**旋转流体域**，以及外部静止流体域；两侧有一对重合/非共形界面。库中没有 Fluent Meshing 手册，如果只有 CAD 还没有这样的网格，这里无法负责任地编 Meshing 的逐按钮步骤；这一步要在 Meshing 里做完，下面从 `.msh` 开始。

### F1. 启动、读网格

1. Fluent Launcher：**Dimension = 3D**，**Solver Options = Double Precision**，设置 Solver Processes，点 **Start**。这也是 1-Way Fluent 手册的硬性要求之一。
2. 点 `File → Read → Mesh...`，选 `.msh` / `.msh.h5`，点 OK。
3. `Mesh → Check`。看 Console 的网格检查与体积范围；确认单位是 m；再 `Setup → General → Mesh → Scale...`（UG L40665）只在确实需要时放大缩小。
4. 上方菜单确认出现 **Rocky Export**（安装 Rocky 时勾选了 Ansys Fluent Coupling Support 才会有；没有就先装这个组件，可参考 Rocky User Manual p.803 的 Install Ansys Coupling Components）。

### F2. General、重力、参考压力

1. `Setup → General`：Solver 选 **Pressure-Based**，Time 选 **Transient**，Velocity Formulation 选 **Absolute**。
2. 在 `General` 任务页的 Gravity 区域勾 **Gravity**（UG L43463）；重力分量按你的轴：若釜轴为 Z、竖直向上，就设 `X=0, Y=0, Z=-9.81 m/s²`。
3. 点 `Setup → Cell Zone Conditions → Operating Conditions...`（UG L43455；也可从 `Setup → Boundary Conditions → Operating Conditions...` 进入）。
   - 先勾 **Specified Operating Density**，才能改 **Operating Density**；填 **0 kg/m³**。这是 CFD Coupling Technical Manual §7.2.1（L1870）给 1-Way 的建议，不是 Fluent 的硬性规定。
   - **Reference Pressure Location** 只对“没有压力边界”的连通流体区组才有实际作用（UG L51748–L51764）。如果顶部是压力出口，保持默认 (0,0,0) 即可；只有模型没有压力边界时，才把该点放到上层空气区的某个位置。手册没有把“必须放空气区”写成 1-Way 要求，老版写成硬性建议是不准确的。
   - Reference Pressure 默认 101325 Pa 即可；CM L1878 说流场稳定时也可设 0 Pa，但不是必须。点 OK。

### F3. 湍流模型

1. `Setup → Models → Viscous → Edit...`。
2. 选 **k-epsilon (2 eqn)** → **Standard**；Near-Wall Treatment 选 **Scalable Wall Functions**；勾 **Production Limiter**。
3. 若出现 `Per Phase`，VOF 不要勾（多相 VOF 用 mixture 湍流）。点 OK。
4. 其余 Energy、Radiation 等保持关闭。

说明：Rocky Tutorial Guide 16 是 Eulerian 多相 2-Way 教程，它写的是 k-epsilon (2 eqn)、Scalable Wall Functions、Production Limiter、**Per Phase**、Phase Coupled SIMPLE，它并没有指定 Standard。本清单的 Standard + Scalable Wall Functions + Production Limiter 是 VOF 的 mixture 湍流模型起步工程选择，不是“和教程同一组设置”。

### F4. VOF、两相、表面张力（按库内图 26.1 / 26.38 点）

1. `Setup → Materials → Fluid → Create/Edit...` → **Fluent Database...** → 选 **water-liquid** → **Copy...** → Close；把副本 Density 改 **1000 kg/m³**（你给的 1.0 g/cm³），Viscosity 改 **0.001003 Pa·s**（20°C 水）→ **Change/Create** → Close。空气保留 Fluent 默认的 **1.225 kg/m³、1.7894×10⁻⁵ Pa·s**。这一步只建水、空气的物性；PTFE 在 Rocky 的 DEM 相里，不要在 Fluent 里另建一个固体相。
2. `Setup → Models → Multiphase → Edit...` → **Models** 页（对应图 26.1）：
   - `Number of Eulerian Phases` 设为 **2**；
   - 在 Model 组里点选 **Volume of Fluid** 这个**单选钮**（不是复选框；不要选 Mixture/Eulerian）；
   - `Volume Fraction Parameters`：**Formulation = Explicit**；**Volume Fraction Cutoff = 1e-06**（默认/推荐）；**Courant Number = 0.25** 先保留默认；
   - `Interface Modeling → Type` 选 **Sharp**（不要选 Sharp/Dispersed 或 Dispersed；L85142–85156）；
   - `Coupled Level Set + VOF`、`Open Channel Flow`、`Open Channel Wave BC` 都不勾；
   - `Body Force Formulation` 勾 **Implicit Body Force**（静水压 + 表面张力下推荐，L87603）；
   - 点 **Apply**，**不要关对话框**（手册 L85045：切换多相页签前先 Apply）。
3. 切到 **Phases** 页（对应图 26.10）：通常已有 `phase-1`、`phase-2`。选 `phase-1`，右侧 `Phase Setup → Name` 写 **air**，`Phase Material` 下拉选 **air**，点 Apply；选 `phase-2`，`Name` 写 **water-liquid**，`Phase Material` 选 **water-liquid**，点 Apply。列表应显示 `air - Primary Phase` 和 `water-liquid - Secondary Phase`。若只有一个相，在左下点 **Add Phase** 再加一个再设。主/次顺序手册（L87502–87506）说可以任意，把之后要 patch 的水设为 Secondary 最方便；这里空气是不可压的，选 air 为主相即可。
4. 切到 **Phase Interaction** 页 → 下方子页签 **Forces**（对应图 26.38）。先在左下 `Global Options` 组框勾 **Surface Tension Force Modeling**，Model 单选 **Continuum Surface Force**；**不勾** `Wall Adhesion`、`Jump Adhesion`（没有实测接触角）。在左侧 `Phase Pairs` 列表选两相那一对（界面显示 `air water`，取决于你的相名）；在右侧 `Surface Tension Coefficient (n/m)` 下拉选 **constant**，填 **0.072**（20°C 水；按你实际温度可用 0.0728 等，写进假设）。点 **Apply**。
5. 建议：回 **Models** 页点 **Expert Options...**，勾 **Solve VOF Every Iteration**（UG L87785–87793：滑移网格用该选项更准确、计算更贵；默认每时间步解一次）。Apply/Close。
6. 此时多相模型应保持 **Volume of Fluid**；不要改选 Eulerian 或 Mixture。VOF 只管水-空气自由液面，PTFE 颗粒由 Rocky 的 1-way DEM 处理。

### F5. 滑移网格（sliding mesh，不是 MRF）

按 `Fluent User Guide §13.5.2`；但 **Preview 不在这一步做**。先完成 F6 初始化和 F7 的报告/时步/保存初始文件，再到 F8 做 Preview、读回初始文件、试算；不要照旧版“先预览后存”。

1. General 里已经是 **Transient**。
2. `Setup → Cell Zone Conditions` → 选旋转流体域（包住推进桨和刀片的那个 zone）→ `Edit...`。
3. 在 **Mesh Motion** 页勾 **Mesh Motion**；填 **Rotational Velocity** 组：
   - **Speed**：按你屏幕上的单位填。教程 16 的 `12 rad/s` 只是例值；若单位显示 `[rev/min]`，12 rad/s 对应 **114.59 rev/min**；不要同时又在别处乘一次 2π。
   - **Rotation-Axis Origin**：X/Y/Z 填实际旋转轴上一点；
   - **Rotation-Axis Direction**：X/Y/Z 填旋转轴方向矢量（教程 16 用 `0, -1, 0`，换成你的实际轴）；
   - `Relative Specification` 保持 **absolute**（旋转域相对惯性系转）；
   - **Translational Velocity** 若只旋转就三个分量填 **0**；
   - 确认勾的是 **Mesh Motion**，不是 Frame Motion；点 OK。
4. `Setup → Boundary Conditions`：选滑移界面两侧的 zone → Edit → 把 Type 改成 **interface**；不要改其他真实壁面。
5. `Setup → Mesh Interfaces → New...`：起名如 `rotor_interface`；Interface Zone 1 选一侧，Interface Zone 2 选另一侧。`Periodic Repeats`、`Coupled Wall` 只有几何/周期条件确实适用才勾；普通的非共形滑移界面先保留默认（`Matching` 也只在两侧节点分布一致时试）。点 Create/OK。
6. 转向是否正确留给 F8 的 Preview 验证；反了就把 `Rotation-Axis Direction` 的符号反过来。若你的网格只有一个流体域、没有旋转域和 interface：不能直接做滑移网格，得先在 Meshing 里切出旋转域并重划；MRF 只是冻结转子位置，不能当本流程的瞬态结果。

### F6. 边界条件

1. **顶部**按你已经画好的模型设：
   - 若顶部是向空气敞开的压力出口：`Setup → Boundary Conditions → [顶部出口] → Edit...`；**Gauge Pressure = 0 Pa**；在 **Multiphase** 页把 **Air Backflow Volume Fraction = 1**（water-liquid 回流为 0）；Turbulence 页的回流量用合理小值即可。Rocky 教程 16 的顶部出口（p.756 图）就标了 `Air backflow volume fraction = 1.0`（它用 Eulerian 多相，我们这里是 VOF，所用的回流量相分数界面属于 VOF 的 Multiphase 页）。
   - 若顶部在模型里是封闭壁面：保持 wall，不要硬造一个压力出口。
2. **随旋转域转的壁面**（推进桨、刀片、轴等）逐个设：`Setup → Boundary Conditions → [壁面] → Edit... → Momentum` → `Wall Motion` 选 **Moving Wall** → `Motion` 选 **Relative to Adjacent Cell Zone** → 相对 Speed = **0** → `Shear Condition` 保持 **No Slip**。相对速度 0 就是与相邻旋转网格无相对滑动，绝对切向速度来自网格运动；**不要在这里再填 12 rad/s**。真正的绝对静止壁（槽壁等）保持 **Stationary Wall**（或按 Check Case 要求设为相对相邻网格 0 的 Moving Wall）。
   - 设定完后 `Solution → Run Calculation → Check Case...` 看有没有 wall motion warning；UG L107668–107670 的 Check Case 文要求 Moving Mesh/MRF 区中的 wall 为 Moving Wall 且 Motion = Relative to Adjacent Cell Zone。若 warning 要求，就回来把对应壁面设成移动墙相对相邻网格（相对速度 0）。
   - 不要把非回转面壁（普通叶片）设成 `Moving Wall → Absolute/Rotational` 的非零角速度：UG L45757 说 rotational 的切向速度只在 surface of revolution 上精确；这里的旋转由 moving mesh 完成，壁面相对 0 正好避开。
3. 若模型有入口/出口，按实际工艺填速度/质量流量或压力；**VOF 需在各边界 Multiphase 页填相体积分数**（若有入口），没有工艺入口就不要硬加。
4. 确认 F5 的 mesh interface 已生效；不要把 interface 留成普通 wall。

### F7. 求解设置、初始化、标出水区

1. `Solution → Methods`：
   - Pressure-Velocity Coupling：**SIMPLE**（1-Way Fluent 手册硬性要求；不要选 Phase Coupled SIMPLE）；
   - Gradient：**Least Squares Cell Based**；
   - Pressure：**PRESTO!**（有重力/表面张力的 VOF 强旋流起步优先；不是 1-Way 的硬性要求）；
   - Momentum、Turbulent Kinetic Energy、Turbulent Dissipation Rate：**Second Order Upwind**；
   - Volume Fraction：**Geo-Reconstruct**（对应 Sharp + Explicit）；
   - Transient Formulation：**First Order Implicit** 起步（稳定后可改高阶做对比）。
   - 除 SIMPLE 外，这些都是起步选择，不是 1-Way 硬性要求。
2. `Solution → Controls`：第一轮先不动欠松弛，靠减小时间步保持稳定。
3. `Solution → Initialization → Standard Initialization`：速度（三方向）设 0，点 **Initialize**。VOF 初始化会把主相 **air=1** 铺满全釜；确认 Console 完成初始化。
4. `Solution → Cell Registers → New → Region...`（UG L77296）：
   - `Name`：**water_init**；`Options`：**Inside**；
   - `Shapes` 选 **Quad**（矩形）、**Circle** 或 **Cylinder**；按模型坐标填 X/Y/Z 范围或圆心/半径；勾 `Display Options` 可在窗口里看区域；
   - 目标：该 Region 的体积 = **釜总容积的 75%**（等效液相口径；严格水量口径是 58.7%）。
   - 点 `Save/Display` → `Save` → `Close`。
5. 体积校验：F8 第 1 步会建 `Volume Report → Volume Integral`；对 `water-liquid` 的 Volume Fraction 积分，值应 ≈ **0.75×V_T**。若差得多，回来改 Region 的坐标/形状（Inside/Outside、Quad/Circle/Cylinder 微调）；不要只信“按高度 75%”。一个形状盖不住釜形时，可建多个 Region 逐个算体积并分别 patch。**不要**在未确认体积前就长跑。
6. `Solution → Initialization → Patch...`（UG L86530–86572；库内图 26.30–26.32）：
   - `Reference Frame`：Relative to Cell Zone；`Phase`：**water-liquid**；`Variable`：**Volume Fraction**；`Value`：**1**；
   - `Zones to Patch` 选流体 cell zone；`Registers to Patch` 选 **water_init**；
   - 保留 `Patch Reconstructed Interface` 和 `Volumetric Smoothing` 的默认勾选；点 **Patch** → Close。
7. 验证：`Results → Graphics → Contours`，选 `Phase → water-liquid → Volume Fraction`，0–1 显示；再建 `water-liquid Volume Fraction = 0.5` 的 Iso-Surface，确认下部为水、上部为空气，界面初始位置与 75% 体积相符。

### F8. 报告、时步、保存初始、Preview、试算

**顺序（UG §13.5.3，L55107 / L55099）：** F7 已初始化 → 建报告定义 → 设 Time Advancement 和 Time Step Size → `File → Write → Case & Data...` 写初始文件 → `Preview Mesh Motion` → `File → Read → Case & Data...` 读回初始文件 → 再 Calculate。Preview 会改网格位置，不能“预览完直接跑”。

1. `Solution → Reports → Definitions → New...`（2024 R2 树中也显示为 Report Definitions）：
   - **Volume Report → Volume Integral**：Field Variable 选 `Phases → water-liquid → Volume Fraction`，Cell Zones 选全部流体域，勾 Report File；值应 ≈ **0.75×V_T**，用来做水体积守恒/初始水位检查。
   - **Force Report → Moment**：选推进桨/刀片的壁面 zone；Moment Center (X,Y,Z) 和 Moment Axis (X,Y,Z) 都填；Report Output Type 选原始 **Moment**（不是系数）。这是叶轮水动力矩曲线。
   - **Flux Report → Mass Flow Rate**：若有入口/出口，用它做质量平衡（不是 Surface Report → Mass Flow Rate；Flux Report 只能选边界，UG L117080；选 interior 时勾 Per Zone，否则为 0，L117072）。封闭体系另建 **Volume Report → Volume Integral** 对 **Density** 积分得总质量，检查不漂移。
   - **Volume Report → Max... → Field Variable**：建一个选 `Cell Convective Courant Number`，另一个选 `Moving Mesh Courant Number`；Cell Zones 选全部流体域。不要找不存在的“Courant Number”总名。
   - 创建时勾 **Report File** 和 **Report Plot**；建好后到 `Solution → Monitors → Report Files` 或 `Report Plots` → Edit → **Get Data Every** 设为 1 个时间步（Report Definition 对话框里没有 Frequency 可填）。
2. `Solution → Reports → Residuals...`（不是 Monitors → Residual）：确认每个方程都监控；残差目标先放到 1e-4 量级。
3. `Solution → Run Calculation`：
   - `Time Advancement` 的 Type = **Fixed**，Method = **User-Specified**（不是就切过去）；
   - `Number of Time Steps` 先填 10，`Max Iterations/Time Step` 先填 20（后者是上限，不一定要跑满）；
   - **Time Step Size 的起步**：每步转 1°–2°（转一圈需 180–360 步）。这是工程建议，不是手册硬阈值；例：12 rad/s 时 1°≈1.45×10⁻³ s、2°≈2.91×10⁻³ s。先试 10 步；
   - **VOF 的 Courant 怎么理解（v4 更正）**：Multiphase 对话框里的 `Courant Number = 0.25` 是“自由液面附近允许的最大 Courant”，Fluent 用它**自动细分 VOF 子时间步**（UG L87749–87751）；全局 Time Step Size 不必取到界面 Courant≤0.25。若全局步较大，Console 会打印 `Global Courant Number [Explicit VOF Criteria] = C·Δt_global/Δt_sub`（L87779–87783），代表用了多少子步。仍以“每步转 1°–2°”起步，监视 Global Courant、残差、界面；过大就减半步长；若开了 Solve VOF Every Iteration，计算会更贵但滑移网格更准（L87791–87793）。
   - 点 **Calculate**，看每步残差、力矩/水体积、Courant；闪退就查 interface、时间步、Mesh Motion/壁面设置。
4. **先保存初始状态**：`File → Write → Case & Data...` 存为 `case_initial.cas.h5` 和 `case_initial.dat.h5`。必须在 Preview 之前；按 UG L55117 每次写 data 要同时写 case。
5. `Solution → Run Calculation → Preview Mesh Motion...`：给少量步数（如 1 步，用你的 Time Step Size）→ Preview。看桨和刀片转向、水-空气界面是否正常；预览后网格位置已被改。
6. **读回初始文件**：`File → Read → Case & Data...`，选 `case_initial.cas.h5` 和 `case_initial.dat.h5`。不要拿预览后的网格状态直接算。
7. 回到 `Run Calculation`，`Number of Time Steps = 10`，点 **Calculate**；看每步残差、力矩/水体积、Courant。之后续算到稳定。
8. **统计窗口**：用叶轮力矩、水体积积分、出口流量/液面高度等曲线在连续多个整圈内无趋势作为判据（建议至少 3–5 圈，写进报告）。UG 的 time-periodic 示例是相邻周期变化 <5%，二阶时变步长单次变化不要超过 20%、最后几个周期不要改步长（L55125–55139）；这些是示例/建议，不是本几何的精度证明。把启动瞬态段排除在统计窗口外。
9. **网格/时间步敏感性**：至少做一组粗网格/细网格或整步长/半步长对比，报告主要结论差值；没有这一页，只交一张漂亮云图不合格。
10. 若要交时均场：按 UG §13.5.4，在流场达到 time-periodic 后才启用 `Run Calculation → Data Sampling for Time Statistics`，至少再跑一个完整周期；UG L105640 明确说 moving cell zone（滑移网格内部）的 time statistics 没有意义，不要对旋转区内部用时均评判。F2R 的逐时导出不需要开这个开关。

### F9. 导出 F2R、保存

1. 流场达到统计稳定并决定开始记录时，停止 Fluent 计算（`Run Calculation` 面板的 **Stop**）。
2. `Rocky Export → Configure one-way export`：`Select Directory to Export` 选空目录；`Select Variables to Export` 检查；默认 **Velocity、Pressure Gradient、Temperature、Fluid properties** 总是导出，不要删。需要时追加 **Static Pressure**；**Turbulence 不在默认四项里**，要开 Rocky 的 Turbulent Dispersion 就得在变量列表里另行选上并确认 F2R 里真的带着，否则不要声称开了色散。
   - **pressure gradient 陷阱（CM L1890）**：Fluent 不把 pressure gradient 写进 case/data。读入旧算例后没有再做迭代就导出，会缺压力梯度和速度梯度；要么导出前至少再做一次迭代，要么算完立即导出。按 F8 流程回读初始文件后已经 Calculate，正式跑没有缺口；重启续算后要留意。
3. `Rocky Export → Set Output Frequency` → **F2R Time Step Multiplier = 1**（初算）；以后文件太大再加倍，但不能大到丢失叶片通过周期。
4. `Rocky Export → Record one-way transient data → Start one-way transient export`。
5. 回到 `Run Calculation → Calculate` 继续跑；记录你想要的一个完整时间窗（至少覆盖数个叶片通过周期，若可能多转几圈）。
6. 停算 → `Record one-way transient data → Stop one-way transient export`（不是 `Rocky Export → Stop...`）→ 确认；到导出目录看 `.f2r` 和相关文件是否生成。
7. 停后保存此刻状态：`File → Write → Case & Data...`（网格位置在 case 中；按 UG L55117，存 data 时必须同时存 case）。
8. **Smoke test：** 在正式长跑前，复制一个 case，只跑 1–2 步，做一次“Record→Start→1 步→Stop”，拿生成的 F2R 去 Rocky 试导入一次。因为 1-way + VOF 没有官方专项说明，这一步必须先做；若导入报错、3D 视图里没有流体节点/速度、Motion Frame 不生成，先停，把错误原文记录下来，不要继续烧算力。还要看一眼 F2R/流体节点里的 `air`、`water-liquid` 两相体积分数和速度是否有值（不是只看文件大小）。

---

## 5. Rocky 2024 R2 点击流程：1-way Fluent + 六个粒级

### R1. 新建工程和导入几何

1. 打开 Rocky 2024 R2，`File → New Project...`，命名后用 **Save** 保存工程。
2. **单位先看这里：** `Options → Unit System Manager → Unit Management` → 选单位制 → **Apply**（UM L8082–8086）。不要只在 Data panel 的 Project/Units 页找。Rocky 默认 Mass Flow Rate 单位是 **t/h**（UM L8044），不是 kg/s；到 R3 填质量流量前，先看当前单位，必要时在 Unit Management 里改用 kg/s 的自定义单位制，不要把 kg/s 的数直接填到 t/h 字段。
3. 从 `Data panel → 右击 Geometries → Import Wall` 导入三维墙/面（2024 R2 的教程入口；选 CAS 时用 `Mixing_Tank_B.cas.h5`）。在 Import File Info 对话框里设 **Import Unit = m**，并 Review Geometry Limits 后再 OK。
   - 导入后保留 **槽壁、推进桨、刀片、轴** 等实际碰撞面；
   - 如导入了 CAS，把仅用于 CFD 的 `interface` 面和顶部 `opening` 面删掉，它们不是物理碰撞面；不要删实际壁面。
4. 检查 3D 窗口的朝向/位置与 Fluent 一致。

### R2. Physics、材料、粒子

1. `Physics` 页置重力，与 Fluent 同向同值（如 `-Z, 9.81 m/s²`）。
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

1. **CFD Coupling Particle Statistics** → 选该条目 → 在其 Data Editors 里勾 **Drag Force**、**Pressure Gradient Force**。可选虚拟质量力、升力、流体诱导扭矩；多相 VOF 下 Turbulent Dispersion 只有在 F2R 能带湍流变量时才起作用。
2. **Boundary Collision Statistics** → 选条目，勾你要的：**Frequency、Normal Impact Velocity、Tangential Impact Velocity、Intensities** 等。若后面要单次接触力/冲量，还要在 Contacts 里勾 **Collect Contacts Data**。
3. **Inter-particle Collision Statistics** → 勾选需要的统计项。
4. **Inter-group Collision Statistics** → 勾选；它给不同 particle group（粒级）/geometry 之间的成对碰撞统计（能量耗散等）。
5. 若要能量谱：勾 **Particles Energy Spectra / Contacts Energy Spectra** 并设 Start Time（等稳定后开始记录）。这些模块都是处理时才开始记录，**事后不能补**。

**时间窗怎么设（v4 沿用 v3 修正）：**

- `Time Statistics Properties` 只对部分对象开放：individual Particle set、Eulerian Statistics、individual Geometry component、1-Way LBM、基于非 Particles 实体的其他 User Process 可以加；**主 `Particles` 实体、1-Way Fluent、Contacts 不能加**（UM L23690、L24019、L24053）。给支持的对象进入 `Data Editors → Properties`，点右上角 **Add and edit time statistics properties** → Add，设 Start Time、Stop Time、Operation（Average/Max/Min/Sum）与属性；同一类对象共享该属性（UM L23702–23736）。
- **`Particles Time Selection` 不是全局统计的时间窗开关**，它只是筛粒子/几何的 process，而且不适用于 Particle Trajectories、Cell Inspector、Eulerian Statistics（UM L28310）。
- 对时间窗外的数据：Eulerian Statistics、Geometry、单 Particle set 用上面的 Time Statistics Properties；Contacts 的数据请在导出表里按时间列自行筛选 `t_start–t_end`，或单独保存分段结果，别拿 0–t 全段冒充稳态。
- `Eulerian Statistics`：由 `Data panel → User Processes → Cube/Cylinder User Process` 的右键 `Processes → Eulerian Statistics` 建（UM L28444）；在 Data Editors 的 Divisions 填 X/Y/Z 分格数（默认 10×10×10=1000 blocks，可改）；它给本地 volume fraction、number of particles、grid block volume 等（UM L28487 起），可用于 CV、云高和竖向分布。

### R5. 导入 F2R、设 1-Way、分配运动帧

1. `Data panel → CFD Coupling → Data Editors → Coupling Mode` 选 **Fluent (Fluid → Particle)**。
2. 在文件对话框选 F2R（`.f2r`），Open。瞬态 F2R 可能要几分钟到几十分钟加载。
3. 回到 `Data panel → CFD Coupling`，选新建的 **1-Way Fluent** 条目，在 Data Editors：
   - **1-Way Fluent** 页：**Start Time** 填“你希望颗粒开始受流场作用的时刻”。手册对 transient 的说明是：到 Start Time 前无流场作用；之后按录制段瞬态；录制段结束后流场保持最后时刻常数；若希望颗粒投放出去时流场已稳，可把 Start Time 设为负值来向后偏移。
   - **Interactions** 页：选中六个 Particle sets（可多选）；选 **Drag Law = Schiller & Naumann**（球形基线）；有需要再开 Lift、Virtual Mass、Fluid Induced Torque；确认 **Turbulent Dispersion** 选项。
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
- **统计窗（v4 沿用 v3 修正）**：能用 `Time Statistics Properties` 的（Eulerian Statistics、Geometry、单 Particle set）就在其 Data Editors→Properties 右上角添加 Start/Stop 窗口；主 Particles/Contacts 没有这个属性，不要把 `Particles Time Selection` 当全局开关（不适用于 Trajectory、Cell Inspector、Eulerian Statistics）。对 Contacts 导出的表按时间列筛选同一窗口；不要把 0–t 全段和“稳态时”混在一起。

---

## 6. 验收门槛（我的建议）与最后提醒

1. **Fluent 守恒**：有入口/出口时净质量流量误差 <1%（封闭域应约为 0）；Volume Report → Volume Integral 对 **water-liquid 的 Volume Fraction** 积分应保持在 **0.75×V_T** 附近不漂移（若你的水体积口径不同，按下一条写清）；再用 Density 的 Volume Integral 查总质量。Multiphase 对话框里 Interface Courant Number=0.25 是 VOF 子步上限，不是全局时间步上限：报告 Console 的 Global Courant Number、残差和 Moving Mesh Courant，确认没有异常尖峰。
2. **统计窗口**：叶轮力矩、出口流量、水体积/液面高度的时间曲线在连续多个整圈内无趋势；报告里写明平均窗口的起点、终点、圈数。若要报告 time-periodic，按 UG L55125 的示例给出相邻周期变化 <5%；那是示例不是本几何的硬判据。滑移区内部的 time statistics 无意义（UG L105640）；采样须至少一个完整周期且流场已周期性。
3. **网格/时间步**：至少一组粗中网格或步长减半的对照，说明主要结论是否稳定；网格质量、单元数、y+ 报告写清。VOF 界面的网格分辨率和时间子步也要写。
4. **单向结果**：只报“暴露/冲击统计”和按粒级排序；不能写“50 mm 被切碎多少、1 mm 剩多少”。若要预测碎片 PSD，下一步是先做 PTFE 切割/冲击试验，标定 Ab-T10、Tavares 或自己的破断准则；并且球形颗粒不适用 Ab-T10 的瞬时破碎模型，需要多面体凸颗粒或合适的黏结元模型。
5. **单向适用性**：Rocky 手册把 1-Way Fluent 定位为极稀颗粒流；本装料的固相体积分数 21.74%，不能把 1-way 结果写成定量预测或设计定型依据，只能当暴露/排序筛选。局部稠密区要两向耦合必须另开算例。
6. **水+空气 VOF 的模型边界**：本流程保留水和空气，用 VOF 捕捉自由液面；PTFE 颗粒由 Rocky 单向跟踪，**不反馈流场**，所以不能预测颗粒反馈造成的流态改变。VOF 的界面捕捉精度受网格尺寸、表面张力、时间步影响；具体 `Contours`、Iso-Surface、界面高度和卷气结果要在报告 Limitations 里说明其网格依赖。
7. **VOF→1-way 的兼容性边界**：`Fluent VOF → 1-Way F2R → Rocky` 是“按手册允许的多相流体描述与 1-way 流程组合走通的方案”，不是手册认证的 VOF 1-way 案例；**2-Way Fluent 里 VOF 被明确禁止**，不要复制到两向案例。必须先做 F9 的 1–2 步 smoke test（导入 F2R，检查有没有 air/water-liquid 两相体积分数与速度、Motion Frame 是否能生成）再长跑，并在报告 Limitations 里写明这一条。
