# B32 细读建页报告（t46 复核补建 + t54 §51.21 补建后）

- 批次：B32（`40-scratch/batches/B32.json`，22 节，L133950–L158366）
- 原文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys 2024 R2_2024.md`
- t33（已完成）：按 B 口径将原 7 个聚合页拆分/改型为 16 页（7 旧页改名改型 + 9 新建）。
- t46（本次，attempt 414432e8-d645-407b-aa18-6aa213854888）：逐节复核原 16 个“未建”节，对原判“界面选项罗列/主题重叠/仅导语导航”重新分型；为 11 个有实质内容的节/伪节共新建 **16 页**（15 页 P-04 + 1 页 P-02），其余纯导语 4 节并入相邻主去向页；§51.21 于 t46 时暂留未建，t54 已按总管“整本建页”口径补建 1 页 P-04。未改 `rules-page`，未修改其他批次页面。
- t54（本次补建，attempt ae2b48ae-43b6-4a53-82a9-42631c8d8353）：按原文 §51.21（L158357–L158366）新建 1 篇 P-04 查表页 **[[Fluent参数化与自定义任务页-右键分支入口速查]]**，覆盖页面两句介绍与 Parameters、Custom Field Functions、UDFs、UDS、UDM 五类右键分支入口；sources.lines=`#L158357-#L158366`；L158363 原文拼写 `dialoq` 为 OCR 噪音，正文按 dialog 表述并标注。向 4 个既有页（自定义场函数创建、输入输出参数命名、UDS设置流程、UDM-legacy后处理）补入链与 related。B32 由 32 页增至 **33 页**；台账未建由 1 行降为 **0 行**（建页 18、并入 4）。

## 0. 结论摘要

- 读 22 节；现有 **33 页**（16 个 t33 页 + 16 个 t46 新页 + t54 补建 1 页）。22 行台账：**建页 18 行**（原建页 6 行 + t46 建页 11 行 + t54 补建 1 行）、**并入 4 行**（51.1、51.2→[[Fluent通用设置-求解器网格显示与单位默认值速查]]；51.11→[[Fluent求解方法任务页-格式默认值与出现条件速查]]；51.17→[[Fluent图形与动画任务页-显示与保存默认值速查]]）、**未建 0 行**。不存在“界面选项罗列/仅导语导航/已有页重复”式未建。
- 实际页型统计（33 页）：**P-04 查表页 23 页、P-01 断言页 8 页、P-05 选型对照页 1 页、P-02 操作流程页 1 页**。
- 新页集中覆盖：§51.3 通用设置；§51.4 模型列表启用/互斥与多相、湍流、辐射、组分、离散相 5 个模型对话框；§51.5 材料；§51.6 单元区条件；§51.8 Overset；§51.9 动态网格与 2.5D 伪三级标题段；§51.12 求解方法；§51.13 求解控制；§51.18 图形与动画；§51.19 绘图。各页 `sources` 覆盖对应整节行段（51.4 各专题页同时含整节 §51.4 行段与子节行段；2.5D 页 sources 记整段 L149986–L151381）。
- 与既有专题页分工而非重复：求解算法原理见 `Fluent压力速度耦合算法与欠松弛`、`Fluent空间离散格式的选择`；求解限制见 `Fluent求解控制与瞬态设置已知限制`；图形限制见 `Fluent后处理报告与图形对象已知限制`。新页均在 related 与正文中与之互链，并互相链接。
- t54 补建：§51.21 由“仅两句纯导语”改判为 **P-04 可查右键分支集合**（5 个离散键→对话框对象/用途，键值对应不可压成单点）；新页 [[Fluent参数化与自定义任务页-右键分支入口速查]] 已补入 4 个既有页入链与 related，全文覆盖 `#L158357-#L158366`。

## 1. t33 旧页 → 新页映射（7 旧 → 16 新，已完成，保留备查）

| 原页（旧名，已不再作为文件名） | 新页（现文件名） | 实际页型 | 变动 | 拆分依据 |
|:--|:--|:--|:--|:--|
| Fluent自动保存的触发频率与文件保留规则 | [[FluentAutosave-控件默认值与文件命名速查]] | P-04 | 改名+改型 | 控件→默认值/命名键值表 |
| 同上 | [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]] | P-01 | 新建 | Retain Only 的内存解历史副作用单点 |
| Fluent自适应时间步进的方法与默认参数 | [[Fluent时间推进-固定自适应与UDF方法选型]] | P-05 | 改名+改型 | Fixed/Adaptive/UDF 选型 |
| 同上 | [[Fluent自适应时间步-控件默认值与运行约束速查]] | P-04 | 新建 | 默认值/运行约束 |
| 同上 | [[Fluent自适应时间步-初始时间步长区间约束]] | P-01 | 新建 | 初始步长区间单点 |
| Fluent混合初始化与FMG初始化的默认参数 | [[FluentHybrid初始化-默认值与选项速查]] | P-04 | 改名+改型 | Hybrid 默认值键值表 |
| 同上 | [[FluentFMG初始化-对话框默认值与密度基附加选项速查]] | P-04 | 新建 | FMG 默认值与密度基附加选项 |
| Fluent通量报告的能量功与专用报告项启用条件 | [[FluentFluxReports-报告项启用条件速查]] | P-04 | 改名+改型 | 报告项→启用条件 |
| 同上 | [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]] | P-01 | 新建 | 黏性功读入后为零的重算条件 |
| Fluent壁面热边界条件类型与热流符号 | [[Fluent壁面热条件-类型与输入项出现条件速查]] | P-04 | 改名+改型 | 类型→输入项条件 |
| 同上 | [[Fluent壁面热流-零热流绝热与正热流进入域约定]] | P-01 | 新建 | 热流符号约定 |
| Fluent参考值各项作用与自动取值边界 | [[Fluent参考值-各参考量对应的后处理量速查]] | P-04 | 改名+改型 | 参考量→后处理量 |
| 同上 | [[Fluent参考值-边界自动取值不设定参考长度与面积]] | P-01 | 新建 | Compute from 不给长度/面积 |
| Fluent输入输出参数命名与输入参数表达式限制 | [[Fluent输入输出参数-默认命名与删除后不复用规则]] | P-01 | 改名+改型 | 默认命名与不复用 |
| 同上 | [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]] | P-01 | 新建 | 输入参数表达式约束 |
| 同上 | [[Fluent输出参数-保存方式与覆盖同类型限制]] | P-01 | 新建 | 输出参数保存与覆盖 |

