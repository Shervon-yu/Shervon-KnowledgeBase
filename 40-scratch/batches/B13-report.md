# B13 批次细读建页报告

批次：B13（20 节，2580 行）；原文：《Ansys Fluent User's Guide》2024 R2（`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`）。以下行号均为已核实的原文绝对行号。

## 一、台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|---|---|---|---|---|
| 15.1. Introduction | L61383-L61492 | 建页 | RANS 与 SRS 定义对比；7 步选型；近壁处理、网格、离散与时间步建议 | [[Fluent湍流建模-RANS与SRS的定义对比]] |
| 15.2. Choosing a Turbulence Model | L61493-L61870 | 建页 | 湍流模型总选型：物理现象/经验推荐表、近壁处理、RANS/SRS 网格、URANS/LES 混合、空间离散、时间步；拆为 7 页 | [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]（另含转捩选型、壁面处理选型、RANS 网格、LES 网格、CD/BCD、CFL 判据共 7 页） |
| 15.3. Steps in Using a Turbulence Model | L61871-L61944 | 建页 | 启用湍流模型的 7 步流程：模型选择、材料属性、边界条件、数值方法、初始化、计算、后处理 | [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]] |
| 15.4. Setting Up the Spalart-Allmaras Model | L61945-L61962 | 建页 | SA 模型设置选项速查（选项、UDF、壁面距离等） | [[FluentSpalartAllmaras模型设置选项速查]] |
| 15.5. Setting Up the k-ε Model | L61963-L62062 | 建页 | 标准/RNG/Realizable k-ε 三支的选项与六种近壁处理 | [[Fluentk-epsilon模型设置选项速查]] |
| 15.6. Setting Up the k-ω Model | L62063-L62284 | 建页 | k-ω 族（Standard/BSL/SST/GEKO/WJ-BSL-EARSM 等）的系数分层调优顺序与分工 | [[FluentGEKO模型-系数调优顺序与分工]] |
| 15.7. Setting Up the Transition k-kl-ω Model | L62285-L62298 | 建页 | Transition k-kl-ω 设置选项（近壁处理、黏性加热） | [[FluentTransition-k-kl-omega模型设置选项速查]] |
| 15.8. Setting Up the Transition SST Model | L62299-L62332 | 建页 | Transition SST 的选项与三类 DEFINE_TRANS UDF 钩子 | [[FluentTransitionSST模型设置与转捩关联UDF钩子速查]] |
| 15.9. Setting Up the Algebraic or Intermittency Transition Model | L62333-L62372 | 建页 | 代数/间歇转捩模型的挂载底层模型、启用项与选项 | [[Fluent代数与间歇转捩模型启用选项速查]] |
| 15.10. Setting Up the Reynolds Stress Model | L62373-L62450 | 建页 | ε 基（线性/二次压力应变）与 ω 基（Stress-Omega/Stress-BSL）RSM 选型 | [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]] |
| 15.11. Setting Up Scale-Adaptive Simulation (SAS) Modeling | L62451-L62474 | 建页 | SAS 启用流程、可用底层 ω 基模型与 BCD 建议 | [[FluentSAS启用流程与可用底层模型]] |
| 15.12. Setting Up the Detached Eddy Simulation Model | L62475-L62650 | 建页 | DES 五种底层 RANS 模型、默认 Cdes（SA 0.65；Realizable k-ε/SST/BSL 0.61）与选项速查 | [[FluentDES底层RANS模型与默认Cdes常数速查]] |
| 15.13. Setting Up the Large Eddy Simulation Model | L62651-L62700 | 建页 | LES 亚格子模型（Smagorinsky-Lilly/WALE/WMLES/WMLES S-Omega/Kinetic-Energy Transport）与近壁处理速查 | [[FluentLES亚格子模型与近壁处理速查]] |
| 15.14. Model Constants | L62701-L62704 | 建页 | 压力应变模型常量（C1-PS、C2-PS、C1'-PS、C2'-PS、SSG 系列）符号对照 | [[Fluent模型常量-压力应变常数符号对照]] |
| 15.15. Setting Up the Embedded Large Eddy Simulation (ELES) Model | L62705-L62794 | 建页 | ELES 四步启用流程：底层 RANS/混合模型、LES Zone、子格子模型、RANS-LES 接口与脉动速度算法 | [[FluentELES启用流程-从底层模型到RANS-LES接口]] |
| 15.16. Setup Options for All Turbulence Modeling | L62795-L63220 | 建页 | 公共选项默认值与可用模型/常数速查（浮力、曲率、压缩性、Production Limiter、Kato-Launder、DDES、低雷诺修正、SDES/SBES 等） | [[Fluent湍流公共选项-默认值与可用模型速查]]（子页 [[FluentSDES与SBES启用条件与Update-Interval限制]]） |
| 15.17. Defining Turbulence Boundary Conditions | L63221-L63306 | 建页 | 各模型入口必填变量、RSM 指定方法、层流区、粗糙度与模型组合禁用范围速查 | [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]（子页 [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]） |
| 15.18. Providing an Initial Guess for k and ε (or k and ω) | L63307-L63332 | 建页 | k、ε、ω 初值估算公式（式 15.6–15.8）与典型湍流强度/黏度比范围 | [[Fluent湍流初始化-k与epsilon或omega的估算公式]] |
| 15.19. Solution Strategies for Turbulent Flow Simulations | L63333-L63454 | 建页 | LES 统计稳态模拟流程：RANS 预收敛、初始化脉动、统计采样到收敛判读 | [[FluentLES统计稳态模拟流程-初始化到统计采样]] |
| 15.20. Postprocessing for Turbulent Flows | L63455-L63962 | 建页 | 各模型专属可报告/绘制变量速查、时均统计口径与诊断经验 | [[Fluent湍流后处理-模型专属变量速查]]（子页 [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]、[[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]） |

统计：细读 20 节；20 节全部建页；未建 0 节；并入 0 节；修改既有页 0；新建页 30 页。

## 二、新建页清单（30 页）

| 页名 | 页型 | 核心问题 / 说明 |
|---|---|---|
| Fluent湍流建模-RANS与SRS的定义对比 | P-01 | RANS 与 SRS 的定义区别、适用场景与选型入口 |
| Fluent转捩模型选型-四种预测模型的适用与限制 | P-05 | k-kl-ω、γ-Reθ Transition SST、代数、间歇转捩模型的适用与限制 |
| Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数 | P-05 | 各湍流模型的默认近壁处理与何时选壁面函数/低雷诺修正 |
| FluentRANS网格-剪切层至少约10个法向单元 | P-01 | RANS 网格对剪切层/边界层分辨率的最低经验要求 |
| FluentLES与SRS网格-壁面解析与WMLES分辨率建议 | P-01 | LES/SRS 壁面解析要求、WMLES 网格尺度建议与 y+ 指导 |
| FluentSRS模型选型-LES-WMLES与混合RANS-LES | P-05 | LES/SAS/DES/SDES/SBES 等 SRS 模型谱系与选型对照 |
| FluentSRS空间离散选型-CD与BCD | P-05 | SRS 中对流项格式：中心差分与有界中心差分的适用与取舍（confidence: medium） |
| FluentSRS时间步-CFL小于1的建议判据 | P-01 | SRS 时间步受 CFL 约束的建议与定义式（15.2-1） |
| Fluent湍流模型启用流程-模型选择-边界条件与初始化 | P-02 | 启用湍流模型的标准操作流程与检查顺序 |
| FluentGEKO模型-系数调优顺序与分工 | P-01 | GEKO 各系数（CSEP/CWALE/CAS 等）的调优顺序与职责边界 |
| Fluent雷诺应力模型子模型选型-epsilon基与omega基 | P-05 | ε 基 RSM（线性/二次压力应变）与 ω 基 RSM（Stress-Omega/BSL）的选择 |
| FluentDES底层RANS模型与默认Cdes常数速查 | P-04 | DES 可选底层模型、默认常数、各选项默认值表 |
| FluentLES亚格子模型与近壁处理速查 | P-04 | LES 亚格子模型选项、近壁处理选项及默认表 |
| FluentELES启用流程-从底层模型到RANS-LES接口 | P-02 | ELES 四步启用流程及 RANS-LES 接口设置 |
| Fluent湍流公共选项-默认值与可用模型速查 | P-04 | 各公共选项的默认值、可修改模型范围与对应 TUI/常数表 |
| FluentSDES与SBES启用条件与Update-Interval限制 | P-04 | SDES/SBES 的启用前提、混合模型/UDF选项、Update Interval 取值与限制 |
| Fluent壁面粗糙度-与湍流模型组合的禁用范围 | P-01 | 壁面粗糙度不可用于哪些模型/近壁处理组合 |
| Fluent湍流入口边界条件-必填变量与RSM指定方法速查 | P-04 | 各模型入口需给的变量、RSM 指定方法、层流区与入口脉动设置表 |
| Fluent湍流初始化-k与epsilon或omega的估算公式 | P-01 | k、ε、ω 初始估算公式及湍流强度/黏度比典型范围（15.18-1～3） |
| FluentLES统计稳态模拟流程-初始化到统计采样 | P-02 | LES 从 RANS 预收敛到统计稳态的操作流程 |
| Fluent湍流时均统计-Sampled-Time与仅内部单元口径 | P-01 | 时均统计采样时间口径、采样间隔与“仅内部单元”统计范围 |
| Fluent湍流后处理-模型专属变量速查 | P-04 | 各湍流模型可报告/绘制的专属变量与后处理入口表 |
| Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级 | P-01 | 用湍流黏度比诊断 RANS 是否充分发展的经验判据 |
| FluentSpalartAllmaras模型设置选项速查 | P-04 | SA 模型设置对话框各选项速查 |
| Fluentk-epsilon模型设置选项速查 | P-04 | 三种 k-ε 变体的模型选项与近壁处理选项速查 |
| FluentTransition-k-kl-omega模型设置选项速查 | P-04 | Transition k-kl-ω 设置选项速查 |
| FluentTransitionSST模型设置与转捩关联UDF钩子速查 | P-04 | Transition SST 选项与 DEFINE_TRANS 三类 UDF 钩子表 |
| Fluent代数与间歇转捩模型启用选项速查 | P-04 | 代数/间歇转捩模型的启用条件、底层模型与选项速查 |
| FluentSAS启用流程与可用底层模型 | P-02 | SAS 启用步骤与可用底层 ω 基模型清单 |
| Fluent模型常量-压力应变常数符号对照 | P-04 | 压力应变模型常量名与指南公式符号对照表 |

## 三、页型统计与页型提案

- 实际页型统计：P-01 断言页 9 页；P-02 流程页 4 页；P-04 查表页 12 页；P-05 选型页 5 页；P-03 诊断页 0 页；合计 30 页。
- 页型提案：无新增。本批仅使用已登记页型；§15.2 的模型推荐表与 §15.16/§15.17 的默认值、可用范围表使用 P-04；§15.2 的模型选择取舍使用 P-05；启停步骤使用 P-02；单点判据/定义/公式使用 P-01。
- 子页与主 destination：§15.2 拆成 7 个互链页（主 destination 为 F）；§15.16 拆 O/P，§15.17 拆 R/Q，§15.20 拆 V/U/W。所有子页的 `sources.lines` 均指到对应原文子范围，主 destination 页 `sources.lines` 覆盖整节全范围。

## 四、待决问题与说明

1. §15.2.4.2 的空间离散选型（CD/BCD）原文为定性建议，未列完整离散方程清单；对应页保持定性选择规则，confidence 标 medium。
2. §15.2.1.6、§15.3 等处部分符号/公式在源 md 中受 OCR 影响，正文按可核实文字与公式改写，未编造缺失符号；公式（15.2-1）由 §15.2.4.1 CFL 定义整理，公式（15.18-1～3）对应原文式 15.6–15.8。
3. §15.14 仅列压力应变常数符号对照（C1-PS、C2-PS、C1'-PS、C2'-PS、SSG 系列）；原文该节极短，其他模型常数未在本节展开，未擅自补齐。
4. 原书图片：本批仅 F 页（§15.2）引用图 15.5（引用文件存在）；其余为 UI 截图，未引用。没有公式图缺失被当作正文依据。
5. 本批 20 节全部建页，无“未建/并入”；无遗留待决页。B02 返工（t36）不在本报告范围内。

## 五、孤儿页 / 死链自查

- 本次新建 30 页：孤儿页 0（每页来自其他页面的入链 ≥ 2，最小入链 2 的页面为 `Fluentk-epsilon模型设置选项速查`）；死链 0；占位图链接 / 旧页名 0；description > 200 字符 0；超过 300 行 0；question 不以“？”结尾 0；title 与文件名不一致 0；缺失 sources / lines 格式 0；图片链接失效 0。
- 自查命令：PowerShell 遍历 30 页与全库 pages/sources 解析 `[[wikilink]]`，输出 `FILES=30; MIN_INBOUND=2; ISSUES=0`。
- 未修改任何其他批次页面、未修改规则/索引/台账脚本；仅写入本批 30 个新页与本报告。
