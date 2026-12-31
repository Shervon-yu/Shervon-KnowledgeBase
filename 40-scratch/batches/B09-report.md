# B09 建页报告（Chapter 7: Cell Zone and Boundary Conditions，§7.1–§7.11）

- 批次：B09（40-scratch/batches/B09.json，11 节，源文 L41027–L49335）
- 任务：t14（原建页，attempt 2bfd339d-a040-4a43-abf8-853d92dca15b）＋ t44（B09b 补建，attempt 0f8f02c9-9809-4ba4-b7c6-ab3bbfa31591）
- 源文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`
- 最终产出：新建 59 页（30-wiki/pages/），其中 t14 交 22 页、t44 补建 37 页；未改动其他批次页面，未改 rules-page、未运行 git。

## 逐节台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §7.1 | L41027-L41500 | 建页 | zone 类型三类（external/internal/periodic）、改型同类别规则与 wall/shadow 对、编辑/复制/CSV 导出/参数化/图形窗口选取等设置流程 | [[Fluent单元区与边界区类型分类及改型规则速查]] |
| §7.2 | L41501-L43408 | 建页 | 材料输入与求解方程范围；Laminar Zone；固区三种 Zone Motion；多孔动量源项、能量方程、表观/物理速度；§7.2.3.8 用户输入全段（阻力系数与方向、压损反推、Ergun、Van Winkle、玻璃纤维垫、幂律/孔隙率/相对粘度、Corey、非平衡热、相对渗透率、毛细压力模型与设置）、后处理、收敛策略；§7.2.4 3D Fan Zones；§7.2.5 Fixed Values；§7.2.6 温度锁定；§7.2.7 Sources（类型/单位/质量源配套） | [[Fluent单元区材料输入与求解方程范围]] |
| §7.3 | L43409-L43574 | 建页 | 封闭域自然对流瞬态/稳态 Boussinesq 选型；Boussinesq 近似公式与限制；浮升力驱动流动设置流程；操作密度与修正压力；高瑞利数求解策略与时间步估算 | [[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]] |
| §7.4 | L43575-L47427 | 建页 | 流动出入口边界条件选型（速度/压力/质量流/压力远场/outflow/vent/fan/degassing 等）；入口湍流参数估算公式；壁面热边界类型与输入项；多孔跃迁压降公式与要点 | [[Fluent流动入口出口边界条件选型]] |
| §7.5 | L47428-L47515 | 建页 | 多个同类型边界一次 Multi Edit 流程 | [[Fluent多边界一次编辑流程-MultiEdit]] |
| §7.6 | L47516-L47591 | 建页 | 瞬态 cell zone/边界条件的三种 profile 指定方式、格式规则（SI、小写名、周期标志）与读取命令；动网格 profile 变量名 | [[Fluent瞬态单元区与边界条件Profile-格式与读取速查]] |
| §7.7 | L47592-L48381 | 建页 | 边界声学波四模型选型（Turbo NRBC、General NRBC、IBC、TFF）；各模型限制、特征波/Fourier 修正与松弛系数、设置流程、阻抗数据拟合、入射波 profile 与 TUI/CFL 约束 | [[Fluent声学边界无反射模型选型]] |
| §7.8 | L48382-L48527 | 建页 | 用户自定义风扇模型：周期读写 fan profile 文件的外部可执行程序机制、步骤、设置项、初始化 `(update-userfans)`、profiles 选用与示例结果 | [[Fluent用户自定义风扇模型设置流程]] |
| §7.9 | L48528-L49089 | 建页 | Profiles 六种类型与插值口径、Standard/CSV 格式规则、读入使用与参考系、检查删除查看、重定向与周期复制（含复振型）流程 | [[FluentProfile配置与使用流程]] |
| §7.10 | L49090-L49229 | 建页 | GT-POWER 耦合边界条件：要求与限制（非定常、理想气体、≤20 zones、面积差≤5% 等）、1D Coupling 生成 UDF 步骤、续算；torque-speed coupling（GT-POWER v2017.2+） | [[Fluent与GT-POWER耦合边界设置流程]] |
| §7.11 | L49230-L49335 | 建页 | WAVE 耦合边界条件：要求与限制（5 species F1–F5、非定常、理想气体、≤20 zones 等）、1D Coupling 生成 UDF 步骤、续算与写盘频率一致 | [[Fluent与WAVE耦合边界设置流程]] |

> 说明：§7.2 主去向页 sources 覆盖整节 L41501-L43408；§7.7–§7.11 主去向页 sources 分别覆盖整节 L47592-L48381、L48382-L48527、L48528-L49089、L49090-L49229、L49230-L49335；其余子页只挂各自小节窄范围。

## 新建页清单（t44 补建 37 页）

| 页名（30-wiki/pages/） | 页型 | sources 范围 | 摘要 |
|:---|:---|:---|:---|
| Fluent多孔介质用户输入设置流程 | P-02 | §7.2.3.8 L42079-L42917 | 多孔介质用户输入总流程：定义多孔区→阻力系数与方向→幂律/相对粘度→非平衡热→相对渗透率→毛细压力与表面张力 |
| Fluent多孔介质阻力系数与方向输入速查 | P-04 | §7.2.3.8.1–§7.2.3.8.6 L42123-L42289 | 黏性/惯性阻力系数输入项、单位、方向向量与坐标系口径速查 |
| Fluent多孔介质压损反推阻力系数公式 | P-01 | §7.2.3.8.7 L42291-L42319；§7.2.3.8.11 L42391-L42438 | 由 Δp、速度、厚度反推 1/α 与 C2 的公式与用法 |
| FluentErgun方程推算填充床多孔阻力参数 | P-01 | §7.2.3.8.8 L42321-L42337 | Ergun 方程换算黏性/惯性阻力系数 |
| FluentVanWinkle方程推算穿孔板惯性阻力系数 | P-01 | §7.2.3.8.9 L42339-L42373 | Van Winkle 方程求穿孔板 C2 |
| Fluent玻璃纤维垫层流渗透率表 | P-04 | §7.2.3.8.10 L42375-L42389 | 玻璃纤维垫层流渗透率参考表 |
| Fluent多孔幂律孔隙率与相对粘度输入速查 | P-04 | §7.2.3.8.12–§7.2.3.8.13；§7.2.3.8.15 L42440-L42452、L42514-L42518 | 幂律模型、孔隙率、相对粘度输入项与默认值 |
| Fluent多孔介质相对渗透率Corey模型公式 | P-01 | §7.2.3.8.16 L42520-L42662 | Corey 相对渗透率公式与液相/气相口径 |
| Fluent多孔介质毛细压力模型公式 | P-01 | §7.2.3.8.17–§7.2.3.8.17.4 L42664-L42765 | Brooks-Corey、Van Genuchten、Leverett J、Skjaeveland 毛细压力公式 |
| Fluent多孔介质毛细压力模型选型与设置流程 | P-02 | §7.2.3.8.17.5–§7.2.3.8.17.7 L42767-L42901 | Tabular 表格式、Skjaeveland 等选用与设置；毛细压力扩散式 |
| Fluent多孔介质非平衡热模型设置流程 | P-02 | §7.2.3.8.14 L42454-L42512 | 非平衡热模型启用条件、两温度场与换热系数设置 |
| Fluent多孔介质能量源项不按孔隙率折算 | P-01 | §7.2.3.8.18 L42903-L42905 | energy source 按输入原值应用，不因孔隙率折算 |
| Fluent多孔介质收敛困难排查树 | P-03 | §7.2.3.9 L42921-L42931 | 高阻力多孔区收敛慢的原因与排查分支（初场、先关多孔、各向异性限制、分区法） |
| Fluent多孔介质后处理变量与口径速查 | P-04 | §7.2.3.10 L42933-L42965 | 后处理变量、k_eff 公式、Volume/Mass integral 不计孔隙率效应 |
| Fluent三维风扇区动量源项公式 | P-01 | §7.2.4–§7.2.4.1 L42967-L43052 | 轴向/切向/径向动量源项、风扇功率、fan curve 与工况缩放公式 |
| Fluent三维风扇区设置流程与限制 | P-02 | §7.2.4–§7.2.4.3 L42967-L43119 | 3D Fan Zone 启用、几何/属性输入、fan curve 文件与限制 |
| Fluent多孔与固体区固定值变量输入速查 | P-04 | §7.2.5 L43121-L43225 | Fixed Values 可固定变量、单位、径向 profile 与适用求解器 |
| Fluent固体与壳区温度锁定规则 | P-01 | §7.2.6 L43227-L43241 | lock-solid-temperature 的作用、TUI 与 BCGSTAB 限制 |
| Fluent单元区源项设置流程 | P-02 | §7.2.7–§7.2.7.2 L43243-L43406 | 源项设置流程、体积积分取 cell volume、UDF/常数源项约定 |
| Fluent单元区源项类型与单位速查 | P-04 | §7.2.7.2.1–§7.2.7.2.10 L43315-L43407 | 质量、动量、能量、湍流、组分、辐射、NOx、PBM、UDS 源项类型与单位 |
| Fluent单元区质量源与能量源配套关系 | P-01 | §7.2.7.2.1 L43317-L43331 | 质量源须配动量/能量源；多 species 最后一种由总量差算得 |
| Fluent声学边界无反射模型选型 | P-05 | §7.7 L47592-L48381 | Turbo NRBC / General NRBC / IBC / TFF / sponge layers 约束对照与选型 |
| FluentTurbo特定NRBC设置流程 | P-02 | §7.7.1 L47624-L47936 | Turbo NRBC 适用限制、TUI 启用/设置、mixing-plane 与并行分区要求 |
| FluentTurboNRBC特征波与Fourier修正公式 | P-01 | §7.7.1.3 L47694-L47876 | 特征变量、入口/出口平均与局部特征、Fourier 修正与流场更新公式 |
| Fluent通用NRBC设置流程 | P-02 | §7.7.2 L47938-L48106 | General NRBC 限制、压力出口/入口等设置、sigma/sigma2 与 CFL 建议 |
| Fluent通用NRBC特征波幅与松弛系数公式 | P-01 | §7.7.2.3 L47974-L48066 | 特征波幅 L1–L5、lambda、压力入口/出口/质量与速度入口的松弛系数 |
| Fluent阻抗边界条件设置与参数拟合流程 | P-02 | §7.7.3 L48108-L48318 | IBC 原理、限制、边界设置、pole/residue 与频域数据拟合、命令行工具 |
| Fluent透明流动强迫边界设置流程 | P-02 | §7.7.4 L48320-L48380 | TFF 限制、W_in 换算、边界/profile 设置与 CFL≤1 要求 |
| Fluent用户自定义风扇模型设置流程 | P-02 | §7.8 L48382-L48527 | fan zone、User-Defined Fan Model 对话框、示例、初始化与 profiles 选择 |
| FluentProfile配置与使用流程 | P-02 | §7.9 L48528-L49089 | Profiles 六类型、读写、插值、参考系、使用与初始化注意事项 |
| FluentProfile类型与插值口径速查 | P-04 | §7.9.1 L48540-L48570 | Point/Line/Mesh/Radial/Axial/Transient 六类型与各插值口径 |
| Fluent标准Profile文件语法速查 | P-04 | §7.9.2.1 L48582-L48606 | Standard Profile 语法、命名/大小写、SI、字段与坐标要求 |
| FluentCSVProfile文件格式规则速查 | P-04 | §7.9.2.2 L48608-L48692 | CSV Profile 节标识、数据类型标签、保留名、单位与分隔符规则 |
| FluentProfile检查删除与查看流程 | P-02 | §7.9.3.1–§7.9.3.3 L48754-L48830 | 检查/删除/替换 profile、点云与 surface 预览、XY plot/Contours 验证 |
| FluentProfile重定向与周期复制流程 | P-02 | §7.9.3.4–§7.9.3.5 L48832-L49088 | Orient/Replicate 对话框步骤、旋转矩阵与平移向量、周期复制与复振型 |
| Fluent与GT-POWER耦合边界设置流程 | P-02 | §7.10 L49090-L49229 | GT-POWER 耦合要求/限制、1D Coupling 生成 UDF、续算、torque-speed coupling |
| Fluent与WAVE耦合边界设置流程 | P-02 | §7.11 L49230-L49335 | WAVE 耦合要求/限制（5 species）、1D Coupling 生成 UDF、续算与写盘同步 |

## 原 t14 交付页清单（22 页）

| 页名（30-wiki/pages/） | 页型（摘要） |
|:---|:---|
| Fluent单元区与边界区类型分类及改型规则速查 | P-04 类型分类与改型规则表 |
| Fluent单元区与边界条件设置流程 | P-02 设置操作流程 |
| Fluent边界区CSV导出流程 | P-02 导出流程 |
| Fluent边界条件复制流程 | P-02 复制流程 |
| Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接 | P-02 参数化流程 |
| Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态 | P-05 选型对照 |
| FluentBoussinesq近似公式与适用限制 | P-01 单点公式页 |
| Fluent浮升力驱动流动设置流程 | P-02 操作流程 |
| Fluent操作密度与修正压力定义 | P-01 定义页 |
| Fluent高瑞利数流动求解策略与时间步估算 | P-01 策略+公式页 |
| Fluent流动入口出口边界条件选型 | P-05 选型对照 |
| Fluent入口湍流参数估算公式 | P-01 公式页 |
| Fluent壁面热边界条件类型与输入项速查 | P-04 查表页 |
| Fluent多孔跃迁边界压降公式与使用要点 | P-01 单点公式页 |
| Fluent多边界一次编辑流程-MultiEdit | P-02 操作流程 |
| Fluent单元区材料输入与求解方程范围 | P-01 单点结论页（§7.2 主去向页） |
| Fluent流体区LaminarZone的作用与设置 | P-01 单点页 |
| Fluent固体区ZoneMotion选项与限制速查 | P-04 查表页 |
| Fluent多孔介质动量源项公式与阻力系数定义 | P-01 公式页 |
| Fluent多孔介质能量方程与有效导热系数 | P-01 公式页 |
| Fluent多孔介质表观速度与物理速度公式差异 | P-01 公式页 |
| Fluent瞬态单元区与边界条件Profile-格式与读取速查 | P-04 查表页（§7.6 主去向页） |

## 页型统计（全批 59 页）

- P-01 单点断言/公式页：21（t14 10 ＋ t44 11）
- P-02 操作流程页：21（t14 6 ＋ t44 15）
- P-03 诊断排查树：1（t44 新增：Fluent多孔介质收敛困难排查树）
- P-04 查表页：13（t14 4 ＋ t44 9）
- P-05 选型对照页：3（t14 2 ＋ t44 1）
- 合计 59 页。

## 查重说明（t44）

- §7.9 Profiles vs 既有《Fluent边界Profile-读写规则与限制》（§3.6 L32013-L32088）：旧页为 boundary profile 的读写规则、同名覆盖、每会话最多 50 个、点 profile 局部坐标变换限制；本轮按 §7.9 原文新建 6 页覆盖类型/插值口径、Standard/CSV 格式规则、完整使用流程、检查删除查看、重定向与周期复制。两者主题不重叠；已在 [[FluentProfile配置与使用流程]] 的 related 与正文“与既有页分工”交叉引用，未修改旧页。
- §7.7 声学边界无反射模型 vs 既有《Fluent声学波方程…》组页（§23 声学波方程模型/源掩模/海绵区/后处理）：旧页属波动方程声学建模与海绵区吸收层；§7.7 为 four boundary acoustic wave models（Turbo NRBC、General NRBC、IBC、TFF）及其设置与拟合；新建独立页，未改旧页。
- §7.2 新页 vs 既有《Fluent多孔介质动量源项公式与阻力系数定义》《Fluent多孔介质能量方程与有效导热系数》《Fluent多孔介质表观速度与物理速度公式差异》（§7.2.3.1–§7.2.3.3 公式原理）：新页从 §7.2.3.8 用户输入开始，related 与正文互链既有公式页，未改旧页。
- §7.2.4 3D Fan Zones vs §7.8 User-Defined Fan Model vs §7.9 Profiles：三者为不同风扇/剖面机制，分别建页，页内注明差异。
- §7.9 新页 vs §7.6《Fluent瞬态单元区与边界条件Profile-格式与读取速查》：§7.6 为瞬态边界/单元区条件的 profile 指定与格式，§7.9 为通用 Profiles 机制，分工已在各页注明。

## 自查

- 37 页逐页脚本核验：description 全部 ≤200 字（最大 200）；无死链（`[[Ansys Fluent User's Guide]]` 指向 30-wiki/sources 有效，37 页 dead=[]）；related 与正文入链目标均为真实页；title=文件名；页型标注齐全；每页 ≤300 行（最大 119 行）。
- 原 22 页此前已核验 description ≤200（最大 199）、无死链。
- 主去向页 sources 覆盖整节：§7.1→类型分类页 L41027-L41500；§7.2→单元区材料页 L41501-L43408；§7.3→封闭域自然对流选型页 L43409-L43574；§7.4→流动入口出口选型页 L43575-L47427；§7.5→MultiEdit 页 L47428-L47515；§7.6→瞬态 Profile 页 L47516-L47591；§7.7→声学边界无反射模型选型页 L47592-L48381；§7.8→用户自定义风扇模型设置流程页 L48382-L48527；§7.9→Profile配置与使用流程页 L48528-L49089；§7.10→GT-POWER 耦合页 L49090-L49229；§7.11→WAVE 耦合页 L49230-L49335。
- 本轮修改的既有文件仅限本轮自建页：4 个主去向页 sources 域线末端延至整节末行（Fluent用户自定义风扇模型设置流程、FluentProfile配置与使用流程、Fluent与GT-POWER耦合边界设置流程、Fluent与WAVE耦合边界设置流程）；FluentProfile配置与使用流程 补既有旧页互链；全部 37 页 description 修剪到 ≤200 并修正 1 处误识 wikilink 的矩阵文本（改为 LaTeX bmatrix）。
- 未运行 git、未改 rules-page、未改其他批次页面。
- §7.7–§7.11 与 §7.2 余部（§7.2.3.8–§7.2.7）本轮均已建页，未建=0。

## OCR 待核与待决问题

- OCR 待核（已在相应页标“OCR 待核”）：§7.2.3.8.15 非平衡热换热系数关联式（式7.46–7.47）；§7.2.3.8.17.1–.17.4 Skjaeveland 式7.54 右侧第二项及默认参数名、Leverett J 常数、Brooks-Corey/Van Genuchten 部分符号；§7.2.3.8.16 Corey 指数表 P_g 与 l_g 等字形；§7.7.1.3 式7.165 4×4 矩阵、式7.180/7.181、式7.195 编号；§7.7.2.3 式7.201–7.206 下标 exit/ext 记法；§7.7.3.3 pole/residue 文件格式与 sigma TUI 命令、式7.207–7.213 分式字形；§7.7.4 式7.222–7.223 Rodrigues 矩阵九项；§7.8 示例 Fortran 代码 fantest.f 及 profile 文件格式细节（原文缺失/OCR）；§7.9.2.1/7.9.2.2 CSV 示例文件内容（原文缺失/OCR）；§7.2.4.1 式7.60–7.66 部分符号与量纲。
- 既有页《Fluent边界Profile-读写规则与限制》与 §7.9 查重结论已写明（分工不重叠、交叉引用）；无需改动旧页。
- B20 27 页的部分聚合页仍待按 captain B 口径复核拆分（另行回报，不在本批范围内修改）。
- coverage.py 的 --judged 依赖总管把本台账写入 `30-wiki/sources/Ansys Fluent User's Guide.md`（本批不直接改 sources 页）；本批已用独立脚本核验 37 页 description/死链/范围。
