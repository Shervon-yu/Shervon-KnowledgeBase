# 索引：计算流体力学 · pages —— 知识页（第 5 / 5 块）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## pages —— 知识页

| 页面 | 摘要 |
|:---|:---|
| [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]] | 两种方法都用叶素理论（Blade Element Theory）计算旋翼力，并用代表叶片的翼型升/阻力系数查表（#L68… |
| [[Fluent表格函数文件-Matrix与RGP格式]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent表达式中的归约函数与加权规则]] |  |
| [[Fluent表达式报告定义-花括号引用对象须写显示名]] | 在 Fluent 表达式报告定义中，用花括号 {} 指定一个已定义对象的名称（例如报告定义、cell register）… |
| [[Fluent表达式用于后处理与统计的准入条件]] | 一个表达式只有在类型为 Double 或 Double Vector、求值结果是场而不是单值、且所需上下文（specie… |
| [[Fluent表达式的变量与常数速查]] | §5.2 规定表达式来源（Expression Sources）分五类：Field Variables、Solution… |
| [[Fluent表达式的变量来源与引用语法]] |  |
| [[Fluent表达式示例-参数化攻角受力]] | 1. 在 Setup → Named Expressions 新建 AOA，勾 Use as Input Paramet… |
| [[Fluent表达式示例-受控出口温度]] | 1. 在 Named Expressions 中依次新建上述常量、观测量与控制器表达式，relax 取适于稳定的值（过大… |
| [[Fluent表达式示例-抛物线入口与时变入口]] |  |
| [[Fluent表达式语法与单位校验]] | Fluent 表达式必须按“解释型声明式、取值可为场”的规则书写：可返回实数/布尔/实场/布尔场，禁止链式比较，每个子表… |
| [[Fluent表达式运算与函数速查]] |  |
| [[Fluent表面位点-初始覆盖度归一规则]] | 瞬态表面反应要求初始位点覆盖度之和 等于 1（must sum to 1）；稳态表面反应中等于 1 只是推荐（recom… |
| [[Fluent表面分组编辑优先级与统计速查]] |  |
| [[Fluent表面变换与表达式体创建流程]] | 目标：由已有表面旋转和/或平移得新数据表面；例：把复杂透平机械叶片表面旋转，在叶片间区域绘图；或生成距离原表面恒定法向距… |
| [[Fluent表面网格生成-几何投影与多线程互斥]] | 查询 Generate the Surface Mesh 任务的 四边形、几何投影、多线程 选项。任务目标是在导入几何对… |
| [[Fluent表面网格诊断-并行与体网格后不可用]] | Evaluate Surface Quality 的诊断反馈与可用性（§6.3.1 #L19642-#L19648）。 |
| [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]] | 查询生成体网格之前 Report → Face Limits... 的面质量限值：用于预判整体网格质量；默认质量度量为 … |
| [[Fluent解导向SolutionSteering-流型分档与两阶段策略]] | 注意：这些区间有重叠，原文明确"There is no exact Mach number cut-off for th… |
| [[Fluent解耦详细化学污染物后处理流程]] | 解耦详细化学污染物模型用于在稳态流场上用详细化学动力学机理后处理生成缓慢、痕量的污染物 species；理论见 Theo… |
| [[Fluent许可等级与功能边界]] | 本页按“功能项 → Pro/Premium/Enterprise 是否开放”查询 2024 R2 许可边界。许可等级在 … |
| [[Fluent质量扩散系数-方法选型与输入流程]] | 物种输运的扩散可用 Fickian 扩散（默认） 或 Full Multicomponent Diffusion（推荐扩… |
| [[Fluent转捩模型选型-四种预测模型的适用与限制]] | Fluent 提供四种层流—湍流转捩预测模型：Transition SST（γ–Reθ）、Intermittency T… |
| [[Fluent轴对称旋流-设置与分步求解策略]] | 轴对称旋流计算先在 General → Axisymmetric Swirl 开启周向动量方程，再在入口/壁面给定旋流速… |
| [[Fluent辐射后处理-变量类别与符号约定]] | 查询 §16.3.10.1：后处理中 Radiation 与 Wall Fluxes 两类变量的名称、适用辐射模型与符号… |
| [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]] | DO（及 MC）模型把壁面 Radiation 标签的 BC Type 设为 opaque 后：Diffuse Frac… |
| [[Fluent辐射更新频率-稳态与瞬态间隔默认值]] | 适用模型：DTRM、S2S、DO、MC；控制连续相求解过程中辐射场更新频率（§16.3.9.6，#L65714）。 |
| [[Fluent辐射模型-启用入口与六种可选模型]] | 在 Setup → Models → Radiation Edit... 的 Radiation Model 对话框 M… |
| [[Fluent辐射模型对话框-默认值与出现条件速查]] |  |
| [[Fluent辐射残差与临时关闭-各模型口径速查]] | 查询 §16.3.9.7：按键「模型」查残差报告方式与临时关闭辐射通量更新的做法（#L65742-#L65784）。残差… |
| [[Fluent辐射物性-各模型需定义的系数与折射率]] | 查询 §16.3.7：在 Setup → Materials → Create/Edit Materials 中按所用辐… |
| [[Fluent辐射物性-吸收散射系数与WSGGM路径口径]] | 启用辐射模型后（surface-to-surface 无需额外物性），在 Create/Edit Materials 设… |
| [[Fluent辐射解策略-各模型参数默认值速查]] | 查询 §16.3.9：按「模型 × 求解参数」查默认值、推荐范围与设置位置。总体口径（#L65640-#L65644）：… |
| [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]] | 输入参数（input parameter）的表达式必须直接定义为带适当单位的常数（constant value with… |
| [[Fluent输入输出参数-默认命名与删除后不复用规则]] | 新建输入参数或输出参数时，Fluent 自动赋予通用默认名 parameter-1、parameter-2、parame… |
| [[Fluent输出参数-41.3单值报告来源与保存管理]] | 输出参数（output parameter）是由报告生成的单值，可用于比较不同 case 的报告值，或作为 mesh m… |
| [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]] | 在 Fluent 的报告定义或 Output Parameters 列表中多选后再点 Create Output Par… |
| [[Fluent输出参数-保存方式与覆盖同类型限制]] | Save Output Parameter 对话框用于保存特定输出参数，以便比较不同 case 的报告值（§51.20.… |
| [[Fluent边Zone-方向合并与分离限制]] | 边 zone 的方向、合并与分离规则（#L23632-#L23695）。 |
| [[Fluent边界Profile-读写规则与限制]] | 边界 profile（轮廓/剖面文件） 给出某个边界 zone 上随空间或序号变化的流动条件分布（例如入口平面上的速度场… |
| [[Fluent边界分离SeparateFaceZones-六种方法与热键]] | Boundary → Zone → Separate... 用于把单个 boundary face zone 拆成多个同… |
| [[Fluent边界区CSV导出流程]] | 把边界 zone 的表面网格写成 CSV 格式文件，供外部工具读取（例如作为 user surface 导入 CFX-P… |
| [[Fluent边界区域类型改为Interior的前提]] | 网格模式 face zone 改为 interior 仅当跨该内部边界只有一个 cell zone（#L24060-#L… |
| [[Fluent边界单元质量-四面体最大偏斜度下界]] | 四面体网格的最大偏斜度不会低于最大面偏斜度（will not be lower than the maximum fac… |
| [[Fluent边界层-无效法向超万时的修改开关判据]] | 当模型中无效法向（invalid normals）数量过多，即大于 10000，且在 Add Boundary Laye… |
| [[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]] | 用输入参数（input parameters）把数值型单元区/边界条件设置参数化，可用于 Workbench 参数研究/… |
| [[Fluent边界条件复制流程]] | 把一个已设好条件的边界 zone 的条件整体复制到其他同类型 boundary zones。复制只能发生在同类型 zon… |
| [[Fluent边界条件设置-写出与读入规则]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent边界网格-写出用途与入口]] | 断言：Fluent 的 boundary mesh（边界网格）文件把模型的 boundary zones 写成表面网格，… |
| [[Fluent边界网格修复-ModifyBoundary操作清单]] | 网格模式边界修复入口：Boundary → Mesh → Modify Boundary（#L23050）。操作清单（#… |
| [[Fluent边界网格改进-质量度量与边长交换判据]] | 两个共享一条边的三角形，若本面另一顶点落在对面三角形的最小外接球内，就违反 Delaunay 准则，应交换该共享边（#L… |
| [[Fluent边界表面创建-BoundingBox与Planar流程]] | Boundary → Create 菜单可在已有几何内创建特定表面；Construct Geometry 工具也可为所选… |
| [[Fluent边界表面创建-CylinderFrustum三定义法与操作]] | Boundary → Create → Cylinder... 可在已有几何内生成圆柱面/圆台面，例如旋转叶片 MRF … |
| [[Fluent边界表面创建-Swept与Revolved流程]] | 两者都是 Boundary → Create 下的表面生成工具，输入为已有/新建的 edge zones（#L24352… |
| [[Fluent边界连接-重划开关与重复面处置]] | 边界连接操作后的重划行为与重复面处置（#L22992-#L23002）。 |
| [[Fluent边界连接三操作的交线构造规则]] | 三种操作都在网格模式边界层面对三角边界 zones 操作（#L22888、#L22918）；对象级 Join/Inter… |
| [[Fluent边界通量报告-41.4通用选项与模型分支总览]] | Flux Report 针对所选边界区给出质量、热量或其他通量。 入口 Results → Reports → Flux… |
| [[Fluent边界面局部加密-RefineBoundaryZones七步]] | 用 refinement region 做局部细化（如汽车尾迹高分辨）时，区域边界上的 boundary faces 不… |
| [[Fluent边界面重划的边界条件与限制]] | 边界三角化的输入约束、共形重划条件与输出（#L23750-#L23872）。 |
| [[Fluent运行时DFT-单频与频带口径]] | Runtime DFT 在瞬态求解中把选定场变量的 Fourier 幅值/相位随空间分布累积下来（用于后处理及可选 In… |
| [[Fluent连续铸造-拉坯速度的三种建模策略选择]] | 在 Fluent 的凝固/熔化计算中包含 pull velocities，可用于模拟连续铸造（continuous ca… |
| [[Fluent迹线导出-FieldView与EnSight格式]] | Pathlines 对话框勾选 Write to File 并执行 Pulse/Display 后，可把当前显示的迹线写… |
| [[Fluent透平叶栅求解自适应细化流程]] |  |
| [[Fluent透明流动强迫边界设置流程]] | 把域切小以只模拟大域一部分时，新边界的处理应与大域切片一致：入射瞬态应允许进入、出射瞬态应无反射离开；人工数值反射会显著… |
| [[Fluent通用NRBC特征波幅与松弛系数公式]] | 通用 NRBC 先把 Euler 方程重构到 $X1$ 垂直边界的局部正交系 $(X1,X2,X3)$，以式7.198 … |
| [[Fluent通用NRBC设置流程]] | General NRBC 基于由 Euler 方程导出的特征波关系；密度基仅 pressure-outlet；压力基可用… |
| [[Fluent通用设置-求解器网格显示与单位默认值速查]] |  |
| [[Fluent通量报告-压力功与黏性功适用条件]] | 《Ansys Fluent User's Guide》§52.2.48（#L163036-#L163042）说明 Flu… |
| [[Fluent通量报告-反应之外各模型源项与相归属速查]] | 本页查 §41.4.3–§41.4.7 中反应流之外的通量报告项/口径：DPM、多相流、势方程（电势/电流）、辐射与其它… |
| [[Fluent通量报告-总热与显热口径及化学反应热源]] | 在反应流的通量报告中，Total Heat 与 Total Sensible Heat 不是同一个能量口径：存在体积反应… |
| [[Fluent速度报告-柱坐标分量与相对速度参考系速查]] | Fluent 后处理速度变量分为两组（§42.2 #L118473-#L118514）： |
| [[Fluent部分催化壁-空气混合物前提与重组系数选项]] | 必须启用密度基求解器，并在 Species Model 对话框的 Mixture Material 选择以下四种之一（§… |
| [[Fluent部分预混-FGM PDF表维度与查表后处理流程]] | FGM 的 PDF 查表在绝热时是 4 维：独立自变量为平均混合物分数、平均反应进度变量、混合物分数方差、进度变量方差；… |
| [[Fluent部分预混-FGM启用与优势与进度变量定义]] | Flamelet Generated Manifold（FGM）相对薄火焰面（平衡/稳态扩散小火焰）的优势是能模拟稀释导… |
| [[Fluent部分预混-FGM查表参数与物种上限速查]] | Species Model → Table 页。部分预混/预混或扩散 FGM 的查表参数；分为 Automated Gr… |
| [[Fluent部分预混-FGM标准文件关键字速查]] | 对象：FGM 小火焰标准文件（可读可写）；文件每个数据段前有引导关键字。若文件关键字与 Fluent 支持列表不匹配，必… |
| [[Fluent部分预混-FGM标量输运选择与后处理求解流程]] | 1. 在 Species Model → Table 页点击 FGM Scalar Transport 按钮，打开 Se… |
| [[Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查]] | 图20.46 Species Model 对话框 Premix 页 |
| [[Fluent部分预混-入口流股数与FGM方程限制]] | 部分预混模型直接继承非预混与预混两套模型的理论、假设和限制；其中最固定的两条是：单混合物分数方法最多两股入口流（可各自是… |
| [[Fluent部分预混-内燃机多循环与FGM标量后处理]] | 1. 内燃机适用性：部分预混燃烧的每一种模型都可用于模拟缸内燃烧（#L75172）。 |
| [[Fluent部分预混-启用与求解流程]] |  |
| [[Fluent部分预混-导入已建小火焰文件流程]] | 1. 打开 Setup → Models → Species → Edit...，切到 Chemistry 选项卡 #L… |
| [[Fluent部分预混-应变层流火焰速度建模流程]] | 图20.50 Species Model 对话框的 Strained Laminar Flame Speed 选项 |
| [[Fluent部分预混-扩散FGM小火焰参数速查]] | Species Model → Flamelet 页，Flamelet Type = Diffusion Flamele… |
| [[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]] | 图20.47 Species Model 对话框 Properties 标签页 |
| [[Fluent部分预混-状态关系模型选型对照]] | 给定部分预混燃烧问题，先定 Premixed Model（C Equation 或 G Equation），再在 Spe… |
| [[Fluent部分预混-非绝热预混FGM启用条件与焓参数]] | 三者同时满足后，Flamelet 页才出现 Nonadiabatic Flamelets 选项，用它可以生成非绝热小火焰… |
| [[Fluent部分预混-预混FGM小火焰参数速查]] | Species Model → Flamelet 页，Flamelet Type = Premixed Flamelet… |
| [[Fluent部分预混-预混入口混合物分数设定规则]] | 在部分预混模型中，预混入口的边界设定取决于 Chemistry/Boundary 页燃料组成怎么定义：把预混进气组分直接… |
| [[Fluent重叠网格-初始化故障诊断与自适应]] | 初始化/读入含 overset interfaces 的网格后出现整个区域或整个 cell zone 被标 dead、大… |
| [[Fluent重叠网格-单元类型与域连通速查]] |  |
| [[Fluent重叠网格-拓扑约束与域连通性]] | 重叠网格的合法性取决于几条硬拓扑约束：一个 cell zone 只能属于一个 overset interface、bac… |
| [[Fluent重叠网格-最佳实践与限制兼容性]] | 重叠网格的可用性按“白名单”判定：§6.7.7.2 显式列出的求解器选项、模型、边界与初始化才兼容，未列出的特性一律视为… |
| [[Fluent重叠网格-最佳实践选型]] | 给定重叠网格算例（稳态/瞬态、动网格、VOF、多孔介质），在已满足 §6.7.7 兼容性的前提下选网格尺寸、求解格式、时… |
| [[Fluent重叠网格-自适应参数与调试速查]] | $Vd$：供体单元体积；$Vr$：该供体对应最小受体单元体积；二者同量纲，比值无量纲；$Rl$：最大长度尺度比，无量纲，… |
| [[Fluent重叠网格-设置后处理与文件读写]] | 目标：定义 overset interfaces、在初始化时建立域连通性、检查单元类型并用 CFF 保存连通性。前提：网… |
| [[Fluent重叠网格-设置后处理与连通性速查]] |  |
| [[Fluent金字塔过渡层-pyramid-side不得纳入四面体域]] | 金字塔侧面边界（pyramid-side）纳入待划四面体的域会使四面体网格划分失败（#L25628-#L25630）。 |
| [[Fluent金字塔过渡层-生成选项与新Zone命名]] | 生成金字塔需指定：生长金字塔的边界、确定顶点的方法、金字塔高度（#L25550）。 |
| [[Fluent金字塔过渡层-高长宽比四边形须先重建]] | 生成金字塔前若四边形面的最大长宽比远大于 10，必须先重生成四边形面（#L25568-#L25572）。 |
| [[Fluent锂离子电池-ButlerVolmer速率参数速查]] |  |
| [[Fluent锂离子电池-启用与设置流程]] | 1. 在 Setup → Models → Potential/Electrochemistry 同时启用 Potent… |
| [[Fluent锂离子电池模型-全电极与固液分区限制]] |  |
| [[Fluent阻抗边界条件设置与参数拟合流程]] | 阻抗边界条件（IBC）介于传统反射边界与全非反射边界之间，可指定从全反射到无反射的部分反射；阻抗为复值，改变入射波的幅值… |
| [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]] | Fluent 的雷诺应力模型（RSM）直接求解雷诺应力输运方程，按底层耗散方程分为两大类、共四个子模型（§15.10 #… |
| [[Fluent非共形界面-六种选项与算法]] |  |
| [[Fluent非共形界面-六种选项选型]] | 先判断界面两侧是否需要：①周期平移/旋转；②相对滑移重复；③共轭传热但不穿透；④仅几何错位/完全重叠；⑤允许穿透/间隙的… |
| [[Fluent非共形网格-zone归属周期与模型限制]] | 非共形界面两侧的每个 cell zone 必须各自拥有独立的 face zone，且周期、接触区域、风扇区及模式切换均有… |
| [[Fluent非共形网格-使用要求与限制]] | 非共形界面两侧网格必须是对同一几何的足够密贴合：最大容差不超过相邻单元尺寸、不能有单元完全夹在两界面之间，且尖锐特征和曲… |
| [[Fluent非共形网格-创建编辑与运动传递]] | 目标：把相邻但不共形的两个（或多个）face zones 建立为可通量耦合的 mesh interface，并在动态网格… |
| [[Fluent非共形网格-创建选项与运动传递速查]] |  |
| [[Fluent非平衡湿蒸汽模型-支持求解器与相滞方法]] | 湿蒸汽建模对汽轮机分析与设计很重要：汽轮机出口湿度增加会严重侵蚀低压级叶片，并降低湿蒸汽区运行级的效率（§14.6 #L… |
| [[Fluent非灰辐射-波段数默认值与等效截止波长]] | 在 P-1 或 DO 的扩展 Radiation Model 对话框中，Non-Gray Model 的 Number … |
| [[Fluent非牛顿黏度-四模型公式与适用限制]] | 非牛顿流体写法 $\overline{\overline{\tau}}=\eta(\overline{\overline… |
| [[Fluent非稳态扩散小火焰-参数页键值速查]] | 对象：Species Model → Chemistry 选 Unsteady Diffusion Flamelet 后… |
| [[Fluent非稳态扩散小火焰-启用前提与初始化规则]] | Unsteady Diffusion Flamelet 不是独立初始化即可启动的模型：它只能在有效的稳态扩散小火焰计算基… |
| [[Fluent非线性瞬态统计量不是真实统计]] | Fluent 对底层解变量的非线性函数报告的瞬态 Mean、RMS 是“先统计、后求值”：用底层解变量的 Mean/RM… |
| [[Fluent非迭代时间推进NITA的设置与兼容性]] | 非迭代时间推进（Non-Iterative Time Advancement, NITA）是 Ansys Fluent … |
| [[Fluent非预混-pdf-mixture物性设定规则]] | 一旦启用非预混燃烧模型，所有流体区的材料被自动指定为特殊的混合物材料 pdf-mixture；其组分就是 PDF 查表计… |
| [[Fluent非预混-SpeciesModel边界流键值速查]] | 对象：Species Model 对话框的 Boundary 选项卡（用于定义燃料、氧化剂及次要流的化学组成与入口温度）… |
| [[Fluent非预混-入口边界条件与扩散设置速查]] | 对象：Setup → Boundary Conditions 中选定入口（速度入口、压力入口、质量流量入口等）的 Spe… |
| [[Fluent非预混-富燃可燃极限RFL规则]] | Rich Flammability Limit（RFL）是在平衡化学下关闭过富区域平衡计算的混合物分数阈值：默认 1.0… |
| [[Fluent非预混-操作压力与可压缩性密度修正]] | 非预混模型始终用你在 Species Model 对话框 Operating Pressure 中输入的压力计算理想气体… |
| [[Fluent非预混-次要流启用条件与开销]] | 只含单一燃料流与单一氧化剂流时不需要次要流；当 PDF 反应模型要区分两种异种燃料、煤的焦炭/挥发分或两股异种氧化剂时，… |
| [[Fluent非预混-求解欠松弛默认值与调整建议]] | 对象：Solution Controls（Solution → Controls...）中的 Under-Relaxat… |
| [[Fluent非预混-液体燃料蒸发蒸气建模规则]] | 在非预混燃烧中模拟液体燃料时，液相不直接作为气相边界流参加 PDF 混合分数；液体燃料由离散相模型（DPM）以喷雾液滴形… |
| [[Fluent非预混-经验燃料流的适用限制与输入]] | 当燃料是成分尚不明确的混合物（如煤、石油焦或未表征的重油）时，可在 Species Model 中启用 Empirica… |
| [[Fluent非预混后处理-变量类别与名称速查]] | 对象：后处理对话框（Contours、Vectors、XY Plot 等）的变量下拉列表。非预混温度与组分浓度不由求解输… |
| [[Fluent非预混燃烧-化学模型选型对照]] | 任务：在 Species Model → Chemistry 选项卡的 Chemistry 列表里，为湍流非预混燃烧选定… |
| [[Fluent非预混燃烧-模型启用与求解全流程]] | 用混合分数方法完成一个湍流非预混（扩散）火焰的稳态或非稳态计算：先由化学模型生成/导入小火焰并建立 PDF 查表，再求解… |
| [[Fluent非预混燃烧设置步骤]] | 非预混燃烧模型用混合分数描述反应系统；启用前需先在 Viscous 模型中开启湍流计算，非绝热情形还要开启传热（及必要时… |
| [[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]] | Surface Integrals 的 Uniformity Index（均匀性指数）取值为 1 表示均匀性最高。面积加… |
| [[Fluent预混-未燃混合物物性设定速查]] | 对象：Setup → Materials → Create/Edit... 中域内流体材料（未燃混合物）的物性；材料类型… |
| [[Fluent预混-火焰速度模型常数与G方程附加选项速查]] | Species Model 对话框（Premixed Combustion 模式）的 Premixed Model（C … |
| [[Fluent预混-物种浓度自定义场函数公式]] | 未燃侧贡献（式 20.2-1）： |
| [[Fluent预混-进度变量边界与初始化]] | 预混燃烧模型在流动入口与出口必须额外给定进度变量边界值，合法输入只有 0（未燃 mixture） 与 1（已燃 mixt… |
| [[Fluent预混后处理-PremixedCombustion变量类别速查]] | 对象：后处理对话框（Contours、Vectors、XY Plot、Reports 等）变量下拉列表中的 Premix… |
| [[Fluent预混燃烧-启用与求解流程]] | 图20.34 预混燃烧的 Species Model 对话框 |
| [[Fluent预混燃烧-模型限制与G方程非稳态要求]] | 判定一个算例能否使用 Fluent 的 Premixed Combustion 模型（Species Model → M… |
| [[Fluent颗粒多重表面反应-适用模型与互斥]] | 颗粒 multiple surface reactions 只能在 Species Transport + Volume… |
| [[Fluent首选项-全局设置与会话本地覆盖规则]] | Fluent 的 Preferences 是对所有 Fluent 运行都生效、与 case 无关的全局设置；会话内对同一… |
| [[Fluent高瑞利数流动求解策略与时间步估算]] | 高瑞利数流动指 $Ra>10^{8}$ 的浮升力驱动流动；某些层流高 Ra 流动不存在稳态解（《Ansys Fluent… |
| [[Fluent高级场景编排-对象显隐变换与边界框速查]] | Visibility 组（#L115303-#L115329）： |
| [[Fluent高超声速求解推荐设置-FMG初始化与监测后处理]] | 初始解对高超声速快速收敛与稳健性很重要。Full Multi Grid（FMG）初始化在 Standard Initia… |
| [[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]] | PBNS（压力基）与 DBNS（密度基）都可用于从亚声速到超声速的宽流动范围；但 DBNS 因连续、动量、能量方程之间强… |
| [[Fluent高超声速物性选型-按最高温度三档]] | 手册建议按预期最高温度选择气体物性与物理模型（§17.10.1 #L68625-#L68633）： |
| [[Fluent高超声速空气解离-Damkohler数与温度区间]] | 化学 Damkohler 数定义为特征流动时间与化学时间之比（§17.3 #L68073）。手册给出三个极限： |
| [[Fluent高超声速预定义混合气-大气类型与物种清单]] | Fluent 提供以下预定义 mixture materials，用于高超声速有限速率化学建模（§17.3 #L6807… |
| [[Fluent高速数值HSN-启用流程与自适应专家模式]] | 1. 使用密度基求解器时，High-Speed Numerics（HSN）内置定制数值设置可稳定并加速高速流收敛（§17… |
| [[Fluent黏度模型选型-温度函数动能理论与非牛顿]] | Fluent 输入的是动力黏度 μ（SI：kg/(m·s)；英制：lbm/(ft·s)），不要求运动黏度 ν（§8.4，… |
| [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]] | Flux Reports 读入已有 case 和 data 文件后，Viscous Work Rate 的值为 0；要得… |
| [[Fluent黏性加热-求解器默认与启用条件]] | 压力基求解器默认忽略能量方程中的黏性加热项，需要时在 Viscous Model 对话框启用 Viscous Heati… |
| [[Fluent默认尺寸函数的缺省参数]] | Create Defaults 按钮一次生成四条默认尺寸函数：边、面 × 曲率、邻近；全部为 Soft 类型（#L208… |
| [[Lax-Wendroff格式与MacCormack格式]] | 构造步骤： |
| [[三型方程的性质与推进求解]] | 为什么在意类型？因为不同类型的方程有不同的数学特性，对应不同的流动物理特性，也就要求不同的数值方法与不同的边界条件。书中… |
| [[不可压库埃特流动的解析解与 Crank-Nicolson 隐式解法]] | 第 7、8 章：显式、双曲型、无粘、CFL 限制步长。本章处处相反：隐式格式、抛物型方程、粘性流动。库埃特流动是最简单的… |
| [[二维无粘超声速流动的空间推进（普朗特—迈耶稀疏波）]] | $$ \frac{\partial F}{\partial x}=J-\frac{\partial G}{\partia… |
| [[交替方向隐式方法（ADI）]] | 时间步分两半，先推进到 $t+\Delta t/2$：$x$ 方向导数隐式、$y$ 方向导数显式，时间步长 $\Delt… |
| [[全亚声速喷管流动与出口边界反射]] | 1. 解的个数：全亚声速时有无穷多个可能的等熵解，每个解对应一个压力比 $pe/p0$（图 7-13 的 a、b 两例：… |
| [[动量方程与纳维-斯托克斯方程]] | 把微团视为质点，$\boldsymbol{F}=m\boldsymbol{a}$。作用在微团上的力分两类：体积力（重力、… |
| [[压力修正法与SIMPLE算法]] | 为什么不能照搬可压缩流的时间推进法：显式格式的稳定性条件为 |
| [[坐标变换与网格生成]] | 二维非定常流，把 $(x,y,t)$ 变换成 $(\xi,\eta,\tau)$： |
| [[多重网格法]] | 用点迭代（简单迭代、Gauss-Seidel、SOR）解椭圆型方程时，误差可以按波长分解（§11.8）： |
| [[守恒型控制方程的数值解与守恒性检验]] | $$ \rho'=\frac{U1}{A'},\quad V'=\frac{U2}{U1},\quad T'=e'=(\… |
| [[守恒型方程与迎风格式]] | 守恒形式 $\partial U/\partial t+\partial F/\partial x+\partial G… |
| [[守恒型方程的雅可比矩阵与特征值]] | 守恒形式（式 2-93）把方程写成一个模板，但 $F=F(U)$ 是 $U$ 的非线性函数，不能直接按线性方程分类。做法… |
| [[托马斯算法]] | $M$ 个未知数 $u{1},\dots,u{M}$ 的三对角线性方程组（附录 A，式 A-1～A-5）： |
| [[拉伸网格与椭圆型贴体网格]] | §5.2–§5.4 的变换是为有限差分服务的：差分公式只在均匀网格上算。物理平面的非均匀网格若要直接差分，要么流场自身需… |
| [[拟一维喷管流动的数值解（MacCormack 时间推进）]] | （7-4）$p=\rho RT$，（7-5）$h=cpT$。 |
| [[拟线性偏微分方程的分类]] | 同一套控制方程在不同流动区域里的解可以有完全不同的数学性质——第 2 章末尾已提到这一点，本章把它讲透。要点： |
| [[数值耗散、色散与人工粘性]] | 模型方程取一维线性波动方程： |
| [[显式隐式方法与稳定性分析]] | 仍以一维热传导方程（3-28）为模型，用向前差分表示时间导数、二阶中心差分表示空间导数，整理得 |
| [[有限差分基础与差分方程]] | 在 $(i,j)$ 处展开其右邻点： |
| [[松弛法及其在低速无粘流动中的应用]] | 不可压、无旋流动可化为标量速度势 $\Phi$ 的拉普拉斯方程（$V=\nabla\Phi$）： |
| [[激波捕捉与正激波喷管流动]] | $$ \frac{A1}{A1^{}}=1.790 \tag{7-136} $$ |
| [[物质导数与速度散度]] | 物质导数（随体导数）是流体微团在运动过程中某物理量的时间变化率——观测者随微团走。用泰勒展开取极限可写成： |
| [[用压力修正法求解不可压库埃特流动]] | 1. 给定全场 $p^$、$(\rho u^)^n$、$(\rho v^)^n$（初值如上）。 |
| [[结构网格、分块网格与非结构网格]] | 本章的网格技术在实际空气动力学中的两个例子： |
| [[能量方程与总能量]] | 热力学第一定律用于运动流体微团：能量的时间变化率 = 净加入的热流率 + 对微团做功的功率（式 2-59，书中记作 $A… |
| [[自适应网格]] | 网格点应密集分布在大梯度区域——既为减小截断误差，也为捕捉流动的物理特性（激波、剪切层、边界层）。图 5-11 的平板粘… |
| [[超声速平板绕流的完全纳维-斯托克斯解]] | $$ Et=\rho\left(e+\frac{V^2}{2}\right) \tag{10-1} $$ |
| [[迎风格式、TVD 与通量限制器]] | 中心差分在 $i$ 点同时取 $i-1$ 与 $i+1$，不理会信息实际从哪里来；在光滑流场里靠 Taylor 展开它仍… |
| [[连续性方程的四种形式]] | 连续介质里质量守恒本身只有一条，方程形式因选哪种流动模型而异：控制体固定还是随流运动、取有限大还是无穷小，两个选择交叉出… |
| [[隐式方法的线性化与近似因子分解]] | 第 9 章的 Crank-Nicolson 之所以能方便求解，是因为方程对未知量线性、并且化成一维三对角系统（式 4-4… |

