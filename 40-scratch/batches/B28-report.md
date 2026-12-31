# B28 批次报告（Chapter 41 Reporting Alphanumeric Data + Chapter 42 Field Function Definitions，20 节）

- 执行者：builder-05（建页执行 Agent）
- 任务：t19 [B28]（attempt_id `14e7b82e-b1f3-41cd-91ef-6565f21fe0cb`）
- 批次清单：`D:\Shervon_KnowledgeBase\40-scratch\batches\B28.json`（20 节，原文 L116736–L122385，共 5650 行）
- 日期：2026-12-31
- 说明：按 `ug-brief.md` 逐节读完原文、查重后建页；未改 `30-wiki\sources\` 页；未运行 git、wiki-index、kb-search；未修改其他批次页面。
- **t55 集成订正（2026-12-31，builder-02）**：本文保留 t19 初版审计口径；最终 20 节的主去向与整节单条覆盖证据见 `B24b-B28b-report.md`。t55 为 §41.2、§41.3、§41.4、§41.9 各补建 1 个 P-04 整节总览页（4 页），并给相关既有页补 related/来源尾界；§42.3、§42.4 已由 builder-06 的 t53/B28b 补建，见 `B28b-report.md`，不在本报告重复计页。

## 统计

- 细读：20 节全部逐节读完（§41.1–§41.15、§42.1–§42.5；含 §41.2 全部 734 行、§41.15 全部 125 行、§42.3–§42.4 变量表/字段变量字典抽查与结构判定、§42.5 全部 166 行）。
- 建页：15 节 → 新建 **30 页**（本批新建，均为新页）：P-01 断言页 **21 页**、P-04 查表页 **8 页**、P-02 操作流程页 **1 页**；含公式页 1 页（公式表 4 条：（42.5-1）～（42.5-4））。
- 并入旧页：3 节（§41.11、§41.12、§41.13，旧页已覆盖，本批未修改旧页）。
- 未建：2 节（§42.3、§42.4，纯查表/变量字典附录）。
- 页型提案：0 项（P-01/P-04/P-02 均已在 rules-page 登记）。
- 待决问题：0 项；OCR 待核 2 条（见 §五）。
- 修改既有旧页：0 页；仅对本批新建页做 description 压缩与补内链（见 §三）。

## 一、逐节台账

| 节号/标题 | 行范围 | 判定 | 摘要（内容要点） | 去向 |
|---|---|---|---|---|
| 41.1 Reporting Conventions | L116736-L116749 | 建页 | 2D 积分量按单位深度 1 m 计，仅能在 Reference Values 手改 Depth；DPM 与 fluid massflow 输入恒按 1 m 深并随 Reference Depth 缩放（Depth=0.5 m 时体积积分质量流减半）；轴对称按弧度角计；Depth 单位独立于 Length。 | [[Fluent二维与轴对称积分量-单位深度与弧度口径]]、[[FluentDPM与流体质量流输入-按1米深度缩放口径]] |
| 41.2 Report Definitions, Files, Plots, and Monitors | L116750-L117483 | 建页 | 报告定义类型（Surface/Volume/Force/Flux/Mesh/Aerodamping/DPM/User Defined/Expression）；Per Surface/Zone 与 Average Over>1 不兼容（net 值无意义）；Retain Instantaneous Values；Create Output Parameter 多选仅一合并输出参数；Report Files（基名+run/index）与 Report Plots（标题、Y 轴、瞬时点）；新会话仅显示 1000 个历史点；瞬态含 Average Over 时 Get Data Every 只能按 time-step/flow-time；Moving Average 事后调整前提；Clear Data 对 files 删系统文件、对 plots 清内存；DPM 逐注射逃逸质量须首次注入前启 TUI、DPM 报告类型条件；UDF 报告定义返回值；表达式报告定义花括号须写显示名。 | [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]、[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]、[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]、[[Fluent报告图-新会话默认仅显示1000个历史点]]、[[Fluent移动平均监视器-事后调整AverageOver的前提]]、[[Fluent报告历史-ClearData删文件与清内存的区别]]、[[FluentDPM报告定义-报告类型与适用条件速查]]、[[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]]、[[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]]、[[Fluent表达式报告定义-花括号引用对象须写显示名]] |
| 41.3 Creating Output Parameters | L117484-L117571 | 建页 | output parameters 用于比较 case 或作优化目标；来源含全部报告类型与 named expressions；Per Surface/Zone + Create Output Parameter 仅一合并值；Average Over 须为 1，否则 net 值无效；Manage 可 Delete/Rename/Print/Write 全部或单项。 | [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]、[[Fluent报告定义-PerSurface与AverageOver大于1不兼容]] |
| 41.4 Flux Reporting | L117572-L117831 | 建页 | §41.4.1 基本 Flux Reports 选项、压力功/黏性功适用条件与旧页 §51.20.1/§52.2.48 重叠，不另建；§41.4.2 Total Heat 含生成焓守恒而 Total Sensible Heat 不守恒，Heat of Reaction Source 在体积反应/非预混模型的取法；§41.4.3–§41.4.7 DPM/多相/DDPM/势方程/其他体积源项的报告项与相归属；§41.4.5 DDPM In-domain 质量/热率及读入数据/混合注射的更新条件。 | [[Fluent通量报告-总热与显热口径及化学反应热源]]、[[Fluent通量报告-反应之外各模型源项与相归属速查]]、[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]] |
| 41.5 Forces on Boundaries | L117832-L117923 | 建页 | 力报告 Options（Forces/Moments/Center of Pressure）；壁面可含多孔壁；Save Output Parameter 可用但 CoP 为坐标集合不可保存；输出 pressure/viscous/total 力与系数；CoP 定义（绕该点压力力矩为零）；系数依赖 Reference Values。 | [[Fluent力报告-压力中心定义与不能保存为输出参数]] |
| 41.6 Projected Surface Area Calculations | L117924-L117949 | 建页 | Projected Surface Areas 对话框（方向 X/Y/Z、面、Min Feature Size）；从初始值逐次减半 Min Feature Size，直至 Area 不再变化（或内存上限）的收敛判据；仅 3D。 | [[Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据]] |
| 41.7 Surface Integration | L117950-L118009 | 建页 | 面积分报告类型列表、自定义矢量/相/场变量/面选择；写出与保存；质量加权 vs 面积加权的适用口径——质量加权反映通量变化、面积加权反映组分浓度等量变化；均匀性指数 1 为最高；面积分流量精度低于 Flux Reports；零面积面建议 facet/vertex average。 | [[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]] |
| 41.8 Volume Integration | L118010-L118055 | 建页 | 体积分报告类型（Volume、Sum、2D 轴对称专用 Sum*2Pi、Maximum、Minimum、Volume Integral、Volume-Average、Mass、Mass Integral、Mass-Average）及输入项（Field Variable、Phase、Cell Zones）、保存与写出。 | [[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]] |
| 41.9 Device Efficiency | L118056-L118137 | 建页 | Device Efficiency 对话框：入口、Type（Isentropic/Polytropic）、Process（Expansion/Compression）、Ratio（Total-to-Total/Total-to-Static/Static-to-Static）、Define 命名表达式（后缀整数）、Expression Manager、Compute/Display、TUI `/report/efficiency`；适用边界：涡轮机械 Turbo Report 默认 Total-to-Total 等熵/多变且假设常 Cp 与 γ，改用 Device Efficiency 一般式；理想气体常 Cp 时二者几乎相同；一般器件边界（单组分真实气体、可凝水蒸气、多点混合进/出口单流平均、透水边界）；Named Expressions EfficiencyIsentropic/EfficiencyPolytropic 入口。 | [[Fluent效率报告-DeviceEfficiency与TurboReport的适用边界]] |
| 41.10 Histogram Reports | L118138-L118149 | 建页 | 直方图可打印到控制台或绘出；报告单元格总数、所选变量/函数的数值范围、各区间单元格占总数的百分比；Results → Plots → Histogram Edit；点 Print 而非 Plot 即控制台报告。 | [[Fluent直方图-控制台报告内容与Print入口]] |
| 41.11 Sample Trajectories | L118150-L118153 | 并入旧页 | 将颗粒状态（位置、速度、直径、温度、质量流率）在边界面和平面（2D 为线）采样写文件；与旧页 §24.9「轨迹采样」内容同口径。 | [[FluentDPM-轨迹采样操作与样本文件用途]]（既有页，本批未改） |
| 41.12 S2S Information | L118154-L118157 | 并入旧页 | S2S Information 对话框查看视因子与 zone-to-zone 辐射发射；旧页 §16.3.10.5 已覆盖报告流程。 | [[FluentS2S信息报告-视因子与辐射量报告流程]]（既有页，本批未改） |
| 41.13 Setting Reference Values | L118158-L118217 | 并入旧页 | 参考值只影响后处理：力/力矩系数、Reynolds、压力系数、总压系数、熵、表面摩擦系数、传热系数、涡轮效率等的参考量；Setup → Reference Values；Compute From 边界只取部分值，参考长度/面积不自动设定；Reference Zone 用于多参考系/滑移网格；2D Depth 用于报告通量及面积分/体积分，须与几何深度一致。 | [[Fluent参考值-各参考量对应的后处理量速查]]、[[Fluent参考值-边界自动取值不设定参考长度与面积]]（均为既有 §51.10 页，本批未改）；另 §41.13.1 Depth 口径在 [[Fluent二维与轴对称积分量-单位深度与弧度口径]] 引用 |
| 41.14 Summary Reports of Case Settings | L118218-L118277 | 建页 | 输入摘要含物理模型、边界条件、材料属性、求解器控制；Modified Settings Summary（当前 case 非默认设置）入口与用法；Input Summary 对话框选择 Models/Boundary Conditions/Solver Controls/Material Properties，可 Print 到控制台或 Save 文本。 | [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]] |
| 41.15 System Resource Usage | L118278-L118402 | 建页 | Parallel 功能区：CPU Info→CPU Info（主机、Sock×Core、超线程、Clock MHz、Load、System Mem Total/Available；示例含汇总）；CPU Info→GPU Info（可用 GPU 列表及 AMG 加速）；Memory Usage（按节点/主机：Current/Peak Virtual Memory，Linux 另有 Resident Mem Current/Peak、Page Faults）；Time Usage（CPU timings 与求解器 timings；示例：平均每迭代墙钟 0.823 s、全局归约 93 次/迭代 0.000 s、消息 3842/迭代、数据传输 17.226 MB/迭代、LE 求解 7 次/迭代 0.242 s（29.4%）、LE global solves 3 次/迭代 0.001 s（0.1%）、LE 全局矩阵最大尺寸 24、AMG cycles 8.017/迭代、relaxation sweeps 374/迭代、relaxation exchanges 0/迭代、LE early protections stall/divergence 0.000、Total SVARS touched 385、Time-step updates 0.11/迭代墙钟 0.003 s（0.4%）、Total wall-clock 388.669 s）。 | [[Fluent并行CPUInfo报告-处理器内存与GPU信息速查]] |
| 42.1 Node, Cell, and Facet Values | L118419-L118472 | 建页 | 后处理“surface”= facets/lines/points 集合；Cell Values：变量存于单元，表面单元值取相交面所属单元，边界单元值通常取邻单元，face-only 函数（如 Wall Shear Stress）单元值为定义该单元面的面值面积加权平均，边界面上实际显示/使用精确面值；Node Values：显式节点值（坐标、结构位移）或单元值加权平均（权重为邻接单元体积倒数），边界节点覆盖为边界面数据简单平均（bnb 标记）；非网格节点（等值面/平面等后处理面）由网格节点插值，点表面由包含点的单元全部节点插值；Facet Values：内部面取两侧单元值算术平均，边界面主变量取边界条件值，依赖变量由相邻单元值计算而非指定主变量（需精确依赖变量边界面值时可定义自定义场函数指定边界条件），后处理面上的 facet 值与关联单元值相同。 | [[Fluent后处理值类型-单元值节点值与面值计算口径速查]] |
| 42.2 Velocity Reporting Options | L118473-L118514 | 建页 | 速度报告分量：Cartesian X/Y/Z Velocity；Cylindrical axial/radial/tangential（单 cell zone 时旋转轴/原点在 Fluid 对话框设；多区 MRF/滑移网格由 Reference Zone 定义；2D 只设轴原点、方向恒轴向）；正方向约定（radial 向外、axial 沿旋转轴矢量、tangential 右手定则）；可用性：3D 三个柱分量、2D radial/tangential、轴对称 axial/radial（带 swirl 时等价 tangential）；Relative X/Y/Z Velocity 相对移动参考系（MRF、mixing plane、多参考系、滑移网格；无移动区时相对=绝对）；相对速度也用于总压/总温等滞止量；柱坐标定义 Axial Coordinate 与 Radial Coordinate。 | [[Fluent速度报告-柱坐标分量与相对速度参考系速查]] |
| 42.3 Field Function Definitions | L118515-L119033 | t19未建；t53已补建 | 22 张按类别排列的场变量表 + 缩写标志图例（类别表与查表入口）。 | t53 已由 builder-06 按 P-04 补建 [[Fluent场变量分类-22类变量表与缩写标志速查]]，详见 `B28b-report.md`（本报告不重复计页）。 |
| 42.4 Field Variable Definitions | L119034-L122219 | t19未建；t53已补建 | 字母序场变量定义字典（3186 行、627 个加粗词条，部分含单位与公式）。 | t53 已由 builder-06 按 P-04 补建 [[Fluent场变量定义-字母序条目与命名族速查]]，详见 `B28b-report.md`（本报告不重复计页）。 |
| 42.5 Custom Field Functions | L122220-L122385 | 建页 | CFF 可保存于 case 或另存供其他 case 加载；计算与显示统一用 SI 单位（求解器流量变量自动换算、常数须输 SI）；显式节点值不可用于 CFF；CFF 先算单元值再插值到面/节点（与 Expressions 先算表达式再插值不同），陡梯度可能误差；创建流程（Parameters & Customization → CFF → New，命名、表达式、Define、Manage/重命名/删除）；常数上下限（整数 −2147483648…2147483647，实数 ±1.79769e+308，<1e-39 不准、<1e-45 为零）；计算器按钮（CE/C/DEL/INV 反三角/ABS/ln/log10/PI/e 等）；Field Functions 列表与报告定义可入 CFF（含报告定义的 CFF 不可导出）；管理操作（查看、删除、重命名、Save/Load，也可用 Scheme 读入）；示例公式（静压比、总压比、临界速度比、角动量通量）。 | [[Fluent自定义场函数-SI单位口径与面值限制]]、[[Fluent自定义场函数-创建步骤与管理操作]]、[[Fluent自定义场函数-常数SI单位与上下限]]、[[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]、[[Fluent自定义场函数-静压比临界速度比与角动量通量定义示例]] |

## 二、新建页清单（30 页）

路径前缀：`D:\Shervon_KnowledgeBase\30-wiki\pages\`

| 页名 | 判定页型 | sources.section | sources.lines |
|---|---|---|---|
| FluentDDPM通量报告-界内质量热率与读入数据后的更新条件.md | P-01 | §41.4.5 | #L117752-#L117806 |
| FluentDPM与流体质量流输入-按1米深度缩放口径.md | P-01 | §41.1 | #L116744-#L116746 |
| FluentDPM报告定义-报告类型与适用条件速查.md | P-04 | §41.2.1.7 | #L117162-#L117220 |
| FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI.md | P-01 | §41.2.1.7 | #L117194-#L117218 |
| FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途.md | P-01 | §41.2.1.8 | #L117222-#L117262 |
| Fluent二维与轴对称积分量-单位深度与弧度口径.md | P-01 | §41.1；§41.13.1 | #L116736-#L116748；#L118202-#L118206 |
| Fluent体积分-报告类型与2D轴对称Sum2Pi速查.md | P-04 | §41.8；§41.8.1 | #L118010-#L118055 |
| Fluent力报告-压力中心定义与不能保存为输出参数.md | P-01 | §41.5 | #L117832-#L117923 |
| Fluent后处理值类型-单元值节点值与面值计算口径速查.md | P-04 | §42.1 | #L118419-#L118472 |
| Fluent并行CPUInfo报告-处理器内存与GPU信息速查.md | P-04 | §41.15 | #L118278-#L118402 |
| Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据.md | P-01 | §41.6 | #L117924-#L117949 |
| Fluent报告历史-ClearData删文件与清内存的区别.md | P-01 | §41.2.2.4 | #L117470-#L117482 |
| Fluent报告图-新会话默认仅显示1000个历史点.md | P-01 | §41.2.2.2 | #L117382-#L117390 |
| Fluent报告定义-PerSurface与AverageOver大于1不兼容.md | P-01 | §41.2.1；§41.3 | #L116788-#L116794；#L117532-#L117542 |
| Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样.md | P-01 | §41.2.2.1；§41.2.2.2 | #L117332-#L117334；#L117378-#L117380 |
| Fluent效率报告-DeviceEfficiency与TurboReport的适用边界.md | P-01 | §41.9.1 | #L118056-#L118110 |
| Fluent求解摘要报告-两种输入摘要的内容与输出速查.md | P-04 | §41.14 | #L118218-#L118277 |
| Fluent直方图-控制台报告内容与Print入口.md | P-01 | §41.10 | #L118138-#L118149 |
| Fluent移动平均监视器-事后调整AverageOver的前提.md | P-01 | §41.2.2.3 | #L117406-#L117468 |
| Fluent自定义场函数-SI单位口径与面值限制.md | P-01 | §42.5；§42.5.3 | #L122220-#L122236；#L122378-#L122380 |
| Fluent自定义场函数-创建步骤与管理操作.md | P-02 | §42.5.1；§42.5.2 | #L122246-#L122348 |
| Fluent自定义场函数-常数SI单位与上下限.md | P-01 | §42.5；§42.5.1 | #L122226-#L122232；#L122256-#L122258；#L122270-#L122278 |
| Fluent自定义场函数-计算器按钮与FieldFunctions列表.md | P-04 | §42.5.1.1；§42.5.1.2 | #L122294-#L122320 |
| Fluent自定义场函数-静压比临界速度比与角动量通量定义示例.md | P-01 | §42.5.3 | #L122350-#L122380 |
| Fluent表达式报告定义-花括号引用对象须写显示名.md | P-01 | §41.2.1.9 | #L117264-#L117290 |
| Fluent输出参数-CreateOutputParameter多选仅生成一个合并值.md | P-01 | §41.2.1；§41.3 | #L116816-#L116820；#L117532-#L117538 |
| Fluent通量报告-反应之外各模型源项与相归属速查.md | P-04 | §41.4.3–§41.4.7 | #L117708-#L117831 |
| Fluent通量报告-总热与显热口径及化学反应热源.md | P-01 | §41.4.2 | #L117684-#L117706 |
| Fluent速度报告-柱坐标分量与相对速度参考系速查.md | P-04 | §42.2 | #L118473-#L118514 |
| Fluent面积分-质量加权与面积加权均匀性指数的适用口径.md | P-01 | §41.7 | #L117950-#L118009 |

## 三、修改清单

- 仅修改本批新建页，未修改任何既有页或其他批次页面：
  - 压缩 9 页 description 至 ≤200 字符：`FluentDPM报告定义-报告类型与适用条件速查`（213→184）、`Fluent体积分-报告类型与2D轴对称Sum2Pi速查`（322→183）、`Fluent求解摘要报告-两种输入摘要的内容与输出速查`（290→177）、`Fluent自定义场函数-SI单位口径与面值限制`（207→153）、`Fluent自定义场函数-创建步骤与管理操作`（284→164）、`Fluent自定义场函数-计算器按钮与FieldFunctions列表`（274→194）、`Fluent自定义场函数-静压比临界速度比与角动量通量定义示例`（283→180）、`Fluent通量报告-反应之外各模型源项与相归属速查`（341→195）、`Fluent速度报告-柱坐标分量与相对速度参考系速查`（205→199）。
  - 消除 3 页孤儿（补 knowledge 入链）：`Fluent通量报告-总热与显热口径及化学反应热源` 的 related/正文相关加 [[Fluent通量报告-反应之外各模型源项与相归属速查]]；`Fluent面积分-质量加权与面积加权均匀性指数的适用口径` 的 related/正文相关加 [[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]]；`Fluent自定义场函数-创建步骤与管理操作` 的 related/正文相关加 [[Fluent自定义场函数-静压比临界速度比与角动量通量定义示例]]。

## 四、页型提案

无。本批 30 页全部落在已登记页型内：P-01 断言页 21 页（定义、口径、条件、限制、公式示例类），P-04 查表页 8 页（报告类型、按钮、变量值类型、CPU/内存信息、通量源项、速度分量等键值速查类），P-02 操作流程页 1 页（自定义场函数创建与管理，步骤有先后依赖）；无 P-03 排查树页、P-05 选型对照页，也无需要新页型的结构。§42.3/§42.4 为纯查表附录，按规则不建页，不提议新页型。

## 五、待决问题与 OCR 待核

- 待决问题：0 项。
- OCR 待核（均已在对应页按原文保留或标注，不编造）：
  1. `Fluent自定义场函数-计算器按钮与FieldFunctions列表`：计算器 PI、e 按钮的符号/数值在抽取文本中丢失或不清，页内标 OCR 待核（图 42.3）。
  2. `Fluent自定义场函数-静压比临界速度比与角动量通量定义示例`：式（42.5-3）临界速度比前的变量符号在 OCR 文本中缺印，页内按可读部分保留并标 OCR 待核。

## 六、自查（入链 / 死链 / 结构）

- 校验方式：脚本扫描 `30-wiki\**\*.md` 中本批 30 页（sources.section 含 §41.x/§42.x）与全库链接表；另跑 `python 90-tool\scripts\coverage.py -Book "Ansys Fluent User's Guide_Ansys_2024 R2_2024" --judged`。
- 结果：30 页全部 description ≤200（最长 199 字符）、正文 ≤301 行（最长 70 行：自定义场函数示例页）、related ≥2 且含 [[Ansys Fluent User's Guide]]、question 全库唯一、无死链、无 self-link。
- 入链：30 页除索引页外均有 ≥1 个知识页入链（体积分 1、CFF 示例 1、通量源项 1、速度 4、DDPM 5、CFF 创建 7 等）；3 页孤儿经补内链后清零。**孤儿页 0，死链 0。**
- 公式编号：仅 `Fluent自定义场函数-静压比临界速度比与角动量通量定义示例` 含公式表 4 条，页内连号（42.5-1）～（42.5-4），三列表「符号式/文字式」成对；其余 29 页无公式。
- coverage.py 输出：`book=Ansys Fluent User's Guide_Ansys_2024 R2_2024 sections=492 covered=492 uncovered=0`；`judged: rows=73 judged_sections=492 unjudged=0 bad=2`。2 条 BAD 属其他批次页（`FluentDPM-耦合热质解的极限变化与限制因子.md`、`FluentMC模型-每体积簇目标单元数粗化.md` 的 sources.lines 格式），本批 30 页无 BAD。`-Book` 需用入库夹完整名 `Ansys Fluent User's Guide_Ansys_2024 R2_2024`。
- 未验证/未做：未运行 wiki-index、kb-search；未做新页的渲染预览（仅结构/字段/链接/公式格式脚本校验）。

## 七、更正记录

- 无须更正的误写路径或误改旧页；初版 30 页自查发现的 9 页 description 超长与 3 页孤儿已在交付前修复并复检通过。

## 八、t55 集成订正与复验（2026-12-31）

- 执行者：builder-02（attempt_id `4386f55e-1f3e-4da0-beac-0c44ed12c323`）。本节为 B28 的 t55 增量记录；初版 30 页正文与初版统计保留在 §一～§七，最终 20 节逐节覆盖证据见 `B24b-B28b-report.md`。
- 新建 4 个 P-04 查表总览页（均为 `type: concept`，单条 `sources` 覆盖整节）：

| 规范节 | 页名 | sources.lines | 行数 |
|---|---|---|---:|
| §41.2 Monitoring and Reporting Solution Data | [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]] | #L116750-#L117483 | 84 |
| §41.3 Creating Output Parameters | [[Fluent输出参数-41.3单值报告来源与保存管理]] | #L117484-#L117571 | 73 |
| §41.4 Fluxes Through Boundaries | [[Fluent边界通量报告-41.4通用选项与模型分支总览]] | #L117572-#L117831 | 76 |
| §41.9 Efficiency Calculations | [[Fluent效率计算-41.9设备效率与命名表达式入口]] | #L118056-#L118137 | 81 |

- 既有页改动（9 页；不改既有正文，仅补 related / sources，S2S 页 type 规范化）：
  - 补 related 指向新总览页（4 页）：`Fluent报告定义-Average Over滑动平均口径.md`、`Fluent输出参数-保存方式与覆盖同类型限制.md`、`Fluent通量报告-总热与显热口径及化学反应热源.md`、`Fluent效率报告-DeviceEfficiency与TurboReport的适用边界.md`。
  - 规范来源范围（5 页）：`Fluent二维与轴对称积分量-单位深度与弧度口径.md` 的 §41.1 尾界对齐为 `#L116736-#L116749`；`FluentDPM-轨迹采样操作与样本文件用途.md` 补 §41.11 `#L118150-#L118153`；`FluentS2S信息报告-视因子与辐射量报告流程.md` 补 §41.12 `#L118154-#L118157`（并将 pages 的 `type: howto` 规范为 `concept`）；`Fluent参考值-各参考量对应的后处理量速查.md` 补 §41.13 `#L118158-#L118217`；`Fluent自定义场函数-SI单位口径与面值限制.md` 将首条来源对齐为 §42.5 `#L122220-#L122385`，保留 §42.5.3 次来源。
