# 索引：计算流体力学 · pages —— 知识页（第 3 / 5 块）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## pages —— 知识页

| 页面 | 摘要 |
|:---|:---|
| [[Fluent启动文件-fluent与tgrid加载规则]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent周向平均Profile-生成条件与选项]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent周期传热-后处理实际温度场显示]] | 图16.59 定壁温边界条件下二维换热器几何中的温度场 |
| [[Fluent周期传热-恒壁温与恒热流的温度标度]] | 流体沿周期域流动时温度趋近壁温，实际温度场 $T(\vec r)$ 并非周期；但按下式标度后的 $\theta$ 满足周… |
| [[Fluent周期传热-恒壁温收敛监控体平均温度比]] | 仅用于指定温度（定壁温）的周期传热（#L66756）： |
| [[Fluent周期传热-约束条件]] | 在流向周期流动限制之外，Fluent 周期传热（§16.4.1.2，#L66616-#L66636）还须同时满足： |
| [[Fluent周期流-压力基与密度基输入及限制]] | 流向周期流（streamwise-periodic / fully-developed flow）的几何与流场沿流向重复… |
| [[Fluent周期边界-AxisPivot定义与Shadow前提]] | 周期边界两侧必须共享一致的节点分布；旋转 pivot 与轴由所选节点数决定（#L24468-#L24490）。 |
| [[Fluent命名表达式的命名与使用约束]] |  |
| [[Fluent四面体-Cut-Tet网格生成流程]] | Cut-Tet 工作流从一个已生成且表面已三角化的 CutCell 网格出发，最终可生成四面体、六面体核心（hexcor… |
| [[Fluent四面体-NonFluidType与多单元区激活规则]] | Tet 对话框 Zones 组的 Non-Fluid Type 默认是 dead。此时网格被视作单一流体区加一个或多个 … |
| [[Fluent四面体-多单元区激活三法与DeadZone边界]] | 本页是 §7.10.3 多单元区处理方式的速查：三种做法、zone 类型自动判定规则与 Delete Dead Zone… |
| [[Fluent四面体-目标偏斜度可达值与改进算法速查]] | 本页汇总 §7.10.4（Improving the Mesh）中关于四面体偏斜度的可达值、止步线、算法状态与善后选项；… |
| [[Fluent四面体-细化层数与目标偏斜度]] | 基于偏斜度的细化用 Number of Levels 控制重复次数：每升一级，单元偏斜度阈值降低，网格分辨率与单元数增加… |
| [[Fluent四面体-网格生成失败排查树]] | 四面体网格生成的多数问题表现为初始网格生成失败；手册归为两类根因（#L27319-#L27323）： |
| [[Fluent四面体-自动初始化流程与失败判据]] | 自动四面体网格生成分初始化与细化两大任务（§7.10.1.1，#L26933）。初始化按以下五步执行（#L26935-#… |
| [[Fluent四面体Sliver手动改善-默认阈值]] | 查询 Tet Improve 对话框 Slivers 标签的手动 sliver 移除操作及其默认阈值。Sliver 通常… |
| [[Fluent固体与壳区温度锁定规则]] | 锁定固体/壳区温度（TUI：solve → set → lock-solid-temperature?）可冻结所有 so… |
| [[Fluent固体区ZoneMotion选项与限制速查]] | 固体区运动（Zone Motion）在 Solid 对话框及 Reference Frame / Solid Mesh … |
| [[Fluent固体各向异性导热-六种张量选项与求解器限制]] | 各向异性导热在 solid zone 与 shell 中把热导率写成矩阵：$qi=-k{ij}\partial T/\p… |
| [[Fluent固体时间步长-自动计算公式与近似性质]] | 瞬态共轭传热且能量方程开启时，启用 Specify Solid Time Step Size 并选默认 Automati… |
| [[Fluent图形与动画任务页-显示与保存默认值速查]] |  |
| [[Fluent图形性能-增强效果预设与FastInteractive禁用条件]] | 在 File → Preferences... 的 Performance 分支选择预定义图形效果组合；任一 Graph… |
| [[Fluent图形显示对象-持久与非持久及刷新规则]] | Fluent 的图形显示（网格、云图、profile、矢量、迹线、场景）按设置是否随 case 文件保存分为两类（§40… |
| [[Fluent图形界面-主要组件与操作入口速查]] | 查询键为 Fluent GUI 的组件/控件名，值为其位置、入口、可执行操作与限制；口径为 solution mode … |
| [[Fluent图形窗-鼠标按键功能速查]] | File → Preferences... → Navigation 分支控制鼠标按键映射；Theme 下拉可选预定义鼠… |
| [[Fluent图片保存-格式选择与限制]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent场变量分类-22类变量表与缩写标志速查]] | §42.3 按类别（category）汇总 Fluent 中可选的场变量（field variables），共 22 张… |
| [[Fluent场变量定义-字母序条目与命名族速查]] | §42.4 是按字母顺序排列的场变量定义字典：原文称“Below, the variables listed in Ta… |
| [[Fluent场变量寄存器派生方法与缩放及标记类型速查]] | 场变量寄存器按场变量值标记单元；可先由场变量计算误差指标（derivative option），再按缩放方式归一。下文式… |
| [[Fluent增强正交质量-综合度量与启用要求]] | Enhanced Orthogonal Quality 是把面正交性、局部边处单元形状不良度量与各面法向变化综合起来的增… |
| [[Fluent壁膜-初始化patch流程与膜质量公式]] | 当带壁膜边界条件的 DPM 算例初始化完成或数据读入后，可初始化（patch）拉格朗日壁膜 LWF（§24.6.5，#L… |
| [[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]] | 查询对象为 Wall 对话框 DPM 页中壁膜模型的一组离散控件/下拉选项（撞击飞溅、区域参数、膜剥离、膜分离），值取自… |
| [[Fluent壁膜-气侧边界层模型默认启用规则]] | Gas-Side Boundary Layer Model 默认启用，为膜蒸发与沸腾的质量与传热方程启用边界层公式（Th… |
| [[Fluent壁膜凝结-启用步骤与限制]] | 膜凝结模型：气相蒸汽在表面凝结为液相；当气相主体混合物中可凝蒸汽组分的分压超过壁膜温度下的蒸汽压，或（无膜存在时）超过壁… |
| [[Fluent壁面反应-表面反应热默认忽略]] | Fluent 默认忽略表面反应热（heat of surface reactions）；要让表面反应热影响能量方程，需启… |
| [[Fluent壁面烧蚀-Ablation模型启用流程与自动动网格]] | 1. Setup → Models → Ablation Edit...：在 Ablation Dynamic Mesh… |
| [[Fluent壁面热条件-类型与输入项出现条件速查]] | Wall 对话框的 Thermal 页包含壁面热参数，仅在能量方程打开时出现（#L148890-#L148892）。Th… |
| [[Fluent壁面热流-零热流绝热与正热流进入域约定]] | 壁面 Thermal Conditions 选 Heat Flux 时：热流为零即绝热条件（无热量传递）；热流为正值表示… |
| [[Fluent壁面热边界条件类型与输入项速查]] | 查的是求解能量方程时，Wall 对话框 Thermal 标签下可选热边界类型（键）到其输入量/行为（值）的对应；前提是已… |
| [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]] | Fluent 允许在壁面边界条件中指定粗糙度高度（roughness height）与粗糙度常数（roughness c… |
| [[Fluent声学波方程-源掩模与海绵区设置]] | Acoustics Model 对话框的 Acoustics Region 组用于设置源掩模与海绵区的几何（《Ansys… |
| [[Fluent声学波方程后处理场变量]] |  |
| [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]] | 声学波方程模型是混合仿真方法：用不可压缩流动模型计算声源，用微分波方程计算声源的传播，面向低马赫数流动；Fluent 实… |
| [[Fluent声学波方程求解控制与初始化]] | 1. 波方程模型是在时间相关流动解发展起来之后才激活的；因此声学场需要单独的初始化过程，其中包括把式11.11中的声源项… |
| [[Fluent声学源FFT与CGNS谱场导出流程]] | 瞬态流动计算时，被选为声学源的面区上所有 cell face 的瞬间表面压力时间历程被写入二进制声学源 ASD 文件。A… |
| [[Fluent声学源FFT变量与谱场导出参数速查]] |  |
| [[Fluent声学源FFT的SPL为表面压力级不是声压级]] | 对声学源 ASD 文件做 FFT 时，频带结果给出表面压力级（SPL）与压力时间导数的功率谱密度（PSD）；但原文特别注… |
| [[Fluent声学边界无反射模型选型]] | 标准边界条件施加在人为截断域边界上会反射出射压力波，使域内出现伪反射；许多应用需精确控制边界反射以获准确流场。可选边界声… |
| [[Fluent壳体导热-启用与层物理处理]] | 启用 Shell Conduction 后，Fluent 会在壁面处自动生长若干层棱柱或六面体单元来表示壁厚内的平面方向… |
| [[Fluent壳体导热-限制条件速查]] | 查询 §16.2.5.3 的 Shell Conduction 限制、操作约束与报告口径例外（#L64527-#L645… |
| [[Fluent壳体表面-命名规则与温度后处理]] | 壳导热后处理时，Fluent 在相邻层的界面以及最远离壁面的层表面创建 shell surfaces；壳区侧面和层内部不… |
| [[Fluent多孔与固体区固定值变量输入速查]] | Fixing Values 选项允许在 fluid 或 solid zone 中固定一个或多个变量的值，相当于对该 zo… |
| [[Fluent多孔介质动量源项公式与阻力系数定义]] | 多孔介质通过在标准流体方程中加动量源项建模，源项含两部分：粘性损失项（Darcy，式7.1 右端第一项）与惯性损失项（右… |
| [[Fluent多孔介质压损反推阻力系数公式]] | 把实测压降换算成 Fluent 多孔介质输入时，必须先把实际装置压损改用“100% 敞开”的 Fluent 表观速度表示… |
| [[Fluent多孔介质后处理变量与口径速查]] | 判断多孔区对流动的影响：查速度分量或压力值，可用图形（力|升力|阻力|力矩报告定义的 report plots、XY p… |
| [[Fluent多孔介质收敛困难排查树]] | 含多孔介质的 Fluent 模型收敛速率变慢（尤其流向压降较大时，如渗透率 $\alpha$ 低或惯性因子 $C2$ 大… |
| [[Fluent多孔介质毛细压力模型公式]] | Fluent 在 Eulerian 多相多孔介质中把毛细压力作为润湿相附加源项处理，可选 Brooks-Corey、Va… |
| [[Fluent多孔介质毛细压力模型选型与设置流程]] | 在 Eulerian 多相模型的多孔区启用毛细压力子模型、输入参数并后处理。前提：孔隙介质存在两相及以上，润湿相必须选为… |
| [[Fluent多孔介质用户输入设置流程]] | 把流体区建为多孔介质：多孔区是特殊类型 fluid zone，在 Fluid 对话框勾 Porous Zone 后展开多… |
| [[Fluent多孔介质相对渗透率Corey模型公式]] | Fluent 两相多孔流用 Corey 幂律关联相对渗透率：$K{r,q}=K{r,q}^0\widetilde Sq^… |
| [[Fluent多孔介质能量方程与有效导热系数]] | Fluent 在多孔区求解标准能量输运方程（Theory Guide 式5.1），仅对导热通量与瞬态项作修正（《Ansy… |
| [[Fluent多孔介质能量源项不按孔隙率折算]] | 多孔介质的 solid 侧与 gas 侧能量源项都按输入值原样施加，不针对孔隙率折算：在体积 $1.0\ \mathrm… |
| [[Fluent多孔介质表观速度与物理速度公式差异]] | 默认 Fluent 按体积流量计算表观（superficial）速度（《Ansys Fluent User's Guid… |
| [[Fluent多孔介质阻力系数与方向输入速查]] | 多孔区 Fluid 对话框的 Porous Zone/相对速度等开关、方向定义方式、阻力系数输入单位与各向异性选项。阻力… |
| [[Fluent多孔介质非平衡热模型设置流程]] | 模拟多孔固体与流体间存在局部温差的情形（尾气后处理 light-off、燃料电池、催化转换器示例），采用 dual ce… |
| [[Fluent多孔区域-缓冲层的作用与厚度]] | 在容忍网格工作流创建 porous region（多孔区域）时，需指定 Buffer Size Ratio 与 Buff… |
| [[Fluent多孔幂律孔隙率与相对粘度输入速查]] | 多孔 Fluid 对话框中幂律模型系数、孔隙率与相对粘度三个输入项的入口、取值、默认与例外（《Ansys Fluent … |
| [[Fluent多孔跃迁边界压降公式与使用要点]] | 多孔跃迁条件用于模拟具有已知速度（压降）特性的薄“膜”，本质上是 cell zone 多孔介质模型的一维简化；可模拟筛网… |
| [[Fluent多相模型对话框-默认值与适用条件速查]] |  |
| [[Fluent多相流体积分数Patch与湍流初始化流程]] | 本页给完成该任务所需的初态、前置条件与输入。 |
| [[Fluent多相流体积分数格式与界面建模类型选型]] | 先按时间推进方式（稳态/瞬态）与界面分辨率需求选格式和界面类型。 |
| [[Fluent多相流后处理与算例检查]] | 已读入有效 case 与 data；检查输入一致性后再计算。 |
| [[Fluent多相流模型专属后处理变量速查]] | 查询键为多相模型/子模型与对应场变量名、含义及可用性限制。 |
| [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]] | 本节为 §26.8.2 中 VOF（§26.8.2.1）、Mixture（§26.8.2.2）、Eulerian（§26… |
| [[Fluent多相流模型启用选项与体积分数离散格式速查]] | 查询键为模型类型、界面建模类型与离散格式选项；值取自 §26.2.1–§26.2.2.2 与表 26.1。 |
| [[Fluent多相流模型设置流程与体积分数格式]] | 多相计算的第一步是按 Theory Guide 的 Multiphase Flow Regimes 判断实际流动属于哪种… |
| [[Fluent多相流模型边界条件分配速查]] | 查询键为模型（VOF/Mixture/Eulerian）×边界类型；值为按混合物或逐相输入的项目与限制。 |
| [[Fluent多相流求解控制与VOF稳定化参数速查]] | 查询键为求解控制项、稳定化方法、速度限制与默认数值。 |
| [[Fluent多相流求解策略-耦合求解与稳定性控制]] | 按多相模型、相间耦合强度、是否有封闭域/传质等选压力-速度耦合方案。 |
| [[Fluent多相流浮力可压与相间反应设置]] | 本页汇总 Fluent 多相流 §26.2.3–§26.2.9 的通用物理与模型设置：均相 Mixture、浮力与 Op… |
| [[Fluent多相流相间传质替代能量源公式与潜热]] | 相间传质质量源所携带的能量以潜热（或两相显焓差）形式作为替代能量源进入能量方程，可由后处理潜热变量核对。 |
| [[Fluent多相流相间传质模型]] | 查询对象为 Mass 标签的启用步骤与总体限制；各机制的参数表见链接专页。 |
| [[Fluent多相流矢量通量壁面力与流量报告速查]] | 查询键为后处理对象（矢量、通量、壁面力、流量）与对应入口、公式和注意事项。 |
| [[Fluent多相流边界条件与体积分数初始化]] | 本页给完成该任务所需的初态、前置条件与输入。 |
| [[Fluent多相自适应时间步长-物理约束公式体系]] | 多相特定时间步长（Multiphase-Specific Time Stepping）默认以通量型对流 Courant … |
| [[Fluent多边界一次编辑流程-MultiEdit]] | 目标：同时编辑多个同类边界（相同类型的 zone），简化算例设置（《Ansys Fluent User's Guide》… |
| [[Fluent多运动参考系MRF-冻结转子与适用限制]] | 多参考系（MRF）模型给每个 cell zone 单独指定旋转和/或平移速度，在运动区解动参考系方程、静止区解静止方程，… |
| [[Fluent多阶段时间推进-阶段系数与耗散粘性更新]] | 密度基显式格式用多阶段（multi-stage）时间推进；控制其收敛最常用的参数是 Courant 数（改法见 §36.… |
| [[Fluent多面体网格-Poly对话框默认选项与质量度量速查]] | 本页汇总 Poly 对话框默认选项、多面体质量度量，以及生成之后的表面/节点默认行为（§7.12，#L27727-#L2… |
| [[Fluent多面体网格-前置条件与单元数优势]] | 生成多面体（polyhedral）网格前必须满足三条前置条件（§7.12，#L27673-#L27683）： |
| [[Fluent多面体网格-四面体对偶机理与单元数优势]] | 多面体网格相对四面体或混合网格的核心收益是总单元数更低——对非结构网格约为原单元数的 3–5 分之一（1/3–1/5），… |
| [[Fluent太阳辐射-Solar Irradiation选项输入与符号规则]] | 查询 §16.3.11.3：Solar Irradiation 仅在 DO 或 MC 模型下可用（#L66056）。它不… |
| [[Fluent太阳辐射-TUI专用命令与后处理变量]] | 查询 §16.3.11.5.6 的太阳负荷相关 TUI 命令（命令名 → 作用 / 默认值与限制）与 §16.3.11.… |
| [[Fluent太阳辐射-光线追踪与太阳辐照选择]] | 任务：在太阳负荷模型（§16.3.11）中选择 Solar Ray Tracing 或 Solar Irradiatio… |
| [[Fluent太阳辐射-光线追踪输入项与默认值]] | 查询 §16.3.11.2 / §16.3.11.2.3 的 Solar Ray Tracing 输入项：键为输入项/参… |
| [[Fluent宏换热器-分组连接与辅助流体初温]] |  |
| [[Fluent宏换热器-核心孔隙模型参数与读入]] | 压力损失参数与效能定义 Core Porosity Model：选定核心模型后 Fluent 自动设置该换热器 zone… |
| [[Fluent宏换热器-辅助流体物性与工况输入]] | 在 Auxiliary Fluid 标签的 Auxiliary Fluid Properties Method 二选一： |
| [[Fluent宏换热器-限制条件]] | 几何与网格 |
| [[Fluent宏观颗粒模型MPM-加载与启用流程]] | 已进入含 MPM 的求解会话，准备加载 add-on 模块。 |
| [[Fluent宏观颗粒模型MPM-曳力模型选择]] | MPM 在 Drag 标签选择颗粒-流体曳力模型。手册按颗粒大小给出的选型是：Momentum Deficit Rate… |
| [[Fluent宏观颗粒模型MPM-注入类型与属性]] | MPM 的颗粒注入在 MPM 对话框 Injections 标签用 Create.../Edit.../Copy/Del… |
| [[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]] | MPM 对话框用 Collision、Deposition、Attraction Forces 三个标签分别控制颗粒碰撞… |
| [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]] | MPM 求解器的选择由颗粒是否为固定（cemented）颗粒决定：除 cemented particles 模拟外使用瞬… |
| [[Fluent宏观颗粒模型MPM-适用条件与限制]] | 查询键为适用前提、禁用场景与人工处理要求，判定口径取自 §25.1 与 §25.4 相关限制。 |
| [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]] | 颗粒注入已建立且流场/颗粒场可初始化。 |
| [[Fluent宏观颗粒模型MPM-颗粒跟踪参数速查]] | 查询对象为 MPM 对话框 Particle Tracking 标签的各控件、取值与行为。 |
| [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]] | Extract Edges 设为 auto 时，只有 meshing objects 数量小于 10,000 才从 CA… |
| [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]] | Extrude Volume Mesh 在已有体网格之后追加，用所选的一个或多个共面边界把网格域向外延伸（extends… |
| [[Fluent容忍网格工作流-局部增长率扩展至全域]] | 在 Fluent 的 Fault-tolerant Meshing（容忍网格）工作流中，局部施加的 growth rat… |
| [[Fluent宽带噪声源后处理变量速查]] |  |
| [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]] | 宽带噪声源模型把 RANS 中可直接得到的统计湍流量（平均速度场、湍动能 $k$、耗散率 $\varepsilon$）与… |
| [[Fluent宽带噪声源模型计算流程与模型常数]] | 1. 算 RANS 流场：计算一个稳态或非稳态 RANS 解（《Ansys Fluent User's Guide》§2… |
| [[Fluent密度基刚性化学-默认稳定化参数速查]] | 密度基求解器与刚性化学联用时的温度稳定化参数；与压力基 Stiff Chemistry Solver 的 $\tau$ … |
| [[Fluent密度基求解器-CASM与发散抑制]] | CASM（Convergence Acceleration for Stretched Meshes，拉伸网格收敛加速）… |
| [[Fluent密度基求解器-CFL库朗数与通量格式]] | 对密度基求解器，时间推进方案的主要控制量是 Courant 数（CFL）：时间步长与 CFL 成正比（理论指南 Eq. … |
| [[Fluent密度基海绵层-压力基可压缩单相瞬态消除非物理压力波反射]] | 在单相、可压缩流 + 压力基求解器的瞬态仿真中，可将邻近一组 boundary zones 的一层计算域指定为海绵层（s… |
| [[Fluent密度基海绵层设置流程与场变量]] | 1. 在 General 任务页的 Solver Type 选 Pressure-Based（Setup → Gener… |
| [[Fluent密度模型选型-按流态与密度关系]] | 密度在 Create/Edit Materials 的 Density 下拉中定义（入口 Setup → Materia… |
| [[Fluent对象体网格-不支持的操作与限制]] | 对象法体网格与域基（domain-based）工作流的可做 / 不可做边界（#L22660、#L22674-#L2272… |
| [[Fluent对象体网格-单元区合并的前提]] | 在 object-based 工作流中，合并 cell zones 要求它们位于同一个 volumetric regio… |
| [[Fluent对象体网格-表面备份与Restore Faces]] | 对象体网格流程默认在体网格开始前创建表面网格备份，可随时用 mesh object 右键菜单的 Restore Face… |
| [[Fluent对象表面网格-Join与Intersect参数与限制]] | 对象级 Join/Intersect 对话框只处理三角形面（#L22236）。参数与缺省值如下（#L22198-#L22… |
| [[Fluent对象表面网格-Join与Intersect的执行顺序与限制]] | 对象级连接必须先 Join、后 Intersect，并分别迭代重复至不再产生新的重叠/相交；Join/Intersect… |
| [[Fluent对象表面网格-Sew与间隙厚度判别]] | 在 Mesh 对象的 Remove Gaps 对话框中：间隙两侧面的法向相向，厚度两侧面的法向相背；厚度移除是把相近表面… |
| [[Fluent对象表面网格-Sew缝合流程与薄区选项]] | Sew 是 mesh 对象的面对面连接操作：把不连通装配连成协调的三角表面网格，使体之间生成协调网格并得到拓扑验证的模型… |
| [[Fluent对象表面网格-两条建网工作流]] | 两条工作流的目标都是把不连通装配处理为协调连通的表面网格，再进入对象体网格；选择取决于流体体数量与拓扑（#L21650-… |
| [[Fluent导热系数模型选型-流体与固体各向异性]] | 有传热（能量方程与黏性流）时必须定义导热系数，单位 W/(m·K)（英制 BTU/(hr·ft·°R)），入口 Setu… |
| [[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]] | 浮升力驱动流动由重力作用于密度变化引起；密度变化由温度引起时称为自然对流（《Ansys Fluent User's Gu… |
| [[Fluent尺寸函数-曲率与法向角]] | Normal Angle（法向角）限制一条单元边在曲面上允许跨越的最大角度：角度越小，曲率处网格越细；设得过大时单元数虽… |
| [[Fluent尺寸函数-硬尺寸与软尺寸优先级]] | 尺寸函数冲突时：Hard 尺寸覆盖任何其他尺寸（含其他 hard）；未指定 hard 时，软尺寸（soft）之间取限制最… |
| [[Fluent尺寸函数-邻近间隙与面邻近选项]] | 邻近尺寸函数（Proximity）按面/边之间距离自动加密；Cells per Gap 控制狭窄间隙中至少保留的单元层数… |
| [[Fluent尺寸场-计算后的锁定与缩放周期滤镜]] | Size Field（尺寸场）一经计算或读入即锁定：之后删除或重新定义尺寸函数不再改变它；要改变须删掉旧尺寸场重新计算，… |
| [[Fluent局部参考系-创建字段与运动定义速查]] | 1. 打开 Reference Frames 列表 → New...（或 Setup → Reference Frame… |
| [[Fluent局部参考系-定义类型与用途]] | 局部参考系只有 User Defined 与 Track by Zone 两类：只有 User Defined 可独立指… |
| [[Fluent嵌入仪表盘-布局保存与动画限制]] | 嵌入图形窗口（dashboard）把多个图形窗口以“画中画”形式嵌在同一个父窗口（如 Solution View）内，例… |
| [[Fluent帮助系统-任务页帮助浏览器与版本信息]] | 查询键为 Help 相关入口或信息项，值为入口位置、返回内容或适用范围；口径为 Fluent 2024 R2 §1.6（… |
| [[Fluent平面表面创建流程]] | 在指定平面显示流场数据用 plane surface。3D 算例可沿任意平面切过求解域（3D cases only），并… |
| [[Fluent并行CPUInfo报告-处理器内存与GPU信息速查]] | Fluent 的 Parallel 功能区提供系统资源使用情况报告（§41.15 #L118278-#L118402）。… |
| [[Fluent并行启动-GPGPU数与进程数整除条件]] | 在 Launcher 的 Solver GPGPUs per Machine (Offload Mode) 或命令行 -… |
| [[Fluent并行启动-主机文件格式与调度器远程规则]] | 1. Launcher 的 Scheduler 页选 LSF、SGE、PBSPro 或 Slurm（Windows 连 … |
| [[Fluent并行性能-计时器指标与缓存报告规则]] |  |
| [[Fluent并行架构-主机与计算节点职责及扩展性边界]] | 1. 分区数上限：并行时网格与数据被分成多个 partition 分给计算节点，partition 数不得超过可用处理器… |
| [[Fluent并行网格生成-AutoPartition适用与线程控制]] | Auto Partition 仅对 Poly、Poly-Hexcore、基于 Octree 的 Hexcore 三种体积… |
| [[Fluent并行网格生成-ThreadControl三选项速查]] | Thread Control 决定每台机器可启动的最大线程数（#L26043-#L26064）。 |
| [[Fluent并行计算与平台MPI限制]] | 本页按“并行主题或环境 → 已知限制与规避”查 2024 R2 用户指南 §1.3。括号内编号为手册所列缺陷号。 |
| [[Fluent异常残留进程清理流程]] | 移除异常结束后残留的 Fluent 相关进程。前提：会话异常退出且残留脚本仍在；正常退出时脚本会自动删除。 |
| [[Fluent引导工作流-Add-Local-Sizing参数速查]] | 本页查 Fluent Meshing 引导工作流 Add Local Sizing 任务对话框的字段键与取值口径。每创建… |
| [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]] | Total Thickness 是 Create Collar Mesh 任务的一个输入字段，用于指定 collar m… |
| [[Fluent引导工作流-Collar-Mesh的定位规则]] | 在 Fluent Meshing 的重叠网格工作流中，collar mesh 是围绕几何相交点（intersection… |
| [[Fluent引导工作流-Component-Mesh创建参数速查]] | 本页查 Fluent Meshing 重叠网格工作流 Component Mesh 的启用入口与 Create Comp… |
| [[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]] | 两个对象之间的接触区域（例如轮胎与路面）包含难以捕获的锐角；Create Contact Patch 把接触面周围局部区… |
| [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]] | 编辑的对象是已完成（complete）的任务。任务最新且完成时所有控件被禁用，需按任务类型选入口：普通任务用任务内的 E… |
| [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]] | 若几何中存在额外的缝隙或开口，可用 Create Gap Cover 任务在生成表面网格前把这些 gap 封盖住（《An… |
| [[Fluent引导工作流-Gap-Cover参数速查]] | 本页是 P-04 查表页，按 Create Gap Cover 任务的控件/参数名查其含义、默认值或取值范围（§4.17… |
| [[Fluent引导工作流-Global-Minimum默认值的推导规则]] | 在容忍网格工作流生成表面网格时，GLOBAL MINIMUM（全局最小尺寸）的默认值不是任意常数，而是由工作流中已有的尺… |
| [[Fluent引导工作流-Manage-Zones区域管理选项速查]] | 本页查 Fluent Meshing 引导工作流 Manage Zones 任务的界面键：Type、Type Filte… |
| [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]] | 在容忍网格工作流的 Create Local Refinement Regions 任务中，Method 选 Offse… |
| [[Fluent引导工作流-Overset-供体优先级与检查参数速查]] | 1. 两种 Donor Priority Method 的依据都取“倒数”：体积越大 → 1/V 越小；到最近边界距离越… |
| [[Fluent引导工作流-Python接口与TaskObject帮助查询]] | Fluent Meshing 引导工作流提供 Python 接口以编程方式操纵工作流任务：在 Fluent Meshin… |
| [[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]] | Separate Contacts 是体网格完成后可添加的任务，用于处理接触面（contact surfaces）问题并… |
| [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]] | 本页查 Fluent Meshing 引导工作流 Update Boundaries 任务的界面键：Boundary N… |
| [[Fluent引导工作流-Use-Size-Field的内存限制]] | Use Size Field 是 Generate the Volume Mesh 任务中的开关，决定生成体网格时是否使… |
| [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]] | 选择任务：在容忍网格工作流中决定表面/体网格尺寸时，选择 Compute Size Field For 的计算范围（Bo… |
| [[Fluent引导工作流-zone按包围盒而非名称识别]] | 在 Fluent 引导工作流中，自定义 journal 脚本或上游任务可能改变 zone 的名称、从而使后续任务难以按名… |
| [[Fluent引导工作流-任务树右键操作与对象预览速查]] |  |
| [[Fluent引导工作流-任务状态图标与含义速查]] |  |
| [[Fluent引导工作流-任务进度与高级选项提示速查]] |  |
| [[Fluent引导工作流-体网格变换任务流程]] | 前提：已经生成体网格（volume mesh）后，才可在工作流中添加 Transform Volume Mesh 任务（… |
| [[Fluent引导工作流-倾斜环形开口的封盖限制]] | 对需要抽取流体域的开口，可用 cap（封盖面） 把开口封住，使区域封闭后再包面/抽取。环形开口需要使用 annular … |
| [[Fluent引导工作流-偏差面识别流程]] | 前提：已经生成表面网格（surface mesh）并设置好边界层（boundary layers）后，Identify … |
| [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]] | 本页是 P-04 查表页，按 Generate the Volume Mesh 任务的控件/参数名查默认值、范围或行为（… |
| [[Fluent引导工作流-其他首选项与默认值速查]] |  |
| [[Fluent引导工作流-几何准备参数速查]] | 本页是 P-04 查表页，汇集容忍网格工作流几何准备阶段两组按控件/参数名查值的条目： |
| [[Fluent引导工作流-创建Overset网格界面的流程]] | 目标：用 Create Overset Interface 任务在所选 overset mesh objects 之间创… |
| [[Fluent引导工作流-创建外流边界的任务流程]] | 模拟物体外部流动时，导入几何可能没有完整定义的外流边界（external flow boundary）。本任务用包围相关… |
| [[Fluent引导工作流-区命名模式与类型映射速查]] |  |
| [[Fluent引导工作流-可重复添加的任务]] |  |
| [[Fluent引导工作流-字段级帮助入口与可用性速查]] |  |
| [[Fluent引导工作流-孤儿单元的含义与成因]] | 在重叠网格（overset meshes）交叠划分时，可能出现不匹配的单元（mismatched cells）或 orp… |
| [[Fluent引导工作流-局部加密面区的保留与删除条件]] | Describe Geometry and Flow 任务用于指定几何类型与流动类型，其设置决定整个工作流后续可用哪些子… |
| [[Fluent引导工作流-带单位字段改单位后数值自动换算]] | 在 Fluent 引导工作流中，对某些标签带有单位信息的字段，用户可以从一个已完成的引导工作流会话回到先前步骤，更改单位… |
| [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] | 在 Fluent 引导工作流中，2020 R1 之前录制/创建的 journal 文件和工作流模板文件（.wft）都不能… |
| [[Fluent引导工作流-构造面关联的取值条件]] | Identify Regions 任务用于在导入的几何中精确指定特定区域（例如车辆外流场中的流体区域）；大多数流体区域和… |
| [[Fluent引导工作流-标准journal只记录改动值]] | 在 Fluent 引导工作流中使用标准 journal 时，引导工作流仍然支持标准 journal，但会把只有发生改变的… |
| [[Fluent引导工作流-模板保存加载与任务编辑数据速查]] |  |
| [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]] | 在 Fluent 引导工作流保存的工作流文件（.wft）或 journal 中，所有默认设置都是基于模型的（model-… |
| [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]] | 在 Import Geometry and Part Management 任务中定义完所有 objects 后，原文建… |
| [[Fluent引导工作流-组任务与标准任务的更新差异]] | 在 Fluent 引导工作流中，组任务（group task）是标准任务的集合，对组任务执行更新会依次更新组内全部任务，… |
| [[Fluent引导工作流-编辑数据保存三档选项的行为]] |  |
| [[Fluent引导工作流-自动检测区域的默认填充与边界层]] | Update Your Region Settings 任务用于在容错网格工作流中查看和更新已定义区域的属性（《Ansy… |
| [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]] | 用于 Fluent 引导工作流的自定义 journal 文件，必须在一个全新的、刚启动的 Fluent Meshing … |
| [[Fluent引导工作流-识别构造面的任务流程]] | 当 CAD 几何中已经定义原始构造面（primitive construction surfaces，例如 cappin… |
| [[Fluent引导工作流-边缘特征提取方法与参数速查]] | 本页查 Extract Edge Features 任务的三个离散查询键组：Extraction Method Usin… |
| [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]] | 选择任务：为流体区域生成边界层时，在 Post Improvement Method 中选择 Continuous 或交… |
| [[Fluent引导工作流-通配符录入对journal回放的影响]] | 多个 Fluent 引导工作流任务提供列表（多个 zone 或 label 多选）；默认是 Filter Text 下拉… |
| [[Fluent引导工作流-通配符语法速查]] |  |
| [[Fluent引导工作流-零件替换的Volume与Surface策略选择]] | 选择任务：在 Part Replacement 任务的 Method 中，于 Volume Mesh Based 与 S… |
| [[Fluent引导工作流-零件替换的边界层适用限制]] | 在 Fluent Meshing 引导/容忍网格工作流里，生成边界层时需选择边界层作用于哪些面区（如 all-zones… |
| [[Fluent引导工作流-零厚度几何的加厚方向规则]] | 导入几何中的部分区域可能没有厚度，例如 baffle 或其它内部壁面（interior wall）；若该零厚度部分对仿真… |
| [[Fluent悬挂节点法几何自适应流程]] |  |
| [[Fluent惰性EGR重置-质量分数与混合分数更新规则]] | 在部分预混燃烧 + EGR 的内燃机多循环模拟中，Inert EGR 重置（在 Dynamic Mesh Events … |
| [[Fluent惰性Inert模型-启用与初始化流程]] | 已选 Non-Premixed 或 Partially Premixed 模型（或已读入 PDF 文件）。Inert 模… |
| [[Fluent扩散小火焰-生成与导入流程]] | Species Model → Chemistry 已在 Non-Premixed（或 Partially Premix… |
| [[Fluent扩散小火焰标准文件-关键字与缺失物种规则]] | 标准小火焰文件格式用于读写非预混（扩散）小火焰（#L73759-#L73761）。数据结构为“关键字 + 数据段”；关键… |
| [[Fluent批处理ExitOnError退出码与Batch Options默认值]] | 本页按“选项名”和“运行结果”查 Fluent 批处理设置与退出码，依据 2024 R2 用户指南 §4.2.3。入口为… |
| [[Fluent批处理运行与ExitOnError]] | 用批处理/后台模式从文件读入命令、把输出写入文件，完成无需人员在场的迭代计算并保留残差等计算历史。前提：准备纯文本 TU… |
| [[Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据]] | Fluent 计算投影面积（Projected Surface Areas）时要设定 Min Feature Size（… |
| [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]] | 报告定义（report definition） 指定“在求解器每个时间步或迭代末要计算的一个量或一组值”；这些值可以打印… |
| [[Fluent报告历史-ClearData删文件与清内存的区别]] | Clear Data 对 Report Files 清除的是磁盘上的历史文件，对 Report Plots 清除的是内存… |
| [[Fluent报告图-新会话默认仅显示1000个历史点]] | 新会话中 Fluent 的 Report Plot Data History Size 默认为 1000，即报告图只显示… |
| [[Fluent报告定义-Average Over滑动平均口径]] | 《Ansys Fluent User's Guide》§52.2 的 11 个报告定义条目对 Average Over … |
| [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]] | 在 Fluent 报告定义中，Per Surface（逐表面）或 Per Zone（逐区域）与 Average Over… |
| [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]] | 《Ansys Fluent User's Guide》§52.2 的 11 个报告定义条目给出 Retain Insta… |
| [[Fluent报告定义-多区域与表面默认合并口径]] | 《Ansys Fluent User's Guide》§52.2 中 Drag、Force、Lift、Moment、Fl… |
| [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]] | 当报告文件所用的报告定义带有 Average Over > 1 且在瞬态计算中运行时，Report Files 的 Ge… |
| [[Fluent拉格朗日PDF稳态-收敛判据与后处理]] | 稳态 Lagrangian PDF 计算中，流场先显示收敛不等于组分已收敛；应降低 Residual Monitors … |
| [[Fluent拉格朗日PDF稳态-迭代平均默认值速查]] | 稳态 Lagrangian PDF Transport 后处理统计平均的两个控制量（#L72025-#L72029）。 |
| [[Fluent拉格朗日PDF非稳态-不做迭代平均]] | 非稳态 Lagrangian PDF 输运采用 fractional-step 推进，其组分统计不做迭代平均；散差主要靠… |
| [[Fluent拉格朗日壁膜-不兼容模型与网格限制]] | 拉格朗日壁膜模型只在非稳态颗粒追踪下可用，并受下列互斥/网格限制（§24.6.1，#L81524-#L81550）。 |
| [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]] | 拉格朗日壁膜（LWF）模型用 DPM 颗粒表示壁膜，可预测液滴或多组分颗粒撞壁后形成薄膜及其在壁面上的生成与流动；模型含… |
| [[Fluent拉格朗日壁膜-膜壁传热模型与壁温限制器要点]] | 拉格朗日壁膜的膜-壁传热默认只计导热；启用附带湍流近似的对流模型更适合厚膜、高速膜、高 Prandtl 数液膜与射流撞击… |
| [[Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则]] | 拉格朗日壁膜模型假定液体颗粒材料：非液体/燃烧颗粒是否形成壁膜取决于模型与液相分数，而一旦成为壁膜颗粒，它只在 wall… |
| [[Fluent换热器-双单元与宏模型选型流程]] | 任务：为换热器建模选择方法（§16.5.1，#L66808-#L66849）。需同时满足的约束： |
| [[Fluent换热器-后处理报告与TUI]] | 查询 §16.5.4–§16.5.5：按键（Heat Exchanger Report 选项、体积报告字段、TUI 命令… |
| [[Fluent操作压力-按密度关系与马赫数选取]] | $p{abs}=p{op}+p{gauge}$（8.74）。Fluent 从绝对压力中减去操作压力得到表压以避舍入误差；… |
| [[Fluent操作密度与修正压力定义]] | 不用 Boussinesq 近似时，操作密度 $\rho0$ 以 $(\rho-\rho0)g$ 的形式出现在动量方程体… |
| [[Fluent支持的场变量-附录分类与命名速查]] | 本附录是 Supported Field Variables 的总清单：每条数据行给一个场变量的英文说明、变量写法、所属… |
| [[Fluent支持的第三方软件与耦合边界]] | 本页按“软件/格式名 → 支持版本”及“功能项 → 平台/工作流限制”查 2024 R2 的兼容性边界。版本表只列手册声… |
| [[Fluent收敛与稳定性-残差判读与逐方程开关]] | 残差未达默认目标、长期停滞/振荡、或计算早期发散；或能量残差在近等温流中"降不到三个数量级"。需要一套从"残差是否可信"… |
| [[Fluent收敛条件-All与Any判定口径]] | 《Ansys Fluent User's Guide》§52.2.18（#L160895-#L160901）给出 Con… |
| [[Fluent收敛条件-Res-m报告定义残差与停止判定]] | Convergence Conditions 用报告定义的当前值 m(n) 与最多 Np 个前迭代/时间步前的值 m(n… |
| [[Fluent效率报告-DeviceEfficiency与TurboReport的适用边界]] | Turbo Report 默认只按 总-总（Total-to-Total）等熵与多变效率、定比热 Cp 与定比热比 γ … |
| [[Fluent效率计算-41.9设备效率与命名表达式入口]] | §41.9 给出两条计算路径：① Device Efficiency 对话框直接定义/计算等熵或多变效率，并可从对话框输… |
| [[Fluent数值输入-小数点必须用句点]] | Fluent 数值输入框只接受句点作小数点；在欧洲逗号 locale 下，输入框可能接受逗号输入但会忽略逗号后的全部内容… |
| [[Fluent数据文件不保存派生场变量]] | Fluent 数据文件不存储派生量；读入 data 后立即显示压力梯度等派生量会错误地显示为零。 |
| [[Fluent数据表面类型总览与创建入口速查]] |  |
| [[Fluent文件IO网格与FluentMeshing限制]] | 本页按“文件/网格/Meshing 场景 → 已知问题与手册规避”查 2024 R2 用户指南 §1.3。括号内编号为手… |
| [[Fluent文件格式-CFF与legacy读写规则]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent文件格式-默认CFF与压缩读写规则]] |  |
| [[Fluent文件读写-快捷约定与自动编号]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent文本用户界面-基于Scheme的TUI定义]] | Fluent 的文本用户界面（Text User Interface，TUI，亦称 Console）是用一种 Lisp … |
| [[Fluent旋流湍流模型-Swirl数与RSM选型]] | 对有显著旋流的湍流（旋风分离器、旋流射流等），Fluent 推荐优先考虑 RNG k-ε、realizable k-ε … |
| [[Fluent无黏流-适用场景与设置策略]] | Fluent 的无黏模型忽略黏性，只求解欧拉类方程。它适用于高雷诺数、惯性主导的问题，或作为复杂物理/几何的初值解：例如… |
| [[Fluent旧case读入-UNS与RAMPANT的求解模式映射]] | 本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。 |
| [[Fluent时间平均显式热耦合-移位平均口径]] | 启用 Moving Average 后，耦合迭代仍按 Number of time steps per coupling… |
| [[Fluent时间推进-固定自适应与UDF方法选型]] | 以下分支是把上表“适用需求”落到选择动作，不是额外的性能经验： |
| [[Fluent显示状态与视图-镜像周期不随view保存]] | 镜像（Mirror Planes）与周期重复（Periodic Repeats）设置不计入 view：保存、读取视图文件… |
| [[Fluent曲线坐标系-三种方向定义方法与Jump限制速查]] |  |
| [[Fluent曲线坐标系-方向定义方法与限制]] | Fluent 曲线坐标系用沿几何走向的 Dir0、Dir1 两个独立方向（Dir2 为二者叉积）定义正交基，三种方向定义… |
| [[Fluent材料创建编辑与用户数据库流程]] | 完成材料定义：从 Fluent 数据库/GRANTA MDS/自定义库复制，或新建材料并填写与模型有关的物性。入口为 S… |
| [[Fluent材料库与材料类型速查]] |  |
| [[Fluent材料点-CreateMaterialPoints创建流程]] | 前提：对象/区域已导入；材料点应落在目标流体域内部。 |
| [[Fluent材料点-单元区分离与双侧规则]] | 材料点是 mesher 用来判定区域归属的标记点：每个含材料点的连续流体域生成一个以“流 zone Name”命名的 f… |
| [[Fluent材料物性-默认值与本地数据库生效规则速查]] |  |
| [[Fluent松弛耦合CHT-限制条件速查]] | 查询 §16.2.2.5.2 的 Loosely Coupled Conjugate Heat Transfer（松弛耦… |
| [[Fluent极限寄存器与残差寄存器创建流程]] | 用途：标记求解过程中已到达解限值（solution limits）的单元。可用的限值可在 Solution Limits… |
| [[Fluent柴油非稳态小火焰-内燃机设置与复位流程]] | Diesel Unsteady Flamelet 仅适用于满足压燃条件的内燃机，不满足时不应选用（#L72905-#L7… |
| [[Fluent标准Profile文件语法速查]] | Standard Profiles（标准格式）文件的总体结构、字段命名、单位与命名限制；CSV 格式另见 FluentC… |
| [[Fluent标准初始化-初值来源与重置口径]] | 标准初始化（Standard Initialization）用于为流场各变量设定初始值：初值可取自指定计算域（Compu… |
| [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]] |  |
| [[Fluent案例检查CaseCheck-建议分类与实施分工]] | Check Case 在算例设置无问题时只弹出信息对话框告知"目前无需提出建议"，有问题时才打开 Case Check … |
| [[Fluent梯度优化器-停止判据与继续方式]] | 梯度优化器在以下情形停止：① 所有观测量在所有工况的收敛判据均满足（预期变化/初始值与实际变化/初始值都低于给定 Con… |
| [[Fluent梯度优化器-监控曲线判读与灵敏度失配]] | Adjoint Optimization History Monitor 中：Observable Values 实线是… |
| [[Fluent梯度优化器-网格质量闸门]] | 形优化中 Fluent 默认在每个设计迭代的流动求解开始前计算单元体积与正交质量，并在每次设计变化后再检查一次；任一单元… |
| [[Fluent梯度优化器-自动保存与Execute Commands关键字速查]] | Autosave... 对话框（Optimizer 对话框内）在伴随设计计算之后、变形之前保存文件；文件名以 File … |
| [[Fluent梯度优化器-设置与运行流程]] | 自动生成一序列设计迭代：形状优化让网格逐步变形到满足多工况多目标的最优形状；湍流模型优化用伴随+机器学习调 GEKO 等… |
| [[Fluent梯度优化器-设计迭代与步长策略]] | Gradient-Based Optimizer 自动生成一序列设计迭代：每个设计迭代先解流动/伴随（或调参伴随），算出… |
| [[Fluent梯度限制器-类型限制方向与滤波]] | 梯度限制器（gradient limiter / slope limiter）在高阶重构中限制重构梯度，Fluent 默… |
| [[Fluent检查点与保存退出流程]] | 在仿真运行中保存 case 与 data，可在未设置 autosave 时中途触发，也可保存后直接退出。前提：能向 Fl… |
| [[Fluent模型兼容性限制]] | 本页按“模型/求解器/设置键 → 不兼容或适用限制”查 2024 R2 用户指南 §1.3 的模型组合判据。一行为一个键… |
| [[Fluent模型列表-模型启用与互斥条件速查]] |  |
| [[Fluent模型常量-压力应变常数符号对照]] | Fluent 允许在 Viscous Model 的 Model Constants 中修改模型常量，但指南指出多数应用… |
| [[Fluent模式切换后的进程数约束]] | Fluent 从网格模式切到求解模式时，Windows 会话的进程数固定，不能切换后改变；需要更多求解进程必须在启动前配… |
| [[Fluent欧拉PDF-初始化变量与派生场]] | Eulerian PDF 输运初始化时直接给定 mixture fraction 与 temperature；各物种质量… |
| [[Fluent欧拉PDF输运-模型参数默认值速查]] | Eulerian Composition PDF Transport 的 Turbulence/Chemistry 与能… |
| [[Fluent欧拉壁膜-DPM撞击模型与参数速查]] | 当 EWF 对话框选中 DPM Coupling 时，可在 Wall 对话框 Wall Film 标签的 DPM Int… |
| [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]] | 在 Eulerian Wall Film 对话框的 Model Options and Setup 标签中，DPM In… |
| [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]] | 当欧拉壁膜（EWF）启用 DPM Coupling 时，离散相颗粒可撞击并形成/影响壁膜（《Ansys Fluent U… |
| [[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]] | 当 EWF 的 Solve Momentum 启用且 Momentum Options 选 Momentum Equat… |
| [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]] | 当 EWF 对话框 Phase Interaction 标签启用 VOF Coupling 时，可在 Wall 对话框 … |
| [[Fluent欧拉壁膜-与VOF耦合的启用流程]] | 把欧拉壁膜（EWF）模型与 VOF 多相模型耦合，需要同时打开 EWF 的 Phase Coupling、VOF Cou… |
| [[Fluent欧拉壁膜-单组分薄膜与材料类型限制]] | 欧拉壁膜模型在 Material Options 中选择 Film Material；在 Solve Momentum … |
| [[Fluent欧拉壁膜-后处理变量与启用条件速查]] | 启用欧拉壁膜（EWF）模型后，会提供一组额外的壁膜后处理变量；每个变量是否可用取决于相应的模型选项或耦合功能是否启用（《… |
| [[Fluent欧拉壁膜-多面体转换与合并分离后的模型状态差异]] | 在 EWF 求解过程中执行网格/区域操作，会以不同方式禁用或保留 EWF 模型与壁膜设置，并处理已有壁膜数据（《Ansy… |
| [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]] | §29.2 给出用欧拉壁膜（EWF）模型模拟薄液膜的典型工作流，并说明求解过程中做网格/区域操作对 EWF 模型与壁膜数… |
| [[Fluent欧拉壁膜-求解控制参数与时间步速查]] | EWF 的求解控制位于 Eulerian Wall Film 对话框的 Solution Method and Cont… |
| [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]] | EWF 模型通过 Setup → Models → Eulerian Wall Film Edit... 打开对话框并勾… |
| [[Fluent欧拉壁膜-相变模型与接触角参数速查]] | 在 EWF 对话框中启用 Phase Coupling 后，可在 Wall 对话框 Wall Film 标签的 Phas… |

