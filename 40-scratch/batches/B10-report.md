# B10 细读建页报告（Chapter 8 Physical Properties §8.1–§8.16）

- 任务：t24 [B10]，attempt 25af7f18-d106-4f86-b812-5787e8e5e398
- 批次：B10.json，16 节，源行 L49372–L53390（4019 行，占位表/长表 8.3 的流体清单为纯列表已通读定位）
- 源文件：`D:\Shervon_KnowledgeBase\20-md\流体仿真\Ansys Fluent User's Guide_Ansys 2024 R2_2024.md`
- 做法：逐节读原文（临时整段 dump 至 `%TEMP%\b10-full.txt`，逐段 300–470 行通读），按 B 口径（P-01 单点、P-02 流程、P-03 诊断、P-04 查表、P-05 选型对照）建页；先查重既有页后不重复建同题页，辐射物性/混合物副本/操作密度等以互链对接既有页。
- 产物：新建 **29 页**（D:\Shervon_KnowledgeBase\30-wiki\pages\），实际页型统计：**P-01=9、P-02=5、P-03=0、P-04=6、P-05=9**。未修改其他批次页面。

## 一、逐节去向台账（每节主去向页，五列）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|---|---|---|---|---|
| §8.1 Defining Materials | #L49372-#L49827 | 已建（P-02 主向 + P-04 子页） | 材料定义入口与物性清单；六类材料、固体物性（稳态压力基仅导热必需）、Fluent 库约 675 种/GRANTA MDS 700+ 需独立许可、副本独立；Create/Edit 修改/重命名(≤29 字符)/复制/新建/删除/排序；用户自定义 .scm 库打开/复制/导出/修改/建库/删材 | [[Fluent材料创建编辑与用户数据库流程]]（P-02，§8.1 整段）；子页 [[Fluent材料库与材料类型速查]]（P-04，§8.1.1 #L49408-#L49413、§8.1.2 #L49414-#L49443） |
| §8.2 Defining Properties Using Temperature-Dependent Functions | #L49828-#L50011 | 已建（P-01 主向 + P-04 子页） | polynomial/piecewise-linear/piecewise-polynomial/nasa-9 四形式；多项式温度恒按 K 或 Rankine 输系数；Cp 可用 NASA-9（极高温/双温度） | [[Fluent温度相关物性-函数类型与温度单位口径]]（P-01，§8.2 整段）；子页 [[Fluent分段线性与多项式物性-点数范围与越界取值]]（P-04，§8.2.1 #L49876-#L49903、§8.2.2 #L49904-#L49935、§8.2.3 #L49936-#L49965、§8.2.4 #L49966-#L50003） |
| §8.3 Density | #L50012-#L50361 | 已建（P-05 主向 + 3 子页） | 按流态选 constant/incompressible-ideal-gas/ideal-gas/温变/Boussinesq/可压缩液体；压力基混合材料时可压缩理想气体不可与其他密度法混用；操作温度与压力全局唯一 | [[Fluent密度模型选型-按流态与密度关系]]（P-05，§8.3 整段）；子页 [[Fluent理想气体密度-可压缩与不可压缩公式及操作压力]]（P-01，§8.3.6 #L50218-#L50253、§8.3.7 #L50254-#L50285）、[[Fluent可压缩液体Tait方程-参数与可用求解器]]（P-01，§8.3.4 #L50090-#L50199）、[[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]（P-05，§8.3.8 #L50286-#L50361） |
| §8.4 Viscosity | #L50362-#L50759 | 已建（P-05 主向 + 2 子页） | 动力黏度 μ（非 ν）；常值默认空气 1.7894e-5；温变三函数、Sutherland、幂律、动能理论、Gupta、非牛顿、混合物混合律 | [[Fluent黏度模型选型-温度函数动能理论与非牛顿]]（P-05，§8.4 整段）；子页 [[FluentSutherland与幂律黏度-系数与默认空气值]]（P-04，§8.4.2.1 #L50434-#L50485、§8.4.2.2 #L50486-#L50539）、[[Fluent非牛顿黏度-四模型公式与适用限制]]（P-05，§8.4.6 #L50602-#L50759） |
| §8.5 Thermal Conductivity | #L50760-#51051 | 已建（P-05 主向 + P-04 子页） | 能量/黏性流需导热系数；常值/温变/动能理论 eq8.48/Gupta/混合物 eq8.49–8.51；固体各向异性六选项（anisotropic、biaxial 仅壳、orthotropic、cyl-orthotropic、principal-axes-values、user-defined）仅压力基可用 | [[Fluent导热系数模型选型-流体与固体各向异性]]（P-05，§8.5 整段）；子页 [[Fluent固体各向异性导热-六种张量选项与求解器限制]]（P-04，§8.5.6 #L50882-#L51051） |
| §8.6 User-Defined Scalar (UDS) Diffusivity | #L51052-#L51207 | 已建（P-04 主向） | UDS 扩散率 user-defined 全局或 defined-per-uds 逐标量；各向同性 constant/polynomial/UDF；各向异性 anisotropic/orthotropic/cyl-orthotropic/user-defined-anisotropic；各向异性压力基与密度基均可用，仅各向同性单元可后处理扩散系数 | [[FluentUDS扩散率-各向同性与各向异性选项速查]]（P-04，§8.6 整段） |
| §8.7 Specific Heat Capacity | #L51208-#51293 | 已建（P-01 主向） | Cp（J/(kg·K)）默认空气 1006.43；常数、温变三函数/NASA-9、动能理论 cp=½R/Mw(f+2)、mixing-law 质量分数平均 eq8.68；燃烧推荐温变 Cp | [[Fluent比热容-定义方式与混合物混合律]]（P-01，§8.7 整段） |
| §8.8 Radiation Properties | #L51294-#51405 | 已建（P-01 主向，与既有辐射页互链） | 各辐射模型所需吸收/散射系数与折射率；吸收系数可为常数/温变/组分/WSGGM（domain-based、user-specified、user-defined，按路径长度分）/gray-band；散射相函数四项；折射率默认 1；Radiation… 后处理变量 | [[Fluent辐射物性-吸收散射系数与WSGGM路径口径]]（P-01，§8.8 整段）；既有相关页 [[Fluent辐射物性-各模型需定义的系数与折射率]]、[[Fluent辐射后处理-变量类别与符号约定]]、[[Fluent非灰辐射-波段数默认值与等效截止波长]] |
| §8.9 Mass Diffusion Coefficients | #L51406-#51613 | 已建（P-05 主向） | Fickian 默认 vs Full Multicomponent（昂贵、湍流不推荐）；constant-dilute-appx、dilute-approx、unity-lewis-number（后三者不可用于 Full Multicomponent）、kinetic-theory（仅 ideal gas）、multicomponent、user-defined；Sc_t 默认 0.7；多孔各向异性物种扩散；热扩散 D_T 三种来源 | [[Fluent质量扩散系数-方法选型与输入流程]]（P-05，§8.9 整段） |
| §8.10 Standard State Enthalpies | #L51614-#51625 | 已建（P-01，与 §8.11/§8.12 同页三源） | finite-rate 或 eddy-dissipation 反应流须给每物种标准态生成焓 h_j^0 与参考温度；H=ΣY_j[h_j^0/M_j+∫cp dT] eq8.72；SI 单位 J/(kg·mol) | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]（P-01，§8.10 #L51614-#L51625、§8.11 #L51626-#L51635、§8.12 #L51636-#L51639） |
| §8.11 Standard State Entropies | #L51626-#51635 | 已建（同上页） | finite-rate 可逆反应须给 s_j^0 与参考温度；S=ΣY_j[s_j^0/M_j+∫cp/T dT] eq8.73；SI 单位 J/(kmol·K) | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]（P-01） |
| §8.12 Unburnt Thermal Diffusivity | #L51636-#51639 | 已建（同上页） | 预混燃烧流体材料赋未燃混合物物性，含热扩散率 α=k/(ρcp)；标准状态值查手册、非标准需第三方一维详细化学燃烧程序 | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]（P-01） |
| §8.13 Kinetic Theory Parameters | #L51640-#51685 | 已建（P-04 主向） | ideal gas 前提下 kinetic theory 可算黏度/导热/Cp/质量扩散；黏度需 σ(Å)、ε/k_B(温度单位)；导热无需输入；Cp 需自由度 f；质量扩散需各物种 σ_i、(ε/k_B)_i | [[Fluent动能理论物性-所需LJ参数与自由度速查]]（P-04，§8.13 整段） |
| §8.14 Operating Pressure | #L51686-#51745 | 已建（P-05 主向） | 默认 101325 Pa；incompressible ideal gas 直接定密度；低马赫可压缩取平均压力避舍入误差；高马赫可设 0 令表压=绝压；p_abs=p_op+p_gauge eq8.74；所有指定/计算/报告压力均为表压；Table 8.1 五种密度关系推荐 | [[Fluent操作压力-按密度关系与马赫数选取]]（P-05，§8.14 整段） |
| §8.15 Using a Reference Pressure to Adjust the Gauge Pressure Field | #L51746-#51777 | 已建（P-01 主向） | 无压力边界的不可压/稳态可压缩域，每次迭代后减去参考压力单元压力；2020 R2 起按连通/断开区组分别修正（连通边界含 interior/fan/porous-jump/radiator/rans-les-interface/overset、共享 mesh interface）；参考压力位置默认 (0,0,0) 可改；TUI 查询与旧 case `reference-pressure-method 2`；patch 后压力场会被减参考压力 | [[Fluent参考压力修正-连通区组与参考位置]]（P-01，§8.15 整段） |
| §8.16 Real Gas Models | #L51778-#53390 | 已建（P-05 总览主向 + 7 子页） | 理想气体失效判据；三选项（立方 EOS 可气/液/超临界、非两相、可反应；NIST 液/气/超临界、不支持两相与多组分反应；UDRGM 全区间可定制）与共同限制；立方 EOS 四模型参数/限制/偏离函数/伪临界混合规则/输入与 Vapor-Liquid 根选择/DPM 液滴温度与沸点切换/后处理；NIST REFPROP v10.0、lookup table、legacy TUI、二元饱和表、收敛策略；UDRGM 限制/函数库/编译加载/示例；RGP 表导入与饱和性质引用 | [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]（P-05，§8.16 整段） |