- 最终边界：B28 主报告交付 **34 页**（初版 30 + t55 新增 4；均 `type: concept`）；§42.3/§42.4 已由 t53/B28b（builder-06）另建 2 页并单列 `B28b-report.md`，不计入本报告 34 页。B28 主报告现覆盖 18 节，加上 B28b 的 2 节，B28 全部 20 节闭环。
- 逐节覆盖复验（2026-12-31，独立脚本）：按源文规范标题起止比对 20 节，18 节由本报告主去向页单条 `sources` 完整覆盖（§41.1 既有页 `#L116736-#L116749`、§41.5–§41.8、§41.10–§41.15、§42.1–§42.2、§42.5 各页均通过；本报告新增四页对应 §41.2/§41.3/§41.4/§41.9），§42.3/§42.4 由 `Fluent场变量分类-22类变量表与缩写标志速查.md`、`Fluent场变量定义-字母序条目与命名族速查.md` 单条整节覆盖；20/20 完整，无遗漏节。
- 结构复验：本次 B28 改动为 4 个新增页 + 9 个既有改动页 = 13 页，与 B24 合计 5 新 + 27 既有 = 32 页统一校验 `type: concept`、frontmatter 12 键顺序、`title=页名`、`question` 全角问号且全库唯一、`description≤200`、正文≤300 行、`related≥2` 且无自链、related/正文 wikilink 全部指向既有页（仅书页 `Ansys Fluent User's Guide` 待总管建）、`sources` 非空，结果 `t55 全量 32 页 errors=0`（B24/B28 子集均通过）。新页入链：§41.2 总览 4 条、§41.3 总览 2 条、§41.4 总览 2 条、§41.9 总览 2 条（自链不计）。
- 未改 B08b/B28b 报告，未改 builder-06 新建的两页，未运行 git/wiki-index/kb-search，未重跑全库 coverage.py；本节只记录 t55 实际改动页与复核结果，未将其他 Agent 并发修改的页面计入本次改动。
