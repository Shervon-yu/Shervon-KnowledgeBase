# 江西中氟 PTFE 分散釜 CFD 后处理操作与六量对比执行手册

> 适用算例：yuan_polyhedra32w（原结构，32 万网格）、gai_polyhedra44w（改后结构，44 万网格）；水介质、液位罐中心线上 100 mm、26 rpm、带重力、VOF＋滑移网格（旋转域＋静止域）。**本文不是 D/C 现场口径**（现场液位 800 mm、90 ℃ 乳液），两口径不可混比（《液位报告》§2）。
> 配套：《qw-江西中氟PTFE分散反应釜D釜问题归因与CFD对比方案》（下称《归因报告》）、《qw-江西中氟PTFE分散釜仿真液位上升现象归因与结果可信度评估》（下称《液位报告》），同目录。
> 行号出处：UG＝`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`；TG＝同目录 Theory Guide；书＝`20-md/氟树脂及其应用_江建安_第1版_2014.md`；永田＝`20-md/混合原理与应用_永田进治_第1版_1984.md`；手册＝`20-md/搅拌与混合设备设计选用手册_陈志平_第1版_2004.md`。
> 分级：〔已核实〕＝UG/书原文可查；〔推断〕＝我的工程判断（附前提）；〔待定〕＝需你在软件内核对或补算。
> **硬约束**：客户 D 釜搅拌轴**中心放置不可改**，只能改叶片。本文全部改造建议在此约束下给出；《归因报告》§6 的"偏心下移"项在本项目不可执行，其作用改由叶片几何不对称承担（§3）。

---

## 0. 结论速览

1. 目标量从 13 个砍到 **6 个＋1 个前置门**：T1 时均速度场、T2 死区体积分数（附壁面剪切）、T3 扭矩/功率、T4 循环排量、T5 耗散率 ε（附高剪切尾部）、T6 自由液面与卷气（**条件交付**）；前置门 G＝守恒与数值证据，开会前先做（§2.1）。
2. 你问的 Q1"轴中心横截面云图"＝**含轴线的纵剖面上速度幅值云图＋矢量**，不是扭矩云图；两釜同色标同视角（§2.2）。
3. 死区体积分数在 Fluent 里用 **Expression Volume（条件表达式）＋Volume Report（Report Type=Volume）** 做，寄存器本身不能进体积报告（UG L116956）；完整点击流程见 §2.3。
4. k/ε 不直接"表征工艺"，表征的是**破碎/凝并/分散/传热/悬浮**这些过程的空间分布；ε 是核心（式 1-5），k 给脉动强度与时间尺度（§1.3）。
5. 扭矩用 **Moments 报告，只选旋转域内叶片/轴/支撑的 wall 面**；转-静 interface 是 interior 不是 wall，天然不进力矩统计；两域结构正好够用（§2.4）。
6. 循环量用**过轴横截面＋Velocity.x 正/负部分积分**（式 1-3），一个面同时得轴向循环量与排量准数；不需要示踪、不需要重算（§2.5）。
7. 自由液面"上升"的判别与给客户口径**沿用《液位报告》§4/§6**，不重复论证；T6 在守恒门通过前只作定性交付（§2.7）。
8. 近壁停留、支撑局部扰流**同意砍掉**：前者与 T2 近壁分区信息重复，后者在"只改叶片"约束下不可执行（§4）。
9. 叶片修改方向：**加大外径收间隙、底部局部下探、支撑加密、轴向长度/包角复现 C、轴心不动**；每个动作对应 T1~T5 的验收判据（§3）。
10. 原始《未命名.md》桌面原件与回收站均无；已从会话归档逐字恢复至 `70-workdocs/未命名_恢复自会话归档.md`（§7）。

---

## 1. 六量总表与工艺映射

### 1.1 总表（替代《归因报告》§5.1 的 13 量执行版）