## 二、§8.16 子页清单（精确子行号）

| 子页 | 页型 | 覆盖小节与行范围 |
|---|---|---|
| [[Fluent立方状态方程真实气体-四种EOS与限制]] | P-05 | §8.16.3.1 #L51860-#L51917、§8.16.3.2 #L51918-#L51981 |
| [[Fluent立方EOS偏离函数与混合物伪临界混合规则]] | P-01 | §8.16.3.3 #L51982-#L52085、§8.16.3.5 #L52100-#L52171 |
| [[Fluent立方EOS真实气体-输入步骤与亚临界相态]] | P-02 | §8.16.3.5.1 #L52172-#L52265、§8.16.3.5.2 #L52266-#L52289 |
| [[Fluent真实气体与DPM液滴-适用温度与沸点切换]] | P-01 | §8.16.3.5.3 #L52290-#L52361（Table 8.2 Tlim、eq8.104、eq8.105、超临界多组分饱和失败 TUI） |
| [[FluentNIST真实气体-限制启用与查表流程]] | P-02 | §8.16.4 #L52402-#L52970（含 8.16.4.1–8.16.4.5.2） |
| [[FluentUDRGM-限制与函数库编写编译加载流程]] | P-02 | §8.16.5 #L52971-#L53312 |
| [[FluentRGP表-导入启用与饱和性质引用]] | P-02 | §8.16.6 #L53313-#L53390 |