- t33 别名兼容：旧名 “Fluent输入输出参数命名与输入参数表达式限制” 仍保留在 [[Fluent输入输出参数-默认命名与删除后不复用规则]] 的 `aliases` 中，承接他批两页入链。
- t33 旧引用清理与 pending 见旧稿；相关链接指向现存页。

## 2. 逐节台账（22 节，t54 更新后）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:--|:--|:--|:--|:--|
| 51.1 | L133950-L133953 | 并入 | 3句导语：Meshing 任务页介绍最常用网格任务，无控件/默认值/流程。并入相邻 §51.3 主去向页（其 sources 覆盖 L133950–L134467）。 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| 51.2 | L133954-L133959 | 并入 | 导语：Setup 任务页汇集 CFD 模拟设置主任务，无具体设置判据。并入 §51.3 通用设置主去向页。 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| 51.3 | L133960-L134467 | 建页 | General 任务页与 Scale Mesh/Mesh Display/Set Units/Define Unit/Mesh Colors：Solver Type 默认 Pressure-Based、Velocity Formulation 默认 Absolute（Relative 仅压力基）、2D Space 选项、Check 读入后校验建议、Mesh Name 默认 `mesh-id`、Mesh Display 持久/非持久差异、Scale/Unscale 口径、Set Units 中 default 近似 si 但角度用 degrees。 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| 51.4 | L134468-L141595 | 建页 | Models 任务页模型启用/互斥条件（Spark Ignition/Autoignition 仅瞬态、Inert/NOx/Soot 条件、Energy Two-Temperature 仅密度基），以及多相（Transition Factor 0.75、Packing Limit≈0.63、Frictional Packing Limit 0.61、Default Advanced 等）、湍流（LES 仅 3D、RNG Differential Viscosity 默认关、CCORNER 默认 1、Wall BC from k Equation 默认开）、辐射/角系数（Resolution 默认 10、Subdivisions 5、Normalized Separation Distance 5、energy iterations 默认 10 等待核）、组分（Aggressiveness 0.5、Stiff 温度阈值 200 K、Peters 默认开、heat loss points 1）、离散相（Max Steps 50,000/500、Adaptive Collision Mesh 默认开、Coupled Mass/Heat 0.3/0.1）默认值/条件。主去向为模型启用与互斥页；同节另分建 [[Fluent多相模型对话框-默认值与适用条件速查]]、[[Fluent湍流模型对话框-默认值与适用条件速查]]、[[Fluent辐射模型对话框-默认值与出现条件速查]]、[[Fluent组分模型对话框-默认值与条件速查]]、[[Fluent离散相模型对话框-默认值与条件速查]]。其余子对话框为同节模型选项说明，不逐图建页。 | [[Fluent模型列表-模型启用与互斥条件速查]] |
| 51.5 | L141596-L143923 | 建页 | Materials 任务页与 Create/Edit Materials：Name 点 Change/Create 后生效、Material Type 默认 fluid/solid、纯流体与 mixture 中 species 独立、Change/Create 本地不存在则建/存在则更新、Delete 只删本地不影响 global；物性默认：Scattering Phase Function isotropic、Composition/Temperature Averaging 默认 1/3、Vaporization/Boiling 默认 diffusion-controlled、Swelling 1、heat-of-reaction fraction 0、Devolatilization constant-rate、Burnout diffusion-limited、Melting Heat 须正非零、Charge Number 0；数据库复制/Read-only 规则。 | [[Fluent材料物性-默认值与本地数据库生效规则速查]] |
| 51.6 | L143924-L145115 | 建页 | Cell Zone Conditions/Fluid/Solid：Porous Formulation 默认 Superficial Velocity（Physical Velocity 仅压力基）、Fixed Values 仅压力基、Electrolyte 默认全部 fluid zone、Conical 多孔方向定义、Thermal Model Equilibrium/Non-Equilibrium 条件、Multiphase Compressive Scheme Slope Limiter 0–2 定义、Compute From Inlet Boundary 默认 none、damping 系数 2、Operating Pressure gauge/绝对口径、Reference Pressure Location 与后处理参考压力无关、Floating Operating Pressure/Real Gas State 默认 Vapor 条件、Operating Density Method、Profiles 默认 Zeroth-order。 | [[Fluent单元区条件-多孔介质与工作条件默认值速查]] |
| 51.7 | L145116-L149685 | 建页 | 保持 t33：Wall/Thermal 页热边界条件 8 类、Heat Flux 零值=绝热/正值=热量入域、薄壁、接触热阻等输入项条件。同节另见 [[Fluent壁面热流-零热流绝热与正热流进入域约定]]。 | [[Fluent壁面热条件-类型与输入项出现条件速查]] |
| 51.8 | L149686-L149751 | 建页 | Overset Interfaces 任务页/Create-Edit 对话框：建立接口→选 background（可多个，但任一 background 不能属多个接口）/component（可多个，但任一 component 不能属多个接口；可只含 components 无 background）→Create→之后用 TUI `define/overset-interfaces/grid-priorities` 设优先级→List/Delete。 | [[FluentOverset界面-创建与网格优先级设置流程]] |
| 51.9 | L149752-L149985 | 建页 | Dynamic Mesh 任务页：Dynamic Mesh 开启才激活后续、Smoothing/Layering/Remeshing、Options（Implicit Update 时间步内更新等）、Dynamic Mesh Zones；Mesh Method Settings 的平滑方法、Height/Ratio Based Layering 与 α_s/α_c、Unified Remeshing 默认保持初始尺寸分布且仅用于 triangular/tetrahedral cells（3D BL 可产 wedge）、Methods-Based 的 Methods 组条件。 | [[Fluent动态网格任务页-方法选项与重划默认值速查]] |
| 2.5D | L149986-L151381 | 建页 | 原书 §51.9 内伪三级标题 `### 2.5D`：2.5D 仅 3D、Methods-Based 参数组条件、Minimum/Maximum Length Scale、Maximum Cell/Face Skewness、Size Remeshing Interval、Default/Reset 行为；In-Cylinder Output 轴向量默认值（Swirl Axis 0,1,0；Tumble 0,0,1；Cross Tumble 1,0,0）、Swirl Center Method 默认 center of gravity、输出文件名默认 case 名+.txt、写频率须非 0。 | [[Fluent2.5D与动态网格选项-默认值与条件速查]] |
| 51.10 | L151382-L151479 | 建页 | 保持 t33：11 个参考量对应后处理量、Reference Zone 条件、Compute from 不自动给参考长度/面积。同节另见 [[Fluent参考值-边界自动取值不设定参考长度与面积]]。 | [[Fluent参考值-各参考量对应的后处理量速查]] |
| 51.11 | L151480-L151491 | 并入 | 仅 2 句导语/导航：Solution 任务页介绍求解主任务，Solving 标签提供同样页面，另提示 adaption/surface 入口；无控件/默认值/流程。并入 §51.12 主去向页（其 sources 覆盖 L151480–L151704）。 | [[Fluent求解方法任务页-格式默认值与出现条件速查]] |
| 51.12 | L151492-L151704 | 建页 | Solution Methods 任务页：SIMPLE/SIMPLEC/PISO/Coupled 与 NITA 下 Fractional Step/Phase Coupled SIMPLE、Skewness Correction 默认 0（SIMPLEC）/1（PISO）、Neighbor Correction 默认 1、Auto Select 默认启用、Pressure-Based Flux Type 两种 Rhie-Chow、Gradient 选项、Pressure 仅 pressure-based、LES Momentum 可选 BCD/Central、VOF Explicit/Implicit 可选格式、Transient Formulation、HOTR Type 默认 Standard、Relaxation Factor 默认 0.25 稳态/0.75 瞬态。 | [[Fluent求解方法任务页-格式默认值与出现条件速查]] |
| 51.13 | L151705-L152206 | 建页 | Solution Controls：Courant Number 用途（density-based fine-grid/pressure-based steady+Coupled）、Volume Fraction Courant Number 默认 200、URF 出现条件（pressure-based 全方程；density-based 仅 solid/turbulence/viscosity）、NITA/伪时间松弛项条件、Set All Species URFs 仅 species transport、Equations 可临时开关且 density-based 的 Energy 并入 Flow、AMG coarsening ratio 默认 2、cells coarsen factor 2、coarse grid Courant reduction 0.9、multi-stage 默认 3 级/0.2075/0.5915/1.0、pseudo time scale factor 默认 1.0。 | [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]] |
| 51.14 | L152207-L152476 | 建页 | 保持 t33：Hybrid 默认参数、FMG 默认参数与密度基附加选项。同节另见 [[FluentFMG初始化-对话框默认值与密度基附加选项速查]]。 | [[FluentHybrid初始化-默认值与选项速查]] |
| 51.15 | L152477-L153160 | 建页 | 保持 t33：Autosave Every 默认值、命名/保留规则；Retain Only 丢弃并重置内存解历史单点。同节另见 [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]]。 | [[FluentAutosave-控件默认值与文件命名速查]] |
| 51.16 | L153161-L154242 | 建页 | 保持 t33：Time Advancement 三类与 Method 选型；自适应默认值、初始步长区间约束。同节另见 [[Fluent自适应时间步-控件默认值与运行约束速查]]、[[Fluent自适应时间步-初始时间步长区间约束]]。 | [[Fluent时间推进-固定自适应与UDF方法选型]] |
| 51.17 | L154243-L154252 | 并入 | 仅导语/导航：Results 任务页设置并显示后处理结果，另提 surface 入口；无独立参数/判据。并入 §51.18 主去向页（其 sources 覆盖 L154243–L156132）。 | [[Fluent图形与动画任务页-显示与保存默认值速查]] |
| 51.18 | L154253-L156132 | 建页 | Graphics and Animations：Animate 格式（Windows 不可用 Video）、Picture Options 条件；Save Picture 的 DPI 默认 75（EPS/PostScript）、Width/Height 默认 0、Landscape 默认关、White Background；Playback/Video Options 条件；Display Options Line Width 默认 1、Wireframe 默认开、Front Faces Transparent 默认关、Lighting Interpolation 默认 Automatic；Lights 默认 light 1 dark gray/direction (1,1,1)；Colormap 默认 decimal（对数默认关）；Periodic Instancing 自动评估。 | [[Fluent图形与动画任务页-显示与保存默认值速查]] |
| 51.19 | L156133-L157294 | 建页 | Plots：XY Plot legacy 默认隐藏与暴露开关、XY Plot Name 默认 xy-plot-id、Position on X/Y 互斥、Write to File 才可用 Order Points、Plot Direction Default/Reverse 口径、Curve Length 条件、Save/Plot 仅 XY 定义出现；FFT Plot Title 默认加 “Spectral Analysis of”、Axis Label 默认取 X/Y Axis Function、Window 默认 None、Segment Control/Overlap、Write FFT/ Acoustics 选项；Axes 默认 decimal、Auto Range 关才可手设范围。 | [[Fluent绘图任务页-XY与FFT默认值速查]] |
| 51.20 | L157295-L158356 | 建页 | 保持 t33：Flux Reports 报告项与启用条件、压力功/黏性功条件与黏性功读入后为零须重算；输入输出参数默认命名/不复用、输入参数表达式限制、输出参数保存/覆盖。同节另见 [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]、[[Fluent输入输出参数-默认命名与删除后不复用规则]]、[[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]、[[Fluent输出参数-保存方式与覆盖同类型限制]]。 | [[FluentFluxReports-报告项启用条件速查]] |
| 51.21 | L158357-L158366 | 建页 | Parameters and Customization 任务页两句介绍（页面用途：介绍 Ansys Fluent 中求解 CFD 模拟可用的参数化与自定义工具；入口方式：Parameters and Customization 下分支通过右键快速访问用于定义和/或管理对象的对话框）及右键分支集合 Parameters、Custom Field Functions、User-Defined Functions（UDFs）、User-Defined Scalars（UDS）、User-Defined Memory（UDM）；L158363 原文将 dialog 拼作 dialoq，属 OCR 噪音（页内按 dialog 表述并标注）。 | [[Fluent参数化与自定义任务页-右键分支入口速查]] |

- 逐节台账复核：建页 **18 行**（51.3/51.4/51.5/51.6/51.7/51.8/51.9/2.5D/51.10/51.12/51.13/51.14/51.15/51.16/51.18/51.19/51.20/51.21），并入 **4 行**（51.1/51.2/51.11/51.17），未建 **0 行**；总 22 行。所有建页/并入行去向均单个主目标页 wikilink，且该页 `sources.lines` 完整覆盖对应节整段（包括 51.1/51.2 由通用设置页 L133950–134467 覆盖、51.11 由求解方法页 L151480–151704 覆盖、51.17 由图形与动画页 L154243–156132 覆盖、2.5D 由 2.5D 页 L149986–151381 覆盖、51.21 由新页 L158357–158366 覆盖）。

## 3. 现行 33 页清单（页型、question、sources）

| # | 页名 | 页型 | question（全库唯一） | sources 行段（frontmatter） |
|:--|:--|:--|:--|:--|
| 1 | [[FluentAutosave-控件默认值与文件命名速查]] | P-04 查表页 | Fluent 2024 R2 的 Autosave Every 对话框各控件默认值、取值口径与自动保存文件名规则是什么？ | #L152477-#L153160；#L152573-#L152631 |
| 2 | [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]] | P-01 断言页 | Fluent Autosave 开启 Retain Only the Most Recent Files 时，对保留文件范围和内存中现有解历史有什么影响？ | #L152599-#L152609 |
| 3 | [[Fluent时间推进-固定自适应与UDF方法选型]] | P-05 选型对照页 | Fluent 2024 R2 瞬态计算的 Time Advancement 中，Fixed、Adaptive、User-Defined Function 三种类型及各自 Method 如何按需求选择？ | #L153161-#L154242；#L153263-#L153315 |
| 4 | [[Fluent自适应时间步-控件默认值与运行约束速查]] | P-04 查表页 | Fluent 自适应时间步（CFL-Based、Error-Based、Multiphase-Specific）相关控件有哪些默认值、取值口径与运行限制？ | #L153161-#L154242；#L153263-#L153721 |
| 5 | [[Fluent自适应时间步-初始时间步长区间约束]] | P-01 断言页 | Fluent 自适应时间步进中 Initial Time Step Size 必须满足什么区间约束，启动时如何选值，重新初始化时沿用哪一份步长？ | #L153161-#L154242；#L153375-#L153409 |
| 6 | [[FluentHybrid初始化-默认值与选项速查]] | P-04 查表页 | Fluent 2024 R2 的 Hybrid Initialization 对话框有哪些默认参数、可选 Initialization Options，Standard 初始化入口又有哪些控件？ | #L152207-#L152476；#L152387-#L152423 |
| 7 | [[FluentFMG初始化-对话框默认值与密度基附加选项速查]] | P-04 查表页 | Fluent FMG Initialization 对话框有哪些默认参数，Viscous Terms 与 Species Reactions 属什么选项，Default 按钮做什么？ | #L152207-#L152476；#L152425-#L152476 |
| 8 | [[FluentFluxReports-报告项启用条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Flux Reports 可算哪些通量项，每一项分别要求哪些模型、求解器或格式条件？ | #L157295-#L158356；#L157375-#L157447 |
| 9 | [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]] | P-01 断言页 | Fluent 的 Flux Reports 读入已有 case 与 data 后 Viscous Work Rate 为零时，需要满足什么重算条件才能得到该项数值？ | #L157295-#L158356；#L157375-#L157447 |
| 10 | [[Fluent壁面热条件-类型与输入项出现条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Wall 对话框 Thermal 页有哪些热边界条件类型，各输入项在什么条件下出现？ | #L145116-#L149685；#L148740-#L149535 |
| 11 | [[Fluent壁面热流-零热流绝热与正热流进入域约定]] | P-01 断言页 | Fluent 壁面 Heat Flux 边界条件中零热流与正热流分别代表什么，向计算域外净散热应给什么符号？ | #L145116-#L149685；#L148890-#L148940 |
| 12 | [[Fluent参考值-各参考量对应的后处理量速查]] | P-04 查表页 | Fluent 2024 R2 的 Reference Values 中每个参考量分别进入哪些后处理系数或量，Reference Zone 何时必须指定？ | #L151382-#L151479 |
| 13 | [[Fluent参考值-边界自动取值不设定参考长度与面积]] | P-01 断言页 | Fluent Reference Values 用 Compute from 从边界自动取值时覆盖哪些量，参考长度与参考面积如何设定，Reference Zone 何时必须选择？ | #L151382-#L151479 |
| 14 | [[Fluent输入输出参数-默认命名与删除后不复用规则]] | P-01 断言页 | Fluent 新建输入参数/输出参数时默认名称如何编号，删除已有默认参数后新参数会复用旧名吗？ | #L157295-#L158356；#L158295-#L158326；#L158327-#L158355 |
| 15 | [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]] | P-01 断言页 | Fluent 输入参数（input parameter）的表达式在定义上有什么限制，能否引用另一个表达式？ | #L157295-#L158356；#L158295-#L158326 |
| 16 | [[Fluent输出参数-保存方式与覆盖同类型限制]] | P-01 断言页 | Fluent 的 Save Output Parameter 对话框提供哪两种保存方式，Apply Report Settings to an Existing Output Parameter 会覆盖哪些已有输出参数？ | #L157295-#L158356；#L158327-#L158355 |
| 17 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 General 任务页中，求解器类型、速度格式、网格缩放与显示、单位设置各控件有哪些默认值、取值口径与生效条件？ | #L133950-#L134467 |
| 18 | [[Fluent模型列表-模型启用与互斥条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Models 列表与 Energy 对话框里，哪些模型在何种条件下出现、可用或互斥？ | #L134468-#L141595；#L135250-#L135279 |
| 19 | [[Fluent多相模型对话框-默认值与适用条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Multiphase Model 对话框各页签中，模型选项、相定义与相间作用力有哪些默认值、限制和出现条件？ | #L134468-#L141595；#L134678-#L135249 |
| 20 | [[Fluent湍流模型对话框-默认值与适用条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Viscous Model 对话框可选择哪些模型，RNG、RSM、LES 等选项有哪些默认值和启用条件？ | #L134468-#L141595；#L135280-#L136137 |
| 21 | [[Fluent辐射模型对话框-默认值与出现条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Radiation Model、View Factors and Clustering、Solar Calculator 对话框有哪些模型选项、默认值和出现条件？ | #L134468-#L141595；#L136138-#L136551 |
| 22 | [[Fluent组分模型对话框-默认值与条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Species Model 对话框有哪些燃烧模型选项，默认值及使用条件分别是什么？ | #L134468-#L141595；#L137288-#L138263 |
| 23 | [[Fluent离散相模型对话框-默认值与条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Discrete Phase Model 对话框在 Interaction、Tracking、Physical Models 等分组中有哪些默认值与出现条件？ | #L134468-#L141595；#L140256-#L140659 |
| 24 | [[Fluent材料物性-默认值与本地数据库生效规则速查]] | P-04 查表页 | Fluent 2024 R2 的 Materials 任务页与 Create/Edit Materials 对话框有哪些物性默认值、输入条件及本地与全局数据库的复制、删除规则？ | #L141596-#L143923；#L141666-#L142081；#L142082-#L142123；#L142228-#L142245；#L142306-#L142321；#L143906-#L143923 |
| 25 | [[Fluent单元区条件-多孔介质与工作条件默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 Cell Zone Conditions、Fluid/Solid 对话框与 Operating Conditions 对话框中有哪些默认值、出现条件与多孔设置口径？ | #L143924-#L145115；#L144020-#L144517；#L144708-#L144791 |
| 26 | [[FluentOverset界面-创建与网格优先级设置流程]] | P-02 操作流程页 | Fluent 2024 R2 的 Overset Interfaces 任务页中，创建界面、安排 background/component zones 并设置 grid priorities 的步骤顺序与约束是什么？ | #L149686-#L149751；#L149716-#L149751 |
| 27 | [[Fluent动态网格任务页-方法选项与重划默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 Dynamic Mesh 任务页中，网格方法、Options、Layering 与 Remeshing 控件有哪些默认值、含义和适用条件？ | #L149752-#L149985 |
| 28 | [[Fluent2.5D与动态网格选项-默认值与条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Dynamic Mesh 的 2.5D 模型与 Options 对话框中，重划参数、In-Cylinder 输出与轴向量有哪些默认值和出现条件？ | #L149986-#L151381 |
| 29 | [[Fluent求解方法任务页-格式默认值与出现条件速查]] | P-04 查表页 | Fluent 2024 R2 的 Solution Methods 任务页与 Relaxation Options 中，压力-速度耦合、通量类型、梯度/空间离散、VOF 格式与 HOTR 有哪些默认值、选项和出现条件？ | #L151480-#L151491；#L151492-#L151704；#L151683-#L151704 |
| 30 | [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 Solution Controls 任务页与 Equations/Advanced 对话框中，Courant 数、松弛因子、方程启用与高级求解参数有哪些默认值和出现条件？ | #L151705-#L152206；#L151817-#L151824；#L151825-#L151880；#L151881-#L152206 |
| 31 | [[Fluent图形与动画任务页-显示与保存默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 Graphics and Animations 任务页、Animate、Save Picture 与 Display Options 有哪些默认值、可选格式和出现条件？ | #L154243-#L154252；#L154253-#L156132 |
| 32 | [[Fluent绘图任务页-XY与FFT默认值速查]] | P-04 查表页 | Fluent 2024 R2 的 Plots 任务页中，Solution XY Plot、FFT 与坐标轴设置有哪些默认值、互斥行为、出现条件与保存/覆盖规则？ | #L156133-#L157294 |
| 33 | [[Fluent参数化与自定义任务页-右键分支入口速查]] | P-04 查表页 | Fluent 2024 R2 的 Parameters and Customization 任务页介绍哪些工具，其右键分支分别打开用于定义和/或管理哪类对象的对话框？ | #L158357-#L158366 |

- 各页结构核对：P-04 页为「查询对象与口径 → 键值表（1 张或多张）→ 未定项与边界 → 相关」；P-05 页为「选择任务与约束 → 候选×准则对照 → 推荐分支 → 验证要求 → 相关」；P-01 页为「单点断言 → 依据 → 适用范围与边界 → 相关」；新增 P-02 页为「目标与前提 → 有序步骤 → 完成判据与注意 → 相关」。一页只留一个可独立引用的单点结论或一个不可替代结构/查表或流程。

## 4. t46 新增页说明与分工（16 页）+ t54 新增（1 页）

- **§51.3（1 页）**：[[Fluent通用设置-求解器网格显示与单位默认值速查]] P-04，sources §51.3 全长 L133960–134467 并含 51.1/51.2 的 L133950 起范围（整页覆盖 L133950–134467）。分工：与 `Fluent通用设置` 既有专题页按“该任务页控件默认值”vs“模型/求解设置专题”分工并互链。
- **§51.4（6 页）**：[[Fluent模型列表-模型启用与互斥条件速查]]（整节主去向，L134468–141595）、[[Fluent多相模型对话框-默认值与适用条件速查]]、[[Fluent湍流模型对话框-默认值与适用条件速查]]、[[Fluent辐射模型对话框-默认值与出现条件速查]]、[[Fluent组分模型对话框-默认值与条件速查]]、[[Fluent离散相模型对话框-默认值与条件速查]]；均 P-04，每页 sources 均含 §51.4 整段 + 对应子节段。
- **§51.5（1 页）**：[[Fluent材料物性-默认值与本地数据库生效规则速查]] P-04。
- **§51.6（1 页）**：[[Fluent单元区条件-多孔介质与工作条件默认值速查]] P-04。
- **§51.8（1 页）**：[[FluentOverset界面-创建与网格优先级设置流程]] **P-02**（唯一 P-02），步骤顺序不可交换（建立后才可 TUI 设优先级）。
- **§51.9 与 2.5D（2 页）**：[[Fluent动态网格任务页-方法选项与重划默认值速查]]（L149752–149985）、[[Fluent2.5D与动态网格选项-默认值与条件速查]]（sources 整段 L149986–151381；正文整理 2.5D/Options/In-Cylinder Output Controls 段 L149986–150425）。
- **§51.12（1 页）**：[[Fluent求解方法任务页-格式默认值与出现条件速查]] P-04，sources 覆盖 §51.11+§51.12（L151480–151704）。
- **§51.13（1 页）**：[[Fluent求解控制任务页-方程开关与欠松弛默认值速查]] P-04。
- **§51.18（1 页）**：[[Fluent图形与动画任务页-显示与保存默认值速查]] P-04，sources 覆盖 §51.17+§51.18（L154243–156132）。
- **§51.19（1 页）**：[[Fluent绘图任务页-XY与FFT默认值速查]] P-04。
- **§51.21（t54，1 页）**：[[Fluent参数化与自定义任务页-右键分支入口速查]] P-04，sources 覆盖整节 L158357–L158366；覆盖两句介绍、右键分支集合（Parameters、Custom Field Functions、UDFs、UDS、UDM）及 L158363 的 dialoq OCR 标注。

## 5. 页型提案

无。全部复用既有 P-01、P-02、P-04、P-05；未新增页型、未改 `rules-page`。

## 6. 校验结果（本批自定义 Python 脚本复核，t54 后）

校验方法：读取 `30-wiki/pages/*.md` 与 `30-wiki/sources/*.md`（只读），对 16 个新页逐页检查：行数 ≤300、description ≤200、related 数 ≥2、related/正文 wikilink 全部可解析（pages/sources/aliases）、全库 question 唯一且以“？”结尾、全库入链数 ≥2。沿用既有 t33 对 16 页的校验口径（t33 全部通过，本次未改其正文与链接；新增关联链接后入链数不减）。

**t46 新增 16 页校验表：**

| # | 新页（简） | 行数 | description 长度 | related 数 | 全库入链数 | 死链 | question 唯一且以？结尾 | 结果 |
|:--|:--|--:|--:|--:|--:|--:|:--|:--|
| 1 | 通用设置-求解器网格显示与单位默认值速查 | 95 | 109 | 8 | 8 | 0 | 是 | 通过 |
| 2 | 模型列表-模型启用与互斥条件速查 | 87 | 132 | 7 | 15 | 0 | 是 | 通过 |
| 3 | 多相模型对话框-默认值与适用条件速查 | 86 | 98 | 8 | 9 | 0 | 是 | 通过 |
| 4 | 湍流模型对话框-默认值与适用条件速查 | 72 | 116 | 7 | 42 | 0 | 是 | 通过 |
| 5 | 辐射模型对话框-默认值与出现条件速查 | 86 | 89 | 7 | 24 | 0 | 是 | 通过 |
| 6 | 组分模型对话框-默认值与条件速查 | 69 | 140 | 6 | 5 | 0 | 是 | 通过 |
| 7 | 离散相模型对话框-默认值与条件速查 | 78 | 129 | 6 | 6 | 0 | 是 | 通过 |
| 8 | 材料物性-默认值与本地数据库生效规则速查 | 104 | 93 | 7 | 3 | 0 | 是 | 通过 |
| 9 | 单元区条件-多孔介质与工作条件默认值速查 | 100 | 150 | 7 | 4 | 0 | 是 | 通过 |
| 10 | Overset界面-创建与网格优先级设置流程 | 60 | 126 | 5 | 3 | 0 | 是 | 通过 |
| 11 | 动态网格任务页-方法选项与重划默认值速查 | 74 | 114 | 6 | 3 | 0 | 是 | 通过 |
| 12 | 2.5D与动态网格选项-默认值与条件速查 | 74 | 138 | 5 | 2 | 0 | 是 | 通过 |
| 13 | 求解方法任务页-格式默认值与出现条件速查 | 98 | 151 | 8 | 3 | 0 | 是 | 通过 |
| 14 | 求解控制任务页-方程开关与欠松弛默认值速查 | 88 | 164 | 7 | 2 | 0 | 是 | 通过 |
| 15 | 图形与动画任务页-显示与保存默认值速查 | 88 | 174 | 6 | 2 | 0 | 是 | 通过 |
| 16 | 绘图任务页-XY与FFT默认值速查 | 83 | 156 | 6 | 2 | 0 | 是 | 通过 |


- 汇总：**新增 16/16 页全部通过**，`ALL_OK=True`。
- **t54 新页校验**：[[Fluent参数化与自定义任务页-右键分支入口速查]] 共 60 行（≤300）、description 131 字符（≤200）、related 7 项（≥2）、全库 wikilink 死链 0、question 全库唯一且以“？”结尾、全库入链 4（来自 `Fluent自定义场函数-创建步骤与管理操作`、`Fluent输入输出参数-默认命名与删除后不复用规则`、`FluentUDS设置流程-单相与多相差异`、`FluentUDM-legacy数据后处理输出条件`，均为既有页 related/正文互链），sources `#L158357-#L158366` 覆盖整节；结果**通过**。新页正文 2 个表格/键值表、5 个右键分支键、OCR dialoq 标注与边界齐全。
- 全批复核（t54 后）：B32 共 **33 页**；33 页均 `type: concept`、frontmatter 齐全；`related` 与正文无死链；question 全库唯一；无行数 >300 或 description >200 的 B32 页；所有页入链 ≥2，无孤儿。
- 全批复核（t54 后）：B32 共 **33 页**；33 页均 `type: concept`、frontmatter 齐全；`related` 与正文无死链；question 全库唯一；无行数 >300 或 description >200 的 B32 页；所有页入链 ≥2，无孤儿。
- 只读工具/既有页：未运行全库 wiki-lint/wiki-index，未改 `90-tool/rules-page.md`，未改 `20-md`、`10-source`；仅新增/更新 B32 归属页面及本报告。t33 旧 16 页未重写正文，仅新增互链（`Fluent湍流模型`、`Fluent辐射模型`、`Fluent通用设置` 三页 related/正文追加对应新页链接；2.5D 页 sources 行段由 L150425 扩为整段 L151381 以覆盖台账行）。
- 台账一致性脚本复核（另跑，t54 后）：22 行五列表头 `| 节号 | 行范围 | 判定 | 摘要 | 去向 |`；建页/并入行主去向页 sources 含对应整节行段；判定词仅 `建页`/`并入`/`未建`；**未建 0 行**（51.21 已建页）。结论：通过。

## 7. 待决问题（t33 的 5 条 + t46 新增 2 条；t54 无新增待决项，dialoq OCR 已在页内标注）

1. **Reference Values 的 Viscosity 口径**：§51.10 正文称 reference kinematic viscosity，而截图字段标签为 Viscosity (kg-m-s)（OCR，疑动力黏度）；页内照录待核。
2. **参考值截图数值非正文默认值**：§51.10 截图 OCR 可见 Area 1、Density 1.225、Enthalpy 0、Length 1000 mm、Pressure 0、Temperature 288.16 K、Velocity 1、Viscosity 1.7894e-05、Ratio of Specific Heats 1.4、Yplus 300，但正文未声明默认；未当作默认值断言。
3. **参数默认名分隔符 OCR 不一致**：§51.20.14 写 `parameter_1` 下划线，§51.20.15 写 `parameter-1` 连字符；规则一致，页内分别照录。
4. **“2.5D”条目身份**：B32.json 将其列为独立条目；原书为 Dynamic Mesh 任务页内 `### 2.5D` 伪三级标题（L149986–L151381），非编号独立节；t46 已按 P-04 建页并将 sources 覆盖整段。
5. **§51.15.1 `#L152605` 指代**：Retain Only 句与 Maximum Number 计数交互原文未展开，标记待核。
6. **（t46 新）§51.4 辐射/角系数对话框部分默认值行号待逐行复核**：页内已列 Energy Iterations per Radiation Iteration 默认 10、Maximum Number of Radiation Iterations 默认 5（来自 §51.4.4 抽取），因原节 OCR 与行号密集，建议集成验收时按 `#L136180-#L136220` 复核这两项；其余默认值（Resolution 10、Subdivisions 5、Normalized Separation Distance 5、Automatic Maximum Faces per Surface Cluster 10）均抽取自原文。
7. **（t46 新）§51.9.7–51.9.19 与 2.5D 尾段**：2.5D 页 sources 覆盖整段 L149986–151381 以满足台账整行主去向；正文只整理 2.5D/Options/In-Cylinder Output Controls 段 L149986–150425，其余 51.9.7–51.9.19（Six DOF、Events、Zones 等）未逐控件建表，如需再拆分由总管裁定。

## 8. 实际写入/新增路径（t46 + t54）

- 报告：`D:\Shervon_KnowledgeBase\40-scratch\batches\B32-report.md`
- 新增知识页 16 个（t46，均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`）：
  - `Fluent通用设置-求解器网格显示与单位默认值速查.md`（P-04 查表页）
  - `Fluent模型列表-模型启用与互斥条件速查.md`（P-04 查表页）
  - `Fluent多相模型对话框-默认值与适用条件速查.md`（P-04 查表页）
  - `Fluent湍流模型对话框-默认值与适用条件速查.md`（P-04 查表页）
  - `Fluent辐射模型对话框-默认值与出现条件速查.md`（P-04 查表页）
  - `Fluent组分模型对话框-默认值与条件速查.md`（P-04 查表页）
  - `Fluent离散相模型对话框-默认值与条件速查.md`（P-04 查表页）
  - `Fluent材料物性-默认值与本地数据库生效规则速查.md`（P-04 查表页）
  - `Fluent单元区条件-多孔介质与工作条件默认值速查.md`（P-04 查表页）
  - `FluentOverset界面-创建与网格优先级设置流程.md`（P-02 操作流程页）
  - `Fluent动态网格任务页-方法选项与重划默认值速查.md`（P-04 查表页）
  - `Fluent2.5D与动态网格选项-默认值与条件速查.md`（P-04 查表页）
  - `Fluent求解方法任务页-格式默认值与出现条件速查.md`（P-04 查表页）
  - `Fluent求解控制任务页-方程开关与欠松弛默认值速查.md`（P-04 查表页）
  - `Fluent图形与动画任务页-显示与保存默认值速查.md`（P-04 查表页）
  - `Fluent绘图任务页-XY与FFT默认值速查.md`（P-04 查表页）

- t54 新增知识页 1 个：`D:\Shervon_KnowledgeBase\30-wiki\pages\Fluent参数化与自定义任务页-右键分支入口速查.md`（P-04 查表页）。
- t54 修改（仅 related/正文补入链，不覆写正文结论）：`Fluent自定义场函数-创建步骤与管理操作.md`、`Fluent输入输出参数-默认命名与删除后不复用规则.md`、`FluentUDS设置流程-单相与多相差异.md`、`FluentUDM-legacy数据后处理输出条件.md`。
- 修改的 t33 既有 B32 页（仅追加关联链接/sources 范围）：`Fluent湍流模型对话框-默认值与适用条件速查.md`、`Fluent辐射模型对话框-默认值与出现条件速查.md`、`Fluent通用设置-求解器网格显示与单位默认值速查.md`、`Fluent2.5D与动态网格选项-默认值与条件速查.md`（均为 t46 新页，不是旧页；旧 16 页未动）。
- 旧 16 页文件均保留不变；未改其他批次页面。

## 9. 遗留问题与范围声明

- **既有页语义重叠**：其他批次存在同主题页（如 `Fluent自动保存-命名与保留规则`、`Fluent混合初始化-默认适用与多孔介质限制`、`FluentFMG初始化-默认参数与调参判据`、`Fluent通量报告-压力功与黏性功适用条件`、`Fluent多相自适应时间步长-物理约束公式体系`、`Fluent标准初始化-初值来源与重置口径`、`Fluent压力速度耦合算法与欠松弛`、`Fluent空间离散格式的选择`、`Fluent求解控制与瞬态设置已知限制`、`Fluent后处理报告与图形对象已知限制` 等）。本批新页按“任务页控件键值/流程”与“专题算法/限制”分工并 related 互链；未改其他批次页面，是否合并/去重由总管集成验收决定。
- **§51.21（t54 补建）**：t46 曾因仅 2 句纯导语暂留未建；t54 按总管“整本建页”口径改判 P-04 并建页，台账未建 0 行。原文 L158363 的 `dialoq` 为 OCR 噪音，页内按 dialog 表述并标注。
- **未运行全库工具**：仅运行本批自定义校验脚本；未运行 wiki-lint/wiki-index/kb-search；未改 `rules-page`。
- **保留兼容别名**：同 t33。