| # | 目标量 | 输出形式（图/数） | 印证《归因报告》哪条 | 叶片改造含义 |
| :-- | :-- | :-- | :-- | :-- |
| G（门） | 守恒与数值证据 | 残差截图、水体积漂移 δ_m 时程、Courant 打印、步长减半对照（可选） | 全部结论前提 | 门不过，T1~T6 全部挂"待检验" |
| T1 | 时均速度场＋循环回路 | 含轴纵剖面速度幅值云图＋矢量叠加；过轴横截面矢量；釜底/环隙/封头局部放大 | 主因 1、2 | 停滞区位置＝叶片要扫到的地方 |
| T2 | 死区体积分数（附 τ_w） | 死区体积占比柱状图（分区：近壁环隙/釜底/封头/整体）；死区三维位置图；下壁 τ_w 展开云图 | 主因 1 | 外径/底隙/下探角的设计目标值 |
| T3 | 叶轮扭矩→功率 | 扭矩时程曲线（report file）；统计窗均值±波动；P 换算 | 主因 1、2（积分证据） | 改后功率预算与电机/轴校核输入 |
| T4 | 循环流量/排量准数 | 横截面 Q⁺/Q 时程；N_q 柱状对比 | 主因 2 | 居中约束下循环能力的直接量度 |
| T5 | ε 场（附 γ̇ 尾部） | ε 对数色标云图；分区体积加权均值；高剪切尾部体积占比 V(γ̇>γ_c)/V_L | 主因 1、3；破乳/凝并间接判据 | "均匀化 ε、压低尾部"是叶片形状目标 |
| T6 | 自由液面与卷气（条件） | h_0.5 时程＋弥散带宽；液相区含气率 ε_g；定性卷气画面 | 次因 5 | 轴向长度/顶部间隙调整依据；**G 通过前不交付定量** |

砍掉量去向见 §4。两釜（yuan/gai）**同阈值、同截面、同色标、同统计窗**，否则不可比〔我的口径要求〕。

### 1.2 工艺链条：PTFE 分散聚合要搅拌做什么

〔已核实〕书 L2474-2490：分散法要"温和搅拌"，初级粒子 0.15~0.3 μm，剧烈搅拌→凝聚；L2590-2596：乳液稳定靠分散剂覆盖，**剪切＋碰撞＋壁面摩擦**是破乳三要素，转速宜 <50 r/min；L2486：提剪切加剧凝聚。永田 L5424：螺带沿壁螺旋上行、沿轴而下（轴向循环是螺带的本职）；手册 L1586-1592：层流死区不能靠提转速消除。

由此，搅拌的四项工艺职能与六量对应〔推断，映射为我的整理〕：

| 工艺职能 | 失败后果（现场已见） | 代理量 |
| :-- | :-- | :-- |
| ① 石蜡乳化与界面更新（分散） | 石蜡局部富集→凝并→夹带损失 30 kg | T4 循环、T5 低 ε 区、T2 死区 |
| ② 剪切上限控制（防破乳） | 破乳液 20 kg | T5 高剪切尾部、T3 功率波动 |
| ③ 贴壁扫掠与传热（防结壁） | 结壁→传热差→过热点（书 L2335 悬浮法危险链，机理类推） | T2 近壁分区＋τ_w、T1 回路 |
| ④ 宏观均匀（浓度/温度） | 局部分散剂不足→凝聚（书 L2592） | T4、T1 |

### 1.3 k 与 ε 能表征哪些化工过程

〔已核实〕永田 §3.4（wiki《搅拌容器中的湍动与能耗分布》）：约 10% 体积为湍动主产区，ε 峰谷比 2~3；层流区 ερ=μγ̇²。TG RNG k-ε L3632-3690。

| 过程 | 用哪个量 | 关系 | 本工艺意义 |
| :-- | :-- | :-- | :-- |
| 液滴/气泡破碎（乳化、分散） | ε | d_SM∝ε^(−2/5)（式 1-5） | ε 过低→石蜡滴凝并长大；过高→过度乳化/破乳 |
| 液滴凝并 | 低 ε＋长停留 | 稳定三角区（手册图 2-19） | 死区＝凝并区，T2 与 T5 低值区互证 |
| 宏观/微观混合 | k、ε | 微观混合时间∝(ν/ε)^0.5〔常识，无库内原文〕 | 分散剂/引发剂局部浓度均匀性 |
| 传热（夹套移热） | 近壁 ε/τ_w | 边界层更新率 | 结壁→传热恶化的代理 |
| 固体悬浮（PTFE 粒子） | ε 与循环 | 悬浮临界转速关联式用 ε〔常识〕 | 本次冷态水算例不含粒子，只作外推参考 |

**k 的单独用途**：脉动强度 u′=√(2k/3)、湍流时间尺度 k/ε（碰撞频率代理）；云图上 k 与 ε 形态相似，**执行版只保留 ε 云图＋k 的分区均值表**，省一张图不丢信息〔我的取舍〕。

### 1.4 公式表（符号式＋文字式成对）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P=\dfrac{2\pi n M}{60}$ | （1-1） |
| **文字式** | $\text{轴功率}_{\text{【W】}}=\dfrac{2\pi\times\text{转速}_{\text{【r/min】}}\times\text{扭矩}_{\text{【N·m】}}}{60}$ |  |

