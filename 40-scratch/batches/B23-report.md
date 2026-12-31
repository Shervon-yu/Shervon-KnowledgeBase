# B23 批次报告（§32.1–§32.3）

- 批次：B23（`40-scratch/batches/B23.json`，3 节，2790 行，Chapter 32）
- 处理人：builder-02；任务 t5（attempt `54a24ee7-dbed-4564-bd29-55d5499c9690`）
- 结论：3 节逐节读完并建页 28 个、并入 0 页、未建 0 节；全部 28 页在本批 `30-wiki/pages/` 下，未修改其他批次页面；本报告为唯一非页面写入。报告前已按 captain 收尾口径做 B 口径自审（见第 3 节）。

## 1. 逐节台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|---|---|---|---|---|
| §32.1 Using the PEMFC Model | L98656-L100102 | 建页 | PEMFC 附加模块：仅三维双精度、各向异性组分扩散率不兼容；安装位置/加载入口；Model 选项卡开关与前提；各向异性电子电导率以 UDS diffusivity 施加；电气系统三种外端子与 UDS-0 电压/电流边界、接触电阻单侧施加；冷却通道自动混合材料；入口条件计算器；UDS 0–4 与 UDM 0–18；UDF 自动挂接与源项恢复；收敛困难时的 F-cycle/初始热源设置 | [[FluentPEMFC附加模块-三维双精度与不兼容项]] |
| §32.2 Using the Fuel Cell and Electrolysis Model | L100103-L100992 | 建页 | Fuel Cell and Electrolysis 模型：PEMFC/SOFC/SOEC 分支与默认；电解模式阳极负电压约定；孔隙堵塞修正 (1−s)^r；电流收集器允许固体/流体/多孔区及 UDS Diffusivity `user-defined cond::fuelcells`；Suggest Stack Setup 前提与人工复核；报告面积与电池电压；边界条件与 UDS 编号；UDS 0–3 与 UDM 0–14；与 §32.1 共用的收敛困难处置 | [[Fluent燃料电池电解模型-模型选项与默认状态速查]] |
| §32.3 Using the Solid Oxide Fuel Cell With Unresolved Electrolyte Model | L100993-L101445 | 建页 | SOFC 未解析电解质附加模块：加载入口与三维双精度/不兼容项；首次启用自动切换的求解与组分设置；Eq 32.2 电导率温度式与 1073–1373 K 适用范围；Model Parameters 与 Electrochemistry 默认值速查；式 32.3 迂曲度缩放与 Knudsen r_e；壳传导仅支持传热不支持横向电流；UDM 0–13 与界面/单元中心电流密度守恒性 | [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]] |

三行主去向页的 `sources.lines` 均完整覆盖整节：§32.1 `#L98656-#L100102`、§32.2 `#L100103-#L100992`、§32.2/§32.3 各页按节整段（§32.3 `#L100993-#L101445`）；各页另列精确子小节行段。

## 2. 新建页清单（28 页，按节分组；括号内为 B 口径页型）

### §32.1 PEMFC（12 页）

