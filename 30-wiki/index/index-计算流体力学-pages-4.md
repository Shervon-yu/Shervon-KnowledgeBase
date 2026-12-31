# 索引：计算流体力学 · pages —— 知识页（第 4 / 5 块）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## pages —— 知识页

| 页面 | 摘要 |
|:---|:---|
| [[Fluent欧拉壁膜-能量通量报告仅计外边界传热]] | 启用欧拉壁膜后，可用 Flux Reports 对话框报告壁膜的质量与能量通量（《Ansys Fluent User's… |
| [[Fluent欧拉壁膜-膜壁边界与初始条件速查]] | 在 Wall 对话框 Wall Film 标签中，可为指定壁面上的液膜设置边界、初始与源项条件；勾选 Eulerian … |
| [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]] | 膜壁（film wall）是在 Wall 对话框 Wall Film 标签中勾选 Eulerian Film Wall … |
| [[Fluent欧拉壁膜-限制与不兼容功能速查]] | 欧拉壁膜（Eulerian Wall Film，EWF）模型用于预测壁面薄液膜的产生与流动（#L93994 章首）。§2… |
| [[Fluent正交质量-分级表与简化关系]] | 查询 Fluent 报告的正交质量分级表与换算关系。简化关系为 Orthogonal Quality = 1 − Inv… |
| [[Fluent残差定义与收敛判据]] | 对压力基求解器，离散后的通用守恒方程为 |
| [[Fluent残差监控参数速查]] |  |
| [[Fluent比热容-定义方式与混合物混合律]] | 能量方程激活时必须定义比热容，单位 SI 为 J/(kg·K)、英制 BTU/(lbm·°R)，入口 Setup → M… |
| [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]] | Fluent 提供三类计算气动生成噪声的方法：直接法、混合法（其中又分 Ffowcs Williams-Hawkings… |
| [[Fluent水密工作流-任务限制速查]] | 本页按“任务/功能键 → 限制或行为”查询 Fluent Watertight Geometry 工作流的已知限制；口径… |
| [[Fluent水密工作流-体网格生成与改进流程]] | 目标：为流体/固体区域生成体网格，并在需要时改进体网格质量（#L13722、#L14080）。 |
| [[Fluent水密工作流-几何与局部尺寸导入流程]] | 目标：把 CAD 几何或表面/体积网格导入 Watertight Geometry 工作流，按需追加 BOI 几何，并在… |
| [[Fluent水密工作流-几何描述与共享拓扑应用流程]] | 目标：在 Describe Geometry 中说明导入几何是固体、流体还是两者兼有，并决定是否封闭开口、提取流体区域以… |
| [[Fluent水密工作流-周期边界设置流程]] | 目标：定义旋转和/或平移周期，重划周期面使其与参考侧完全匹配，并设置对应的 Fluent 边界类型（periodic 与… |
| [[Fluent水密工作流-多区控制与网格生成流程]] | 目标：让工作流把复杂几何自动分解为多个 bodies，并在各区域生成纯六面体（或允许的混合）多区网格（#L13490、#… |
| [[Fluent水密工作流-封盖与区域创建更新流程]] | 目标：对固体模型几何的所有开口创建封盖（cap），随后计算/识别流体区域与 dead（void/pocket）区域，并可… |
| [[Fluent水密工作流-局部网格细化创建流程]] | 目标：对已有表面网格增加/修改局部细化控制（§3.25），或在几何没有现成 refinement region/BOI … |
| [[Fluent水密工作流-管理区域操作流程]] | 目标：在生成体网格前对 zones 做分离/切分/抽取边标签，或在生成体网格后重命名、改前缀、合并 cell/face … |
| [[Fluent水密工作流-线性网格阵列创建流程]] | 目标：基于一个或多个 CAD parts 创建线性排列的网格阵列，简化电池等需要多个线性等距部件的几何网格化（#L142… |
| [[Fluent水密工作流-自定义Journal任务流程]] | 目标：用 Run Custom Journal 任务把自定义 journal 片段纳入 Watertight Geome… |
| [[Fluent水密工作流-表面网格生成流程]] | 目标：在导入几何的所有对象上创建共形、连通的表面，或重划导入表面网格的全部/局部，并识别之后填充体网格的 regions… |
| [[Fluent水密工作流-边界名称自动类型映射速查]] | 查询键为边界名称中包含的字符串模式（原书表格中的通配形式），查询值为 Auto Assign Zone Types? 开… |
| [[Fluent水密工作流-边界层添加流程]] | 目标：沿指定区域和表面生成边界层（prism）网格；任务可按需加入多次（#L13346）。 |
| [[Fluent水密工作流-边界类型更新与添加流程]] | 目标：更新已有边界的名称/类型，或在已有面上新增边界对象并把多个 zones 合并到一个新边界（#L13892、#L14… |
| [[Fluent水腐蚀预工具-环境与机理文件速查]] | Water Corrosion Pre Tool 在 Fluent 启动前生成电化学水腐蚀模拟所需的混合物材料与机理文件… |
| [[Fluent求解动画-存储类型与回放导出速查]] | 计算中可由 Fluent 生成动画的对象：mesh（主要用于动网格）、contours、vectors、pathline… |
| [[Fluent求解器导言-压力基与密度基及算法选型]] | Fluent 提供两类求解器技术：pressure-based 与 density-based。两者都适用于广泛流况，但… |
| [[Fluent求解控制与瞬态设置已知限制]] | 本页按“设置主题 → 已知限制/规避”查 2024 R2 用户指南 §1.3 的求解控制与瞬态条目。括号内编号为手册所列… |
| [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]] |  |
| [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]] | 当需要快速复核算例设置（物理模型、边界条件、材料属性、求解器控制）而不想逐个打开对话框时，Fluent 提供两种摘要（§… |
| [[Fluent求解方法任务页-格式默认值与出现条件速查]] |  |
| [[Fluent求解模式与分析能力范围]] | 本页按“模式或能力域 → 支持内容”查询 Fluent 的工作模式与 solution mode 能力范围。依据 202… |
| [[Fluent求解自适应网格使用准则与适用边界]] | Fluent 求解自适应细化只有在表面网格已足够细、初始网格能捕获流动本质特征、解已合理收敛并保存 case/data、… |
| [[Fluent求解限制-绝对压力温度与正性速率限制]] | 为在极端条件下保持解稳定，Fluent 提供 Solution Limits：把解限制在可接受范围内（§36.6，#L1… |
| [[Fluent泵压气机与透平效率-计算公式]] | Turbo Report 的 Process 选 Compression（泵/压气机）或 Expansion（透平）计算… |
| [[Fluent流体区LaminarZone的作用与设置]] | 计算湍流时可以在指定 fluid zone 内“关闭”湍流建模：在 Fluid 对话框中打开 Laminar Zone … |
| [[Fluent流动入口出口边界条件选型]] | Fluent 共提供 12 种用于流动入口与出口的边界 zone 类型（《Ansys Fluent User's Gui… |
| [[Fluent浮升力驱动流动设置流程]] | 本流程说明在混合对流或自然对流模拟中加入浮升力的步骤（《Ansys Fluent User's Guide》§7.3.1… |
| [[Fluent海绵层-推荐参数取值]] | 《Ansys Fluent User's Guide》§52.2.112（#L168054-#L168083）说明 Sp… |
| [[Fluent涡轮后处理-Fourier系数变量与相位谱设置]] | Fluent 提供涡轮后处理 Fourier 系数可视化能力：只要启用 Turbo Models，所有瞬态算例均可用（§… |
| [[Fluent涡轮后处理-平均云图2D云图与平均XY图设置]] | 定义涡轮拓扑（§14.10.1）后，Results → Model Specific → Turbo Post 下提供 … |
| [[Fluent涡轮后处理-涡轮面创建与周期实例化]] | 涡轮后处理常在 turbo surfaces 上显示云图和速度矢量；前提是先按 §14.10.1 定义拓扑，启用在 Me… |
| [[Fluent涡轮工作流-模型扇区限制与区域命名规则]] | Create CFD Model 根据前面各任务的输入正式生成涡轮机械的三维 CFD 模型，并在图形窗口预览；需目视确认… |
| [[Fluent涡轮工作流-进口出口边界组合与区域合并默认]] | Define Turbo Regions and Zones 任务指定涡轮机械仿真的总体区域/分区运行条件，包括流动类型… |
| [[Fluent涡轮工作流-首选项与任务编辑数据保存]] | Turbo Workflow 的保存分两层：工作流模板本身保存任务、子任务及其设置；任务编辑数据（task editin… |
| [[Fluent涡轮性能-TurboPerformance与命名表达式适用边界]] | Turbo Performance 用 Named Expressions 定义并评估涡轮性能特性，包括效率、总压比、总… |
| [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]] | 定义涡轮拓扑后，Turbo Report 对话框（Results → Model Specific → Turbo Po… |
| [[Fluent涡轮拓扑-边界类型与闭合域要求]] | 涡轮后处理需先定义流动域的涡轮拓扑（Turbo Topology），以建立后续涡轮专用后处理所用的坐标系（§14.10 … |
| [[Fluent涡轮机械专用数值TSN-启用条件与内置设置]] | TSN（Turbomachinery-Specific Numerics）是内置的涡轮机械流动数值定制，用于帮助达到并加… |
| [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]] | Turbo Workflow 是 Fluent 中面向涡轮机械的引导式任务链，用于定义并改进涡轮机械仿真的设置与求解（§… |
| [[Fluent涡轮机械描述-所需信息与TUI命令]] | 涡轮机械描述（Turbomachinery Description）记录机器/CFD 模型的概念信息：建模叶片排数、每排… |
| [[Fluent涡轮组件-叶排行数范围与TipGap默认规则]] | Describe Component 是 Turbo Workflow 的首个任务，用于描述涡轮机械系统中的一个部件；一… |
| [[Fluent涡轮转子轴向力与扭矩-定义公式]] | Turbo Report 中，旋转部件的轴向力与扭矩由流体作用在所有旋转部件表面上的总应力积分得到（§14.10.5.1… |
| [[Fluent液相分率欠松弛-更新公式与降低时机]] | Fluent 在 Solution Controls 页面用欠松弛因子更新液相分率；在 Under-Relaxation… |
| [[Fluent混合初始化-默认适用与多孔介质限制]] | 混合初始化（Hybrid Initialization）是一组"配方 + 边界插值"方法：它求解 Laplace 方程得… |
| [[Fluent混合物材料-组分物性副本不自动传播]] | 创建 mixture material 时，Fluent 保存的是 constituent species 物性的副本而… |
| [[Fluent混合物模型设置与流型建模]] | 查询键为 Mixture 相定义、颗粒物性、IAC、滑移速度、曳力与漂移力设置项及默认值。 |
| [[Fluent温度相关物性-函数类型与温度单位口径]] | 物性可定义为温度的函数；多数物性支持 polynomial、piecewise-linear、piecewise-pol… |
| [[Fluent湍流-化学相互作用模型选型]] | Species Transport 开启 Volumetric Reactions 后，需按流动是否湍流、化学是否复杂、… |
| [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]] | 湍流模型的入口边界条件决定下游湍流变量从入口起的演化；Fluent 要求不同模型在入口给出不同变量集合，而壁面边界条件由… |
| [[Fluent湍流公共选项-默认值与可用模型速查]] | 本页把 §15.16 的公共湍流选项压缩为“键—默认/取值—可用模型”速查表，便于在 Viscous Model 对话框… |
| [[Fluent湍流初始化-k与epsilon或omega的估算公式]] | Fluent 的收敛解原则上与 k、ε 或 ω 的初值无关，但合理的初值有助于收敛，尤其在使用 y⁺ 不敏感壁面处理时必… |
| [[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]] | 当用 RANS 模型求解的湍流场出现异常（例如边界层内有非物理的层流化或湍流粘度异常）时，指南建议用后处理显示诊断变量定… |
| [[Fluent湍流后处理-模型专属变量速查]] | Fluent 在 Contours/Report 等的 Turbulence... 类别中按所用模型提供不同变量；部分变… |
| [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]] | 近壁处理（near-wall treatment）决定湍流模型如何把壁面边界条件与近壁黏性底层连接起来。Fluent 中… |
| [[Fluent湍流建模-RANS与SRS的定义对比]] | 湍流之所以必须建模，是因为直接数值模拟（DNS）要解析全部时空尺度，绝大多数工程问题算不起；Fluent 因此提供 RA… |
| [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]] | 在 Run Calculation 启用 Data Sampling for Time Statistics 后，Flu… |
| [[Fluent湍流模型优化-在线与离线策略选型]] | Turbulence Model Design Tool 用伴随+机器学习构造增广湍流模型，让设计变量（如 GEKO 系… |
| [[Fluent湍流模型优化-目标观测量定义流程]] | 目标是让 RANS（GEKO）结果逼近实验或高保真数据，观测量定义为两者之差；需已有目标数据或目标常数，并进入 Desi… |
| [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]] | Fluent 模型默认已启用 SST k-ω 湍流模型（#L61873）。一个湍流模型从选型到可计算，应完成： |
| [[Fluent湍流模型对话框-默认值与适用条件速查]] |  |
| [[Fluent湍流模型选择要点]] | Fluent 提供 RANS、SRS 等湍流模型系列；§15.2 先讨论模型选择的一般原则，再分述 RANS 模型（来源… |
| [[Fluent湿蒸汽UDWSPF编写与编译加载流程]] | 需用自定义湿蒸汽物性代替内置函数；准备 C 源文件与编译环境。 |
| [[Fluent湿蒸汽收敛调试流程]] | 湿蒸汽模型求解发散或残差不降，且已核查边界/解限。 |
| [[Fluent湿蒸汽模型设置与求解策略]] | 查询键为湿蒸汽模型选项、边界/初始化字段与上下限。 |
| [[Fluent滑移网格-动态网格更新方法与适用选择]] | 动态网格用于边界可刚性运动（平移/转动）和/或变形的情形；体网格更新只有三组方法——光顺（Smoothing）、动态分层… |
| [[Fluent滑移网格-设置步骤与时间周期口径]] | 滑移网格用于无网格变形、但不同区域存在相对运动且需要时间精确解的问题（典型为转子-静子相互作用）：不涉及网格变形时推荐滑… |
| [[Fluent火花模型-参数字段与旧模型切换速查]] | Spark Ignition 对话框（火花列表、On 开关）与 Spark Ignition Edit 对话框（单火花参… |
| [[Fluent火花模型-启用与火花设置流程]] | 1. 启用燃烧模型：按 §20.2 预混燃烧或 §8 组分输运设定 Species Transport（volumetr… |
| [[Fluent点结构点与线耙表面创建流程]] | 用途与取值口径：监测域内某一位置的变量/函数（如显示某点结果）。显示节点值时，显示的值为邻近节点值的线性平均；显示单元值… |
| [[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]] | 煤（固体燃料）Fuel NOx 模型需输入挥发分氮与焦炭氮的质量分数（Volatile N Mass Fraction、… |
| [[Fluent煤非预混燃烧-单双混合物分数对照]] | 煤同时含焦炭（char，燃烧慢）与挥发分（volatiles，先析出燃烧）。非预混方法必须决定用几个混合物分数来区分二者… |
| [[Fluent燃料电池模型-收敛困难时的F循环与初始热源关闭]] | PEMFC 与 Fuel Cell and Electrolysis 模型的求解建议一致：从接近开路电压或低电流的工况起… |
| [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]] | 本表查 §32.2 Fuel Cell and Electrolysis 模型默认的 UDS 与 UDM 编号。只记录原… |
| [[Fluent燃料电池电解模型-堆叠自动建议前提与复核]] | Suggest Stack Setup 只在 Fluent 能依据区域信息正确识别各导电部件及其连通性（阳极、电解质、阴… |
| [[Fluent燃料电池电解模型-孔隙堵塞对传递电流的修正]] | 符号说明：$R{an}$ 为阳极传递电流体积源项（单位 A/m³，对应 Eq. 20.66 中的反应速率项）；$R{an… |
| [[Fluent燃料电池电解模型-报告面积与电池电压口径]] | Reports 选项卡的两个几何输入承担不同作用：Electrolyte Projected Area 是膜电极组件（M… |
| [[Fluent燃料电池电解模型-模型选项与默认状态速查]] | 本表查 Fuel Cell and Electrolysis Models 对话框 Model 选项卡的模型分支和开关。… |
| [[Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置]] | 在 Fuel Cell and Electrolysis 模型中，电流收集器可以用固体区、流体区或多孔介质区模拟；若用流… |
| [[Fluent燃料电池电解模型-电解模式电压电流符号约定]] | Fluent 的 Fuel Cell and Electrolysis 模型采用与耗电设备惯例相反的电压符号记法：耗电设… |
| [[Fluent燃料电池电解模型-边界条件与UDS编号]] | §32.2 Fuel Cell and Electrolysis 模型的阳极入口、阴极入口与冷却液入口都要求把 UDS-… |
| [[Fluent特征边创建-FaceZone与FaceSeed选型]] | 为表面重划或特征保留创建 edge zones 时，在 Feature Modify / Surface Retrian… |
| [[Fluent特征边提取的固定角判据]] | 固定角：仅当相邻两面的特征角（夹角变化）大于指定 Angle 时，才在该公共边创建 edge thread（#L2356… |
| [[Fluent狭缝模型-使用步骤与后处理]] | 目标：在含开合窄缝的动网格/重叠网格/滑移网格算例中，用 Gap Model 在缝隙达到阈值时阻断或减速流动。前提：先按… |
| [[Fluent狭缝模型-参数与后处理取值速查]] |  |
| [[Fluent狭缝模型-适用限制与设置建议]] | 狭缝模型只适用于压力基、单相、无反应、不可压缩/可压缩经特殊设置的瞬态运动窄缝场景：不支持密度基求解器、Eulerian… |
| [[Fluent玻璃纤维垫层流渗透率表]] | 层流穿随机取向玻璃棉纤维垫/滤垫时，可用实验表数据代替 Blake-Kozeny 方程（式7.30）；数据来源为多种纤维… |
| [[Fluent理想气体密度-可压缩与不可压缩公式及操作压力]] | 式中 $R$ 为通用气体常数，$Mw$ 为气体分子量，$p{op}$ 为操作压力。多组分混合物形式见 Fluent组分相… |
| [[Fluent用户自定义风扇模型设置流程]] | 标准界面对风扇压跳可输常数、压跳关于通过风扇轴向速度的多项式，或用 profile 文件描述压跳为风扇面轴向速度/位置的… |
| [[Fluent电势与锂电-后处理变量清单]] |  |
| [[Fluent电势模型-启用与边界设置流程]] | 1. 在 Setup → Models → Potential/Electrochemistry 对话框勾选 Poten… |
| [[Fluent电势边界-SpecifiedFlux与Coupled选项]] | 在导电壁的边界条件对话框中选择 Potential Boundary Condition，有三种选项 #L94784-#… |
| [[Fluent电化学模型-密度基求解器不可用]] | Electrochemical 模型不能与 density-based solver 一起使用（#L70965-#L70… |
| [[Fluent电池-BatteryPackBuilder流程]] |  |
| [[Fluent电池-BatteryROMToolKit原理与入口]] |  |
| [[Fluent电池-CHT与FMU-CHT耦合热源设置]] |  |
| [[Fluent电池-LTI-ROM矩阵生成与SVD-ROM后处理]] |  |
| [[Fluent电池-P2D独立老化模拟设置]] |  |
| [[Fluent电池-ROM训练数据创建与时间步进]] |  |
| [[Fluent电池-UDF挂接与AdvancedOptions功能入口]] |  |
| [[Fluent电池-UserDefined电化学模型输入参数]] |  |
| [[Fluent电池-Venting模型设置与气体释放]] |  |
| [[Fluent电池-内外短路电阻设置]] |  |
| [[Fluent电池-参数估计工具与TUI拟合流程]] | NTGK 参数按 DOD 与温度的函数拟合，需不同恒 C-rate 的放电曲线（可用不同温度数据）#L98302。 |
| [[Fluent电池-后处理变量-CHT与电路网络速查]] | 后处理在标准 Fluent 量与 Battery Variables… 类别下模型相关变量中进行 #L98454。 |
| [[Fluent电池-后处理变量-MSMD核心场与热源速查]] | MSMD 下可后处理的变量（#L98500-#L98557）： |
| [[Fluent电池-后处理变量-P2D膨胀与热滥用速查]] |  |
| [[Fluent电池-时间与事件排程Profile文件格式]] |  |
| [[Fluent电池-材料电导率与求解控制及预定义报告]] |  |
| [[Fluent电池-正交各向异性导热设置]] |  |
| [[Fluent电池-热滥用单方程模型设置]] |  |
| [[Fluent电池-热滥用四方程模型与材料数据库]] |  |
| [[Fluent电池-热滥用独立预览与仅热滥用运行]] |  |
| [[Fluent电池-熵热项与dUdT设置]] |  |
| [[Fluent电池-独立电化学模型运行与Profile输出]] |  |
| [[Fluent电池-经验膨胀模型参数设置]] |  |
| [[Fluent电池-老化效应剖面文件格式与两种用途]] |  |
| [[Fluent电池-膨胀FSI案例与动网格设置流程]] | 1. 选择求解方法与电化学子模型：在 Model Options 选项卡确保 Solution Method 为 MSM… |
| [[Fluent电池寿命模型-CalendarLife与AgingTable]] |  |
| [[Fluent电池查表-插值方法与表文件格式]] | 给定电流表：T=300 K/310 K；DOD=0.2 时电流 10/5；DOD=0.3 时 20/10。查 T=305… |
| [[Fluent电池模型-初始化与切换子模型重初始化]] |  |
| [[Fluent电解与H2泵-Model页选项与设定方式速查]] |  |
| [[Fluent电解与H2泵-Parameters页电化学参数速查]] |  |
| [[Fluent电解与H2泵-Resolved与Unresolved膜电极层方法]] |  |
| [[Fluent电解与H2泵-几何区域识别]] | 出处：#L95010-#L95033。 |
| [[Fluent电解与H2泵-初始化阶段关闭电化学源项策略]] | 初始化后、正式求解最初约 10–20 次迭代/时间步，可先关闭 Include Joule Heating in Ene… |
| [[Fluent电解与H2泵-启用与分区设置流程]] | 1. 在 Setup → Models → Potential/Electrochemistry 对话框勾选 Poten… |
| [[Fluent界面-应用窗口显隐与距离角度测量]] | 入口：View → Display → Measure...（View 功能区 Display 组的 Measure..… |
| [[Fluent界面定制-字体颜色与布局恢复规则]] | 查询键为界面外观与布局的定制项，值为入口、作用范围、例外与恢复方式；口径为 Fluent 2024 R2 §1.2。 |
| [[Fluent界面显示与图形驱动已知限制]] | 本页按“界面/显示场景 → 已知问题与规避”查 2024 R2 用户指南 §1.3 的 GUI、远程显示与图形性能条目。… |
| [[Fluent界面语言-多语言设置与本地化范围]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent直方图-控制台报告内容与Print入口]] | Fluent 的 Histogram 不仅能画直方图，还可把统计报告打印到控制台；控制台内容包含：单元数（number … |
| [[Fluent相间传质机制选型与适用限制]] | 按相变机理（压力驱动空化、热驱动蒸发/冷凝、组分浓度驱动）与所用多相模型选机制。 |
| [[Fluent真实材质渲染-启用限制与颜色指派层级]] | 真实材质（Realistic Materials）渲染给网格表面赋予接近实物的材质外观，用于区分几何部件。可通过 Mes… |
| [[Fluent真实气体与DPM液滴-适用温度与沸点切换]] |  |
| [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]] | （#L51860-#L51917、#L52402-#L52427、#L52971-#L53058） |
| [[Fluent瞬态单元区与边界条件Profile-格式与读取速查]] | 位置、速度、角速度可用 profiles 指定，动网格/变形网格有两种合法 profile 格式；变量名须：位置 x、y… |
| [[Fluent瞬态统计与通量报告口径]] | 开启 Data Sampling for Time Statistics 后，Fluent 对 Sampling Opt… |
| [[Fluent瞬态计算-自动导出设置与限制]] | Automatic Export 是 Calculation Activities 任务页中的自动导出功能：在计算前预先… |
| [[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]] | 瞬态（time-dependent）计算用于涡脱落/时间周期流、可压缩充放气、瞬态导热、瞬态化学混合与反应；也可用于求解… |
| [[Fluent碳烟后处理变量与入口边界速查]] | 模型含碳烟生成时，Fluent 在变量选择下拉列表的 Soot... 类别提供以下绘图/文字报告变量（《Ansys Fl… |
| [[Fluent碳烟模型启用与主燃烧耦合条件]] | Soot 模型入口：Setup → Models → Species → Soot Edit...；各模型参数标签与后处… |
| [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]] | Soot Model 对话框（Setup → Models → Species → Soot Edit...）的 Mod… |
| [[Fluent离散相模型对话框-默认值与条件速查]] |  |
| [[Fluent移动固体壁面传热通量报告含对流项]] | 自 v15.0 起，在移动固体的壁面上生成 heat transfer rate 通量报告时，报告值包含固体运动带来的对… |
| [[Fluent移动平均监视器-事后调整AverageOver的前提]] | Fluent 的 Moving Average Monitors 功能允许在求解完成后修改报告图的 Average Ov… |
| [[Fluent稀薄气体温度跳跃-自动启用与壁面限制]] |  |
| [[Fluent稀薄气体部分滑移-Knudsen区间与启用条件]] | 手册引用 Anderson 的三区分类（#L68395-#L68399）： |
| [[Fluent稳态动网格-与瞬态差异及更新流程]] | 稳态动网格用于“几何形态或位置改变后只需得到新稳态解”的场合（如检查阀已到稳态位置后的流动、流固界面达稳态后的最终形态）… |
| [[Fluent稳态反应流-冷流到点火两步求解]] | 目的是稳态反应流稳定启动；手册明确此 two-step procedure 仅适用于稳态计算（#L70387-#L704… |
| [[Fluent稳态扩散小火焰-计算与自动网格加密流程]] | Species Model → Chemistry 已选 Steady Diffusion Flamelet，并已 Cr… |
| [[Fluent稳态燃烧-点火源设置与初始Patch]] | 稳态有限速率化学与 PDF 输运燃烧计算必须有点火源，否则冷态混合气不会发生反应；可用热表面、入口、火花，或对局部高温混… |
| [[Fluent稳态统计采样-向量幅值的两种口径]] | 对向量量的稳态统计采样存在两种口径：在 Sampling Options 中直接选该量（如 mean-wall-shea… |
| [[Fluent稳态运行-Profile更新间隔与数据重置口径]] | 稳态 Run Calculation 中由 Number of Iterations 指定总迭代次数（无计算历史时从迭代… |
| [[Fluent空化模型参数与默认值速查]] | 查询键为空化模型、汽化压力选项、经验系数与 TUI 控制项。 |
| [[Fluent空闲超时-自动退出机制与限制]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent空间离散格式的选择]] | 空间离散格式决定对流项、扩散项与压力梯度的数值近似方式；Fluent 在 Solution Methods 页逐项选择梯… |
| [[Fluent立方EOS偏离函数与混合物伪临界混合规则]] | 真实气体焓、熵、比热由理想气体性质 + 偏离函数计算：$F{dep}=F{ideal}(T,P)-F(T,P)$（8.8… |
| [[Fluent立方EOS真实气体-输入步骤与亚临界相态]] | 1. 选择模型：Setup → Materials → Create/Edit…，Density 下拉（单组分或多组分均… |
| [[Fluent立方状态方程真实气体-四种EOS与限制]] | $P=\dfrac{RT}{V-b+c}-\dfrac{\alpha(T)}{V^2+\delta V+\varepsi… |
| [[Fluent第三方网格与数据-导入格式及限制]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent等值线取值-节点值与边界值口径]] | 在 Contours 对话框的 Options 中有两个取值开关（§40.1.3.3.4，#L112093-#L1121… |
| [[Fluent等值裁剪表面创建流程]] | 已创建表面但不想整面显示数据时，可把表面裁剪到两个等值之间，生成跨越指定标量某子区间的新表面：裁剪面由所选表面上标量场值… |
| [[Fluent等值面创建流程]] | 在指定变量取恒定值的单元/位置上显示结果时建 iso-surface。例：按 x、y 或 z 坐标生成等值面得到域在 x… |
| [[Fluent粒子历史数据-稳态导出步骤与格式]] | File → Export → Particle History Data... 把粒子轨迹历史数据导出供后处理查看（《… |
| [[Fluent糊状区参数-阻尼曲线与振荡风险]] | Mushy Zone Parameter（$A{mush}$）是 Fluent 凝固/熔化模型 Parameters 下… |
| [[Fluent累积力与力矩图-类型方向与切片口径速查]] | Cumulative Plot 用于观察力与力矩（或系数）沿某一方向如何逐步累积（典型如沿车身长度），从而识别哪些区域贡… |
| [[Fluent纤维UDF-模板定制编译与属性启用流程]] | 目标：定制并编译纤维模型提供的 UDF 模板库，使 Exchange 中的用户自定义阻力/传热/传质关联式或 UDF 物… |
| [[Fluent纤维传递系数-可选关联式与常数单位速查]] | 连续纤维模型中，纤维与周围流体之间的阻力系数（Drag Coefficient）、传热系数（Heat Transfer … |
| [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]] | 连续纤维后处理可回答三类问题：纤维在哪里及其网格（§34.9.1）、纤维与周围流体的交换源项（§34.9.2）、沿纤维的… |
| [[Fluent纤维并行-纤维迭代全在host进程执行]] | 连续纤维模块支持串行与并行运行，且并行时不需要额外输入；但它是“流场并行、纤维串行”的混合模式——所有纤维迭代都在 ho… |
| [[Fluent纤维材料-单一fluid口径与物性字段速查]] | 单一材料口径：模型中所有纤维由同一套纤维材料属性描述，一次模拟不能包含不同纤维材料（§34.5.1 #L102258）。… |
| [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] | 查的是 Continuous Fiber（连续纤维）add-on 模块的安装位置、加载入口、交互提问的应答后果，以及 c… |
| [[Fluent纤维模型-熔融纺干法纺及物理选项选型]] | 在 Setup → Models → Continuous Fiber Spinning Edit... 打开的 Fib… |
| [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] | 目标：在加载连续纤维模块后，把纤维模型所需的用户自定义内存（UDM）、调平 UDF 钩子（adjust）与各流场方程的源… |
| [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]] | Setup → Models → Fiber-Controls Edit... 打开的对话框控制纤维方程求解（§34.8… |
| [[Fluent纤维注射属性-定义流程与单孔口径]] | 目标：在已加载纤维模块并完成 UDM/源项设置后（见 Fluent纤维模型设置-UDM挂钩与源项UDF流程），新建一个纤… |
| [[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]] | Fiber Injections 对话框（启用纤维模型后由 Setup → Models → Fiber-Injecti… |
| [[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]] | 定义纤维从哪里出发：Fiber Injection Type 决定起点几何布置及需输入的坐标/点数键（§34.6.2 #… |
| [[Fluent纤维网格-四种GridType参数与加密方向速查]] | 每根纤维是连接注射点到收卷点的一条直线，离散为若干有限体积单元；每根纤维有自己的网格，在 Set Fiber Injec… |
| [[Fluent线性网格阵列-自定义图案脚本规则速查]] | 查询对象为 Add Linear Mesh Pattern 任务中 Use Custom Pattern? 输入的脚本键… |
| [[Fluent组分PDF输运-Lagrangian与Eulerian选型]] | Composition PDF Transport 求解组成 PDF 的输运，可用于湍流燃烧；必须使用 pressure… |
| [[Fluent组分传质模型与传质系数选项速查]] | 查询键为组分传质的方向、相平衡模型、系数作用域与经验关联式。 |
| [[Fluent组分入口-首组分显式与末组分闭合]] | 组分边界中只需为物种列表的第一个物种显式输入质量分数；最后一个（bulk）物种的质量分数 = 1 − 其余已指定物种质量… |
| [[Fluent组分净反应速率-后处理前至少迭代一次]] | 对 species net reaction rates 做后处理前，必须至少运行一次迭代，否则反应速率尚未有效计算（#… |
| [[Fluent组分增删-边界与求解设置重置]] | 在组分列表增加或删除物种时，Fluent 会把所有组分的边界条件、求解器参数与求解数据重置为默认值；其余流场变量不受影响… |
| [[Fluent组分扩散能量源-求解器差异与关闭条件]] | 用压力基求解器做组分输运且遇到收敛困难时，可取消 Setup → Models → Species Edit... 中的… |
| [[Fluent组分模型对话框-默认值与条件速查]] |  |
| [[Fluent组分相关密度与混合律-RGP物种压缩体积加权]] | 物种输运时须同时设 mixture 材料与其 fluid 物种（§8.3.8，#L50286-#L50361）。mixt… |
| [[Fluent组分输运-物种数上限与超限禁用模型]] | Fluent 组分输运最多允许 700 个化学物种；当物种数 超过 50 时，下列模型或功能不可用（#L69338-#L… |
| [[Fluent组分顺序-最后组分不求解输运方程]] | Fluent 将物种列表中最后一种物种当作 bulk（最丰富）物种，并不求解该物种的输运方程（#L69897-#L699… |
| [[Fluent绘图任务页-XY与FFT默认值速查]] |  |
| [[Fluent统计监控与求解量速查]] | 适用：需要监控"随迭代/时间步变化的统计量"或"由 Report Definitions 定义的解量历史"以辅助判断收敛… |
| [[Fluent维度约简-代表物种数边界与启用限制]] | Dimension Reduction 的 Number of Represented Species 默认 12，必须… |
| [[Fluent缝隙模型-crev.out数据文件格式与后处理速查]] | “可选数据文件输出”（optional data file output）：在 TUI crevice-model-co… |
| [[Fluent缝隙模型-环组几何设置与求解流程]] | 1. 启用缝隙模型：在 TUI define/models 菜单打开 crevice model，进入 crevice-… |
| [[Fluent缸内动网格-曲轴转角与活塞运动设置]] | 缸内选项用于瞬态内燃机类网格：在 Dynamic Mesh 任务页勾选 In-Cylinder 并在 Options 的… |
| [[Fluent网格Morpher-变形参数单位口径]] | 《Ansys Fluent User's Guide》§52.2.77（#L164816-#L164918）给出 Mes… |
| [[Fluent网格Morpher-质量门控与中间保存默认值速查]] | 《Ansys Fluent User's Guide》§52.2.77（#L164816-#L164918）给出 Mes… |
| [[Fluent网格与求解模式切换流程]] | 在同一个 Fluent 会话内由网格模式转入求解模式，或由求解模式返回网格模式。前提：确认当前方向满足条件、已规划进程数… |
| [[Fluent网格与求解模式切换限制]] | 含非共形界面（NCI）的 case 经网格模式中转再切回求解模式后，手册明示存在三项不完整保留，不能假设设置原样恢复。 |
| [[Fluent网格修改-分离融合周期与开缝的判据与容差]] | 目标：用 §6.12.1–§6.12.7 的 zone 修改工具重新组织已有网格拓扑（合并/分离/融合、生成周期或 in… |
| [[Fluent网格修改-分离融合周期与开缝的硬限制]] |  |
| [[Fluent网格修改-相邻Zone识别重命名与域重排序速查]] | 两个附加选项（部分重命名技术可用）： |
| [[Fluent网格偏斜度-取值分级速查]] | 查询 Skewness 的取值方向与质量分级。偏斜度描述面或单元接近理想（等边/等角）的程度：0 为等边单元（最佳），1… |
| [[Fluent网格偏斜度-等体积公式与适用单元]] | 等体积偏差偏斜度按 $\mathrm{Skewness}=(\text{optimal cell size}-\text… |
| [[Fluent网格偏斜度-等角偏差公式与适用单元]] | 归一化等角偏斜度按 $\max[(\theta{\max}-\thetae)/(180-\thetae),(\theta… |
| [[Fluent网格光滑与面交换-参数与命令速查]] |  |
| [[Fluent网格光滑与面交换-适用条件与默认参数]] | 默认只选 quality-based smoothing：它适用所有网格类型且串行/并行均可用；Laplacian 与 … |
| [[Fluent网格分区-方法选择与优化代价]] | 分区需在以下三者之间折中（#L123360-#L123390）： |
| [[Fluent网格分区-权重与动态负载均衡条件]] |  |
| [[Fluent网格分区-统计口径与负载排查]] | 单分区表：P(ID)、Cells、I-Cells（interface cells）、Cell Ratio=I-Cells… |
| [[Fluent网格分区-自动分区与Laplace平滑判据]] |  |
| [[Fluent网格区替换删除-格式与数据限制]] | 目标：用 §6.12.8–§6.12.11、§6.12.18–§6.12.19 的工具延伸/替换/停用/复制 zone、… |
| [[Fluent网格区替换删除-格式与数据限制解析]] |  |
| [[Fluent网格变形优化器-任务范围与六算法速查]] | 用途：提供多种非梯度（零阶）优化算法优化几何形状，可用于多种物理场与关注量（#L132336-#L132349）。 |
| [[Fluent网格变形优化器-优化器设置与文件默认值速查]] | Optimizer 页供选优化器与目标函数、设迭代/质量/保存/初始化/命令/监控；默认值取自手册所述默认（#L1328… |
| [[Fluent网格变形优化器-参数值与运动口径]] | 参数值（Parameter value）是定义运动的量级：平移与径向运动以米为单位，旋转以度为单位，无论 case 单位… |
| [[Fluent网格变形优化器-变形区域控制点与优化设置]] | 用非梯度直接搜索优化几何形状，或手动指定参数值与方向做变形分析（#L132336-#L132446）。开始前：已有 ca… |
| [[Fluent网格变形优化器-控制点分布选型]] | 每个变形区域的控制点如何分布决定了可用的运动类型、变形算法与计算代价；一个算例中所有变形区域必须使用同一种 Contro… |
| [[Fluent网格变形优化器-目标函数定义口径]] | 内置优化器的目标是最小化 morpher/objectivefunction 的值，所以用户自定义的 objective… |
| [[Fluent网格变形优化器-边界约束默认口径]] | 边界约束有三类：Unconstrained（完全自由变形，默认应用于所有 wall 区域）、Fixed（完全不变形，默认… |
| [[Fluent网格变形优化器-非梯度优化算法选型]] | Mesh Morpher/Optimizer 内置六种无梯度（零阶）优化器：只用目标函数值、不需导数；优点是无需导数、对… |
| [[Fluent网格变换-缩放平移旋转操作速查]] |  |
| [[Fluent网格变换-缩放平移旋转的生效时机与限制]] | 缩放网格会改变物理尺寸并使已有数据全部失效：必须在计算视图因子（S2S 辐射）、初始化流动或开始计算之前完成（#L406… |
| [[Fluent网格多面体转换-三种路线与限制速查]] |  |
| [[Fluent网格对象-优先级与重叠归属规则]] | 对象重叠时，重叠区实体归属 priority 值更大的对象；若多个对象 priority 相同，则它们被合并为单一 ce… |
| [[Fluent网格尺寸变化-SizeChange定义]] | Size Change 是几何中一个面（或单元）的面积（或体积）与它的每个相邻面（或单元）的面积（或体积）之比；对域内每… |
| [[Fluent网格拓扑与单元连接速查]] |  |
| [[Fluent网格拓扑与网格类型选择]] |  |
| [[Fluent网格文件长度按米假定]] | 网格文件本身不保存长度单位信息，Fluent 读入网格时一律把坐标数值视为米。（#L34269-#L34272） |
| [[Fluent网格显示-框选方向决定包含与接触]] | 查询 Fluent 图形窗口对 surfaces/volumes 做鼠标框选的拖动方向与集合操作。方向规则对 Box S… |
| [[Fluent网格来源与多网格合并导入]] |  |
| [[Fluent网格检查-负体积零面积与右手系判据]] | 查询网格检查报告的检查项、异常含义、单位与详细级别。Meshing Mode 用 Mesh → Check（#L1878… |
| [[Fluent网格检查异常-分诊与Repair处置]] | Setup → General → Check 的控制台报告或警告：最小体积为负、最小面积为 0 或面积极小、左手面/节… |
| [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] | 以网格模式启动 Fluent 时，若用户 home 目录同时存在可选的 .fluent 与 .tgrid 文件，Flue… |
| [[Fluent网格模式FaceZones管理-改类型名称合并变换]] | 网格模式 face zone 的命名、类型与几何变换操作（#L24068-#L24100）。 |
| [[Fluent网格模式周期边界的创建规则]] | 1. 确认待设周期的一侧边界 zone 已存在且不是 periodic 类型。 |
| [[Fluent网格清除-Clear与Reset删除范围]] | Mesh → Clear（/mesh/clear-mesh）删除全部 interior nodes、interior f… |
| [[Fluent网格生成-全局最小尺寸下限]] | 导入模型时必须保证模型已被恰当缩放，且全局最小尺寸（global minimum size）至少为 0.01，以避免网格… |
| [[Fluent网格界面Static选项-兼容限制]] | 《Ansys Fluent User's Guide》§52.2.20（#L160993-#L160995）规定 Cre… |
| [[Fluent网格策略-黏性混合与区带混合网格]] | 黏性混合网格=棱柱（楔形）边界层+四面体填充；当棱柱区的四边形面不在外边界上（棱柱区在域内部开始和/或结束）时，必须在生… |
| [[Fluent网格细化与粗化设置流程]] |  |
| [[Fluent网格统计-规模内存与分区信息]] |  |
| [[Fluent网格自适应实例]] | 本节给出基于不同类型 cell registers 及仅用表达式的网格自适应示例（《Ansys Fluent User'… |
| [[Fluent网格读入-悬挂节点自适应网格的限制]] | Fluent Meshing 不能读入求解器中使用悬挂节点（hanging nodes）做过自适应（adapt）的网格；… |
| [[Fluent网格读入-格式选择与替换规则]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent网格质量评价指标]] | 网格质量直接影响数值计算的精度与稳定性，不论何种网格都必须检查质量。用户指南 §6.2.2 以正交性、正交质量、长宽比、… |
| [[Fluent网格转为多面体网格-三种转换与限制]] | 目标：用 Fluent 求解器的 face-based 多面体表示改善网格、降低单元数（相对 tet/混合网格总单元数约… |
| [[Fluent网格间解插值-操作流程与文件格式]] | 网格间解插值（Mesh-to-Mesh Solution Interpolation）把同一几何上一种网格的解迁移到另一… |
| [[Fluent群体平衡模型PBM-后处理与UDF]] | 查询键为 PBM 输出变量、报告类型与对话框参数。 |
| [[Fluent群体平衡模型PBM-方法选择与现象核设置]] | 查询键为数值方法、现象核模型、参数默认值及 DQMOM 初值文件写法。 |
| [[Fluent翘曲面梯度修正WFGC-启用条件与两种模式]] | 翘曲面梯度修正（WFGC）改善所有梯度方法（cell based、node based、least squares ba… |
| [[Fluent联动导出-CFD-Post与EnSight并行]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent能量方程数值噪声滤波-默认关闭与启用时机]] | 能量方程数值噪声滤波默认不开启；它只对压力基求解器可用，用于去除因局部物性剧烈变化（如耦合壁面的热容、相变伴随的燃烧变量… |
| [[Fluent能量方程欠松弛-默认值与耦合取值]] | 压力基求解器下，能量方程欠松弛因子默认 1.0（不论以温度式还是焓式求解）；当能量场通过变物性或浮力影响流场时应降到 0… |
| [[Fluent膜冷却BoundaryInterface-创建与运行限制]] | 1. 右击 Outline View 的 Boundary Interfaces → New，打开 Create/Edi… |
| [[Fluent膜冷却孔-流量温度与总压边界选项]] | 原文在 total-mass-flow 后另有整圈折算说明：对应假设整 360° 轮盘被建模时全部被定位孔的总质量流量，… |
| [[Fluent自动保存-命名与保留规则]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent自动保存解的管理-Solution Files对话框]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent自动初始化与算例修改-设置顺序与重置口径]] | 1. 启用并进入 Edit...：启用后 Calculation Activities 报告算例"pre-initial… |
| [[Fluent自定义单位的换算系数与偏置]] | 自定义单位的 Factor 是"把自定义单位数值乘以它得到 SI 单位值"的系数，形式为 SI units/custom… |
| [[Fluent自定义场函数-SI单位口径与面值限制]] | 自定义场函数（CFF）不能直接计算面值/边界值：它先按单元值口径求值，再把单元值插值回表面；因此对边界/面值量用 CFF… |
| [[Fluent自定义场函数-创建步骤与管理操作]] | 自定义场函数（Custom Field Function，CFF）通过 Custom Field Function Ca… |
| [[Fluent自定义场函数-常数SI单位与上下限]] | 自定义场函数以 SI 单位计算和存储；表达式里可以直接引用非 SI 的求解器变量（求解器自动换算），但用户手工输入的常数… |
| [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]] | 点击计算器按钮时，相应符号出现在 Definition 文本框中；Definition 框不能直接编辑，只能通过按钮/S… |
| [[Fluent自定义场函数-静压比临界速度比与角动量通量定义示例]] |  |
| [[Fluent自定义热流导出-字段与HTC口径]] |  |
| [[Fluent自燃模型-敲缸与诱导期模型选型对照]] | 自燃是化学反应动力学驱动现象；Fluent 用两类化学动力学模型捕捉：Knock 模型（火花点火发动机敲缸）与 Igni… |
| [[Fluent自燃模型-相关性参数速查]] | Species Model 下启用 Knock Model 或 Ignition Delay Model 后的相关式输入… |
| [[Fluent自适应时间步-初始时间步长区间约束]] | 自适应时间步进的 Initial Time Step Size 必须落在 Minimum Time Step Size … |
| [[Fluent自适应时间步-控件默认值与运行约束速查]] | 控件位于 Run Calculation → Time Advancement（Adaptive 或 UDF 类型时相关… |
| [[Fluent自适应通用控制与几何重构参数]] | General Adaption Controls 对话框（Figure 38.5，界面截图不引）中的设置 应用到所有自… |
| [[Fluent自适应预定义准则-燃烧VOF与重叠网格速查]] | 三种预定义准则分别位于 Manual/Automatic Mesh Adaption 对话框的 Predefined C… |
| [[Fluent自适应预定义准则-边界层与气动速查]] | Predefined Criteria 下拉在 Manual Mesh Adaption 与 Automatic Mes… |
| [[Fluent色标-Colormap分类与刻度设置速查]] | （§40.2.7.1，#L113457-#L114083；原文按各类型给出示意图，此处为文字摘要。） |
| [[Fluent蒸发冷凝模型参数速查]] | 查询键为蒸发/冷凝模型、频率常数、饱和温度来源与适用多相模型。 |
| [[Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数]] | Thin Volume Mesh 为占据薄间隙的体积生成类扫掠网格（#L25504）。 |
| [[Fluent薄体积网格-水密工作流参数与约束速查]] | 本页按 Add Thin Volume Meshing Controls 任务的参数/控件键查询其含义、默认值与适用约束… |
| [[Fluent薄体积网格-薄区厚度比上限5判据]] | 除 stacked plates（堆叠板） 外，施加薄体积网格的薄结构应足够“thin”，并满足 height/base… |

