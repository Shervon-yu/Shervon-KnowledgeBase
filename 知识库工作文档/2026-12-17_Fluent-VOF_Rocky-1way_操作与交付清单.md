# Fluent VOF 流场 + Rocky 1-way 颗粒追踪：交付清单与操作流程

- 日期：2026-12-17
- 适用版本：Ansys 2024 R2
- 文档性质：知识库问答中间文档
- 主题：PTFE 湿法捣碎／搅拌系统的 Fluent + Rocky 单向耦合仿真

## 目录

- [结论](#结论)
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
你现在能形成一个可交差的“筛选包”：**Fluent 水+空气 VOF 瞬态流场 + 单相 F2R → Rocky 1-way 颗粒统计**。
不能把它写成“PTFE 切割后粒度分布、切割效率或两向耦合预测”。按你确认的质量比 1:3、PTFE 有效密度 1.2 g/cm³、水密度 1.0 g/cm³，装料中的固相体积分数为 **21.74%**；Rocky 手册把 1-way 定位为极稀/低载荷工况。你的工况用于“看趋势、做对比、交阶段性结果”可以，定量切割必须明确标为筛选级。

以下按 **Ansys 2024 R2 英文界面**写；检索覆盖 Fluent User’s Guide、Theory Guide、Tutorial Guide，Rocky User Manual、Tutorial Guide、CFD Coupling Technical Manual，以及库内 PTFE、搅拌书籍对应读页。库中没有 Fluent Meshing 手册，也没有 PTFE 的 Rocky 破碎标定参数；这两处不编。

---

## ① 库中依据

- **《氟树脂及其应用》§3.2（悬浮聚合与后处理）**：PTFE 制备后处理有“捣碎、洗涤、干燥”；捣碎桶为立式搅拌桶，带冷却夹套，纯水低于约 30°C；PTFE 浮于水面；专门设计的叶片高速旋转，反复切碎不规则大颗粒；文献举例平均粒径可降至约 150 μm，叶端速度可到 3000 m/min（约 50 m/s）。说明“湿法捣碎”不是凭空设定，但这段讲的是制备工艺，不是 CFD 方法。
- **Fluent User Guide 2024 R2 §26.2–26.3（VOF）**：VOF 用一套动量方程求解多相，适合有明确相界面的流动；稳态 VOF 只适用于解不依赖初始条件、各相有独立入口的情形；搅拌釜的自由液面依赖初始水位，**必须做瞬态**。显式 VOF 只能瞬态，Geo-Reconstruct 是最准确的通用重构格式；Patch 用于设定初始相分布。
- **Fluent User Guide §13.5.2（设置滑移网格）**：手册步骤为：General→Transient；Cell Zone Conditions 的流体域里勾 **Mesh Motion**，填旋转；把相邻界面的边界类型改为 **interface**；`Setup → Mesh Interfaces → New...` 建界面；`Solution → Run Calculation → Preview Mesh Motion...` 预览；保存初始 case（不同时刻的 case 里保存不同网格位置）。
- **Rocky User Manual 2024 R2 §2.3.8.6（1-Way Fluent）**：要求 Fluent Launcher 设 **3D、Double Precision**，Solution Methods 的 Pressure-Velocity Coupling 必须选 **SIMPLE**；Fluent 端从 `Rocky Export` 导出，Rocky 端在 `CFD Coupling → Coupling Mode → Fluent (Fluid → Particle)` 导入 `.f2r`。瞬态导出是 `Record one-way transient data → Start one-way transient export`，停止后 `Stop one-way transient export`。
- **Rocky CFD Coupling Technical Manual，《What are the available DEM-CFD coupling modes?》**：1-Way Fluent 适用于“粒子对流场影响可忽略的极稀流”；2-Way Fluent 的相关力法适用于颗粒小于网格胞，Semi-Resolved 适用于颗粒尺寸远大于网格胞。1-way 的 F2R 不反馈流场。
- **Rocky User Manual（2-Way Fluent 设置）原文**：“The Volume of Fluid model is not supported by Rocky in this version.” 另外明确 2-Way Fluent 与 Multi-Fluid VOF 不兼容。**1-way 章节没有这句禁用说明，但也没有 VOF 的专项支持/验证说明**：可试，不应把它当官方已验证链路。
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

**Fluent VOF 初始水区的口径要写清：** 下面推荐把“水+PTFE 装料”当成等效连续液相，初始水区体积取 **75% 釜容**。这是便于做流场基线的等效假设，不代表真实水量。严格按三相体积守恒时，水只占 **58.7% 釜容**、PTFE 占 16.3%；两种口径不要混用写进同一张表。

### 2. 只做 Fluent（水+空气 VOF）能交什么

这是一份**载体流场/自由液面基线**，不能交颗粒悬浮或切割。建议固定输出：

1. **初始水分布**：水体积分数云图，0–1 范围；水体积分数 0.5 的等值面。检查水区体积是否正好占 75% 釜容。
2. **自由液面随时间**：不同时刻的液面形状、液面高度时间曲线、涡心凹陷深度，是否发生卷气。VOF 可看大尺度液面，但小气泡/卷气只能定性。
3. **速度场**：通过轴中心面的速度云图 + 速度矢量；推进桨排出流、循环回路、死区；必要时加叶片区局部放大。
4. **剪切/湍流**：湍动能、湍流耗散率、剪切应变率/涡量云图；叶片扫掠区单独放大。
5. **叶轮水动力**：叶轮+刀片壁面的力矩随时间曲线，换算为功率；报告功率波动、统计平均和取样时间窗。
6. **质量守恒与时间步证据**：残差历史、净质量流量误差、水体积积分随时间变化、界面 Courant 数和 Moving Mesh Courant 数。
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
3. `Mesh → Check`。看 Console 的网格检查与体积范围；确认单位是 m；再 `Setup → General → Scale...` 只在确实需要时放大缩小。
4. 上方菜单确认出现 **Rocky Export**（安装 Rocky 时勾选了 Ansys Fluent Coupling Support 才会有；没有就先装这个组件，可参考 Rocky User Manual p.803 的 Install Ansys Coupling Components）。

### F2. General、重力、参考压力

1. `Setup → General`：Solver 选 **Pressure-Based**，Time 选 **Transient**，Velocity Formulation 选 **Absolute**。
2. 勾 Gravity；重力分量按你的轴：若釜轴为 Z、竖直向上，就设 `X=0, Y=0, Z=-9.81 m/s²`。
3. 点 `Operating Conditions...`（General 或 Cell Zone Conditions 面板上），设 **Operating Density = 0 kg/m³**，**Reference Pressure Location** 填一个空气区里的点（在初始液面之上），OK。CFD Coupling Technical Manual §7.1–7.2.1 建议在 Fluent 侧手动设参考密度和压力参考位置；否则压力梯度/浮力会受影响。

### F3. 湍流模型

1. `Setup → Models → Viscous → Edit...`。
2. 选 **k-epsilon (2 eqn)** → **Standard**；Near-Wall Treatment 选 **Scalable Wall Functions**；勾 **Production Limiter**。
3. 若出现 `Per Phase`，现在用 VOF 不要勾（那是欧拉多相才用的）。点 OK。
4. 其余 Energy、Radiation 等保持关闭。
（这些跟 Rocky Tutorial Guide 的 16 泵/搅拌釜教程同一组选择；VOF 情况下用混合相湍流。）

### F4. VOF、两相、表面张力

1. `Setup → Models → Multiphase → Edit...`。
2. 在 Model 区勾 **Volume of Fluid**；Number of Eulerian Phases 填 **2**；点 Apply/OK。
3. `Setup → Materials → Fluid → Create/Edit...` → `Fluent Database...` → 找 **water-liquid** → Copy/Close。把副本的 Density 改为 **1000 kg/m³**，Viscosity 改 **0.001003 Pa·s**；air 用 **1.225 kg/m³、1.7894×10⁻⁵ Pa·s**。
4. 再打开 `Setup → Models → Multiphase → Edit...`，在 **Phases** 页：
   - `Phase 1` 设 **air**（Primary Phase）；
   - `Phase 2` 设 **water-liquid**（Secondary Phase）。
   手册说主/次相顺序本身任意，把你要 patch 的水设为 Secondary 最方便。
5. 同一对话框的 **Volume Fraction Parameters**：**Formulation = Explicit**，**Volume Fraction Cutoff = 1e-6**；**Interface Modeling Type = Sharp**；**Coupled Level Set + VOF 不勾**。点 OK。
6. `Multiphase → Edit... → Global Options`：勾 **Surface Tension Force Modeling**，选 **Continuum Surface Force (CSF)**，再勾 **Implicit Body Force**（提高带体积力自由面的稳定性）。
7. 到 **Phase Interactions**（或 Phase Pair）选 `air-water-liquid` 相合；Surface Tension 选 constant，填 **0.072 N/m**（20°C 水的量级；也可按你实际温度取 0.0728 N/m）。没有实测接触角就不要勾 Wall Adhesion。
8. 点 Apply/OK。此时 **不要**去点 Eulerian 模型；我们只用 VOF。

### F5. 滑移网格（sliding mesh，不是 MRF）

`Fluent User Guide §13.5.2` 的原文步骤，对应你点：

1. General 里已经选 Transient。
2. `Setup → Cell Zone Conditions` → 选旋转流体域（包住推进桨和刀片的那个 zone）→ `Edit...`。
3. 在 **Mesh Motion** 页勾 **Mesh Motion**；填：
   - **Rotation Speed**（该面板单位是 rad/s，不是 rpm；若你用 rpm，换算后输入）；
   - **Rotation-Axis Origin**（轴上一点坐标）；
   - **Rotation-Axis Direction**（旋转轴方向矢量，按你模型坐标）。
4. 确认这里是 **Mesh Motion**，不要勾成 Frame Motion。点 OK。
5. `Setup → Boundary Conditions`：选界面两侧的 zone → Edit → 把 Type 改为 **interface**。
6. `Setup → Mesh Interfaces → New...`：起名如 `rotor_interface`；Interface Zone 1 选一侧，Interface Zone 2 选另一侧；先保留默认选项，如两侧节点分布一致可试勾 **Matching**；**不要乱勾 Periodic Repeats / Coupled Wall**。点 Create/OK。
7. `Solution → Run Calculation` → 点 **Preview Mesh Motion...**。给少量步数（比如 1 步）和你的时间步长 → Preview。看推进桨/刀片是否按正确方向转、界面是否平滑。
8. 在 Run Calculation 页面先设一个时间步长，然后运行 1 步做检查；若旋转方向反了，改旋转轴方向符号。
9. **立刻** `File → Write → Case...`，存为 `case_initial.cas.h5`。手册强调：sliding mesh 的网格位置存在 case 里，之后不同时刻的 case 对应不同位置。

若你的 CFD 网格只有一个流体域、没有旋转域和 interface：**不能直接做滑移网格**。你先去把旋转域切出来重划网格；退而用 Frame Motion(MRF) 只是把转子冻结在固定位置，不能得到真实刀片通过叶片区的瞬态；不要把 MRF 的 result 当作本流程的滑移网格结果。

### F6. 边界条件

1. **顶部**按你实际模型：
   - 如果是向空气敞开的压力出口：`Setup → Boundary Conditions → [顶部出口] → Edit...`；Gauge Pressure 填 **0 Pa**；在 **Multiphase** 页把 **Air Backflow Volume Fraction = 1**（水回流体积分数 0）；Turbulence 页的回流湍流量填合理小值即可。Rocky 教程 16 的顶部出口（p.756 图）就标了 `Air backflow volume fraction = 1.0`。
   - 如果顶部在模型里是封闭壁面：保持 wall，不要硬造一个压力出口。
2. 其他壁面保持默认即可：手册说明默认壁面相对相邻网格的速度是 0，即随动网格无滑移；**不需要把所有壁面再手动设为 Moving Wall**。只有某个壁面在绝对坐标里静止、而相邻网格在转的少数情况，才需要另设反向 Moving Wall。
3. 若模型有其他入口/出口，按你的实际工艺设置相体积分数；这里不替你假设。

### F7. 求解设置、初始化、标出水区

1. `Solution → Methods`：
   - Pressure-Velocity Coupling：**SIMPLE**（1-Way Fluent 手册硬性要求；不要选 Phase Coupled SIMPLE）；
   - Gradient：**Least Squares Cell Based**；
   - Pressure：**PRESTO!**；
   - Momentum、Turbulent Kinetic Energy、Turbulent Dissipation Rate：**Second Order Upwind**；
   - Volume Fraction：**Geo-Reconstruct**；
   - Transient Formulation：**First Order Implicit** 起步（稳定后可改高阶做对比）。
2. `Solution → Controls`：第一轮先不动欠松弛，先靠减小时间步保持稳定。
3. `Solution → Initialization → Standard Initialization`：速度设 0，点 **Initialize**。VOF 初始化默认会把主相（air）设为 1 遍及全釜；确认 Console 初始化完成。
4. `Solution → Cell Registers → New → Region...`：
   - Name：`water_init`；Options：**Inside**；
   - Shapes 选 **Quad**（矩形）或 **Cylinder**（圆柱）等，按你的模型坐标填 X/Y/Z 范围或圆心半径；勾 Display Options 可在窗口里看区域；
   - 目标：这个 Region 的体积必须是 **釜总容积的 75%**（等效液相口径；若做严格水量口径则是 58.7%）。
   - 点 Save/Display → Save → Close。
5. 验证体积：`Solution → Reports → Volume Integrals`（或 Report Definition 里 Volume Integral），选该 register 读 **Volume**；与 0.75 倍釜容比。若差得多，用 Inside/Outside 或换形状微调；不要只信“按高度 75%”。如果一个形状盖不住你的釜形，可建多个 region 逐个 patch；Patch 对话框一次只应用最后选中的 register。
6. `Solution → Initialization → Patch...`：
   - Reference Frame：Relative to Cell Zone；Phase：**water-liquid**；Variable：**Volume Fraction**；Value：**1**；
   - Zones to Patch 选流体 cell zone；Registers to Patch 选 `water_init`；
   - 保留 `Patch Reconstructed Interface` 和 `Volumetric Smoothing` 默认勾选；点 **Patch** → Close。
7. 验证：`Results → Graphics → Contours`，选 Phase→water-liquid→Volume Fraction，0–1 显示；再建 `water-liquid Volume Fraction = 0.5` 的 Iso-Surface，确认下部为水、上部为空气。

### F8. 报告定义、试算、正式跑

1. `Solution → Reports → Definitions → New...`（2024 R2 树中也显示为 Report Definitions）：
   - **Volume Integral**（Volume Report）：选 Volume Fraction water-liquid，全流体域 → 勾 Report File，记它的值应为 75% 水区体积。
   - **Force Report → Moment**：选推进桨/刀片的壁面 zone，填 Moment Center 和轴向；这就是叶轮水动力矩的时间曲线。勾 Report File，频次 1。
   - **Surface Report → Area-Weighted Average / Mass Flow Rate**：对出口/入口做质量平衡与回流监测。
   - **Field Variable → Courant Number → Maximum**（Vorticity 的同一 New 菜单）；另建 Moving Mesh Courant Number 监测。
   - 每个报告都勾 **Report File** 和 **Report Plot**，Frequency 设 1；用 CSV 交。
2. `Solution → Monitors → Residual`：确认每个方程都监控，残差目标先放到 1e-4 量级。
3. `Solution → Run Calculation`：
   - Time Advancement 选 **Fixed**；
   - Number of Time Steps 先填 10；Max Iterations/Time Step 填 20；
   - Time Step Size 取使**界面体积分数 Courant ≤ 0.25**（显式 VOF 手册默认限制的量级）、且每步能在 20 次迭代内收敛的值。具体秒数取决于你的桨速和网格，不替你猜；先试 10 步并看 Courant 和残差，再调小；
   - 点 Calculate，观察 10 步 Console；Courant 超限或界面震荡就减半时间步；闪退就查是否用了 Explicit 的非法设置或网格 interface 没建好。
4. 稳定后续算，直到 **叶轮力矩、自由液面、出口流量在整圈/多个整圈内无趋势**；不要用启动前几秒的场当“稳定流场”。把起始瞬态段从统计窗口排除。
5. 至少做一次粗网格/细网格或半步长/整步长的敏感性对比；报告差值。没有这一页，只交一张漂亮云图不合格。

### F9. 导出 F2R、保存

1. 流场达到统计稳定并决定开始记录时，停止 Fluent 计算（Run Calculation 面板的 Stop）。
2. `Rocky Export → Configure one-way export`：`Select Directory to Export` 选空目录；`Select Variables to Export` 检查；默认 Velocity、Pressure Gradient、Temperature、Fluid properties 总是导出，不要删。需要时追加 Static Pressure、Turbulence 变量。
3. `Rocky Export → Set Output Frequency` → **F2R Time Step Multiplier = 1**（初算）；以后文件太大再加倍，但不能大到丢失叶片通过周期。
4. `Rocky Export → Record one-way transient data → Start one-way transient export`。
5. 回到 `Run Calculation → Calculate` 继续跑；记录你想要的一个完整时间窗（至少覆盖数个叶片通过周期，若可能是多个完整转圈）。
6. 停算 → `Rocky Export → Stop one-way transient export` → 确认；到导出目录看 `.f2r` 和相关文件是否生成。
7. `File → Write → Case & Data...` 保存此刻 case 和 data（网格位置在 case 中）。
8. **Smoke test：** 在正式长跑前，复制一个 case，只跑 1–2 步，做一次“Record→Start→1 步→Stop”，拿生成的 F2R 去 Rocky 试导入一次。因为 1-way + VOF 没有官方专项说明，这一步必须先做；若导入报错、3D 视图里没有流体节点/速度、Motion Frame 不生成，先停，把错误原文记录下来，不要继续烧算力。

---

## 5. Rocky 2024 R2 点击流程：1-way Fluent + 六个粒级

### R1. 新建工程和导入几何

1. 打开 Rocky 2024 R2，`File → New Project...`，命名后用 **Save** 保存工程。
2. 先确认项目单位是 m、kg、s（Data panel 的 Project/Units 编辑页）。
3. 从 `Geometries` 导入你的三维模型（右键 `Geometries → Import → Geometry...`，或菜单 `File → Import → Geometry...`；教程 16.2.5 演示的是导入 Fluent CAS 几何）。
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
   - 每行填 **Mass Flow Rate**（kg/s）以及停止时间。总料量按上面的 195.6 kg per m³ 釜容 × 你的釜容；若分尺寸质量分数未知，先用每个粒级各占总固相质量 1/6 的基线；
   - 入口放在初始水区内部、避开旋转刀片，不要从刀面上直接喷射。
3. 这样做是在启动段把料“装进去”；若需要更真实的初始堆积，可先用 Rocky 做一次不耦合的装料沉降预跑，再换成耦合工况。对这份筛选交付，短时投料即可，但报告必须写明投料阶段的处理方式。

### R4. 处理前必须打开统计模块

在 `Data panel → Modules` 中，在**开始处理之前**勾选：

1. **CFD Coupling Particle Statistics** → 选该条目 → 在其 Data Editors 里勾 **Drag Force**、**Pressure Gradient Force**。可选虚拟质量力、升力、流体诱导扭矩；多相 VOF 下 Turbulent Dispersion 只有在 F2R 能带湍流变量时才起作用。
2. **Boundary Collision Statistics** → 选条目，勾你要的：**Frequency、Normal Impact Velocity、Tangential Impact Velocity、Intensities** 等。若后面要单次接触力/冲量，还要在 Contacts 里勾 **Collect Contacts Data**。
3. **Inter-particle Collision Statistics** → 勾选需要的统计项。
4. 若要能量谱：勾 **Particles Energy Spectra / Contacts Energy Spectra** 并在其 Start Time 里填“流场稳定后”的窗口。
这些统计都是处理时才开始记录的，**事后不能补**。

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
- `User Processes → Cube/Cylinder`（或 Particles 右键）→ Data Editors 设 X/Y/Z 分格数 → `Add Process → Eulerian Statistics`：得到空间固相体积分数/粒子体积分数，用来算 CV、云高和竖向分布。
- `Boundary Collision Statistics` → `Geometry → Properties/Curves`：按几何（刀面/槽壁）导出 Normal/Tangential Impact Velocity、Frequency、Intensities。
- `Contacts` → Contacts Data：逐次接触的力/时间/位置；由此后处理接触力峰值、冲量、冲量向量、冲击角、每颗粒通过刀区次数。
- `Particles Energy Spectra` / `Contacts Energy Spectra`：按 Start Time 后窗口给能量谱。
- `Particle Trajectory`：取三条五条典型粒径轨迹截图。
- 所有统计先设 **Particle Time Selection** 到同一个统计窗口，再导出；不要拿 0–t 全段跟“稳态时”混在一起。

---

## 6. 验收门槛（我的建议）与最后提醒

1. **Fluent 守恒**：净质量流量误差 <1%（或至少 0.5%），水体积积分在 75% 附近守恒且不漂移；界面 Courant ≤0.25；Moving Mesh Courant 没有异常尖峰。
2. **统计窗口**：叶轮力矩、出口流量、液面高度的时间曲线在整圈以上无趋势；报告里写明平均窗口的起点、终点、圈数。
3. **网格/时间步**：至少一组粗中网格或步长减半的对照，说明主要结论是否稳定；网格质量、单元数、y+ 报告写清。
4. **单向结果**：只报“暴露/冲击统计”和按粒级排序；不能写“50 mm 被切碎多少、1 mm 剩多少”。若要预测碎片 PSD，下一步是先做 PTFE 切割/冲击试验，标定 Ab-T10、Tavares 或自己的破断准则；并且球形颗粒不适用 Ab-T10 的瞬时破碎模型，需要多面体凸颗粒或合适的黏结元模型。
5. **VOF 的兼容性边界**：`Fluent VOF → 1-Way F2R → Rocky` 是“按手册能走通的单向导出流程”，不是手册认证的 VOF 案例；2-Way Fluent 里 VOF 被明确禁止。所以先做 F9 的小试再长跑，并在报告 Limitations 里写明这一条。