## 三、B 口径自审

- 每页单一主张：P-05 页只做选型对照（候选×判据→推荐分支）；P-04 页只列键值表；P-02 页只给目标→有序步骤→完成判据；P-01 页只给一个结论/口径及其公式与边界。未将多结论捏合成单页；§8.10–8.12 为三段超短条款（共 26 行）同属「反应/预混必需输入」，同页保留三节独立 sources，各节仍有自身去向行。
- 未建 P-03：本章无按症状分支的故障诊断树；散见的诊断要点（如 NIST 越界发散、立方 EOS 越过 spinodal 警告、Saturation Vapor Pressure constant 禁用）已在其所在 P-01/P-02 页边界段给出，不构成独立诊断树。
- 未见需新页型的结构；本批无 §2.6 页型提案。

## 四、自查（机器 + 人工）

- 29 页：title=文件名 29/29；question 以「？」结尾 29/29；description 最长 148 字符（≤200）；正文行数 35–54 行（≤300）。
- 每页 related 3–5 条 + 正文入链，合计入链 ≥4；页内统一链到 [[Ansys Fluent User's Guide]]（`30-wiki/sources/` 实存）。
- **死链 0**（初检 3 处名称错误已修正：焓页/预混页的占位链改为实存页、立方 EOS 页链名补全；终检 29 页全部 [[目标]] 在 pages 或 sources 中实存）。
- **孤儿 0**（B10 内部反向入链统计：初检 2 页无入链——UDS 扩散率、辐射物性页，已在材料类型速查、质量扩散系数、UDS 扩散率等页补链后复检全部 ≥1）。
- 未改动 rules-page.md 与其他批次页面；新增页均为本批 29 篇。
- 人工判据：已核对每页 frontmatter 与正文口径一致、公式与原文式号对应；Table 8.1 两处马赫数单元格与 Table 8.2 原文本人 OCR 存在空白，已在页内标注「原文表该格 OCR 空白」并仅给出正文可证的设置，未把推测填成表值；源 §8.16.5.4.1 UDRGM 代码清单与 Table 8.3 流体清单因原文为图/长表 OCR 残缺，仅作清单存在性说明与代表值摘录，不编造缺项。

## 五、待总管注意/后续提案

- §8.8 与既有页 [[Fluent辐射物性-各模型需定义的系数与折射率]] 有主题交叠：本批新页侧重「输入规则与 WSGGM 路径口径」，两页已互链；如需合并或分工，由总管裁决。
- §8.3.8 compressible-volume-weighted 与 §8.16.6 RGP 表互为配套，已双向互链；RGP 表文件格式（.rgp 列定义）原文指向 §22 tabular 读取章节，未在本批展开。