解释：M 取 Moments 报告绕旋转轴的统计窗时均总力矩（pressure＋viscous，UG 自动分列，L117886）；与《归因报告》式 5-1 同口径。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $N_{q}=\dfrac{Q}{n_{s}\,d^{3}}$ | （1-2） |
| **文字式** | $\text{排量准数}=\dfrac{\text{截面循环流量}_{\text{【m³/s】}}}{\text{转速}_{\text{【r/s】}}\times\left(\text{螺带外径}_{\text{【m】}}\right)^{3}}$ |  |

解释：n_s=n/60；Q 取式 1-3 的 Q_c；d 用各釜实际螺带外径（yuan/gai 各自值，**不可共用一个 d**）。与《归因报告》式 5-2 同口径。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Q^{+}=\int_{A}\max(u_{x},0)\,\mathrm{d}A,\quad Q^{-}=\int_{A}\min(u_{x},0)\,\mathrm{d}A,\quad Q_{c}=\dfrac{Q^{+}-Q^{-}}{2}$ | （1-3） |
| **文字式** | $\text{正向流量}_{\text{【m³/s】}}=\int_{\text{截面}}\max(\text{轴向速度}_{\text{【m/s】}},0)\,\mathrm{d}A,\ \text{负向流量同式取}\min,\ \text{循环流量}_{\text{【m³/s】}}=\dfrac{\text{正向流量}-\text{负向流量}}{2}$ |  |

解释：封闭域无进出料，截面净流量≈0，Q⁺≈−Q⁻，Q_c 即单方向循环量〔我的推导，前提：封闭域、截面过轴〕。u_x 用**绝对速度**分量（实验室系），不用相对速度〔我的口径〕。截面必须取**静止域内的过轴横截面**，滑移 interface 面数据单侧显示、不可用（UG L55153）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $f_{dead}=\dfrac{V\left(\alpha_{w}>0.9\ \cap\ |\mathbf{u}|<0.02\,v_{tip}\right)}{V\left(\alpha_{w}>0.9\right)}$ | （1-4） |
| **文字式** | $\text{死区体积分数}=\dfrac{\text{液相主体中速度低于阈值的体积}_{\text{【m³】}}}{\text{液相主体体积}_{\text{【m³】}}}$ |  |

解释：阈值 0.02·v_tip 与《归因报告》Q2 的 0.01·v_tip 二选一，**两釜同值、全文声明**；我倾向 0.02（26 rpm 下约 0.025~0.03 m/s，物理上"几乎不动"）。α_w>0.9 排除弥散带（《液位报告》§5 Q2 行）。v_tip 用《归因报告》式 5-6。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $d_{SM}=k_{2}\,\varepsilon^{-2/5}\left(\dfrac{\sigma}{\rho_{c}}\right)^{3/5}$ | （1-5） |
| **文字式** | $\text{平衡滴径}_{\text{【m】}}=\text{系数}\times\text{耗散率}_{\text{【W/kg】}}^{-2/5}\times\left(\dfrac{\text{界面张力}_{\text{【N/m】}}}{\text{连续相密度}_{\text{【kg/m³】}}}\right)^{3/5}$ |  |

解释：永田 §7.3 式 7.25 形式；k₂、σ 无实测，**只做两釜相对比较，不报绝对粒径**（《归因报告》式 5-3 同）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $V_{w}(t)=\int_{\Omega}\alpha_{w}\,\mathrm{d}V,\quad \delta_{m}(t)=\dfrac{V_{w}(t)-V_{w}(0)}{V_{w}(0)}$ | （1-6） |
| **文字式** | $\text{水体积}_{\text{【m³】}}=\int_{\text{全域}}\text{水体积分数}\,\mathrm{d}V,\ \text{漂移率}=\dfrac{\text{水体积}(t)-\text{水体积}(0)}{\text{水体积}(0)}$ |  |

解释：与《液位报告》式 4-1/4-2 同；δ_m<1% 为门限值（我的建议）。

---

## 2. Fluent 操作流程（逐项，照着点）

> 菜单以 UG 2024 R2 原文为准；你的界面若为旧版经典菜单，名称略有差异，功能一一对应。所有操作**先 File→Read→Case & Data 读入已算完的 dat**，不需要重算（除 G 的补算项与 T1 时均窗口）。

### 2.0 公共准备（两釜各做一遍）

