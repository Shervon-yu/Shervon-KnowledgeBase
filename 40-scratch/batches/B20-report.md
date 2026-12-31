# B20 细读建页报告（第 25 章 MPM + 第 26 章 多相流）— 返工版

- 批次：B20（`40-scratch/batches/B20.json`，14 节，源文 L84288–L93423，约 9110 行）
- 源文件：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`（171005 行）
- 原执行：builder-04，attempt `291859e4-9910-4277-93bc-4c0d846b1108`（2026-12-31）
- 返工（t38）：builder-04，attempt `40610d87-f9dc-4ccf-9ffc-3576789812fd`（2026-12-31）；依据 rules-page v0.8 与总管口径重做全部 B20 页型、拆分、sources 覆盖与遗漏正文。
- 口径说明：`B20.json` 实测为 **14 节**，本报告台账为 **14 行**（总管 m01927/m02023 提到的“19 行”与批次清单不符，以批次 JSON 与源文节头为准）；14 节均有 1 个主去向页的单条 `sources` 覆盖规范起止（14/14 COVERED）。

## 一、全节台账（14 行）

| 节号 | 行范围 | 判定 | 实质摘要 | 去向（单主目标页） |
|:---|:---|:---|:---|:---|
| §25.1 Overview and Limitations | L84288–L84311 | 建页 | MPM 适用范围、颗粒尺度前提、限制；主目标页 sources 覆盖 §25.1–§25.2（#L84288-#L84318） | [[Fluent宏观颗粒模型MPM-适用条件与限制]] |
| §25.2 Loading the MPM add-on Module | L84312–L84339 | 建页 | 加载 MPM add-on 的 TUI 与菜单途径及加载后变化 | [[Fluent宏观颗粒模型MPM-加载与启用流程]] |
| §25.3 Setting up MPM Simulations | L84340–L84367 | 建页 | 稳态必须全部 cemented 且先注入，瞬态才允许颗粒运动 | [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]] |
| §25.4 Modeling Macroscopic Particles | L84368–L84891 | 建页 | MPM 跟踪、子步、松弛、曳力、碰撞、沉积、注入、吸引力与 Initialize MPM；6 页组，组首页挂整节范围 | [[Fluent宏观颗粒模型MPM-曳力模型选择]] |
| §26.1 Introduction | L84918–L84923 | 并入 | 章导语：先判流型、按相间耦合程度选模型（原“未建”已并入主流程页“章导语”小节，sources 覆盖 #L84918-#L84923） | [[Fluent多相流模型设置流程与体积分数格式]] |
| §26.2 Steps for Using a Multiphase Model | L84924–L86595 | 并入 | 多相设置 9 步、体积分数格式/界面防扩散/离散、浮力可压与反应、传质、边界与初始化；旧页扩写并新增 3 页 | [[Fluent多相流模型设置流程与体积分数格式]] |
| §26.3 Setting Up the VOF Model | L86596–L88271 | 建页 | VOF 伪瞬态/CLS、相与表面张力黏附、明渠流与波浪、局部紧致/显式子步、VOF-DPM 双向转换；7 页组 | [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]] |
| §26.4 Setting Up the Mixture Model | L88272–L89143 | 建页 | Mixture 相定义、IAC、滑移、漂移力、流型建模、Singhal 空化、半机理沸腾；2 页 | [[Fluent混合物模型设置与流型建模]] |
| §26.5 Setting Up the Eulerian Model | L89144–L90950 | 建页 | Eulerian 相定义、相间作用力（曳力及修正、非曳力）、湍流/传热设置、AIAD/GENTOP、DDPM/沸腾/Multi-Fluid VOF；组首页挂整节范围 | [[FluentEulerian模型相定义与相间作用力]] |
| §26.6 Population Balance Model | L90951–L92082 | 建页 | PBM 启用/方法/现象核/边界/求解/后处理与 UDF 宏；4 页 | [[Fluent群体平衡模型PBM-方法选择与现象核设置]] |
| §26.7 Setting Up the Wet Steam Model | L92083–L92308 | 建页 | 湿蒸汽启用、生长公式、EOS/RGP、边界初始化/解限、收敛策略、UDWSPF；3 页 | [[Fluent湿蒸汽模型设置与求解策略]] |
| §26.8 Solution Strategies for Multiphase Modeling | L92309–L93079 | 建页 | 通用与模型专属求解策略、稳定性控制/TUI 参数与默认值；4 页 | [[Fluent多相流求解策略-耦合求解与稳定性控制]] |
| §26.9 Multiphase Case Check | L93080–L93131 | 并入 | mphase-summary 与 VOF Check 算例检查 | [[Fluent多相流后处理与算例检查]] |
| §26.10 Postprocessing for Multiphase Modeling | L93132–L93423 | 并入 | 各模型专属后处理变量、速度/通量/焓/壁面力/流量报告；主去向页 sources 覆盖 §26.9–§26.10（#L93080-#L93423） | [[Fluent多相流后处理与算例检查]] |


## 二、返工与拆分结果

- 页面总数 **61**（同批）：修订旧页 **28**（原 27 新建页 + 1 已有页扩写），新增拆分页 **33**。
- 页型重标：全部按 rules-page v0.8 归入四类；分布 **P-04 29、P-02 19、P-05 11、P-01 2**；不再保留“设置型 T-页/组页”提案。原先把多结论聚合为一页的大页已按“断言/步骤/查表/选型/诊断”拆开或重写。
- `sources` 校核（13 个主目标页；组首页保留整节范围）：
  - §25.1–§25.2→Fluent宏观颗粒模型MPM-适用条件与限制 #L84288-#L84318；§25.2→…加载与启用流程 #L84312-#L84339；§25.3→…稳态与瞬态求解要求 #L84340-#L84367；§25.4→…曳力模型选择 #L84368-#L84891；
  - §26.1/§26.2→Fluent多相流模型设置流程与体积分数格式（分别 #L84918-#L84923、#L84924-#L86595；已补章导语正文并入来源）；§26.3→VOF稳态伪瞬态… #L86596-#L88271；§26.4→Mixture… #L88272-#L89143；§26.5→Eulerian模型相定义… #L89144-#L90950；§26.6→PBM方法选择… #L90951-#L92082；§26.7→湿蒸汽… #L92083-#L92308；§26.8→耦合求解… #L92309-#L93079；§26.9–§26.10→后处理与算例检查 #L93080-#L93423。
- 遗漏/空节回归：审计初检 6 页存在空节或标题截断；已重写并补齐：
  - FluentEulerian相间曳力模型选型：重写并纳入 §26.5.2.5.1.1 Drag Modification（#L89556-#L89568），sources #L89448-#L89568；
  - FluentEulerian相间非曳力作用力速查：重写恢复系数、升力、壁面润滑、湍流弥散、表面张力、虚拟质量（#L89570-#L89817）；
  - FluentEulerian模型湍流与传热设置：补入 §26.5.3.1 相间湍流相互作用（Troshko-Hassan 0.75/0.45、Sato、Simonin 仅 Dispersed/Per Phase、不混用）与 §26.5.4 相间传热系数模型表；section 改 §26.5.3–§26.5.4，sources 保留 #L89818-#L90005；
  - FluentPBM启用、边界源项与相间传质设置流程及 PBM UDF 页：修复标题截断与空节；其余 6 页空白章节补全（审计脚本标题比对）。
- description：61 页全部 ≤200 字（实测 45–194 字）；曾超限的 3 页已压到 187/168/84 字。
- 链接：related 统一为 `["[[页名]]", ...]`（含 [[Ansys Fluent User's Guide]]）；修复 5 处 related 失效目标（MPM初始化→MPM-颗粒跟踪与初始化、DPM向VOF转换设置流程→FluentVOF-DPM模型转换设置流程、PBM后处理与UDF→Fluent群体平衡模型PBM-后处理与UDF、湿蒸汽物性速查→Fluent湿蒸汽模型设置与求解策略×2）与正文失效链接；外部来源引用改纯文本。
- 保留原文问题：§26.6.1.1.5 Include Expansion 前后文互相矛盾已标；OCR 可疑处均标“OCR 待核”。


## 三、新增页清单（33 页）

| # | 页面 | 页型 | 行数 | question（检索锚点） |
|:---:|:---|:---:|:---:|:---|
| 1 | [[Fluent宏观颗粒模型MPM-加载与启用流程]] | P-02 | 42 | Fluent 如何加载 MPM add-on，加载后启用入口与自动加载的库是什么？ |
| 2 | [[Fluent宏观颗粒模型MPM-颗粒跟踪参数速查]] | P-04 | 45 | Fluent 宏观颗粒模型（MPM）颗粒跟踪页有哪些参数，双向耦合、子时间步、欠松弛与传热如何设置？ |
| 3 | [[Fluent多相流体积分数格式与界面建模类型选型]] | P-05 | 55 | Fluent 多相流体积分数该选显式还是隐式格式，界面建模有哪些类型、抗扩散强度如何取？ |
| 4 | [[Fluent多相流模型启用选项与体积分数离散格式速查]] | P-04 | 58 | Fluent 多相流模型启用入口与各模型输入项有哪些，不同模型与界面类型下体积分数可选哪种离散格式？ |
| 5 | [[Fluent体积分数截断与专家选项速查]] | P-04 | 39 | Fluent 体积分数截断默认值与可调范围是多少，Expert Options 与 Expert Options 浮渣过滤如何设置？ |
| 6 | [[Fluent多相流模型边界条件分配速查]] | P-04 | 69 | Fluent VOF、Mixture、Eulerian 的各类边界条件按混合物还是逐相给定，哪些边界不可用？ |
| 7 | [[Fluent多相流体积分数Patch与湍流初始化流程]] | P-02 | 47 | Fluent 多相流的体积分数初始条件如何 Patch 与平滑，局部湍流初始化怎么设？ |
| 8 | [[Fluent相间传质机制选型与适用限制]] | P-05 | 49 | Fluent 多相流提供哪些相间传质机制，各自适用于什么工况且是否可同时使用？ |
| 9 | [[Fluent多相流相间传质替代能量源公式与潜热]] | P-01 | 61 | Fluent 相间传质中 Mass Transfer 与替代能量源如何对应，潜热与相变能量如何写入能量方程？ |
| 10 | [[Fluent空化模型参数与默认值速查]] | P-04 | 44 | Fluent 空化模型的选项、经验常数、汽化压力与默认值分别是什么？ |
| 11 | [[Fluent蒸发冷凝模型参数速查]] | P-04 | 41 | Fluent 蒸发-冷凝（Lee 模型与热相变模型）的参数与默认值是什么，适用于哪些多相模型？ |
| 12 | [[Fluent组分传质模型与传质系数选项速查]] | P-04 | 44 | Fluent 组分传质模型的启用条件、相平衡选项与传质系数关联式有哪些？ |
| 13 | [[FluentVOF耦合水平集启用与网格自适应流程]] | P-02 | 48 | Fluent 如何启用 Coupled Level Set + VOF，需注意哪些格式与 spurious current 修正选项，VOF 网格自适应用什么准则？ |
| 14 | [[FluentVOF主相与次相定义流程]] | P-02 | 43 | Fluent VOF 的主相与次相如何选择，在界面中如何定义或交换主次相？ |
| 15 | [[FluentVOF明渠流启用与设置流程]] | P-02 | 61 | Fluent 明渠流边界如何启用，入口出口设置与稳态/瞬态求解有哪些建议？ |
| 16 | [[FluentVOF明渠波浪初始化与数值沙滩设置流程]] | P-02 | 67 | Fluent 明渠波浪初始化有哪几种方法，数值海滩如何启用并设置阻尼区消波？ |
| 17 | [[FluentVOF显式子时间步与每迭代求解设置流程]] | P-02 | 63 | Fluent 显式 VOF 子时间步 Courant 数与计算准则怎么设，何时选 Solve VOF Every Iteration？ |
| 18 | [[FluentVOF-DPM模型转换设置流程]] | P-02 | 78 | Fluent 如何设置 VOF-to-DPM 转换，关键阈值与最佳实践是什么，转换后如何后处理？ |
| 19 | [[FluentMixture流型建模、空化与沸腾参数速查]] | P-04 | 84 | Fluent Mixture 的 Flow Regime Modeling、Singhal 空化与半机理沸腾如何启用，关键参数与默认值是什么？ |
| 20 | [[FluentEulerian相间曳力模型选型]] | P-05 | 89 | Fluent Eulerian 相间曳力有哪些模型，各适用什么相组合与流态，默认选项是什么，曳力修正怎么选？ |
| 21 | [[FluentEulerian相间非曳力作用力速查]] | P-04 | 99 | Fluent Eulerian 的恢复系数、升力、壁面润滑、湍流弥散、表面张力、虚拟质量等非曳力相间作用力有哪些模型、默认值与限制？ |
| 22 | [[FluentEulerian相间传热模型与换热系数速查]] | P-04 | 52 | Fluent Eulerian 相间传热有哪些换热系数模型，two-resistance、fixed-to-sat-temp 与零阻力各何时可用？ |
| 23 | [[FluentEulerian模型GENTOP启用流程]] | P-02 | 49 | Fluent Eulerian 的 GENTOP 广义两相流模型如何启用，相/材料、曳力、PBM 与求解有哪些限制和设置步骤？ |
| 24 | [[FluentEulerian壁面沸腾与多分散沸腾设置流程]] | P-02 | 70 | Fluent Eulerian 壁面沸腾模型（RPI/CHF）与多分散沸腾如何启用，关键参数默认值和求解建议是什么？ |
| 25 | [[FluentEulerianMulti-FluidVOF设置与曳力限制速查]] | P-04 | 38 | Fluent Eulerian 的 Multi-Fluid VOF 界面类型有哪些限制，各向异性曳力与 Sharp/Sharp-Dispersed 如何兼容？ |
| 26 | [[FluentPBM启用、边界源项与相间传质设置流程]] | P-02 | 72 | Fluent PBM 如何启用，边界条件、源项、相间传质耦合与 Size Calculator 如何设置？ |
| 27 | [[FluentPBM UDF宏与异相反应速率宏速查]] | P-04 | 73 | Fluent PBM 的 sg_pb.h 变量宏、DEFINE_PB_* 速率/PDF 宏与 DEFINE_HET_RXN_RATE 的签名、参数和挂钩位置是什么？ |
| 28 | [[Fluent湿蒸汽收敛调试流程]] | P-02 | 43 | Fluent 湿蒸汽计算不收敛时如何调整松弛因子、初场与时间步？ |
| 29 | [[Fluent湿蒸汽UDWSPF编写与编译加载流程]] | P-02 | 66 | Fluent 湿蒸汽用户自定义物性函数 UDWSPF 如何编写、编译、加载并绑定到求解器？ |
| 30 | [[Fluent多相流求解控制与VOF稳定化参数速查]] | P-04 | 48 | Fluent 多相流求解控制有哪些欠松弛、Courant 数与伪时间默认值，VOF 稳定化与速度限制如何设置？ |
| 31 | [[FluentVOF高级稳定控制TUI与相壁热流速查]] | P-04 | 62 | Fluent VOF 高级稳定控制有哪些 TUI 命令与默认值，相壁热流与能量选项如何设置？ |
| 32 | [[Fluent多相流模型专属后处理变量速查]] | P-04 | 54 | Fluent 各多相模型（VOF、Mixture、Eulerian、组分输运、DDPM、湿蒸汽）有哪些专属后处理场变量？ |
| 33 | [[Fluent多相流矢量通量壁面力与流量报告速查]] | P-04 | 39 | Fluent 多相流如何查看相速度矢量、通量与显焓、壁面力和各相质量流量，有哪些报告口径？ |


## 四、修订/改型旧页清单（28 页，含先前新建 27 页与 1 已有页）

| # | 页面 | 页型 | 行数 | question（检索锚点） |
|:---:|:---|:---:|:---:|:---|
| 1 | [[Fluent宏观颗粒模型MPM-适用条件与限制]] | P-04 | 59 | Fluent 的宏观颗粒模型（MPM）适用于什么尺度与条件的颗粒流动，哪些场景禁止使用或须特殊处理？ |
| 2 | [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]] | P-02 | 56 | Fluent 宏观颗粒模型的 Initialize MPM 初始化流程是什么，会自动建立哪些函数与显示命令？ |
| 3 | [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]] | P-01 | 51 | Fluent 的宏观颗粒模型（MPM）何时必须用瞬态求解器，稳态模拟对颗粒有什么要求？ |
| 4 | [[Fluent宏观颗粒模型MPM-曳力模型选择]] | P-05 | 78 | Fluent 宏观颗粒模型（MPM）有哪几种曳力模型，分别适合多大的颗粒，多相流中曳力用哪个速度场？ |
| 5 | [[Fluent宏观颗粒模型MPM-注入类型与属性]] | P-04 | 67 | Fluent 宏观颗粒模型（MPM）有哪些颗粒注入类型，各类注入要给出哪些参数，from-file 文件格式是什么？ |
| 6 | [[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]] | P-04 | 78 | Fluent 宏观颗粒模型（MPM）的颗粒碰撞、壁面沉积与颗粒间/颗粒-壁面吸引力分别在界面中设置哪些参数？ |
| 7 | [[Fluent多相流模型设置流程与体积分数格式]] | P-02 | 65 | Fluent 多相流（VOF、Mixture、Eulerian）的通用设置九步流程是什么？ |
| 8 | [[Fluent多相流边界条件与体积分数初始化]] | P-02 | 56 | Fluent 多相流的边界条件与单元区条件设置流程是什么，如何把条件复制到其他边界？ |
| 9 | [[Fluent多相流浮力可压与相间反应设置]] | P-05 | 102 | Fluent 多相流的均相流开关、Operating Density 与 Boussinesq 近似怎么选，可压缩多相流、体积力、组分输运与异相反应如何设置？ |
| 10 | [[Fluent多相流相间传质模型]] | P-04 | 47 | Fluent 多相流相间传质模型的 Mass 标签如何设置，启用传质时有哪些总体限制？ |
| 11 | [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]] | P-05 | 61 | Fluent 稳态 VOF 能否用伪瞬态法收敛，自动设置与多相伪时间参数何时该用固定或自动？ |
| 12 | [[FluentVOF相设置与表面张力黏附]] | P-04 | 78 | Fluent VOF 的表面张力、壁面黏附与跳面黏附怎么设，CSF/CSS 与默认常数是多少，有哪些限制？ |
| 13 | [[FluentVOF明渠流边界条件]] | P-04 | 87 | Fluent VOF 明渠流边界条件有哪些，各组参数、自由液面与渠底高程怎么算，有哪些限制？ |
| 14 | [[FluentVOF明渠波浪边界条件与数值海滩]] | P-04 | 84 | Fluent VOF 明渠波浪边界有哪些波型、波谱与风速输入，缓冲层与相位如何设置？ |
| 15 | [[FluentVOF相局域紧致格式与显式时间步设置]] | P-04 | 65 | Fluent 的 Phase Localized Compressive 格式何时需要，slope limiter 如何取值及有哪些限制？ |
| 16 | [[FluentVOF向DPM模型转换]] | P-05 | 61 | Fluent 的 VOF-to-DPM 模型转换用于什么场景、依据什么机制判定，有哪些求解限制？ |
| 17 | [[FluentDPM向VOF模型转换]] | P-05 | 83 | Fluent DPM-to-VOF 转换如何工作，何时改用，有哪些守恒/壁膜处理与禁止使用的求解器类型？ |
| 18 | [[Fluent混合物模型设置与流型建模]] | P-04 | 68 | Fluent Mixture 模型如何定义非颗粒/颗粒次相，颗粒物性、IAC、滑移速度与曳力参数有哪些？ |
| 19 | [[FluentEulerian模型相定义与相间作用力]] | P-04 | 114 | Fluent Eulerian 相定义、颗粒物性、界面面积浓度参数有哪些默认值，相间作用力如何开启？ |
| 20 | [[FluentEulerian模型湍流与传热设置]] | P-05 | 87 | Fluent Eulerian 多相湍流模型（Mixture、Dispersed、Per Phase）如何选，相间湍流相互作用有哪些源项与默认系数？ |
| 21 | [[FluentEulerian模型AIAD与GENTOP流型过渡]] | P-02 | 61 | Fluent Eulerian 的代数界面面积密度 AIAD 模型有什么限制、如何自动设置与启用？ |
| 22 | [[FluentEulerian模型DDPM与沸腾模型设置]] | P-02 | 51 | Fluent Eulerian 中如何启用稠密离散相 DDPM，相定义、体积分数极限与颗粒源项耦合怎么设置？ |
| 23 | [[Fluent群体平衡模型PBM-方法选择与现象核设置]] | P-04 | 71 | Fluent PBM 的数值方法（Discrete/SMM/QMOM/DQMOM）有哪些参数与限制，成核、生长、聚合、破碎核和 DQMOM 初值文件格式是什么？ |
| 24 | [[Fluent群体平衡模型PBM-后处理与UDF]] | P-04 | 57 | Fluent PBM 可报告哪些解变量与派生变量，Moments 和 Number Density Function 报告怎么设置？ |
| 25 | [[Fluent湿蒸汽模型设置与求解策略]] | P-04 | 51 | Fluent 湿蒸汽模型的选项、边界与初始化量、解限默认值有哪些？ |
| 26 | [[Fluent多相流求解策略-耦合求解与稳定性控制]] | P-05 | 63 | Fluent 多相流压力-速度耦合方案如何选，Coupled with Volume Fractions 有哪些限制，何时用 Phase Coupled SIMPLE？ |
| 27 | [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]] | P-05 | 81 | Fluent 中 VOF、Mixture、Eulerian 各自的参考压力位置、压力插值、离散格式、Rhie-Chow 与时间项怎么设，PISO 与稳态欠松弛怎么调，Mixture 滑移欠松弛与初场怎么处理，Eulerian 的初解策略、升力/虚拟质量力启用时机、W-cycle 多重网格、各向异性曳力、参考密度与 NITA 面压力选项有哪些？ |
| 28 | [[Fluent多相流后处理与算例检查]] | P-02 | 49 | Fluent 多相算例如何用 mphase-summary 与 VOF Check 检查，15 类检查项与使用前提是什么？ |


## 五、规则/页型提案与待决问题

- 页型提案：无新增页型；B20 全部页面按 P-01/P-02/P-04/P-05 归类（原“设置型 T-页”“组页”提案撤回）。
- 待决：`B20.json` 为 14 节，与总管口中“19 行台账”不一致，请总管以 14 行台账验收；若需 19 行清单请另发节清单。其余无待决。
- 图像：B20 各页按原判断，GUI 对话框截图/整页图不引；本轮未新增图像引用。

## 六、统计与校验

- 页数 61；总行数 3823；单页行数 38–114（均 ≤300）；页型 P-04 29 / P-02 19 / P-05 11 / P-01 2。
- 台账 14 行：建页 10 行（§25.1、§25.2、§25.3、§25.4、§26.3、§26.4、§26.5、§26.6、§26.7、§26.8），并入 4 行（§26.1、§26.2、§26.9、§26.10）——合计 14 行全部有主去向页且整节覆盖；**节覆盖 14/14 COVERED**（`_cov.py`）。
- 审计（`_b20_audit.py`）：TITLES 61，BAD 0（标题/空节/description 超长/quad 残留/空 h3/H2 数量均过）。
- 校验（`_val.py`）：PAGES 61，ISSUES 0（frontmatter 齐全、title 一致、description≤200、related≥2 且有效、body 无失效 wiki 链接、行数≤300）。
- 未执行 git；未改其他批次页面；未改 rules-page。

## 七、文件路径

- 页面目录：`D:\Shervon_KnowledgeBase\30-wiki\pages\`（61 页见上表）
- 报告：`D:\Shervon_KnowledgeBase\40-scratch\batches\B20-report.md`
- 返工/校验脚本：`40-scratch\batches\` 下 `_b20_rework.py`、`_b20_specs.json`、`_b20_audit.py`、`_cov.py`、`_val.py`、`_fixlinks*.py`、`_w1.py`、`_patchsrc.py`、`_stat2.py` 等。