1. `FluentPEMFC附加模块-三维双精度与不兼容项.md`（P-04） — Q：Fluent 的 PEMFC 附加模块必须在什么维度和精度下运行，又不兼容哪一项组分扩散设置？ 一句话：适用前提与不兼容项速查——仅三维双精度，且不支持各向异性物种扩散率。
2. `FluentPEMFC附加模块-安装与加载入口.md`（P-04） — Q：Fluent 的 PEMFC 附加模块安装在哪里，何时才能加载，界面与 TUI 如何进入？ 一句话：安装位置 `addons/pemfc`、须有效 case 后加载，界面 Physics→More→PEM Fuel Cell Model 与 TUI 模块编号 9。
3. `FluentPEMFC模型选项-默认状态与适用条件速查.md`（P-04） — Q：Fluent 的 PEM Fuel Cell Model 的 Model 选项卡各开关分别控制什么，哪些默认开启或关闭，启用时有哪些前提？ 一句话：Model 选项卡开关/默认/适用前提逐项查表。
4. `FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率.md`（P-01） — Q：PEMFC 模型启用 Anisotropic E-cond. in GDL/MPL 后，固体材料的电导率如何处理，应在哪里指定各向异性电导率？ 一句话：启用后材料 Electrical Conductivity 被忽略，须在 UDS Diffusivity 以 defined-per-uds 并选 UDS-0 各向异性类型指定。
5. `FluentPEMFC电气系统设置-三种方式速查.md`（P-04） — Q：Fluent PEMFC 的 Electrical System Setup 三种方式分别如何确定外端子电势边界，哪两种会忽略边界条件对话框中的 UDS-0 设置？ 一句话：边界面板手动、指定总电压、指定总电流三种方式的行为与忽略项对照。
6. `FluentPEMFC外部端子边界-阳极接地与阴极符号.md`（P-04） — Q：Fluent PEMFC 模型中阳极与阴极端子的 UDS-0 电势边界如何设置，阴极 UDS-0 通量为什么应取负值？ 一句话：阳极端子锚定 0，阴极端子按恒压给 Specified Value 或按恒流给负的 Specified Flux。
7. `FluentPEMFC接触电阻-单侧施加与加倍规则.md`（P-01） — Q：Fluent PEMFC 的接触电阻可施加在哪些界面类型上，为什么 porous jump 与 wall/wall-shadow 界面只需在一侧指定？ 一句话：界面两侧各施加一次电阻，只在一侧给 Contact Resistivity，否则实际电阻翻倍。
8. `FluentPEMFC冷却通道-自动混合材料与组分归属.md`（P-04） — Q：Fluent PEMFC 启用冷却通道建模后会自动创建什么混合材料，冷却液组分在哪些区域起作用？后续还需设置哪些物性和边界？ 一句话：Enable Coolant Modeling 自动建 `pem+cool-mixture`，coolant-liquid 只在冷却通道质量分数 1，其余气相物性自动齐、材料与边界设置查表。
9. `FluentPEMFC入口条件计算器-输出用途与多入口拆分.md`（P-04） — Q：Fluent PEMFC 的 Inlet Condition Calculator 输入哪些量、输出什么，换算结果是否会自动写入边界条件，多入口时又该如何分摊？ 一句话：计算器仅换算不写边界，需手工填入；多入口时相同入口均分总质量流率。
10. `FluentPEMFC后处理-UDS与UDM分配速查.md`（P-04） — Q：Fluent PEMFC 附加模块默认分配了哪些 UDS 和 UDM，后处理时为何要用对应场变量而不是直接查 UDM？ 一句话：UDS 0–4 与 UDM 0–18 编号/含义/单位与后处理、CDAT、旧 case 注意点查表。
11. `FluentPEMFC模块-UDF自动挂接与源项恢复.md`（P-03） — Q：点击 PEM Fuel Cell Model 对话框的 OK 或 Apply 后 Fluent 会自动挂接哪些 UDF，若 DEFINE_SOURCE 与模型设置不一致出现警告应如何恢复默认源项？ 一句话：自动挂接清单；`DEFINE_SOURCE` 不一致警告可重开对话框点 OK/Apply 恢复默认源项。
12. `Fluent燃料电池模型-收敛困难时的F循环与初始热源关闭.md`（P-03，§32.1+§32.2） — Q：Fluent 的 PEMFC 与燃料电池/电解模型在收敛困难时推荐怎样设置多重网格、稳定化方法与初始热源？电堆电势方程的终止判据写到多少？ 一句话：组分/两电势用 F-cycle+BCGSTAB、可降低终止判据，初始化后前约 5–10 步可关焦耳/反应热。

### §32.2 Fuel Cell and Electrolysis（8 页，含 1 页共用）

13. `Fluent燃料电池电解模型-模型选项与默认状态速查.md`（P-04） — Q：Fluent 的 Fuel Cell and Electrolysis Models 对话框 Model 选项卡有哪些模型分支与开关，哪些仅适用于低温 PEMFC，哪些是默认开启的？ 一句话：PEMFC/SOFC/SOEC 分支与 Model 选项默认/限定查表。
14. `Fluent燃料电池电解模型-电解模式电压电流符号约定.md`（P-01） — Q：Fluent 的 Fuel Cell and Electrolysis 模型在阳极/阴极与电压符号上采用什么约定，为什么手册称其与耗电电解设备的惯例相反？ 一句话：电解模式负电压加在阳极侧、阴极保持正电，因与燃料电池共用模型框架。
15. `Fluent燃料电池电解模型-孔隙堵塞对传递电流的修正.md`（P-01） — Q：Fluent 的 Fuel Cell and Electrolysis 模型中 Pore Blockage for Transfer Current 如何修正阳极与阴极的传递电流源项，公式中的指数与液相饱和度分别表示什么？ 一句话：$R_{new}=(1-s)^r R$；该 r 与气相扩散堵塞直方指数 $r_s$ 不是同一参数。
16. `Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置.md`（P-04） — Q：Fluent 的 Fuel Cell and Electrolysis 模型允许用什么类型的区域模拟电流收集器？用流体区或固体区时各有什么自动处理与必须激活的设置，UDS Diffusivity 应设为什么？ 一句话：收集器固体/流体/多孔区适用条件与 `user-defined cond::fuelcells` 设置查表。
17. `Fluent燃料电池电解模型-堆叠自动建议前提与复核.md`（P-02） — Q：Fluent 的 Fuel Cell and Electrolysis 模型用 Suggest Stack Setup 自动划分电堆电池单元前，必须在哪些选项卡中填全哪些区域信息，为什么建议结果仍需人工复核？ 一句话：先补齐 Anode/Electrolyte/Cathode/Advanced/Reports 的指定区域信息，点 Suggest、人工复核后 OK/Apply。
18. `Fluent燃料电池电解模型-报告面积与电池电压口径.md`（P-04） — Q：Fluent 的 Fuel Cell and Electrolysis Models 对话框 Reports 选项卡要求哪些几何输入，Electrolyte Projected Area 与 External Contact Interface(s) 各用于什么，电池电压如何报告？ 一句话：Reports 几何输入口径及恒压/恒流下电池电压报告方式。
19. `Fluent燃料电池电解模型-边界条件与UDS编号.md`（P-04） — Q：Fluent 的 Fuel Cell and Electrolysis 模型对阳/阴极入口、冷却液入口、压出口与电极端子分别要求哪些边界条件，低温 PEMFC 入口的 UDS 编号是什么？ 一句话：各边界与 UDS-2=0、端子 UDS-0 接地/通量约定速查。
20. `Fluent燃料电池电解模型-后处理UDS与UDM分配速查.md`（P-04） — Q：Fluent 的 Fuel Cell and Electrolysis 模型默认定义了哪些 UDS 与 UDM，后处理时为何应使用相应变量而不是直接查 UDM？ 一句话：UDS 0–3 与 UDM 0–14 编号/含义查表及后处理提示。