1. 读入 cas＋dat（File→Read→Case & Data...）。
2. 确认旋转轴：Cell Zone Conditions→旋转流体域→Mesh Motion 页的 **Rotation-Axis Origin / Rotation-Axis Direction**（UG L41587-41599），记下轴向（设 X 为轴、Z 向上，与你的 txt 一致〔待定，以算例为准〕）。
3. **Reference Values 任务页选 reference zone＝旋转域**：3D 多 zone 下 Axial/Radial/Tangential Velocity 的轴由 reference zone 的旋转轴定义（UG L118489-118497）。不选对，柱坐标速度全错。
4. 建三个公共面（Domain→Surface→Create）：
   - `plane-long`：含轴纵剖面，Plane Surface 对话框 Method=**XY Plane**（Z=0 过轴；若轴线不在 Z=0 用 Point and Normal）；
   - `plane-cross`：过轴横截面，Method=**YZ Plane**，X 取**静止域内**螺带轴向中部（避开 interface，UG L55153）；
   - `iso-free`：Iso-Surface（Domain→Surface→Create→Iso-Surface...，UG L110391），Surface of Constant 选 **Phases...→Volume fraction**、Phase 选水相，Iso-Values 填 **0.5**。
5. 建公共表达式（Setup→Named Expressions→New...，UG L34813；语法 UG L34396-34433）：
   - `Vw` ＝ `VolumeIntegral(VolumeFraction(phase='water'), ['fluid-rot','fluid-stat'])`（域名单以你的算例为准；归约函数 UG L34491/34529；相写法 UG L34961）；
   - `VL` ＝ 同式把被积函数换 `IF(VolumeFraction(phase='water')>0.9, 1, 0)`〔IF 语法已核实；**积分对话框能否直接选表达式为间接证据**，UG L118407 变量表含 Expressions 类别；若下拉无，用 2.3 的 Expression Volume 路线，该路线有明文〕；
   - `ux-pos` ＝ `max(Velocity.x, 0[m/s])`、`ux-neg` ＝ `min(Velocity.x, 0[m/s])`（分量点号写法 UG L34638-34640；max/min UG L34404）。
   - **ε 的表达式 token 是 `TurbulenceDissipationRate`**（UG L35555），不是 Turbulent…；应变率 token `StrainRate`（L36707）。
6. 存图统一：File→Save Picture...（UG L33829）；白底、同视角、同色标，文件名带算例名。

### 2.1 G 守恒与数值证据（开会前 5 步，零重算为主）

1. **残差截图**：控制台/残差图截末段；连续性残差是否降 3 个量级、每步内迭代是否收敛（看迭代数是否顶到上限）〔待定，需你截图核对〕。
2. **水体积时程**：Solution→Reports→Definitions→New→**Expression**（UG L117270），Definition 填 `Vw`（引用 2.0 的 named expression，花括号引用对象名 UG L117286）；勾 **Report File**（Solution→Monitors→Report Files，UG L117314；瞬态按 time-step 写，L165408）。对**每个已存 dat** 逐帧读入→该报告即时值即 V_w(t)；t=0 基准另读初始 dat 一次。画 δ_m(t)（式 1-6）。
   - 快捷替代：Results→Reports→**Volume Integrals**（UG L118022），Report Type=**Volume Integral**，Field Variable=Phases...→Volume fraction→水相，Cell Zones 全选，逐 dat 手记（L118030-118036）。
3. **Courant**：控制台搜 `Global Courant`（显式 VOF 打印名 L87779；多相 Effective Global Courant L105994）；推荐值显式瞬时≤2、隐式二阶≤5（L106018-106034）；滑移网格另有 Moving Mesh CFL 默认 1（L106050-106052）。场变量云图可选 Velocity...→Cell Convective Courant Number / Moving Mesh Courant Number（L35351/35363）。
4. **设置核对**（《液位报告》§4 清单）：隐式/显式、体积分数格式、Solve VOF Every Iteration（滑移网格建议开，L87793）、初始化是否静压 patch、顶部边界。
5. **判定**：δ_m<1% → 门过，T1~T5 可交付、T6 定性交付；δ_m>1% → 先按《液位报告》§7 修（初始化→Solve VOF Every Iteration→格式→步长减半），**修完才开会**。步长减半对照是唯一需要重算的项，可只重算启动段 5~10 s〔我的建议〕。

### 2.2 T1 时均速度场

1. **时均窗口**：若算时已开 Data Sampling for Time Statistics（Solution→Run Calculation 任务页，UG L105612），直接用 **Unsteady Statistics...→Mean Velocity Magnitude**（L35508-35537）。若没开：从某一 dat 起开启采样、**续算≥1 个整圈**（26 rpm→2.31 s/圈；UG L55157 要求周期态后取样）〔待定：你的 dat 是否已含时均场，读入后看变量列表有无 Mean〕。
   - 注意 Mean Velocity Magnitude 是"均值分量的模"（UG L8062），不是"模的均值"，做循环回路判读够用〔我的判断〕。
