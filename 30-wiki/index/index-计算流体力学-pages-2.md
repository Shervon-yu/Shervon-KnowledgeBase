# 索引：计算流体力学 · pages —— 知识页（第 2 / 5 块）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## pages —— 知识页

| 页面 | 摘要 |
|:---|:---|
| [[FluentPEMFC入口条件计算器-输出用途与多入口拆分]] | PEMFC 的入口条件计算器只做单位/变量换算：根据给定的参考电流、膜面积、两侧入口温度、相对湿度、压力与化学计量比，输… |
| [[FluentPEMFC冷却通道-自动混合材料与组分归属]] | 在 PEMFC 中启用 Enable Coolant Modeling 会自动创建名为 pem+cool-mixture… |
| [[FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率]] | 在 PEMFC 模型中启用 Anisotropic E-cond. in GDL/MPL 后，用于多孔电极的固体材料原有… |
| [[FluentPEMFC后处理-UDS与UDM分配速查]] | 本表查 §32.1 PEMFC 附加模块加载后的默认 UDS（用户自定义标量） 与 UDM（用户自定义内存） 分配及后处… |
| [[FluentPEMFC外部端子边界-阳极接地与阴极符号]] | PEMFC 仿真中，阳极端子的电势 UDS-0 必须锚定为接地电压（0），无论阴极侧采用总电压还是总电流条件；阴极端子在… |
| [[FluentPEMFC接触电阻-单侧施加与加倍规则]] | PEMFC 的 Contact Resistivity 只会施加到 wall 与 porous jump 类型界面；在 … |
| [[FluentPEMFC模块-UDF自动挂接与源项恢复]] | 在 PEM Fuel Cell Model 对话框点击 OK 或 Apply 后，Fluent 会自动把一组 UDF 挂… |
| [[FluentPEMFC模型选项-默认状态与适用条件速查]] | 本表查 PEM Fuel Cell Model → Model 选项卡的开关与默认状态，用于确认某选项控制什么、启用后还… |
| [[FluentPEMFC电气系统设置-三种方式速查]] | 本表只回答 PEM Fuel Cell Model → Model 选项卡 → Electrical System Se… |
| [[FluentPEMFC附加模块-三维双精度与不兼容项]] | Ansys Fluent 的 PEMFC 附加模块仅支持三维，必须用三维双精度（3D double-precision）… |
| [[FluentPEMFC附加模块-安装与加载入口]] | PEMFC 模块随标准 Ansys Fluent 安装放在 addons/pemfc，包含 UDF 库与预编译 Sche… |
| [[FluentPhase-lag接口-创建谱描述与初始化流程]] | 两种 GUI 方法： |
| [[FluentPhase-lag方法-适用用例与官方支持模型]] | 涡轮机械几何/流动具有旋转周期性，可用周期界面缩小模型；当流动周期性与几何周期性不匹配时普通周期界面不可靠。Phase-… |
| [[FluentPolyHexcore-三项控制开关与适用条件]] | Poly-Hexcore Controls 对话框的三项开关及生成步骤中的参数（§7.13.1，#L27899-#L27… |
| [[FluentPolyHexcore-串行对象法前提与多面体过渡构成]] | Poly-Hexcore 网格同时含多面体与 hexcore 单元，是 poly 与 octree hexcore 算法… |
| [[FluentPrism-ScopedPrisms与阶梯化规则]] | Scoped Prisms（对象法）的碰撞规避分两步：先按 Gap Factor 与 Max Aspect Ratio … |
| [[FluentPrism-ZoneBasedPrisms生成流程]] | 用 zone-specific 参数生成棱柱：独立从 Mesh → Prisms... 进入，或在 Auto Mesh … |
| [[FluentPrism-保持正交性的参数与风险]] | 保持正交的两条途径：把 Direction 页的 Max Angle Change 调小以平缓每层法向变化；或显式给 O… |
| [[FluentPrism-多Zone同时生长的层数规则]] | 多 zone 同时生长时：相邻 zones 必生相同层数（通常取较小值）；非相邻 zones 的层数来源取决于入口——P… |
| [[FluentPrism-生成的新Zone命名与默认类型]] | （#L26143-#L26161） |
| [[FluentPrism-相邻Zone作为棱柱侧面的判据]] | 相邻面 zone 被用作棱柱侧面或投影重划，须同时满足：①与生长棱柱的边界 zone 共享节点、接触处无自由节点；②该 … |
| [[FluentPrism-碰撞收缩与GapFactor规则]] | 近邻区棱柱层将相交时的生长控制（#L26431-#L26467）。 |
| [[FluentPrism网格生成问题排查树]] | 棱柱生成最常见的六类问题：方向、重划失败、节点过多/过少或未知面组合、负体积/左手面/高偏斜、长得太远、层边缘棱柱高度大… |
| [[FluentProfile检查删除与查看流程]] | 每个 profile 文件含一个或多个 profiles，每个 profile 含一个或多个 fields；Fluent… |
| [[FluentProfile类型与插值口径速查]] | 可读入 Fluent 的六种 profile 类型、数据点形式与规模、Fluent 对每类采用的插值方法，以及径向/轴向… |
| [[FluentProfile配置与使用流程]] | Profiles 可作边界条件、cell zone 条件及离散相初始条件；Fluent 提供灵活的 profile 定义… |
| [[FluentProfile重定向与周期复制流程]] | 目标与前提：可把现有 profile 改朝向，用于空间中任意位置的边界（例：把某朝向入口的实验数据用于模型不同空间朝向的… |
| [[FluentRANS网格-剪切层至少约10个法向单元]] | RANS 网格并非只看 y+ 一个数。用户指南指出：从湍流建模角度看，网格生成最重要的要求是相关剪切层（shear la… |
| [[FluentRapidOctree-BaseLength与尺寸级别规则]] | Rapid Octree 的 Base Length 不是手填参数，而是几何包围盒的最大跨度；后续最大单元尺寸、边界单元… |
| [[FluentRapidOctree-ImproveGeometryResolution机理与代价]] | Improve Geometry Resolution（IGR）只在 Boundary Projection 下可用：它… |
| [[FluentRapidOctree-VolumeSpecification五个选项速查]] |  |
| [[FluentRapidOctree-坏单元修复决策（500阈值）]] |  |
| [[FluentRapidOctree-多面体过渡参数取值速查]] |  |
| [[FluentRapidOctree-尺寸与细化选项速查]] |  |
| [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]] |  |
| [[FluentRapidOctree-层数不同的相邻区过渡处置]] |  |
| [[FluentRapidOctree-棱柱层细分与多面体过渡规则]] | Rapid Octree 的多层棱柱不是先从边界向外生长，而是先建内部网格，再把边界附近的各向同性单元层细分、调整为各向… |
| [[FluentRapidOctree-边界处理方式与几何容差]] |  |
| [[FluentRapidOctree-默认质量度量OrthoSkew]] | 使用 Rapid Octree mesher 时，质量度量默认改为 ortho skew（Ortho Skew）（§6.… |
| [[FluentReportMeshSize-网格规模统计与ReportNumberMeshed]] | Report Mesh Size 对话框中各统计字段与选项的含义（§6.3.2 #L19768-#L19770）。 |
| [[FluentRGP表-导入启用与饱和性质引用]] | Real Gas Property（RGP）表以温度、压力的函数提供热力学与输运物性；材料按真实流体处理，等效于立方 E… |
| [[FluentROM定义-启用插件到选择变量区域流程]] | 目标：在 Fluent 中定义 Reduced Order Model（ROM），即选定用于降阶的变量、区域与输入/输出… |
| [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]] | 目标：把 ROM 求解/评估得到的标量值导出为 Fluent Profile 文件，供其它工具或后续分析使用（§35.3… |
| [[FluentROM评估-从WorkBench导入到Fluent评估流程]] | 目标：把 Workbench 中建立并导出的 ROM（.romz）加载到 Fluent 系统，在允许的参数范围内快速评估… |
| [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]] | 本页汇总 Fluent 2024 R2 对 Reduced Order Model（ROM）的已声明限制：哪些模型/网格… |
| [[FluentS2S信息报告-视因子与辐射量报告流程]] | S2S 模型下，可查看从一个区到任意另一个区的视因子（view factor）与发射辐射值，并在控制台或独立文件生成报告… |
| [[FluentS2S视角因子-GPU加速限制与CFF不支持]] | 1. 仅 node-0 上存在且仅存在一张 NVIDIA GPU（#L124100-#L124140）。 |
| [[FluentSAS启用流程与可用底层模型]] | Scale-Adaptive Simulation（SAS）是一种模拟非定常湍流的方法，可与大多数基于 ω 的 URAN… |
| [[FluentScopedPrisms-控件选项与限制速查]] | Scoped Prism 控件的选项、文件与约束（#L26747-#L26809）。 |
| [[FluentSDES与SBES启用条件与Update-Interval限制]] | SDES（Shielded Detached Eddy Simulation）与 SBES（Stress-Blended… |
| [[FluentSkewness-Based节点平滑-适用网格与停止判据]] | 查询 Meshing Mode 的 Mesh → Smooth → Skewness-Based...。它通过移动节点降… |
| [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]] | SOFC Model with Unresolved Electrolyte 只能以 3D、double-precisi… |
| [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]] | 首次启用 SOFC With Unresolved Electrolyte 模型时，Fluent 自动把求解设置改为压力… |
| [[FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流]] | 在 §32.3 SOFC With Unresolved Electrolyte 模型中，支持 shell conduc… |
| [[FluentSOFC未解析电解质模型-模型参数选项速查]] |  |
| [[FluentSOFC未解析电解质模型-电化学默认参数速查]] |  |
| [[FluentSOFC未解析电解质模型-电导率温度式与适用温度]] | 启用 Enable Electrolyte Conductivity Submodel 后，电解质离子电导率（或电阻率）… |
| [[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]] | 该模型的 UDM-0 Interface Current Density 是电场求解中在电解质面计算的电流密度（原文单位… |
| [[FluentSOFC未解析电解质模型-迂曲度与有效扩散系数]] | Fluent SOFC With Unresolved Electrolyte 模型在 Electrode and Po… |
| [[FluentSpalartAllmaras模型设置选项速查]] | 选择 Spalart-Allmaras（SA）单方程模型后，Viscous Model 对话框提供的选项集合见 §15.… |
| [[FluentSquish-面与单元定义公式]] | Squish 量化单元相对其各面的非正交性，定义为 $1-\boldsymbol{A}\cdot\boldsymbol{… |
| [[FluentSRS时间步-CFL小于1的建议判据]] | SRS 要在时间上解析湍流结构，时间分辨率主要由所选时间步长决定（§15.2.4.1 #L61815）。指南给出的建议是… |
| [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]] | SRS（Scale-Resolving Simulation）指至少对一部分流场区域解析至少一部分湍流结构的模型，作为 … |
| [[FluentSRS空间离散选型-CD与BCD]] | SRS 模型工作在网格分辨率极限附近，最小尺度与网格间距、时间分辨率同量级，空间离散必须在精度与稳健性之间平衡（§15.… |
| [[FluentSutherland与幂律黏度-系数与默认空气值]] |  |
| [[FluentSystemCoupling耦合-Fluent Input输入选项选型]] | 在 System Coupling 的 participant → Execution Control → Fluent… |
| [[FluentSystemCoupling耦合-Fluent侧设置要点]] | Fluent 侧在启动 SC 耦合前必须开的设置与会被 SC 接管的时间步/迭代口径（#L133356-#L133425… |
| [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]] | FSI 耦合步中流体网格折叠/负体积、动边界附近边界层棱柱畸变、交界面与非 FSI 边界（如出口）相交处网格抖动、耦合求… |
| [[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]] | FSI 中流体网格随边界位移，光顺方法决定位移如何扩散到流场内部并守住网格质量（#L133426-#L133765）。 |
| [[FluentSystemCoupling耦合-FSI接触检测设置流程]] | 让流体侧“两表面靠近即阻断流动/限位”与结构侧“运动边界被周围表面限制偏移”互相配合，避免压扁网格且无需改几何或网格（#… |
| [[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]] | FSI 动网格重划时，最小长度尺度（Lmin）与最大长度尺度（Lmax）的推荐起点是 0.4Lmin 与 1.4Lmax… |
| [[FluentSystemCoupling耦合-力与位移的传递定义]] | Fluent 传到 System Coupling 的壁面力为 |
| [[FluentSystemCoupling耦合-力参考压力设置示例]] | 传给 System Coupling 的力等于表压减去所设 Reference Pressure 再乘面积（见 Flue… |
| [[FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤]] | 做 Fluent–Mechanical 的单向 FSI 时，在把 Fluent 的 Solution 单元连接到 Mec… |
| [[FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径]] | 双向热耦合收敛慢时，当 HTC 计算所用的近壁温度值接近壁温、不能很好代表自由流温度（常见于网格第一层节点就落在边界层内… |
| [[FluentSystemCoupling耦合-可传递变量速查]] | 在 System Coupling 中按 Display Name（内部名）指定数据；方向 Input=结构→流体，Ou… |
| [[FluentSystemCoupling耦合-在SC界面作为参与方运行流程]] | 在 System Coupling 的任一用户界面（GUI 或 CLI）中运行耦合分析并让 Fluent 作为参与方；前… |
| [[FluentSystemCoupling耦合-增量位移传递口径]] | Fluent 从 System Coupling 收到的 displacement 数据是当前时间步的增量位移（自上一时… |
| [[FluentSystemCoupling耦合-多孔跳跃边界力传递]] | porous jump 的传力取决于它夹在何处：夹在两个流体区之间（或流体区内的内部区域）时，传递的是跨该跳跃的净力——… |
| [[FluentSystemCoupling耦合-排错日志文件速查]] | Fluent 运行目录中的文件（独立 Fluent 的 FFF 目录 / Workbench 设计点目录下的 Fluen… |
| [[FluentSystemCoupling耦合-支持能力与限制]] | System Coupling 让 Fluent 与 Mechanical、Maxwell 等参与方交换数据（FSI、热… |
| [[FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程]] | 在 System Coupling 案例重跑前，若从 System Coupling 的 Solution 单元执行 C… |
| [[FluentSystemCoupling耦合-许可口径]] | 每个耦合参与方产品（如 Fluent、Mechanical）都需要各自独立的许可；System Coupling 基础设… |
| [[FluentSystemCoupling耦合-运行方式与输入文件]] | 在参与方 UI 里设物理，在 System Coupling（SC）界面启动耦合服务、加载参与方、设耦合分析值并自动启动… |
| [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]] | 重启耦合分析需要耦合服务与每个求解器在对应重启点都有数据；Fluent 会按 System Coupling 的请求自动… |
| [[FluentTransition-k-kl-omega模型设置选项速查]] | Transition k-kl-ω 是基于层流动能 kl 的转捩模型；其 Viscous Model 对话框选项很少，见… |
| [[FluentTransitionSST模型设置与转捩关联UDF钩子速查]] | Transition SST 模型（又称 γ-Reθ 模型）在 Viscous Model 对话框中的选项与可定制 UD… |
| [[FluentTurboNRBC特征波与Fourier修正公式]] | Turbo-specific NRBC 把线性化 Euler 方程变换为特征变量形式 $\tilde Q=T^{-1}C… |
| [[FluentTurbo特定NRBC设置流程]] | Turbo-specific NRBC 基于边界解变量的 Fourier 变换，让压力波“穿出”边界而不产生伪反射；仅密… |
| [[FluentTWM叶片颤振-相位角与气动阻尼功符号判据]] | TWM 对所有叶片给定网格位移，假定叶片以固有频率振动，相邻叶片有相位差 IBPA；相位沿叶片依次滞后或超前，形成行波（… |
| [[FluentUDF与表达式已知限制]] | 本页按“主题或使用场景 → 已知限制/规避”查 2024 R2 用户指南 §1.3 中表达式、UDF 与参数化研究 jo… |
| [[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]] | 用 DEFINEREPORTDEFINITIONFN(函数名) 定义的用户自定义报告函数必须返回一个 real 值；函数… |
| [[FluentUDM-legacy数据后处理输出条件]] | 《Ansys Fluent User's Guide》§52.2.131（#L169164-#L169166）说明 le… |
| [[FluentUDRGM-限制与函数库编写编译加载流程]] | UDRGM 允许自写真实气体模型，支持单组分、多组分混合、多相、体积反应。限制：同一问题只能有一个 UDRGM 材料（f… |
| [[FluentUDS对流项选项-全局适用规则]] | 《Ansys Fluent User's Guide》§52.2.133（#L169266-#L169278）说明 Us… |
| [[FluentUDS扩散率-各向同性与各向异性选项速查]] | 一般形式扩散项 $\nabla\cdot(\boldsymbol{\Gamma}\cdot\nabla\phi^k)$（… |
| [[FluentUDS方程-单相通量与多相混合口径]] | 单相 UDS 输运方程为 $\partial(\rho\phik)/\partial t+\partial/\parti… |
| [[FluentUDS设置流程-单相与多相差异]] | 创建 UDS 的入口是 Parameters & Customization → User Defined Scalar… |
| [[FluentVanWinkle方程推算穿孔板惯性阻力系数]] | 方孔、等边三角形孔距的穿孔板在湍流下，用 Van Winkle 等人的经验式换算 Fluent 多孔输入：垂直板面方向的… |
| [[FluentVBM叶尖损失-二次阻尼与修正Prandtl因子]] |  |
| [[FluentVBM叶片桨距与挥舞-周期系数及有效角公式]] | 叶片桨距角是叶片相对旋翼盘平面的角度；一阶近似（忽略叶片扭转变形与其他谐波）由基准总距角与周期变距项组成（§18.2.4… |
| [[FluentVBM启用条件-仅3D并行且不支持多相无黏]] |  |
| [[FluentVBM场变量-15项单元变量清单]] |  |
| [[FluentVBM嵌入盘EDM-网格连续性与盘厚范围]] |  |
| [[FluentVBM报告-Rotor_xx_Loads与逐项报告定义]] | 说明：Table 18.3 中 Definition - Quantity 与 Definition - Coeffic… |
| [[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]] |  |
| [[FluentVBM旋翼输入-默认参数与保存口径]] |  |
| [[FluentVBM浮动盘FDM-生成步骤与字段命名]] | 对每个 Active Rotor Zone 点击 Create Floating Disk 后，依次执行（§18.3.2… |
| [[FluentVBM翼型数据文件格式-表项上限与攻角范围]] |  |
| [[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]] |  |
| [[FluentVOF-DPM模型转换设置流程]] | 使用 3D、非稳态 VOF；已建立液团/界面区域。 |
| [[FluentVOF主相与次相定义流程]] | 已启用 VOF 模型并创建所需流体/颗粒材料。 |
| [[FluentVOF向DPM模型转换]] | 适合需要把 VOF 解析的离散液团转为 DPM 颗粒追踪的场景；先核对求解器与维度限制。 |
| [[FluentVOF明渠波浪初始化与数值沙滩设置流程]] | 明渠波浪边界已配置；数值海滩需给定消波几何与阻尼参数。 |
| [[FluentVOF明渠波浪边界条件与数值海滩]] | 查询键为明渠波浪边界的波型、风速、波谱参数与 TUI 设置项。 |
| [[FluentVOF明渠流启用与设置流程]] | 已启用 VOF；边界类型与入口/出口组已确定。 |
| [[FluentVOF明渠流边界条件]] | 查询键为明渠流边界类型、所属入口/出口组、参数公式与限制条款。 |
| [[FluentVOF显式子时间步与每迭代求解设置流程]] | 已启用显式 VOF 时间推进并需要控制界面稳定时间步。 |
| [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]] | 稳态 VOF 优先考虑伪瞬态推进；需判断何时用自动时间步、何时改固定。 |
| [[FluentVOF相局域紧致格式与显式时间步设置]] | 查询键为 slope limiter 取值、启用入口与混合规则。 |
| [[FluentVOF相设置与表面张力黏附]] | 查询键为表面张力/黏附模型、系数默认值、TUI 默认值与适用限制。 |
| [[FluentVOF耦合水平集启用与网格自适应流程]] | 已启用 VOF 模型；网格自适应需先初始化并已有可用流场。 |
| [[FluentVOF高级稳定控制TUI与相壁热流速查]] | 查询键为 TUI 稳定控制项、默认开关/数值与时标公式。 |
| [[FluentWorkbench集成与外部耦合限制]] | 本页按“Workbench/外部耦合使用场景 → 已知问题与规避”查 2024 R2 用户指南 §1.3。括号内编号为手… |
| [[FluentWrapping-FixHoles孔洞探测与修补选项]] | Wrapping 的 Fix Holes 工具用于在细化后探测并修补输入对象中的孔洞（#L24834-#L24960）。 |
| [[FluentWrapping-几何恢复等级与分辨率因子]] | Low/High 与分辨率因子只影响采样与恢复质量，不改变输入几何；不可用其替代薄缝的尺寸细化解。 |
| [[FluentWrapping-尺寸下限与孔洞薄缝规则]] | Wrapping 成功的前提是尺寸场可解析且输入缺陷尺寸小于包裹笛卡尔单元；否则报错、孔洞被忽略或薄缝解析不足（#L24… |
| [[FluentWrapping-算法步骤与适用边界]] | Wrapping 在带间隙与重叠的输入几何上覆盖笛卡尔网格，沿包围材料点的非相交区域边界抽取并投影，得到连接良好的水密面… |
| [[FluentXY图-节点值与单元值的选择判据]] | 想看清多孔介质、2D fan 边界、激波等间断时，XY 图必须关闭 Node Values（改用单元值）；否则节点平均会… |
| [[FluentXY图与直方图-数据来源与选项速查]] | 本页按功能入口汇总 XY 图（解数据、外部数据、Data Sources、Profile、周向平均）、残差图、直方图以及… |
| [[Fluent三维风扇区动量源项公式]] | Fluent 3D Fan Zone 用一个环形（toroid 形）fluid cell zone 代表叶轮叶片扫掠体积… |
| [[Fluent三维风扇区设置流程与限制]] | 在流体区用 3D Fan Zone 以分布动量源模拟轴流风扇（环形叶轮扫掠体积）；其优点是能算旋流与径向速度、可与 MR… |
| [[Fluent与GT-POWER耦合边界设置流程]] | GT-POWER 用户可基于 GT-POWER 中的信息定义 Fluent 时变边界条件；仿真中每时间步两程序互传边界信… |
| [[Fluent与WAVE耦合边界设置流程]] | WAVE 用户可基于 WAVE 中的信息定义 Fluent 时变边界条件；仿真中每时间步互传边界信息（《Ansys Fl… |
| [[Fluent二次曲面-Type对应方程与系数写法速查]] | 《Ansys Fluent User's Guide》§52.2.95（#L166636-#L166712）说明如何用二… |
| [[Fluent二次曲面-输入必须使用SI单位]] | 《Ansys Fluent User's Guide》§52.2.95（#L166636-#L166712）对 Quad… |
| [[Fluent二次曲面表面创建流程]] | 用于在线（2D）、平面（3D）、圆（2D）、球（3D）或一般二次曲面上显示数据：直接输入定义它的二次函数系数来显式指定表… |
| [[Fluent二维与轴对称积分量-单位深度与弧度口径]] | Fluent 中二维算例的积分量一律按单位深度（1 m）计算；要让它对应真实几何深度，唯一办法是在 Reference … |
| [[Fluent二面角-仅适用面且范围0到180]] | Dihedral Angle 是仅适用于面（faces）、不适用于单元（cells）的质量度量，定义为相邻面法向之间的夹… |
| [[Fluent云图与矢量图-范围显示规则]] | 《Ansys Fluent User's Guide》§52.2.17、§52.2.122、§52.2.123、§52.… |
| [[Fluent代数与间歇转捩模型启用选项速查]] | 代数转捩（gamma-algebraic，又称 Algebraic Transition Model）与间歇转捩（gam… |
| [[Fluent代数多重网格AMG-循环类型与粗化松弛参数]] | 代数多重网格（AMG）在多数情况下不需要用户干预；仅当收敛困难，或想用更激进的设置压缩总求解时间时，才监控并修改参数（§… |
| [[Fluent仿真报告-多会话服务器风险与已知限制]] |  |
| [[Fluent仿真报告-结构布局与生成定制规则]] | 1. Generate 在 Simulation Reports task page 底部；首次可能较慢（启动 Flue… |
| [[Fluent会话记录-journal与transcript的范围差异]] | 要留下可重放的命令序列/自动化批处理，还是留下本次会话完整输入输出以便日后查阅，决定选 journal 还是 trans… |
| [[Fluent传热-三种机理与能量方程变体]] | 传热可按 导热（conduction）、对流（convection）、辐射（radiation） 三种主要机理发生；An… |
| [[Fluent传热分步求解-解耦与耦合策略选择]] | 预测传热时，往往最有效的策略是先算等温流场，再加入能量方程的计算；具体做法取决于流动与传热是否耦合（§16.2.2.4，… |
| [[Fluent伪时间方法-局部与全局时间步及松弛]] | 伪时间法是求解时可选的一种形式化隐式欠松弛（§36.14，#L106150-#L106154）。启用前先确定求解器与时间… |
| [[Fluent伴随后处理-Adjoint Reporting标量报告流程]] | 在已得到伴随解的前提下，对单个边界的观测量灵敏度做标量数值报告；入口 Design → Gradient-Based →… |
| [[Fluent伴随后处理-形灵敏度正方向与最优位移]] | Fluent 伴随后处理中 Normal Shape Sensitivity 是形灵敏度的法向分量（去掉面内分量），正号… |
| [[Fluent伴随后处理-形灵敏度重光滑方法选型]] | 后处理中要把形灵敏度显示得不受网格疏密影响并光滑（原始单元灵敏度除以单元体积；#L130132-#L130134、#L1… |
| [[Fluent伴随残差诊断-不收敛原因与命令]] | 伴随残差不收敛、下降慢或局部残差高（默认判据见 Fluent伴随求解-停止判据与残差诊断）。 |
| [[Fluent伴随求解-§48.2子页导航与主题速查]] |  |
| [[Fluent伴随求解-一次只选一个观测量与灵敏度符号]] | 可定义多个观测量，但每次伴随计算只使用 Observable 列表中当前高亮选中的一个；Evaluate 计算其当前值并… |
| [[Fluent伴随求解-一致性检查-Warning与Error]] | 在初始化伴随求解器或评估观测量时、迭代开始之前，Fluent 执行一致性检查（#L129129）：Warning 只说明… |
| [[Fluent伴随求解-停止判据与残差诊断]] | Adjoint Residual Monitors 对话框（Design → Gradient-Based → Moni… |
| [[Fluent伴随求解-形状变形的网格变形方法选型]] | Design Tool 把形灵敏度转成实际网格变形；先选变形方法（Morphing Method）与约束方法（Const… |
| [[Fluent伴随求解-控制变量范围与网格拓扑固定]] | 伴随灵敏度所对的控制变量 $c$ 包括：所有用户设定的边界条件值、网格节点位置（内部与边界）、材料物性与模型参数；不包括… |
| [[Fluent伴随求解-模型适用范围]] | Fluent 伴随求解器只对稳态单相流或理想气体（层流或湍流 $k$-$\varepsilon$/$k$-$\omega… |
| [[Fluent伴随求解-残差最小化稳定化]] | 残差最小化是 GMRES 型的 Krylov 子空间最小残差法，保证总伴随残差在迭代中下降（“精确”的残差下降，区别于耗… |
| [[Fluent伴随求解-源项UDF的导数要求]] | 伴随求解需要源项对流动变量的偏导来构造伴随方程右端与灵敏度。若用户通过编译型 UDF 为动量方程或标量输运方程（能量、湍… |
| [[Fluent伴随求解-稳定化方案]] | 伴随方程线性，高雷诺数、强剪切、复杂几何下小尺度不稳定会增长并波及全计算域；需在 Stabilization Setti… |
| [[Fluent伴随求解-耗散稳定化]] | 耗散稳定化在伴随方程中引入非线性阻尼，并用跟踪标记把阻尼只作用于识别出的不稳定区域（#L128761-#L128779）… |
| [[Fluent伴随求解-表达式约束]] | 用于伴随观测量的表达式必须是对流动变量可微、且只含支持的变量与运算的形式：不得含 Flux functions、Repo… |
| [[Fluent伴随求解-观测导数后处理与场变量]] | 离散伴随原始解是每单元一个值；为得到不受网格疏密影响的视图，手册建议把单元灵敏度除以单元体积来观察（#L130132-#… |
| [[Fluent伴随求解-观测量定义与表达式约束]] | 入口：Design → Gradient-Based → Observable...（Manage Adjoint Ob… |
| [[Fluent伴随求解-适用模型与边界条件限制]] | 本页按「物性/边界类型」查伴随求解允许的函数或边界类型。这些要求是伴随求解器的建模限制，不是常规流动求解器的严格条件（#… |
| [[Fluent伴随求解器-离散伴随原理]] | 伴随求解器在常规流动求解器之上增加一个求解过程，用一次计算给出一个标量观测量对极多输入的灵敏度（#L128353-#L1… |
| [[Fluent伴随解-伪时间推进格式]] | 离散伴随方程用基于伪时间推进的预处理迭代求解（式 48.41）：在左端矩阵（流动方程雅可比转置）之外加形如 $\dfra… |
| [[Fluent伴随解-用途与公式速查]] | 键＝伴随解的用途；值＝公式、做法与正负号含义。公式编号沿用原书；线范围见各行。 |
| [[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]] | Volume Integrals 报告对所选 cell zones（单元区）上的指定场变量求体积、和、极值、体积分、体积… |
| [[Fluent体积分数截断与专家选项速查]] | 查询键为截断阈值、Expert Options 开关与 flotsam 过滤参数。 |
| [[Fluent体积区域-重算覆盖命名与合并删共享面]] | 重新计算体积区域会把先前所有区域名与类型覆盖（取自所选 mesh 对象的 face zone labels）。区域合并时… |
| [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]] | 用途：按单元体积大小（magnitude）或体积变化（change）标记单元（#L111099）。 |
| [[Fluent体网格-体积区域的计算验证与更新]] | 体积区域是有限、连续、可接收体网格的域，由协调连通表面网格与材料点计算。下表为三项操作的分工速查（#L22546-#L2… |
| [[Fluent体网格变换-旋转平移复制流程]] | 目标：对已生成的体网格施加平移或旋转变换，可选择复制若干份，或直接变换原网格（#L14106、#L14138-#L141… |
| [[Fluent体网格挤出-操作流程与限制]] | 目标：在已生成体网格后，用一个或多个共面边界把体网格向外延伸（#L14172、#L14180）。 |
| [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]] | Auto Mesh 的体积填充方法各有几何与算力适用面（#L25250-#L25292）。 |
| [[Fluent偏好设置-作用范围与存储位置]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent光照-三种插值方法与平滑着色条件]] | Fluent 对显示表面着色时按顶点颜色/法线插值方式分为三种光照方法（§40.2.8，#L114084-#L11416… |
| [[Fluent光线追踪渲染-启用入口与限制]] | 1. 先显示要做光线追踪的图形对象（网格、云图、矢量、迹线、颗粒轨迹、LIC、场景均可）；网格对象配合真实材质颜色效果最… |
| [[Fluent入口出口辐射边界-发射率与黑体温度]] | 入口/出口边界（如 Pressure Inlet、Velocity Inlet、Pressure Outlet）对话框的… |
| [[Fluent入口湍流参数估算公式]] | 入口/出口/远场边界需要给定输运的湍流量；Fluent 允许直接给 $k$、$\varepsilon$、$\omega$… |
| [[Fluent六自由度求解器-属性设置与单自由度约束]] | Six DOF 求解器让一个或多个刚体的网格运动由流场计算出的力与力矩决定：Fluent 在每个时间步对物面压力与剪切应… |
| [[Fluent共享拓扑-最大间隙距离上限判据]] | 单点断言：Apply Share Topology 中设定的最大间隙距离（Max Gap Distance for Jo… |
| [[Fluent关键帧动画-帧号插值与三种写出格式]] |  |
| [[Fluent内建单位制]] | Fluent 提供四套内建单位制：British、SI、CGS 和 "default"；它们在 Set Units 对话… |
| [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]] | Fluent 的 intrinsic FSI（内禀流固耦合）能力允许在同一个 Fluent 会话内完成单向或双向 FSI… |
| [[Fluent内禀FSI-完整设置流程]] | §28.2 只列出内禀 FSI 中与结构模型相关的设置步骤；其他材料属性、边界条件与模型仍按常规方式定义（《Ansys … |
| [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]] | 启用内禀 FSI 的结构模型（Structural Model）时，写出 case 与 data 文件只支持 Commo… |
| [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]] | Fluent 内禀 FSI 的结构求解器受单元类型限制：结构模型只支持特定的 2D/3D 单元，且该限制仅适用于固体区（… |
| [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]] | 本表汇总 §28.2 中结构模型的时间积分、线性求解器、稳定性与阻尼相关选项及其 TUI 命令。它们是设置流程第 10–… |
| [[Fluent内禀FSI-限制与不支持功能速查]] | 内禀 FSI 的结构求解在 Fluent 内完成，因此受一组模型、网格、边界与平台限制。下表按类别汇总 §28.1 列出… |
| [[Fluent内禀FSI-非协调界面仅支持流固界面]] | 内禀 FSI 的流固界面常出现固体侧网格与流体侧网格不协调：FEA 网格质量要求通常不像 CFD 网格质量那样苛刻，因此… |
| [[Fluent内置CHEMKIN机理-组分与反应数速查]] | Fluent 安装自带的四个 CHEMKIN 机理示例；物种数/反应数以手册 §19.1.1.3 列表为准（#L6981… |
| [[Fluent写Case与Data文件-扩展名与压缩规则]] | 《Ansys Fluent User's Guide》§52.1.14–§52.1.15（#L158617-#L1586… |
| [[Fluent冻结阵风建模-转子尾迹与定子势场施加流程]] | 冻结阵风（frozen gust）/入口扰动流建模用于降低涡轮机械叶排耦合（转子/静子干涉）仿真成本：从上游排的尾迹通常… |
| [[Fluent凝固热浮力与溶质浮力-启用流程与条件]] | 当存在热浮力与溶质浮力效应时，重力作用于随温度或组分浓度变化的密度会诱导域内流动。对多组分凝固问题，密度变化来自温度变化… |
| [[Fluent凝固熔化-后处理变量与可用条件速查]] | 对凝固/熔化计算，可在后处理对话框变量下拉列表的 Solidification/Melting... 类别中，根据同时启… |
| [[Fluent凝固熔化-纯溶剂熔化潜热须为正非零]] | 在 Fluent 凝固/熔化模型中，材料的 Pure Solvent Melting Heat（纯溶剂熔化潜热）是 Cr… |
| [[Fluent凝固熔化模型-设置流程与关键门槛]] | Fluent 的凝固/熔化（Solidification/Melting）模型设置流程只列出该模型自身所需的步骤；其他模… |
| [[Fluent几何参数化与探索-设置流程]] | 当设计条件用输入参数定义时，可用网格变形做几何参数化与参数化研究/分析；它不需要伴随求解，只依据指定设计条件探索几何改动… |
| [[Fluent几何导入-多匝线圈类表面的切分对策]] | 多匝线圈（multiple coils）这类缠绕在同一中心点附近的 CAD 几何会导致相邻匝之间的点投影歧义，从而使表面… |
| [[Fluent几何导入-默认长度单位与尺度回退规则]] | 在 Fluent Meshing 的 File → Import → CAD...（Import CAD Geometr… |
| [[Fluent分段线性与多项式物性-点数范围与越界取值]] |  |
| [[Fluent刚性化学-特征时间τ默认与密度基限温]] | Stiff Chemistry Solver 在压力基稳态用式 19.8 的化学特征时间 $\tau$，默认取单元内最小… |
| [[Fluent力报告-压力中心定义与不能保存为输出参数]] | Force Report 中的 Center of Pressure（CoP） 是使压力力矩关于该点为零的坐标位置；它是… |
| [[Fluent加厚火焰模型-适用流动与反应设置]] | Thickened Flame Model 仅可用于非稳态层流或湍流（LES/DES/SAS/SBES/SDES）火焰，… |
| [[Fluent加密CHEMKIN机理-求解器限制与禁用组合]] | 加密 CHEMKIN 机理只可与 CHEMKIN-CFD Solver 或 Relax to Chemical Equi… |
| [[Fluent加速DO辐射-适用限制与一阶迎风约束]] | 以下任一情形出现时，Fluent 自动回退标准 DO 并打印冲突信息（#L124140-#L124183）： |
| [[Fluent劣质网格数值处理-默认启用与修正阶次选型]] | 1. 正交性增强质心：solve/set/poor-mesh-numerics/orthogonality-enhanc… |
| [[Fluent动态分层-分裂坍塌判据与适用条件]] | 动态分层只适用于棱柱网格层（3D 多面体、六面体、楔形，2D 四边形）：按邻近运动边界的单元层高度 $h{min}$ 与… |
| [[Fluent动态区运动-类型与设置口径]] | 在 Dynamic Mesh → Create/Edit...（即 Dynamic Mesh Zones 对话框）中为每… |
| [[Fluent动态网格事件-类型清单与触发口径]] | 动态网格事件让网格与求解设置在指定时刻自动切换：在 Dynamic Mesh → Events... 对话框设置 At … |
| [[Fluent动态网格任务页-方法选项与重划默认值速查]] |  |
| [[Fluent动态网格重网格-统一重网格与方法型]] | 当边界位移相对局部单元尺寸很大时，仅用光顺会使单元质量退化甚至负体积；重网格把违反扭曲或尺寸准则的单元/面聚集后局部重划… |
| [[Fluent动态负载平衡-默认权重与触发间隔]] | 《Ansys Fluent User's Guide》§52.2.90（#L166024-#L166104）说明 Dyn… |
| [[Fluent动网格-特征检测与特征角口径]] | 动网格的边界重网格/光顺可能在单元面相交处把棱角倒角；对流动重要的棱角（"features"，可按角度范围识别）可在 3… |
| [[Fluent动网格光顺-参考位置光顺]] | Smoothing From Reference Position 让光顺算法在更新节点位置时以初始（参考）网格位置为基… |
| [[Fluent动网格光顺-弹簧与线弹性及RBF选型]] | 三种光顺各有硬边界：弹簧光顺适合以平动为主、运动主要沿边界法向的网格；线弹性实体要求有限元支持单元且不支持多面体与悬挂节… |
| [[Fluent动网格光顺-扩散光顺与适用限制]] | 扩散光顺以 $\nabla\cdot(\gamma\nabla\vec u)=0$ 控制内部节点位移（式 13.2，$\… |
| [[Fluent动网格光顺-拉普拉斯光顺]] | 拉普拉斯光顺把每个内部顶点移到其相邻顶点的平均位置，但只有当移动后该节点相邻面的最大面扭曲（maximum face s… |
| [[Fluent动网格光顺-边界层光顺]] | 边界层光顺（Boundary Layer Smoothing）把底层边界面 zone 上节点的位移复制到边界层（棱柱层）… |
| [[Fluent动网格接触检测-邻近阈值与阻断方式]] | 接触检测用邻近阈值 Proximity Threshold 判定：当参与检测的 face zone 之间距离低于该阈值时… |
| [[Fluent动网格隐式更新-收敛判据与限制]] | 隐式网格更新在每个时间步内把流场求解与网格运动迭代到耦合收敛后再前进：它仅当网格运动依赖流场解时才有益（六自由度运动、流… |
| [[Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion]] | 动网格预览有两级，最容易混淆的是是否真的移动网格：Display Zone Motion 只在图形上更新所选 Rigid… |
| [[Fluent动能理论物性-所需LJ参数与自由度速查]] | 前提：仅当启用 ideal gas law 时，可用 kinetic theory 定义：黏度（流体）、导热（流体）、比… |
| [[Fluent化学加速方法-候选选型]] | 当详细化学反应机理使 CFD 计算昂贵时，可选择 §19.3 的六种化学加速方法；它们都在 Integration Pa… |
| [[Fluent化学更新参数-默认值速查]] | 查询 Species Model 中有限速率/EDC 化学更新相关参数及 EDC 子模型的默认值；适用 Fluent 2… |
| [[Fluent化学求解器-可用条件与选型]] | 在 Species Model 中选定 TCI 后，Chemistry Solver 列表只显示与该 TCI 匹配的选项… |
| [[Fluent化学聚集-默认容差与温度分箱速查]] | Chemistry Agglomeration 通过把 composition 相近的网格/颗粒聚集，减少化学 ODE … |
| [[Fluent区域分区与压印表面创建流程]] | 三类表面用途不同：Zone 表面用于在边界上显示结果（如入口/出口速度云图、壁面温度云图）；Partition 表面用于… |
| [[Fluent区域寄存器与边界寄存器创建流程]] | 定义：Region 寄存器标记位于给定区域内部或外部的单元；区域可用文本（坐标）或鼠标输入。文本输入可指定六面体（2D … |
| [[Fluent区域补丁-Patch不改迭代计数与补丁对象]] | Patch（Patching）用于在初始化之后或计算过程中，对选定单元区（cell zones）与/或寄存器（regis… |
| [[Fluent单位制强制口径]] | 无论当前选用哪种单位制，边界 profiles、源项、自定义场函数、外部生成的 XY 数据文件、UDF 五类输入必须始终… |
| [[Fluent单元区与边界区类型分类及改型规则速查]] | Fluent 中每个 zone 都有类型；边界区类型按表 7.1 分为 external、internal、period… |
| [[Fluent单元区与边界条件设置流程]] | 单元格区条件（cell zone conditions）作用于整个 cell zone 的单元，边界条件作用于 face… |
| [[Fluent单元区材料输入与求解方程范围]] | Cell zones 由 fluids 与 solids 组成；porous zones 与 3D fans 在 Flu… |
| [[Fluent单元区条件-多孔介质与工作条件默认值速查]] |  |
| [[Fluent单元区源项类型与单位速查]] | Fluid/Solid 对话框 Source Terms 标签下各源项的名称、SI 单位、在控制方程中出现的项；源项按单… |
| [[Fluent单元区源项设置流程]] | 当质量（单组分或多组分）、动量、能量、湍流或其他标量源项为已知值时可直接输入；函数依赖复杂的源项用 UDF（Fluent… |
| [[Fluent单元区质量源与能量源配套关系]] | 用户在连续方程加质量源时，能量方程会自动加相应能量源，其参考温度无粘流取 0 K、粘性流取 298.15 K；其他方程的… |
| [[Fluent单元寄存器管理与操作流程]] | Manage Cell Registers 对话框（Figure 39.35，p.3899）用于查看当前已定义寄存器的属… |
| [[Fluent单元寄存器类型与用途总览]] | Cell registers 是按特定准则标记单元（marking cells）的手段，准则如等值（iso-values… |
| [[Fluent单参考系MRF设置]] | 默认 Fluent 在静止（惯性）参考系求解；对旋转叶片、叶轮等运动部件，在静止系下物理过程多为非稳态。把选定的 cel… |
| [[Fluent单精度与双精度求解器的选择]] | 对同一算例选择单精度或双精度求解器。Fluent 在所有平台同时提供两者，默认单精度，对多数问题精度已足够。命令行以 2… |
| [[Fluent压力基设置-方程求解顺序与动量修正形式]] | 两个压力基求解器设置（均针对 pressure-based solver）：方程求解顺序（仅影响瞬态收敛速度，§36.3… |
| [[Fluent压力速度耦合算法与欠松弛]] | 压力基求解器可用两类压力-速度耦合算法：分离式（segregated：SIMPLE、SIMPLEC、PISO、FSM）逐… |
| [[Fluent参数化与自定义任务页-右键分支入口速查]] |  |
| [[Fluent参数化研究-optiSLang自动生成与优化]] | 目标：由 optiSLang 生成一批 DOE 设计点，或直接执行优化研究，再把设计点/优化结果交给 optiSLang… |
| [[Fluent参数化研究-偏好默认值与刷新间隔]] | 路径：File → Fluent Preferences → Parametric Study。 |
| [[Fluent参数化研究-入门流程与功能区]] | 目标：把一个已定义的 Fluent case 初始化成参数化研究，添加设计点，逐点更新求解并查看单点或汇总报告。 |
| [[Fluent参数化研究-参数化报告条件格式与命名表达式]] | 条件格式针对输出参数在报告设计点表中的呈现方式（#L126527）；设计点表列/CSV 规则见 Fluent参数化研究-… |
| [[Fluent参数化研究-复用已加载Case免读Case的三前提]] | 右键切换 Read Case Before Each Design Point Update： |
| [[Fluent参数化研究-已声明的已知限制清单]] | 易混数字：170 字符针对 Windows Save As Copy 的项目目录路径；约 256 字符是原文对“项目名过… |
| [[Fluent参数化研究-报告图像滑块与导出交互差异]] | Image Slider View Settings 决定结果图（contours、vectors 等）在参数化报告中的… |
| [[Fluent参数化研究-更新后改动的三分支处理]] | 触发条件（任一）： |
| [[Fluent参数化研究-更新方式与并行更新]] | 目标：把待更新设计点的输入值应用到 case、求解并写回输出参数/报告数据，决定用串行还是并行调度。 |
| [[Fluent参数化研究-更新流程与数据初始化]] | 目标：从已初始化、已设置好报告模板的研究出发，完成 Base DP 首次更新，再派生并更新其余设计点，使每个 DP 得到… |
| [[Fluent参数化研究-界面控件与状态]] | Refresh Status（Ribbon 或右键）向后台取最新状态。分布式并行更新须开启偏好 Auto Refresh… |
| [[Fluent参数化研究-设计点工作目录切换与动画存储规则]] | 串行更新时多出的额外文件写到当前 simulation 目录，不注册到项目；无害，可忽略或删除（#L126750）。 |
| [[Fluent参数化研究-设计点报告设置须早于更新]] |  |
| [[Fluent参数化研究-设计点表与CSV导入导出]] | Design Point Table：每行一个设计点；列含输入/输出参数值、是否写解数据、是否捕获报告数据、状态与单位（… |
| [[Fluent参数化研究-项目管理与当前参数表]] | 文件存哪与工作目录切换见 Fluent参数化研究-设计点工作目录切换与动画存储规则。 |
| [[Fluent参数化研究报告-单点与参数化报告]] | Outline 的 Current Report 下拉可在 Design Point Settings 与 Parame… |
| [[Fluent参考值-各参考量对应的后处理量速查]] | Reference Values 用于设定归一化流场变量所用的参考量，并可指定运动区域问题中用于后处理相对速度的参考区域… |
| [[Fluent参考值-边界自动取值不设定参考长度与面积]] | 在 Reference Values 任务页用 Compute from 下拉选择一个边界区域，可自动定义参考值；但取决… |
| [[Fluent参考压力修正-连通区组与参考位置]] | 对不涉及任何压力边界的不可压流或（稳态）可压缩流 cell zone/zone 组，Fluent 在每次迭代后用参考压力… |
| [[Fluent双单元换热器-限制条件]] | 1. 不提供简单效能模型（Simple Effectiveness Model not available）（#L668… |
| [[Fluent双温模型-后处理变量清单与总温口径]] | 运行结束后，可在后处理的 Two Temperature Model... 类别下查看以下场变量（§17.5 第13步 … |
| [[Fluent双温模型-启用流程与物性混合律设置]] | 双温模型（Two-Temperature Model）在密度基求解器下用于模拟高超声速流动的热非平衡，描述流动中的能量松… |
| [[Fluent反应器网络-适用稳态与不适用场景]] | Reactor Network Model 将详细化学动力学与 CFD 流场解耦，适用于动力学不显著改变流场的稳态问题（… |
| [[Fluent反应器网络-默认参数速查]] | Reactor Network Model 设置面板的默认参数与推荐行为（#L71695-#L71773）；仅当启用含反… |
| [[Fluent反应流密度-欠松弛因子默认与降低范围]] | 反应流计算中密度欠松弛因子默认为 1；若收敛困难，建议降至 0.5–1；若使用真实气体模型，可低至 0.1（#L7040… |
| [[Fluent反应通道模型-适用与网格限制]] | Reacting Channel Model 不求解通道内部网格与外部流场，而按活塞流近似处理，且仅支持三维稳态问题；反… |
| [[Fluent反应速率指数-正反应产物指数为零]] | 定义 global forward reaction 时，产物的速率指数（rate exponent）应为 0；反应物速… |
| [[Fluent只读设置模式-不读网格的设置审查]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent可压缩流-建模输入与边界条件口径]] | Fluent 可压缩流动建模的三条硬口径：能量方程必须开启；密度按可压缩气体状态方程 $\rho=(p{op}+p)/(… |
| [[Fluent可压缩流-浮压启用与求解策略]] | 浮压（Floating Operating Pressure）用于时间依赖的可压缩流中绝对压力逐渐上升的慢亚声速问题（封… |
| [[Fluent可压缩液体Tait方程-参数与可用求解器]] | 可压缩液体用 Tait 状态方程描述等温下密度与压力的非线性关系，也用于减小动网格/运动网格（尤其流固相互作用）中的非物… |
| [[Fluent可逆反应-反向速率与禁用模型]] | 启用 Include Backward Reaction 后，产物速率指数被锁定为产物化学计量系数，反向速率常数由式 7… |
| [[Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则]] | 叶片膜冷却（Blade Film Cooling，BFC）在 Fluent 中用 Boundary Interface … |
| [[Fluent叶片颤振-模态读取与动态网格设置流程]] | Fluent 通过 Travelling Wave Method（TWM） 与 Influence Coefficien… |
| [[Fluent叶片颤振后处理-积分时间步与壁面功密度]] | 单位 J/m²：流体对壁面单位面积做的功（原文 Wall Work Density，Eq.14.3）。$\Delta\v… |
| [[Fluent各向异性固体区-热流方法选择]] | 稳态或瞬态共轭传热，压力基求解器、能量方程开启，固体导热系数选 anisotropic 选项且不是 biaxial（#L… |
| [[Fluent后处理值类型-单元值节点值与面值计算口径速查]] | Fluent 中大多数流场变量存储在单元（cell）上；所谓“面上值”“节点值”是由单元值按规则衍生出来的，边界处还会被… |
| [[Fluent后处理导出-一般限制与节点力口径]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent后处理报告与图形对象已知限制]] | 本页按“后处理场景 → 已知问题/规避”查 2024 R2 用户指南 §1.3。括号内编号为手册所列缺陷号；只列已载条目… |
| [[Fluent后处理数据导出-各格式选项与限制]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent启动命令行关键选项与默认值]] | 本页按“命令行选项或配置键 → 语义/默认值/适用条件”查 2024 R2 用户指南 §4.1.3–§4.1.6。启动形… |

