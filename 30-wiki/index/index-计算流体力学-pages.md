# 索引：计算流体力学 · pages —— 知识页（第 1 / 5 块）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## pages —— 知识页

| 页面 | 摘要 |
|:---|:---|
| [[Ansys产品改进计划的数据范围与退出]] | 本页按“规定项 → 内容”查询 Ansys Product Improvement Program（产品改进计划）的参与… |
| [[CFD对基础研究的影响：真实喷管流动与湍流DNS]] | CFD 作为研究工具的重要作用，是加强我们对流体力学基本物理特性的理解——即 §1.2 说的"数值试验"：在算例中逐个改… |
| [[CFD应用算例总览]] | 本页只做跨算例横向对照；每个算例的推导、数字与判断见各自页面。 |
| [[CFD的图形表达与飞行器设计应用]] | CFD 是流体力学里新生的"第三种方法"，与单纯的理论方法、单纯的实验方法平等；本章是第 1 章的延续，用来展示 CFD… |
| [[CFD的定位与应用]] | 流体力学沿三条路线发展：17 世纪以实验为主，18–19 世纪理论分析成熟，20 世纪后半叶出现计算流体力学（CFD）。… |
| [[CFD边界条件与守恒控制方程]] | 粘性流动在固体壁面同时要求速度与温度： |
| [[Fluent Arm计算节点-支持模式与限制清单]] | （#L124256-#L124339） |
| [[Fluent CFD分析流程与规划检查表]] | 完成一次从问题定义到结果复核的 CFD 分析。前提：明确建模目标、可用边界数据、网格生成工具和许可；本页是流程总纲，不含… |
| [[Fluent FMU联合仿真-限制与设置步骤]] | Fluent 可用 FMI 导入并使用 FMU（Functional Mock-up Unit） 进行联合仿真（co-s… |
| [[Fluent FSI映射-格式变量与换热系数口径]] | FSI Mapping 把 Fluent 模拟中 cell zones 或 face zones 上的变量（如温度、压力… |
| [[Fluent Job Service-部署与HTTPS证书]] | 目标：部署 Fluent Job Service，让远程 HPC 作业启动后在网页可被发现并连接；并让 Fluent W… |
| [[Fluent journal录制-TUI版本兼容指令set-tui-version]] | Fluent 开始录制 journal 时，会自动在 journal 开头加入 /file/set-tui-versio… |
| [[Fluent Journal文件-录制与回放规则]] | Journal 文件记录 Fluent 会话中用户发出的一系列命令（GUI 与 TUI），以 Scheme 代码行的形式… |
| [[Fluent legacy附加量-Data File Quantities设置]] | 以 legacy 格式写出的 data 文件默认只包含标准量（standard computed quantities）… |
| [[Fluent Scheme源文件-载入方式与回显差异]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent Transcript文件-录制规则与命名]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent Web界面-Pause与Interrupt的停止语义]] | Web 界面在 Results Arc 提供计算控制：计算进行中可选 Interrupt 或 Pause；暂停后可再选 … |
| [[Fluent Web界面-Port Span端口探测规则]] | Port Span 指定“给定端口不可用时尝试的其他端口数量”；给定端口 5000 时： |
| [[Fluent Web界面-Surface构造与Vector仅cell-center限制]] |  |
| [[Fluent Web界面-启动连接与远程访问]] | 目标：让远程浏览器周期性查看长时仿真进度、监控与后处理，并对会话做有限控制（§47.1，#L126778-#L12686… |
| [[Fluent Web界面-批处理空闲超时与远程文件规则]] | 标准 Fluent 批处理模式默认迭代完成后不退出，除非脚本等显式设置文件结束机制（stdin 不再存在）（#L1273… |
| [[Fluent Web界面-支持许可边界与功能范围]] | Fluent Web 界面的功能范围按其许可等级裁剪：基础 Web 访问仅开放 Pro 许可覆盖的求解功能；Python… |
| [[Fluent Web界面-桌面与Web不同步及求解中禁令]] | 在 Web 界面做的改动不保证立即反映到对应桌面 Fluent 会话已打开的对话框、面板和任务页；反之，在桌面会话做的改… |
| [[Fluent Web界面-浏览器环境与显示限制]] |  |
| [[Fluent Web界面-界面控件与操作速查]] | 本页把 Web 界面的控件、所在位置与可用动作列成速查表。界面最终呈现的字段受 Pro 许可功能集限制（#L127068… |
| [[Fluent Web界面-结果后处理与报告]] | Fluent Web 界面可在求解器运行期间创建、编辑、分析结果：[§47.3.4] 提供 surfaces、graph… |
| [[Fluent Web界面-结果报告OK即计算与写文件规则]] | Outline → Results → Reports，可覆盖 fluxes、forces、projected area… |
| [[Fluent2.5D与动态网格选项-默认值与条件速查]] |  |
| [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]] | 在 2D meshing workflow 中为不同 zone 或不同参数添加局部尺寸控制。正常加入点是 Generat… |
| [[Fluent2D网格导入-格式平台与路由限制]] | 查询 Load CAD Geometry 任务的文件格式、Import Route、平台三项限制。原文口径为 Windo… |
| [[Fluent2D网格导出-2D求解器专用且不可回读]] | 2D meshing workflow 写出的是仅供 2D solver 使用的 special 2D mesh fil… |
| [[Fluent2D网格尺寸控制-曲率与邻近默认参数]] | 查询新建全局尺寸控制时的 Size Function 及 Curvature/Proximity 参数。全局控制先输入 … |
| [[Fluent2D网格工作流-CAD单位选择原则]] | 2D meshing workflow 导入 CAD 时，应选择使网格最小尺寸在数值上量级为 1 的长度单位（§5.1.… |
| [[Fluent2D网格工作流-求解器自动米制缩放]] | 2D meshing workflow 生成的网格在传给 Fluent 求解器时，会自动缩放为米（§5.1.1 #L17… |
| [[Fluent2D网格工作流-边连通性着色规则]] | 查询 2D meshing workflow 更新任务后绘图窗口中边的显示颜色。颜色编码由边邻接的面数及其两侧是否为同一… |
| [[FluentArrhenius参数-英国单位制仍须SI输入]] | Fluent Arrhenius 参数使用 kgmol、m³、s 单位制；即使模拟采用 British units，指前… |
| [[FluentAspectRatio-质心距离法与单位立方体1732]] | Fluent Aspect Ratio 取以下所有距离的最大值与最小值之比：(1) 单元质心到各面质心的法向距离；(2)… |
| [[FluentAspectRatio-边长度比定义与适用单元]] | Aspect Ratio 是面或单元的最长边长度 / 最短边长度，适用于 triangular、tetrahedral、… |
| [[FluentAutoMesh-体积填充与棱柱选项限制]] | Auto Mesh 对话框各选项、默认与硬限制（#L25406-#L25492）。 |
| [[FluentAutoNodeMove-两种模式默认重复次数]] | 查询 Auto Node Move（Mesh → Tools 或右键 Cell Zones/Cell Zone）的两种自… |
| [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]] | 在 Autosave Every 对话框中开启 Retain Only the Most Recent Files 后，… |
| [[FluentAutosave-控件默认值与文件命名速查]] | Calculation Activities 任务页的 Autosave 在指定期间按设定间隔自动写出 case 与 d… |
| [[FluentBoundaryImprove-质量度量与三手段]] | 网格模式边界改善的目标函数与三种手段（#L23424-#L23458）。 |
| [[FluentBoussinesq近似公式与适用限制]] | Boussinesq 模型：在所有求解方程中把密度当作常数值，唯独动量方程中的浮力项例外；对许多自然对流流动，它比把流体… |
| [[FluentCAD-FMDB命名规则]] | FMDB（.fmdb）是 CAD 导入并创建 CAD Assemblies 时生成的 CAD 中性文件，用于快速再导入与… |
| [[FluentCAD装配树-组件体层级与命名选择标签]] | 在 CAD Options 中启用 Create CAD Assemblies 后，Fluent Meshing 把导入… |
| [[FluentCaseCheck-五类最佳实践规则速查]] | Case Check 对话框五个标签的逐条建议（均为建议性最佳实践，不是报错；可应用或保留当前设置，自动/手动实施分工见… |
| [[FluentCheckQuality-默认指标与详细级别]] | 查询 Meshing Mode 的 Mesh → Check Quality：在控制台打印体网格质量，用于转入 solu… |
| [[FluentCHEMKIN导入-末位物种必须最丰]] | 待导入 CHEMKIN 机理的最后一种物种必须是丰度最高的物种（must be the most abundant sp… |
| [[FluentCHEMKIN导入-物性方法自动设置速查]] | 查询导入 CHEMKIN 机理后 Fluent 自动采用的输运/热物性方法；以下均指 CHEMKIN 机理导入流程，不是… |
| [[FluentCSVProfile文件格式规则速查]] | CSV 格式 profile 文件（逗号分隔、兼容电子表格）可读写；Fluent 自身及其他 Ansys 产品能写出的类… |
| [[FluentCutCell-基尺寸公式与网格细化]] | CutCell 先用均匀笛卡尔网格起步，基尺寸由最小尺寸函数决定并受最大尺寸约束，随后按尺寸函数值自适应细化。基尺寸与最… |
| [[FluentCutCell-棱柱生长限制与后处理改进]] |  |
| [[FluentCutCell-网格生成与边界恢复流程]] | 1. 定起始尺度：按 FluentCutCell-基尺寸公式与网格细化 由最小尺寸函数定基尺寸，受最大尺寸约束。 |
| [[FluentCutCell-重叠表面的恢复与优先级规则]] | 当两个相互独立定义的对象带有部分或完全重叠的表面时，要把它们恢复为各自独立的表面：重叠的壁面必须同时包含在这两个对象中；… |
| [[FluentCutCell-零厚度壁面的恢复规则]] | 零厚度壁面能否恢复，取决于它两侧是什么介质、几何面是什么类型、以及有没有被对象覆盖。 |
| [[FluentCutCell-默认棱柱控制参数速查]] |  |
| [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]] | DDPM In-domain Mass Rate 与 DDPM In-domain Heat Rate 只统计在计算域内… |
| [[FluentDES底层RANS模型与默认Cdes常数速查]] | DES（Detached Eddy Simulation）把底层 RANS 模型在部分区域切换为 LES 模式；Flue… |
| [[FluentDMR-后处理零查找计数不代表物种消去]] | 当 DMR 与 ISAT 联用时，后处理中 DRG Reduced Number of Species 等变量的 ISA… |
| [[FluentDMR-默认参数与目标物种速查]] | DMR（Dynamic Mechanism Reduction）的默认误差容限与 target species 规则；D… |
| [[FluentDomains-网格报告与清除仅活动域]] | 一旦使用 domains 生成网格，或把 zones 分组用于报告，相关网格报告与清除操作只作用于 active dom… |
| [[FluentDO半透明外壁-热流与发射率口径]] | Wall 对话框 Radiation 标签把 BC Type 设为 semi-transparent 后：若在 Ther… |
| [[FluentDO模型-角度离散与像素化设置]] | DO 模型中 Theta Divisions（$N\theta$）与 Phi Divisions（$N\phi$）定义每… |
| [[FluentDO能量耦合-光学厚度阈值与作用]] | 光学厚度大于 10 的应用可在 Radiation Model 对话框勾选 DO/Energy Coupling：Flu… |
| [[FluentDPM-Cone注射几何参数与旋流分数]] | 仅 3D 问题可定义锥形颗粒流：point-cone、hollow-cone、ring-cone、solid-cone；… |
| [[FluentDPM-DEM碰撞模型-设置与限制]] | DEM 碰撞模型适合颗粒体积分数高、颗粒-颗粒相互作用重要的颗粒物料模拟（§24.2.5.11，#L78482-#L78… |
| [[FluentDPM-File注射的稳态与非稳态格式规则]] | File 注射按文件格式分两种模式（§24.3.13，#L79727-#L79745）： |
| [[FluentDPM-Group注射的线性插值公式与单变量原则]] | Group 注射对 First Point 与 Last Point 分别定义位置、速度、角速度（启用颗粒旋转时）、直径… |
| [[FluentDPM-Hybrid并行结果复现性与源项累加顺序]] | 全耦合流动模拟中，Hybrid 并行追踪可能让不同次运行的结果出现轻微差异；根因是 OpenMP 线程调度造成颗粒源项贡… |
| [[FluentDPM-Madabhushi破碎-适用注入类型限制]] | 《Ansys Fluent User's Guide》§52.2.110（#L167870-#L167894）在 Set… |
| [[FluentDPM-Madabhushi破碎推荐常数]] | 《Ansys Fluent User's Guide》§52.2.110（#L167870-#L167894）给出离散相… |
| [[FluentDPM-Parcel释放方法与粒子数公式]] | Parcel Release Method 决定 Fluent 如何创建 parcel，在 Set Injection … |
| [[FluentDPM-RosinRammler分布公式与参数拟合]] | 对液体喷雾，Rosin-Rammler 表达式可方便表示液滴粒径分布：把全部尺寸范围划为适当数量的离散区间，每个区间以平… |
| [[FluentDPM-SCR尿素沉积风险-副反应风险公式]] | 原文引用文献指出：缩二脲（biuret）和/或三聚氰酸（cyanuric acid）类固体沉积约在 $T{\mathrm… |
| [[FluentDPM-SCR尿素沉积风险-可调TUI参数查表]] | 启用 SCR 尿素沉积风险评估后，可在 TUI 路径 define/models/dpm/options/scr-ure… |
| [[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]] | 时间相关计算完成后，下列变量才可用于后处理（#L84156）。类别二为 Custom Field Functions..… |
| [[FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程]] | 本流程用于开启 SCR 尿素沉积风险评估并完成其自动配置。完成判据：① TUI 命令已执行并输入需要评估的壁面区域；② … |
| [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]] | Fluent 在时段 $t0$ 到 $t1$ 上平均并施加适当权重后计算总风险 $r{\mathrm{total}}$。… |
| [[FluentDPM-SCR尿素沉积风险-水动力风险因子公式]] | Fluent 采用文献中观测到的水动力趋势来量化沉积风险（#L84084-#L84086）： |
| [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]] | Fluent 提供评估选择性催化还原（SCR）过程中固体沉积风险的功能。计算综合若干化学风险因子与水动力风险因子；这些因… |
| [[FluentDPM-SCR尿素沉积风险-结晶风险公式]] | 化学风险因子之一为结晶风险 $r{\mathrm{cryst}}$。开始结晶的极限尿素质量分数 $y{\mathrm{l… |
| [[FluentDPM-Tabulated粒径分布-文件格式与分配规则]] | 手册 §24.3.16 开篇说 cone、surface、volume 注射可用表格指定粒径分布；但第 1 步 Note… |
| [[FluentDPM-UseDPMDomain与并行负载均衡]] |  |
| [[FluentDPM-与其他模型及并行方法的兼容性限制]] |  |
| [[FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据]] | 颗粒可阻尼或产生湍流涡；Fluent 用文献 [9] 的式 (C-4) 计算湍流调制：当颗粒直径小于湍流长度尺度的十分之… |
| [[FluentDPM-二维parcel直径与堆积因子]] | 二维注射的质量流量按每米深度定义；每个注入 parcel 被视作直径 $d{2D}$、深 1 m 的实心圆柱，而包裹内密… |
| [[FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件]] | 带传热的 DPM 算例中，Fluent 使用 Ranz-Marshall 关联式计算传热系数（§24.3.19.2，#L… |
| [[FluentDPM-体积注射-释放区域与包裹规格]] | Volume 注射除初始位置外属性同单注射；初始位置在 volume zone 或包围几何内均匀分布的随机点中选取（§2… |
| [[FluentDPM-体积置换阻挡效应与最大体积分数]] | 许多拉格朗日-欧拉模拟中局部颗粒相体积分数不可忽略，需计入颗粒相对载流相的阻挡效应（blocking effect）；在… |
| [[FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制]] | 侵蚀-动态网格耦合仅可用于稳态流，并且不能从常规 Run Calculation 页或 solve/iterate 启动… |
| [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]] | 颗粒侵蚀使壁面缓慢变形。Fluent 的侵蚀动网格模型按准稳态方法实现：每个流动时间步中，流动与颗粒侵蚀都按稳态求解，而… |
| [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]] | 本流程用于在 Fluent 中把壁面颗粒侵蚀率与动态网格变形耦合运行，使壁面网格随累积侵蚀而移动（#L81290）。 |
| [[FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值]] | 查询对象为 Erosion Dynamic Mesh Coupling Setup 对话框（Setup → Models… |
| [[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]] | 在设置对话框点击 Run...（或经 TUI 入口）后，求解器进入侵蚀-动网格耦合循环。完成判据是运行至 Total T… |
| [[FluentDPM-动态相互作用范围-大颗粒粗网格与限制]] | 当颗粒直径相对局部网格单元过大时，DPM 解可能不准确。启用 Dynamic Interaction Range（Int… |
| [[FluentDPM-单元平均与RMS公式-事件时间加权]] | Fluent 的单元平均离散相变量按事件时间（驻留时间×包裹颗粒数）加权平均（式 24.23），其 RMS 值用同一权重… |
| [[FluentDPM-各颗粒类型物性输入对照表]] | 查询对象为 Fluent 离散相建模所需的物性输入（Create/Edit Materials 对话框中的离散相材料属性… |
| [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]] | Finnie、Oka、McLaury 的默认常数是为匹配 Oka [108] 的实验而调校的：326 μm 砂粒以 10… |
| [[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]] | 在 Wall 对话框 DPM 页勾 Particle-Wall Heat Exchange，即可对 reflect、wa… |
| [[FluentDPM-多注射共同属性-Modify勾选与Apply规则]] | 在 Injections 对话框多选两条及以上注射后点 Set...，打开的是 Set Multiple Injecti… |
| [[FluentDPM-并行追踪模式选择与使用限制]] | （#L84182-#L84202、#L84204-#L84224） |
| [[FluentDPM-恢复系数与摩擦系数-默认值与分段函数]] | （#L81084-#L81092。） |
| [[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]] | 样本文件用作注射文件时，降低条目数可节省计算量。归并（Data File Reduction）与直方图类似，但所有变量同… |
| [[FluentDPM-样本直方图-加权变量与显示选项]] | Results → Reports → Discrete Phase → Histogram Edit...（Traje… |
| [[FluentDPM-汇总报告附加段-燃烧多组分与再注入]] | 当算例含下列颗粒类型/边界行为时，DPM 汇总报告增加的附columns与归宿。 |
| [[FluentDPM-汽化压力选项与压力相关沸腾]] | define/models/dpm/options/use-absolute-pressure-for-vaporiza… |
| [[FluentDPM-注射物性-曳力律的可用条件与必填参数]] | 在 Set Injection Properties 的 Physical Models 页 Drag Law 指定；每… |
| [[FluentDPM-注射类型与初始条件概述]] | 离散相计算的主要输入是定义每条颗粒流起始位置、速度及其他参数的初始条件，通过创建 injection 并赋属性给出；所需… |
| [[FluentDPM-液膜高度欠松弛与DDPM堆积极限]] | 壁膜在壁面上运动与铺展时，对膜高计算施加欠松弛；因子由 define/models/dpm/numerics/under… |
| [[FluentDPM-热量能量与质量传递汇总字段]] | DPM 汇总报告的能量传递中，Change of Heat 为正表示热量由连续相流出并被颗粒吸收，为负表示颗粒向连续相释… |
| [[FluentDPM-燃烧与脱挥发物性选项速查]] | 查询对象为燃烧颗粒材料在 Create/Edit Materials 对话框中的表面燃烧（Law 5）与脱挥发（Law … |
| [[FluentDPM-物性平均系数默认值与启用条件]] | Composition Averaging Coefficient（$\alphaY$，式 12.186）与 Tempe… |
| [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]] |  |
| [[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]] | Fluent 在每个控制体积中报告相间动量、热量与质量交换的大小；这些变量位于后处理对话框变量下拉列表的 Discret… |
| [[FluentDPM-相间交换项欠松弛默认值与线性增长]] | 耦合离散相与连续相时，Fluent 对动量、热量、质量交换项做欠松弛，使离散相影响只能逐渐变化以增加耦合计算稳定性；默认… |
| [[FluentDPM-瞬态注射与瞬态Profile文件规则]] | 瞬态颗粒模拟常需随时间变化的注射条件，最多数点属性可随时间变化；方法之一是用 DEFINEDPMINJECTIONINI… |
| [[FluentDPM-破碎模型-各模型必填参数与默认值]] | 在注射的 Physical Models 页勾 Enable Breakup 并选 Breakup Model：TAB、… |
| [[FluentDPM-碰撞聚并与破碎选项的联动]] |  |
| [[FluentDPM-离散相后处理功能总览]] | 完成离散相输入及所关心的耦合两相计算后，可显示并存储颗粒轨迹预测。Fluent 提供的图形与文字报告功能见下表（#L82… |
| [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]] | Fluent 报告的离散相颗粒/包裹量（侵蚀/积聚率、辐射量，以及可选的单元平均粒径、速度、温度等）位于后处理对话框变量… |
| [[FluentDPM-离散相材料类型与注射先行规则]] | 离散相材料按颗粒类型分四类，材料类型随对应注射的创建而出现：在 Create/Edit Materials 对话框的 M… |
| [[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]] | 空间交错时 Fluent 从喷雾指定区域内随机采样（如压力旋流雾化器的液膜厚度），随计算推进轨迹会从整个区域发出；这样可… |
| [[FluentDPM-粒子追踪统计数字含义]] | 控制台打印的追踪统计数字只报告数值包裹（numerical parcels）可能经历的事件次数，不应被视为有物理意义的信… |
| [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]] | Fluent 的离散相模型在拉格朗日坐标系中跟踪连续相中分散的球形颗粒（可代表液滴或气泡），计算其轨迹以及与连续相之间的… |
| [[FluentDPM-耦合两相流计算设置流程]] | 目标：运行耦合两相流计算，使离散相对连续相流场的动量、热量与质量交换被计入。前提：模型含预测耦合两相流时，应从部分或完全… |
| [[FluentDPM-耦合热质解的极限变化与限制因子]] | 默认颗粒热质方程用分离的隐式欧拉在轨迹计算所用的时间步上求解；在 Coupled Heat-Mass Solution … |
| [[FluentDPM-耦合计算的随机追踪次数规则]] | 耦合两相流中若纳入湍流扩散的随机预测，每次离散相轨迹被引入时所施加的随机尝试次数等于 Set Injection Pro… |
| [[FluentDPM-自定义颗粒定律与UDF入口]] | 若标准 Fluent 定律不足以描述离散相物理，可用 UDF 创建自定义定律修改；也可只用现有定律的一个子集（如 Law… |
| [[FluentDPM-节点基平均-核函数与默认项]] | 默认情况下，某 DPM parcel 的效应只施加到其轨迹穿过的单元；启用 Enable Node Based Aver… |
| [[FluentDPM-节点基平均与源项线性化]] | 离散相动量、能量与组分源项可对单元变量 $\phi$ 线性化（§24.2.7.5，#L78844-#L78846）： |
| [[FluentDPM-蒸发扩散与相变物性参数速查]] | 查询对象为 Create/Edit Materials 对话框 Properties 组中与蒸发/扩散/相变相关的离散相… |
| [[FluentDPM-蒸发质量扩展汇总报告启用流程]] | 适用：模拟同时含蒸发的液滴与 Lagrangian 壁膜；目标是在扩展汇总报告中给出总蒸发量中来自自由流颗粒与来自蒸发膜… |
| [[FluentDPM-表面注射-流率按面积缩放与随机起点]] | Surface 注射把面上数据点位置作为颗粒初始位置，其余属性同单注射；应设置从该表面释放的总流率（Total Flow… |
| [[FluentDPM-轨迹归宿类型速查]] |  |
| [[FluentDPM-轨迹汇总报告设置与存储规则]] | 获取颗粒退出域时的归宿细节：通过各边界面的质量流量、蒸发液滴的质量流量以及颗粒组成等（#L82849）。前提：已完成 §… |
| [[FluentDPM-轨迹绘图选项与样式速查]] |  |
| [[FluentDPM-轨迹采样操作与样本文件用途]] | Results → Reports → Discrete Phase → Sample Edit...（Sample T… |
| [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]] | 颗粒到达物理边界（如壁面或入口）时，Fluent 施加离散相边界条件决定轨迹命运（§24.4，#L80882-#L809… |
| [[FluentDPM-连续相相互作用与源项更新]] | 当离散相与连续相交换质量、动量或能量时，应启用 Interaction with Continuous Phase（Se… |
| [[FluentDPM-追踪参数-最大步数与步长因子默认值]] | Tracking Parameters 在 Discrete Phase Model 对话框 Tracking 页设置（… |
| [[FluentDPM-追踪数值格式与AccuracyControl]] | DPM 物理由常微分方程（ODE）描述（区别于连续相 PDE），有自身数值机制；Numerics 页的 Tracking… |
| [[FluentDPM-适用边界-体积分数与Knudsen数限制]] | DPM 公式假设第二相足够稀薄，颗粒-颗粒相互作用与颗粒体积分数对气相的影响可忽略；实践中要求离散相体积分数通常低于 1… |
| [[FluentDPM-逐步行轨迹报告设置流程]] | 目标：获得颗粒轨迹的逐步（step-by-step）文字报告，逐点查看颗粒位置、速度、温度或粒径等随轨迹的变化（#L83… |
| [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]] | 对特定平面上由 DPM 采样得到的颗粒相性质作空间分布等值线（例：垂直喷雾方向的平面上液滴的 Sauter 平均直径）。… |
| [[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]] | Reset DPM Sources 用于将先前耦合计算产生的非零相间源项清零。适用情形：已经做完耦合计算，并产生了后续计… |
| [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]] | TUI 命令（原文）： |
| [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]] | 本页查表：两个随机化初始化设置对稳态/非稳态颗粒 RNG 初始化的影响。原文表 24.6 标题为 Randomizati… |
| [[FluentDPM-随机轨迹-使用随机数的模型清单]] | 原文列出颗粒轨迹随机化用于下列颗粒注射与追踪模型（#L82473）。凡属下列模型，其颗粒轨迹/起始条件或破碎直径受随机数… |
| [[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]] | 用于颗粒追踪的随机数发生器在单个颗粒上初始化（播种），并随颗粒携带。因此随机轨迹的结果与并行分区无关（#L82497）。 |
| [[FluentDPM-随机轨道追踪-DRW与NumberofTries规则]] | 对湍流流动，若用随机轨道技术模拟颗粒湍流扩散，须在 Set Injection Properties 的 Turbule… |
| [[FluentDPM-雾化器注射-各模型的专有输入参数]] | 雾化器注射不指定初始直径、速度、位置，而是指定全局参数（§24.3 开篇，#L78984）；若选任一雾化器模型，还须在 … |
| [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]] | 对离散相变量 $\phi$，单元内基于事件的时间平均（均值）由式 24.25 计算（#L83700-#L83702）： |
| [[FluentDPM-非稳态DPM统计量-可输出变量清单]] | 在 Sampling Options 对话框启用 DPM Variables 后，下列非稳态统计量可用；在后处理或报告对… |
| [[FluentDPM-非稳态DPM统计量-启用步骤]] | 目标是在瞬态模拟中获得离散相的时间统计量（均值与 RMS）。完成判据：① Run Calculation 页已启用 Da… |
| [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]] | 在瞬态模拟中，可计算离散相的非稳态时间统计量（均值与 RMS）。它们按相分别计算：对域内离散相包裹做基于事件的时间平均（… |
| [[FluentDPM-非稳态与单流束轨迹显示规则]] | 同一求解状态多次显示轨迹会得到完全相同的随机轨道（相同种子），而非稳态追踪的 Display 只显示颗粒当前位置、不能 … |
| [[FluentDPM-非稳态当前颗粒位置报告与样本格式]] | 目标：瞬态算例用非稳态追踪时，导出颗粒当前位置与状态报告（#L83298-#L83300）。前提：已完成 §24.9.1… |
| [[FluentDPM-非耦合与耦合追踪计算的选择]] | 离散相求解即对颗粒受力平衡（Theory Guide 式 12.1）做时间积分得轨迹，并沿轨迹用传热传质定律计算颗粒与连… |
| [[FluentDPM-颗粒变量-DEM旋转破碎与自定义查表]] | 启用 DEM 模型时可用；总力 = 体积力+体积力（body force and volume force），碰撞力 =… |
| [[FluentDPM-颗粒变量-通用与传热传质查表]] | 下列颗粒变量可用于：给颗粒轨迹着色、逐步报告（Step-by-Step Reporting of Trajectorie… |
| [[FluentDPM-颗粒平均直径定义与常用Djk查表]] | 颗粒平均直径 $D{jk}$ 由粒径分布 $f(D)$ 的 $j$ 阶矩与 $k$ 阶矩之比定义；$D{10}$ 是算术… |
| [[FluentDPM-颗粒旋转-粗糙壁与布朗运动设置]] | 在 Set Injection Properties 的 Physical Models 页勾 Particle Rot… |
| [[FluentDPM-颗粒汇总与侵蚀率累积操作]] | 对域内当前颗粒报告数量、质量与平均直径；并在多次轨迹计算间累积壁面侵蚀率与积聚率（#L84032、#L84054）。 |
| [[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]] | DPM 汇总报告 Heat Rate/Energy 节的颗粒热含量 $Hp$ 按颗粒类型分四套公式：惰性（24.15）、… |
| [[FluentDPM-颗粒热物性与平均系数速查]] | 查询对象为 Create/Edit Materials 对话框中颗粒的比热、密度、导热系数、热泳系数、表面张力、黏度、辐… |
| [[FluentDPM-颗粒类型与激活的定律]] | 颗粒类型在定义初始条件时指定，可选类型取决于已定义的物理模型范围（§24.3.2，#L79120-#L79122）： |
| [[FluentDPM-高分辨率追踪-子四面体与重心插值]] | High-Res Tracking 默认启用：启用时把计算单元分解为四面体（subtets），颗粒在 subtets 之… |
| [[FluentDPM-高分辨率追踪子命令默认值速查]] |  |
| [[FluentDPM与流体质量流输入-按1米深度缩放口径]] | Fluent 的 DPM（离散相模型）与流体质量流输入恒定按 1 m 深度缩放，不采用 Reference Depth … |
| [[FluentDPM向VOF模型转换]] | 从 VOF-to-DPM 得到的颗粒或壁膜需重新解析为 VOF 界面时使用。 |
| [[FluentDPM报告定义-报告类型与适用条件速查]] | 入口：Solution → Reports → Definitions → New → DPM Report（§41.2… |
| [[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]] | 非稳态颗粒追踪下，若 Escaped Mass 报告要按 injection（逐个喷射源）统计，必须在首批颗粒被注入之前… |
| [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]] | 《Ansys Fluent User's Guide》§52.2.110（#L167930-#L167952）给出离散相… |
| [[FluentDTRM-Graphics-簇与射线显示选项]] | 查询 §16.3.10.4 的 DTRM 显示控件：入口 Results → Model Specific → DTRM… |
| [[FluentDTRMP1S2SRosseland壁面-辐射边界条件]] | DTRM、S2S、Rosseland 与灰 P-1 模型假定所有壁面为灰、漫反射；壁面对话框 Radiation 标签里… |
| [[FluentDTRM辐射通量平衡的充分射线条件]] | DTRM 只有在射线数足够的极限下才给出全局热平衡与辐射热流平衡；任意实际计算中若射线数不足，辐射通量可能不服从严格平衡… |
| [[FluentECM模型-HPPC参数估计与HPPC库结构]] |  |
| [[FluentECM模型-参数与充放电系数设置]] |  |
| [[FluentEdgeRatio-定义与适用单元]] | Edge Ratio 是单元（element）的最大边长与最小边长之比；按定义总是 ≥1，等边单元的 Edge Rati… |
| [[FluentEDM混合速率-默认A与B常数]] | Eddy-Dissipation 模型的混合速率常数默认取 A = 4.0（反应物侧）、B = 0.5（产物侧）；手册不… |
| [[FluentELES启用流程-从底层模型到RANS-LES接口]] | ELES（Embedded LES，嵌入大涡模拟）只在指定区域解析大尺度湍流结构，其余区域保留 RANS。完成判据：底层… |
| [[FluentErgun方程推算填充床多孔阻力参数]] | 填充床在湍流下同时用渗透率与惯性损失系数建模时，把 Ergun 方程（半经验、适用宽雷诺数范围与多种填充）与 Fluen… |
| [[FluentEulerianMulti-FluidVOF设置与曳力限制速查]] | 查询键为 Multi-Fluid VOF 界面类型、曳力兼容性与 TUI 开关。 |
| [[FluentEulerian壁面沸腾与多分散沸腾设置流程]] | 使用 Eulerian 且存在液-汽相变于壁面；材料 Standard State Enthalpy 已设。 |
| [[FluentEulerian模型AIAD与GENTOP流型过渡]] | 使用 Eulerian 多相模型且流型需在弥散-连续间过渡；不适用于 DDPM 与 Boiling。 |
| [[FluentEulerian模型DDPM与沸腾模型设置]] | 使用 Eulerian 模型并需追踪稠密颗粒相。 |
| [[FluentEulerian模型GENTOP启用流程]] | 使用 Eulerian，已启用 AIAD；需要区分间隙流体与聚集相。 |
| [[FluentEulerian模型湍流与传热设置]] | 按相间湍流耦合需求与是否分离相湍流选择 Mixture/Dispersed/Per Phase。 |
| [[FluentEulerian模型相定义与相间作用力]] | 查询键为相/颗粒物性、界面面积浓度模型及参数默认值，相间作用力入口。 |
| [[FluentEulerian相间传热模型与换热系数速查]] | 查询键为相间换热系数模型、使用条件与限制。 |
| [[FluentEulerian相间曳力模型选型]] | 在 Eulerian 多相计算中为每一相在 Phase Interaction 的 Drag Coefficient（D… |
| [[FluentEulerian相间非曳力作用力速查]] | 查询键 = 相间作用力类别 + 模型选项 + 默认值/参数。所有力均在 Phase Interaction 的 Forc… |
| [[FluentExecuteCommands-When选项与执行时机速查]] |  |
| [[FluentFAS多重网格-粗网格层数与工业强度策略]] | FAS（Full-Approximation Storage）多重网格是密度基显式格式的可选组件；密度基隐式格式默认始终… |
| [[FluentFFT-单边谱的PSD与Magnitude定义]] | Fluent FFT 的全部输出都是正频率范围内的单边谱；功率谱密度按 $PSD(fn)=E(fn)/\Delta f$… |
| [[FluentFFT-窗函数只修改两端各八分之一数据]] | Fluent 的四种 FFT 窗函数只在采样序列两端各 $N/8$ 的区段改变权值，中段 $N/8<j<7N/8$ 的窗… |
| [[FluentFFT后处理-输入限制与轴函数速查]] | 本页按入口、输入限制、信号预处理、X/Y 轴函数、倍频程表、输出与 Ansys Sound 分析汇总 FFT 后处理；P… |
| [[FluentFluxReports-报告项启用条件速查]] | Flux Reports 对所选边界区域计算质量流量、传热率、辐射传热率（#L157377）。Results 列每个边界… |
| [[FluentFMG初始化-对话框默认值与密度基附加选项速查]] | FMG 初始化对话框由 Standard 初始化页的 FMG... 按钮进入（#L152259-#L152261）。下表… |
| [[FluentFMG初始化-默认参数与调参判据]] | FMG 初始化通过多重网格逐层求解以更快获得初始解：默认 多重网格层数 5、每层残差下降 0.001、每层 FAS 循环… |
| [[FluentFSI映射HTC-三种温度口径]] | 《Ansys Fluent User's Guide》§52.1.60.1（#L159555-#L159571）说明 S… |
| [[FluentFW-H声压信号自动修剪-两端不完整时段裁掉]] | Fluent 在保存每个接收点的声压数据前，默认自动修剪（auto-prune）：把缺少完整源信息的那部分信号尾部裁掉（… |
| [[FluentFW-H声学模型-积分法适用条件与流动求解前提]] | Fluent 的 FW-H 模型是一个混合声学积分法：第一步求时间精确流场，得到所选源面上压力、速度、密度等变量的时间历… |
| [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]] | 用 FW-H 模型计算声音在 Fluent 中基本分两步：先由时间精确流场得到源面上相关变量（压力、速度、密度）的时间历… |
| [[FluentFW-H声源数据与接收点设置速查]] |  |
| [[FluentFW-H声源面选择-多源面限制与通透面四极子项]] | 在 Acoustic Sources 对话框的 Source Zones 中选择发射声源面（《Ansys Fluent … |
| [[FluentGEKO模型-系数调优顺序与分工]] | GEKO（Generalized k-ω）是 Fluent 中一种广义 k-ω 湍流模型：以标准 k-ω 模型为基础，通… |
| [[FluentGPGPU加速-AMG禁用模型与方程数上限]] | 以下情况 不使用 AMG GPGPU（#L123800-#L123825）： |
| [[FluentGPU求解器CPU进程与界面规则]] | Fluent GPU 求解器中，CPU 进程只做 case 设置与后处理，不参与 GPU 求解计算；读入 mesh/ca… |
| [[FluentGPU求解器GPU显存用量估算与降存]] | Fluent GPU 求解器的 GPU 显存消耗取决于算例规模、网格类型、启用的模型、精度以及某些求解器设置；原文给出的… |
| [[FluentGPU求解器发散与性能问题排查]] |  |
| [[FluentGPU求解器启动与退出流程]] | CPU Processes 只用于 case setup 与 postprocessing，不参与 GPU 求解器计算（… |
| [[FluentGPU求解器基本分析流程]] | 开始 Fluent GPU Solver 的 CFD 分析前须认真考虑建模问题；CPU 驱动求解模式中的许多特性 尚未被… |
| [[FluentGPU求解器定义与驱动要求]] | Fluent GPU solver 是原生 GPU 驱动的 Ansys Fluent 求解器（native GPU-po… |
| [[FluentGPU求解器支持的功能与设置范围速查]] | 本节列出 CPU 驱动 Solution 模式下可在 Fluent GPU Solver 中使用的特性。这些特性可在读入… |
| [[FluentGPU求解器稳态解转瞬态流程]] | 计算瞬态算例时，通常先算一个稳态解再跑瞬态计算（《Ansys Fluent User's Guide》§37.11 #L… |
| [[FluentGPU求解器读入Case的自动转换与禁用规则]] | 在 Fluent Solution 模式中创建的 case 文件可以读入 Fluent GPU Solver；读入时 F… |
| [[FluentGPU求解器限制与口径偏差速查]] | §37.10 列出 Fluent GPU 求解器当前限制；GPU 求解器 不支持 的 Fluent 特性不在此节（见 §… |
| [[FluentGTI接口检查-失败项与几何连通判据]] | 在 Create/Edit Turbo Interfaces 对话框中选中接口后，点击 Interface Check，… |
| [[FluentGTI节距变化模型-PS-NPS-MP适用范围]] | General Turbo Interface（GTI）在 Fluent 中连接不同拓扑的转子与定子：可从整圈到周期扇区… |
| [[FluentGupta曲线拟合-空气混合物默认与30000K上限]] | 采用默认单温（one-temperature）方法模拟高超声速流时，Gupta curve fits 适用于温度最高至 … |
| [[FluentHexcore-Cartesian与Octree选型对照]] | 在生成 Hexcore 网格前，按是否需要让六面体核心延伸到计算域边界、是否需要尺寸场驱动与生成速度三项约束在 Cart… |
| [[FluentHexcore-DefineExtents扩展到域边界流程]] | 1. 在 Cartesian Hexcore 设置中确定计算域范围：给盒子，或给一组轴向对齐的平面边界（#L27569-… |
| [[FluentHexcore-两种Type与BufferPeel层默认值]] | 下表是 Hexcore 生成对话框的关键参数速查（§7.11.1–§7.11.3，#L27403-#L27557）。两 … |
| [[FluentHexcore-四边形边界与前界面延伸规则]] | 默认情况下四边形面不允许用于初始化 hexcore 网格（§7.11.2，#L27477-#L27479）。边界含四边形… |
| [[FluentHexcoreCavity重划-不支持情形与弃用]] | 查询 Cavity Remesh 对话框中的 Hexcore Cavity 选项/Hexcore cavity reme… |
| [[FluentHybrid初始化-默认值与选项速查]] | Solution Initialization 任务页为流场变量赋值完成初始化；Initialization Metho… |
| [[FluentICEMCFD质量-0至2取值与换算]] | Fluent 报告的 ICEM CFD Quality = 1 − ANSYS ICEM CFD 原生质量；该度量只适用… |
| [[FluentICEMCFD质量-单元类型底层指标速查]] | 查询 Fluent 报告 ICEM CFD Quality 时，各类单元计算 ANSYS ICEM CFD 原生质量所依… |
| [[FluentICM叶片颤振-实模态与奇数叶片限制]] | ICM 对给定实模态只需一次 Fluent 运行即可计算几何支持的全部节径（ND）的气动阻尼；其硬性前提是：仅支持实模态… |
| [[FluentImprove网格-修改接受准则]] | Improve 只有在操作使网格明显改善（noticeably improved）时才真正修改网格；判据是操作前后的单元… |
| [[FluentISAT-容差存储与日志速查]] | §19.3 ISAT（In Situ Adaptive Tabulation）在 Integration Paramet… |
| [[FluentISAT-稳态收敛后必须收紧误差容限]] | 开启 ISAT 的稳态算例收敛后必须降低 ISAT Error Tolerance 并继续迭代，直到所关注物种不再变化；… |
| [[Fluentk-epsilon模型设置选项速查]] | k-ε 家族在 Fluent 中分为 Standard、Realizable 与 RNG 三支；它们在 Viscous … |
| [[FluentKirchhoff积分模型-仅三维波方程同时在线算远程接收点]] | Kirchhoff 积分模型可用于配声学波方程模型的三维声学仿真；在 Acoustics Model 对话框勾 Remo… |
| [[FluentLaplace节点平滑-松弛因子与缠线风险]] | 查询 Meshing Mode 的 Mesh → Smooth → Laplace...：每次迭代把内部节点移到其相邻节… |
| [[FluentLegacy混合平面-启用前提与不兼容模型]] | Fluent 的 Legacy Mixing Plane 是基于 profile boundary exchange 的… |
| [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]] | 壁面边界层在 SRS 中可能处于三种模式：RANS 模式、壁面解析 LES（wall-resolved LES）模式或壁… |
| [[FluentLES亚格子模型与近壁处理速查]] | LES 在 Viscous Model 对话框中选择 Large Eddy Simulation（仅 3D）后，需要选定… |
| [[FluentLES统计稳态模拟流程-初始化到统计采样]] | 本流程适用于用 LES（大涡模拟）求统计稳态湍流场的算例：目标是避免“从静止或均匀初场直接启动导致统计不稳定”，并在统计… |
| [[FluentLIC-方向不敏感与使用限制]] | LIC（Line Integral Convolutions，线积分卷积）把纹理映射到表面后，用矢量场对纹理沿流线做卷积… |
| [[FluentMC不透明壁面-边界辐射源与极坐标分布]] | 查询 §16.3.8.4.1 中 MC 模型不透明壁面（Wall → Radiation 标签，BC Type = op… |
| [[FluentMC半透明壁面-内外壁面的边界源与发射率口径]] | MC 模型 Wall 对话框 Radiation 标签选 BC Type = semi-transparent 后：内部… |
| [[FluentMC模型-每体积簇目标单元数粗化]] | MC 模型 Mesh Options 中的 Target Cells Per Volume Cluster 默认值为 1… |
| [[FluentMC模型-目标历史数默认值与超算原因]] | MC 模型 Radiation Model 对话框的 Target Number of Histories 默认值为 1… |
| [[FluentMC模型-解质量指标与收敛监控]] | MC 辐射解的质量用两个归一化标准差指标判断：Wall Irradiation Flux.Normalized Std … |
| [[FluentMeshing-体网格生成两类起始输入与路线速查]] |  |
| [[FluentMeshing-网格模式能力与适用网格速查]] |  |
| [[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]] | §33.3 是一条 加载模块 → 配置 MHD Model → 初始化 → 迭代 → 标准后处理 的使用链，不推导 MH… |
| [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]] | MHD 模型初始化包含两件事：设置外加磁场，以及初始化全部 MHD 相关的用户自定义标量（UDS）与内存变量（UDM）（… |
| [[FluentMHD后处理-向量场名称单位与UDM导出速查]] | MHD 结果用 Fluent 标准后处理设施显示：标量云图入口 Results → Graphics → Contour… |
| [[FluentMHD外加磁场-正弦与方波磁场定义式]] | Fluent MHD 把时变外加磁场写成“平均矢量 + 幅值矢量 × 归一化振荡项”：正弦场用余弦项（式33.1），方波… |
| [[FluentMHD外磁场施加-B0的Patch与Import选项速查]] | 外磁场在 MHD Model 对话框的 External Field B0 标签施加（§33.3.3.3 #L10167… |
| [[FluentMHD实现-UDF钩子与方程变量分工速查]] | 本页按 MHD 模块内部的 UDF 函数/宏名查其在求解流程中的分工。MHD 模型是以 UDF add-on 模块实现的… |
| [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]] | 导入 Fluent MHD 的磁场数据被视为某一时刻施加磁场的快照，用复数形式容纳振荡场或移动场（§33.6 #L102… |
| [[FluentMHD建模流程-从加载模块到后处理]] | 目标：按手册 §33.4 的 10 步基本大纲，在 Fluent 中从启动会话走到显示 MHD 结果（#L101850-… |
| [[FluentMHD方法-磁感应与电势法的UDS标量速查]] | MHD 计算方法在 MHD Model 对话框的 MHD Method 下选择，共 Magnetic Induction… |
| [[FluentMHD模块加载-有效case前提与绝对路径重载]] | Fluent MHD 模块随标准许可软件提供，位于安装区的 addons/mhd，由 UDF 库与预编译 Scheme … |
| [[FluentMHD模型-导电流体定义兼容范围与求解域]] | Fluent 的 MHD（magnetohydrodynamics，磁流体动力学）模型分析外加电磁场与流动导电流体之间的… |
| [[FluentMHD模型限制-足够导电常数物性与低频交流前提]] | Fluent MHD 模型建立在流体足够导电的假设上，从而可在 Maxwell 方程中忽略电荷密度项与位移电流项；对电导… |
| [[FluentMHD求解控制-方程开关源项与比例因子速查]] | 本页按 MHD Model 对话框 → Solution Control 标签逐项列出可用控件与作用（§33.3.3.5… |
| [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]] | 在 MHD Model 的 External Field B0 标签选择 Imported 时，Fluent 读取一个纯… |
| [[FluentMHD边界-壁面类型与材料可设置项速查]] | 本页按 MHD Model 对话框的 Boundary Condition 标签查壁面类型与材料可设置项。所有 MHD … |
| [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]] | 手册对 MHD 迭代的核心策略是“先有收敛流场、再逐步加载 MHD 效应”：常用有效做法是从先前已收敛的流场解启动 MH… |
| [[FluentMixture流型建模、空化与沸腾参数速查]] | 查询键为流型建模规则、空化与沸腾模型参数及默认值。 |
| [[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]] | Moss-Brookes 模型可用 user-correlation 定义前驱体质量分数：Species Definit… |
| [[FluentMSMD电池模型-BatteryModel对话框结构]] |  |
| [[FluentMSMD电池模型-三种子模型选型与建模流程]] | 1. 启动 Fluent；2. 读入网格；3. 必要时缩放网格；4. 加载电池模块并用 Battery Model 设置… |
| [[FluentMSMD电池模型-导电区与电接触设置]] |  |
| [[FluentMSMD电池模型-求解方法与ROM子步设置]] |  |
| [[FluentMSMD电池模型-设置流程总览]] | 1. Model Options：选择 Solution Method（CHT coupling、FMU-CHT Cou… |
| [[FluentMSMD电池模型-限制清单]] |  |
| [[FluentNewmanP2D模型-电极参数与材料数据库速查]] |  |
| [[FluentNewmanP2D模型-膨胀与电极层取向设置]] |  |
| [[FluentNIST真实气体-限制启用与查表流程]] | NIST 模型用 REFPROP v10.0（REF-PROP 库动态加载）估算约 152 种流体或混合物的热力学与输运… |
| [[FluentNOx模型参数与后处理变量速查]] | NOx Model Dialog Box 入口：Setup → Models → Species → NOx Edit.… |
| [[FluentNOx模型后处理流程]] | NOx 在燃烧系统中生成浓度通常很低，故 NOx 化学对预测流场、温度与主要燃烧产物浓度的影响可忽略；最有效的用法是把 … |
| [[FluentNOx湍流PDF模式-混合分数须与Soot一致]] | NOx 模型 Turbulence Interaction Mode 标签页的 PDF Mode 决定计入哪些湍流脉动来… |
| [[FluentNTGK-DCIR模型-参数与查表速查]] |  |
| [[FluentOrthoSkew-单元定义公式与边界规则]] | 单元 Ortho Skew 对每个面 $i$ 计算面法向 $\vec Ai$ 与单元质心到该面质心向量 $\vec fi… |
| [[FluentOrthoSkew-面定义公式]] | 面的 Ortho Skew 对每条边 $i$ 计算边法向量 $\vec Ai$ 与面质心到该边质心向量 $\vec ei… |
| [[FluentOverset界面-创建与网格优先级设置流程]] | 1. 打开界面对话框：在 Overset Interfaces 任务页点 Create/Edit...，打开 Creat… |
| [[FluentPBM UDF宏与异相反应速率宏速查]] | 查询键为 PBM 宏名、参数列表、物理意义、示例常数与挂钩位置。 |
| [[FluentPBM启用、边界源项与相间传质设置流程]] | 已用 Eulerian 多相模型并定义多个次相；注意 PBM 默认只有一个次相。 |
| [[FluentPCB模型-后处理变量与powermap热源报告]] |  |
| [[FluentPCB模型-材料subst物性口径与设置保存]] | Fluent 在 PCB 工作流完成后自动新建固体材料 subst，默认赋给全部 PCB cell zones（Setu… |
| [[FluentPCB模型-材料支持与网格平台前提]] |  |
| [[FluentPDF查表-表参数与完全制表流程]] | 已选择化学模型（Equilibrium / Steady 或 Unsteady Diffusion Flamelet）并… |
| [[FluentPDF表-稳健数值自动稳定标记]] | 当含非预混或部分预混燃烧的 case 初始化或读入数据时，Fluent 自动创建名为 pdfstabilitymarke… |