2. **云图**：Results→Graphics→Contours→New...（UG L160673），变量选 Mean Velocity Magnitude（无时均则用 Velocity Magnitude 末帧，声明"瞬时"）；面选 `plane-long`；**关 Auto Range，Min=0、Max=两釜统一值**（建议 0~0.5 m/s，按 Compute 后取两釜较大者圆整）；Filled。
3. **矢量叠加**：Results→Graphics→Vectors→New...（L112237），同面、同色标；View→Graphics→Compose... 开 Overlays 叠加（L113225-113231）；矢量单色、按长度缩放。
4. **横截面**：`plane-cross` 上同法出矢量图，看轴向泵送方向与上下回路。
5. **局部放大**：釜底、环隙、封头端各截一张（同色标）。
6. 判读：yuan 应见"整体旋转、上下回路弱、釜底/环隙大片低速"；gai 若几何已收间隙，低速区应缩小。**这是给客户看的第一张图**。

### 2.3 T2 死区体积分数（你问的 Q2 完整流程）

**路线 A（明文支持，推荐）**：
1. Results→Surfaces→New→**Expression-Volume...**（UG L110597），表达式填：
   `AND(VolumeFraction(phase='water')>0.9, VelocityMagnitude<0.03[m/s])`
   （阈值＝0.02·v_tip 取两釜统一值；AND/比较语法 UG L34396-34429；对话框直接写表达式有原文示例 `StaticPressure<200[Pa]`，L110603）。命名 `dead-all`，Create。
2. 同法建分区版本：把条件再 AND 上位置条件，如釜底 `Z-Coordinate<…`〔坐标 token 在 Mesh 类别 L118936，表达式中坐标写法若下拉无 Z-Coordinate，改用 **Cell Registers→Field Variable** 路线 B 分区〕；近壁环隙用 `RadialVelocity` 不便，直接按**半径条件**：表达式无半径 token 时用路线 B。
3. Solution→Reports→Definitions→New→**Volume Report**（UG L116936），Report Type=**Volume**（non-field based，L116912/116946），Cell Zones 选 `dead-all`（expression volume 会出现在列表，**寄存器本身不行**，L116952-116956）。得 V_dead。
4. 同法 Report Type=Volume、Cell Zones 选 `liquid-all`（表达式 `VolumeFraction(phase='water')>0.9` 建的 expression volume）得 V_L。f_dead=V_dead/V_L（式 1-4），手算或再建一个 Expression Report 做除法（L117266 支持报告间运算）。
5. **分区**：对近壁环隙/釜底/封头各建 expression volume 重复 3~4，出柱状图（Excel 即可）。
6. **死区位置图**：Contours 变量选 Velocity Magnitude、面选 `dead-all`（expression volume 可作图面，L110607），一眼看出死区贴在哪——**这张图直接告诉叶片该扫哪里**。

**路线 B（寄存器，用于分区或下拉无表达式时）**：Solution→Cell Registers→New→Field Variable...（L110969），Field Values of 选 Velocity Magnitude，Type=**Cells Less Than** 填阈值（L111013），勾 **Create Volume Surface**（L111055）→Save；生成的 volume surface 同样进 Volume Report。寄存器能否选 named expression 无明文〔待定〕，选内置变量最稳。

**附 τ_w**：Contours 变量 Wall Shear Stress（或 Results→Reports→Surface Integrals 对下壁面 Area-Weighted Average，L117964/117972），沿轴向展开看底部扫掠均匀性；上壁液膜区不可信（《液位报告》§5 Q3）。

### 2.4 T3 扭矩/功率（你问的导出方法）