### §32.3 SOFC Unresolved Electrolyte（8 页）

21. `FluentSOFC未解析电解质模型-三维双精度与不兼容项.md`（P-04） — Q：Fluent 的 SOFC Model with Unresolved Electrolyte 对维度、精度与各向异性组分扩散有什么限制？ 一句话：适用前提查表——仅三维双精度、不支持各向异性组分扩散，含安装加载入口。
22. `FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置.md`（P-04） — Q：首次启用 SOFC with Unresolved Electrolyte 模型时，Fluent 会自动切换哪些求解器、模型、组分输运选项与材料设置？ 一句话：首次启用自动采用的求解器/模型/组分设置/AMG/材料与残差 1e-08 清单。
23. `FluentSOFC未解析电解质模型-电导率温度式与适用温度.md`（P-01） — Q：Fluent SOFC 未解析电解质模型中电解质离子电阻率随温度变化的表达式是什么，适用温度范围多大？ 一句话：Eq 32.2 电阻率 $\rho=(0.3685+0.002838e^{10300/T})/100$，仅 1073–1373 K 有效；原式未标单位。
24. `FluentSOFC未解析电解质模型-模型参数选项速查.md`（P-04） — Q：Fluent SOFC with Unresolved Electrolyte 的 Model Parameters 选项卡各模型选项分别启用或禁用何效果，有没有必须始终开启或互斥的选项？ 一句话：Model Parameters 选项效果/约束查表（含表面能量源原文两句待核）。
25. `FluentSOFC未解析电解质模型-电化学默认参数速查.md`（P-04） — Q：Fluent SOFC with Unresolved Electrolyte 的 Electrochemistry 选项卡中，交换电流密度、参考摩尔分数、浓度指数与 Butler-Volmer 对称因子的默认值分别是多少？ 一句话：I0、参考摩尔分数、浓度指数、α、A/B 默认值查表。
26. `FluentSOFC未解析电解质模型-迂曲度与有效扩散系数.md`（P-01） — Q：Fluent SOFC 未解析电解质模型中多孔区迂曲度如何降低有效质量扩散系数，典型取值与 Knudsen 扩散还需哪些输入？ 一句话：Eq 32.3 $D_{eff}=(p/\tau)D$，典型 τ=2–4 且可更高，Knudsen 需每区有效孔半径 $r_e$。
27. `FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流.md`（P-01） — Q：Fluent 的 SOFC with Unresolved Electrolyte 模型对电解质壳传导（shell conduction）支持到什么范围，是否也支持横向电流传导？ 一句话：支持壳传导横向导热，但不支持电解质横向电流传导；H2/CO 电化学还需 CO、CO2。
28. `FluentSOFC未解析电解质模型-电流密度与UDM解读规则.md`（P-04） — Q：Fluent SOFC with Unresolved Electrolyte 模型默认定义了哪些 UDM 与 UDS，界面电流密度与单元中心电流密度在守恒性上有何区别，后处理时怎样选用？ 一句话：UDM 0–13/UDS-0 查表；UDM-0 界面守恒通量，UDM-4~6 单元中心不守恒，后处理用场变量/导出 `.cdat`。

## 3. B 口径自审与页型统计