1. Solution→Reports→Definitions→New→Force Report→**Moment...**（UG L116980-116982）。
2. **Moment Center**＝旋转轴上一点（与 2.0 记的 Origin 同）；**Moment Axis**＝轴向单位矢量（L117866）。
3. **Wall Zones 只选旋转域内叶片、轴、支撑的 wall 面**；转-静 interface 是 interior，不在 wall 列表，天然排除（Forces/Moments 只作用于 wall zones，L117844/117870；滑移后处理 §13.5.4 L55141-55157）。**两个流体域的结构正好够用，不需要额外建模**。
4. Report Output Type 选 **Moment**（不要 Moment Coefficient，系数依赖 Reference Values，L117018/165136-165142）。
5. 勾 **Report File＋Report Plot**；若需滑动时均设 **Average Over (Time-Steps)**（L165082-165128）。对已存 dat 逐帧读入取值，或续算一个统计窗自动写文件。
6. 输出自动分列 pressure/viscous/total（L117886），取 **total**；统计窗均值 M̄ 与波动幅值（max−min 或 RMSE）一起报。
7. P=2πnM̄/60（式 1-1）。**预期**：同转速下间隙大者功率低（永田 L1805-1815 方向）；功率低≠有利，本工况要"足够循环下的温和剪切"（《归因报告》§5.2）。
8. 诚实边界：UG 无搅拌釜专用功率数章节〔已核实未找到〕；卷气会改变叶轮载荷，两釜卷气量不同时功率差含卷气贡献（《液位报告》§5 Q7）。

### 2.5 T4 循环量/排量（你没做过的操作，逐步）

1. 用 2.0 的 `plane-cross`（静止域内过轴横截面）。
2. Results→Reports→**Surface Integrals**（UG L117964）：Report Type=**Integral**（L117972），Field Variable 选 **Expressions...→ux-pos**（2.0 已建），Surfaces 选 `plane-cross` → 得 Q⁺。同法 ux-neg → Q⁻。
   - 若积分对话框下拉无 Expressions 类别〔间接证据，待定〕：改用 Solution→Reports→Definitions→New→**Surface Report**（UG L116900）建两个报告（Report Type=Integral，Field Variable 分别选 Velocity...→X Velocity 的正/负表达式；若 Surface Report 下拉也无表达式，则先建 ux-pos/ux-neg 的 **Contours 面云图确认表达式可用**，再回 Volume/Surface Integrals 的 Expressions 类别——UG L118407 变量表明列该类别存在于变量下拉），或直接用 2.0 的 named expression 归约式 `AreaAve(...)` 乘面积换算〔AreaAve 有明文 L34491；积分=面积加权平均×面积，面积用 Surface Integrals Report Type=Area 一次取得〕。
   - **不要用 Reports→Fluxes**：它只有 Mass Flow Rate 等，**没有 Volume Flow Rate**（UG L117606-117638）；Volume Flow Rate 在 Surface Integrals 的 Report Type 里（L117972），但那是净流量，封闭域≈0，**不是循环量**——这是最容易踩的坑。
3. Q_c=(Q⁺−Q)/2（式 1-3）；N_q=Q_c/(n_s·d³)（式 1-2）。
4. 逐 dat 做时程或统计窗均值；两釜截面**轴向位置按各自螺带中点对齐**〔我的口径〕。
5. 交叉验证：T1 横截面矢量图应见一侧向＋x、另一侧−x 的回路；若 Q⁺≈Q⁻≈0 且矢量无回路→循环确实弱（这本身就是结论）。
6. 可选第二截面：螺带外缘与壁间环隙的纵向通量用 Radial/Tangential 分量同法（Reference Values 选对轴后才有，L118489-118497）；执行版先只做横截面，够用。

### 2.6 T5 ε 与高剪切尾部

1. **云图**：Contours 变量 Turbulence...→Turbulent Dissipation Rate（GUI 名；表达式 token 为 TurbulenceDissipationRate），面 `plane-long`，**Log Scale 开**（UG L113968），Min/Max 两釜统一（如 1e-4~1e0 W/kg，按 Compute 圆整）。
2. **分区均值**：Volume Integrals→Report Type=**Volume-Average**（结果标签 Volume-Weighted Average，L118030/157839），变量 ε，Cell Zones 按分区 expression volume（叶轮扫掠区/环隙/釜底/主体）各算一次。
3. **高剪切尾部**：Expression-Volume 建 `AND(VolumeFraction(phase='water')>0.9, StrainRate>γ_c)`；γ_c 取**两釜统一**的警戒值——无实测破乳剪切阈值，建议先取 γ_c=50 s⁻¹ 做敏感性（25/50/100 三档）〔我的建议，阈值无库内原文，**必须声明是代理判据**〕；Volume Report 得 V_tail，报 V_tail/V_L。
4. **Histogram 的坑**：Results→Plots→Histogram（L116059）纵轴是**单元数百分比，无体积加权**（L116053）——你的网格两釜不同，单元计数直方图不可比；**执行版用第 3 步的阈值体积占比代替直方图**〔我的取舍〕。
5. k 只出分区均值表（Volume-Average，变量 Turbulent Kinetic Energy），不单独出云图。
6. 判读：yuan 预期"整体低 ε＋支撑/螺带边缘局部峰"；改后目标是**低值区缩小、尾部不升高**（《归因报告》§5.4 判据 4）。

### 2.7 T6 自由液面（条件交付）

1. **能表征什么**：① 卷气/含气率→混合体积膨胀（式见《液位报告》3-1）；② 液面更新/拍击→表面分散剂膜更新与飞溅损失；③ 爬壁持液→湿润高度与清釜难度；④ 两釜顶部间隙差异的流体力学后果（《归因报告》Q10）。**它不能表征破乳量/石蜡损失 kg**（VOF 尺度边界，TG L22266/22280-22298）。
2. **会不会是设置/数值问题**：会，且已分解为三类机制（《液位报告》§3）：真实卷气膨胀、弥散带顶界表观上移、守恒误差。**判别不靠眼睛靠 δ_m**（G 门）。
3. 操作：对 `iso-free`（α_w=0.5）做 Surface Integrals→**Area-Weighted Average**→Field Variable **Mesh...→Z-Coordinate**（L117972/118936）得 h_0.5(t)；同法 Iso-Values 0.95/0.05 建两面得带宽 Δh_i（《液位报告》式 4-3）；液相区含气率＝对 `liquid-all` 做 Volume-Average 的**气相**体积分数。
4. 交付规则：G 过→h_0.5 与 ε_g 可定量、Δh_i 声明为数值带宽；G 不过→只给定性画面＋《液位报告》§6 客户口径（X 填实测 δ_m）。
5. 两釜弥散带宽若不同，**液面附近量的差值不得用于归因**（《液位报告》§5 末）。

### 2.8 你截图的 Data File Quantities 对话框

File→Data File Quantities（UG L34081）只服务**外部后处理**（legacy .dat 给 CFD-Post 等附加派生量，L34061-34095）；**Fluent 内部后处理一个都不用勾**。你截图里 114 个附加量全选中＝无谓增大 dat、拖慢读写；建议取消附加量、只留标准量〔我的建议〕。Strain Rate、Cell Courant 等内部后处理直接可用，不依赖此对话框。

---

## 3. 中心放置约束下的叶片修改方向

**约束复述**：轴心居中不可改→《归因报告》主因 2 的"偏心"解不可用；但**叶片几何可以不对称**，偏心下移的流体力学作用（底部小间隙、破坏同步旋转）可由叶片本身承担〔推断〕。

| 优先级 | 叶片动作 | 目标值（依据） | 验收量 | 风险 |
| :-- | :-- | :-- | :-- | :-- |
| 1 | **加大螺带外径** 900→1100 mm | d/D 0.643→0.786 复现 C；手册推荐 0.9~0.98 不冒进（C 已验证 0.786） | T2 死区↓、T4↑、T3 功率升幅预算 | 功率/轴载荷升，需校核 |
| 2 | **底部局部下探**：下侧螺带半径加大或底刮板，使**底部最小间隙≈70~100 mm**，其余位置保持居中对称 | 复现 C 底隙 70 mm 的扫掠效果，轴心不动；永田 L3061-3065 刮板更新传热层 | T2 釜底分区、τ_w 底部 | 下探侧载荷不对称→轴弯矩，需校核；刮板增剪切约 2 倍功率（永田 §10.5），**剪切敏感乳液慎用、先小试** |
| 3 | **支撑间距 1185→800 mm** | 复现 C；刚度↑挠曲↓ | T5 尾部不升 | 支撑增多＝扰流点增多，T5 复查 |
| 4 | **轴向长度 2700→2380 mm、包角 300°→270°** | 复现 C；减少气相空转与液面拍击 | T6 定性、T3 波动 | 需确认 C 轴向偏移方向〔待定〕，居中约束下轴向偏移可不做 |
| 5 | 棱边圆角保持、内壁镜面检查 | 书 L9639/L2596 | 清釜/结壁现场 | 工时 |

**不建议**：提转速（手册 L1586-1590 层流死区提转速反致沟流；书 L2486 提剪切加剧凝聚）〔已核实方向〕。

**决策逻辑（给客户讲）**：T1/T2 告诉你"死区在哪"→动作 1/2 扫那里；T4/T3 告诉你"循环够不够"→动作 1 的直径下限；T5 告诉你"剪切尾部有没有超标"→动作 2 刮板与否的否决项；T6 告诉你"液面拍击要不要管"→动作 4。**改完重算同一套六量，向 gai/C 口径靠拢，最终以试产石蜡≤10 kg、破乳≤6~10 kg 校验**（《归因报告》§5.4）。

---