- **P-01（单点断言，7 页）**：第 4、7、14、15、23、26、27 页。每页只保留一个核心断言（如页 4 “启用各向异性电子电导率时材料电导率被忽略，改由 UDS Diffusivity 承担”；页 27 “壳传导支持横向导热，不支持横向电流”），其他句子均为原文依据、公式符号或适用范围，不另立第二结论。
- **P-02（流程，1 页）**：第 17 页（Suggest Stack Setup 的前置填写→执行→人工复核→应用）。
- **P-03（诊断，2 页）**：第 11 页（UDF 源项不一致警告→重开/OK/Apply 恢复）、第 12 页（收敛困难→多重网格/稳定化/初始热源处置）。
- **P-04（查表/参考，18 页）**：第 1、2、3、5、6、8、9、10、13、16、18、19、20、21、22、24、25、28 页。前次草稿中部分默认/选项/边界清单类页面曾拟作 P-01，自审后因其为多行多栏速查或边界/默认值清单，改归 P-04，不再声称“单点断言”；页面正文的核心结论仅作查表入口。
- **P-05（选型，0 页）**：本批没有“在多个模型/方案中按工况选型”的完整选型页；第 5 页三种电气设置是行为查表，不作选型。
- **合计**：28 页（P-01 7 / P-02 1 / P-03 2 / P-04 18 / P-05 0）。**页型提案：无新增页型**；本批仅使用既有 P-01–P-04。三节均“建页”，无“未建”或“并入”的主判定；不存在以“工限/上下文/时间/建议另建”为由的空缺。

## 4. 待决问题（原文/OCR 缺口，均已在相应页标注，不补造）

1. **§32.1.6.9 入口计算器输出标签**：原文阴极输出各项被印成 `Anode T`、`Anode Y_h2o`、`Anode Y_o2`、`Anode Y_n2`（`#L99750-#L99758`），与“阴极输出”语义不符，疑沿用阳极标签的排印错误；页中按阴极输出归类并保留原标签。
2. **§32.1.8 / §32.2.9 电堆电势方程终止判据**：原文只显示 “×10⁻⁷”，乘号前系数缺失（`#L99891`、`#L100815`），仅可确认量级与 −7 指数，未补系数。
3. **§32.2 Table 32.5 与 UDM 名称**：部分 UDM 单位栏空白/空行分隔（`#L100829` 起），未从 §32.1 表借单位回填；`UDM-2` 的 `Overpotentail` 为原文拼写照录。
4. **§32.2 各向异性电导率段**：原文 `#L100317` 写被忽略的是“solid material used in the electrolyte”，同段上下文却是 GDL/MPL 多孔电极，疑原文笔误；页中按多孔电极限定并保留原文字面。
5. **§32.2 孔隙堵塞式符号说明**：公式后原文 “where is the pore blockage…” 缺变量名（`#L100421` 一带）；页中把指数位置记为 $r$、液相饱和度记为 $s$，属排印还原而非原文新增假设；原文未给 $r$ 默认/范围。
6. **§32.3 Table 32.6 UDM 拼写**：`UDM-2` 名称原文为 `Activation Overpotentail`，照录；**§32.3 Model Parameters** 的 `Enable Surface Energy Source` 原文先说启用会排除电化学/可逆过程热量，紧接着又说 “must be turned on at all times”（`#L101252-#L101254`），语义相悖，并列待核；另 Eq 32.2 原文未标电阻率单位、Eq 32.3 原文未单列单位，均未补。
7. **界面截图与空白单元格**：本批原文界面图均为整页截图，未引入正文图片；明确缺失的单位/默认值标“原文未列/未注明”，不推断。
8. **书页链接**：28 页均链接 `[[Ansys Fluent User's Guide]]`，该书页全库尚未创建（校验 `book_exists=False`，由总管建）；非书页相关链接全部可解析。

## 5. 验证记录

- 已对 28 页逐页校验：frontmatter 12 字段顺序 `type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated`；`title`=文件名；`question` 全角“？”结尾且全库唯一；`description`≤200 字（最大 195）；每页≤300 行（最大 78）；正文无“摘要”字样。
- 来源完整性：12 个 PEMFC 页含 §32.1 整节 `#L98656-#L100102`；8 个 Fuel Cell/Electrolysis 页含 §32.2 整节 `#L100103-#L100992`；8 个 SOFC 页含 §32.3 整节 `#L100993-#L101445`；共用页同时含 §32.1 与 §32.2 整节。
- 链接：除待总管创建的 `Ansys Fluent User's Guide` 外，所有 `[[...]]` 目标文件存在。
- 公式：3 个公式页各 1 对“符号式/文字式”三列表格（`（32.2-1）`、`（32.3-1）`×2），序号连续无重复；未补造缺失符号/单位。
- 最近一次自动校验输出：`checked=28 errors=0 book_exists=False dupQ=0 max_desc=195 max_lines=78`。
- 未运行全库 lint、未执行 git add/commit/push（按任务边界只写本批页面与本报告）；`40-scratch/batches/` 下仅新增本报告。