## 4. 砍掉量的去向（同意你的判断，补一句理由）

| 原量 | 处理 | 理由 |
| :-- | :-- | :-- |
| Q9 混合时间（UDS 示踪） | 砍 | 需重算示踪；T4＋T1 已代理宏观均匀；客户会议不需要 |
| Q11 近壁停留 | 砍 | 与 T2 近壁分区＋τ_w 信息重复；停留估计本身是低速×长度的粗代理 |
| Q12 支撑局部扰流 | 砍 | "只改叶片"约束下支撑跨距虽可改但优先级低；其效应并入 T5 尾部判读，不单独出图 |
| Q6 d_SM 绝对值 | 降级 | 只保留 ε 相对比较（式 1-5），不报粒径 |
| Q4 γ̇ 独立云图 | 并入 T5 | 尾部体积占比已含 γ̇ 信息 |
| Q10 | 保留为 T6 条件交付 | 客户已见液位上升，必须给口径，但定量以 G 门为前提 |

---

## 5. 开会前检查单（G 门，按序）

1. δ_m 时程图（<1%？）□
2. 残差/每步收敛截图 □
3. Courant 打印值 ≤ 推荐 □
4. 设置核对五项（《液位报告》§4）□
5. 两釜同阈值/同截面/同色标/同窗声明页 □
6. T6 交付级别声明（定量/定性）□
7. 客户口径稿（《液位报告》§6，X 填实测）□

---

## 6. 诚实边界

- 〔待定〕yuan/gai 与 A/B/C/D 对应关系；旋转轴实际方向；dat 是否含时均场；表达式能否进积分下拉（间接证据，给了明文替代路线）。
- 〔已核实未找到〕UG 无搅拌釜功率数专章；Histogram 无体积加权；寄存器不能进体积报告；Fluxes 无体积流量。
- 〔推断〕γ_c=50 s⁻¹ 档位、0.02·v_tip 阈值、底部下探 70~100 mm 均为我的建议值，无库内原文，须声明。
- 本手册不运行任何算例；所有"预期"是判读指引，不是结果。

## 7. 原始文档恢复说明

桌面《未命名.md》已不存在、回收站无同名项（已查）。会话归档存有逐字原文，已恢复为 `70-workdocs/未命名_恢复自会话归档.md`（内容＝原表＋原工艺＋原五项要求，未改一字）。恢复件与原件的差异：无（逐字恢复）；若你本地另有备份，以你的备份为准。

## 附录：UG 出处索引（本手册新增引用）

| 内容 | UG 行号 |
| :-- | :-- |
| Volume Integrals 路径/Report Type/相选择 | L118022-118036、L157759-157839 |
| Fluxes 无 Volume Flow Rate；Surface Integrals 有 | L117606-117638、L117972 |
| Forces/Moments 路径、Moment Center/Axis、wall only、分列 | L117846-117886 |
| Moment Report Definition、Average Over、Report File/Plot | L116980-117018、L165064-165142 |
| Expression Report Definition | L117264-117290 |
| Volume Report Definition；寄存器禁入；expression volume 可入 | L116908-116956 |
| Expression Volumes 对话框直接写表达式 | L110551-110619 |
| Field Variable Register（Cells Less Than、Create Volume Surface） | L110963-111057 |
| Named Expressions 入口；IF/AND/max；禁链式比较 | L34813、L34396-34433 |
| 表达式 token：Velocity.x、VolumeFraction(phase='water')、TurbulenceDissipationRate、StrainRate | L34638-34640、L34961、L35555、L36707 |
| 表达式进后处理类别 Expressions...；积分下拉间接证据 | L34945-34965、L118407、L118697-118701 |
| 3D 柱坐标速度轴＝reference zone 旋转轴 | L118489-118497 |
| Data Sampling for Time Statistics；Mean 变量；周期态后取样 | L105612、L35508-35537、L55157 |
| Contours/Vectors/Compose/Log Scale/Save Picture | L160673、L112237、L113225-113231、L113968、L33829 |
| Histogram 按单元计数、无体积加权 | L116053-116073 |
| Data File Quantities 仅外部后处理 | L34061-34095 |
| 滑移网格后处理 interface 单侧、Mesh Motion 轴 | L55141-55157、L41587-41599 |
| Courant 打印与推荐、Moving Mesh CFL | L87779、L105994、L106018-106052 |
| Report Files 瞬态按 time-step | L117314-117328、L165408 |
| Iso-Surface 入口与选项 | L110391-110437 |
| Export Solution Data（ASCII 逗号分隔＝CSV 实质） | L32731、L32809-32815 |