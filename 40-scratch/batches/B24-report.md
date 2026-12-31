# B24 建页报告（Chapter 33–35）

## 一、批次范围与完成度

- 批次：B24（`40-scratch/batches/B24.json`），19 节、约 1844 行；源文件 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`，L101462–L103361。
- 组成：Chapter 33 Modeling Magnetohydrodynamics（§33.1–§33.6，6 节）、Chapter 34 Modeling Continuous Fibers（§34.1–§34.9，9 节）、Chapter 35 Creating Reduced Order Models (ROMs)（§35.1–§35.4，4 节）。
- 结果：**19/19 节已细读并落页**；新建 **33 页**（t20 初版 32 页 + t55 增补 §33.3 整节总览页 1 页；全部在 `30-wiki/pages/`，`type: concept`）；未建 0 节；并入 0 节；规则/页型提案 0。
- t20 初版未修改其他批次页面，未修改书级 sources 页；未做任何 git 操作，仅写入 32 个新文件。t55 集成订正为既有 MHD/纤维页补 related 入链，并增补 1 个 §33.3 总览页；未改 B08 §5.5 或 B28 §42.3/§42.4 的独立报告。

## 二、页型统计（规则页型口径）

| 规则页型 | 页数 | 说明 |
|:---|---:|:---|
| P-01 单点断言 | 8 | MHD 模型/模块加载/边界限制/初始化/迭代收敛/外加磁场公式/导入磁场公式；纤维并行 |
| P-02 有序流程 | 7 | MHD 建模流程、纤维模型设置、纤维注射属性、纤维 UDF、ROM 定义/评估/导出 |
| P-04 速查表 | 17 | MHD 实现/方法/外场施加/边界/求解控制/磁场数据文件/后处理/§33.3 整节总览；纤维模块加载/传递系数/材料/注射类型/注射操作/网格/求解控制/后处理；ROM 限制 |
| P-05 选型对照 | 1 | 纤维模型：熔融纺/干法纺及物理选项选型 |
| **合计** | **33** | 含 t55 增补的 1 页 |

- 页型清单：MHD 16 页（P-01 7、P-02 1、P-04 8）；Continuous Fibers 13 页（P-01 1、P-02 3、P-04 8、P-05 1）；ROM 4 页（P-02 3、P-04 1）。
- 三列表公式：**7 对**，分布在 2 页——`FluentMHD外加磁场-正弦与方波磁场定义式`（33.5-1～33.5-3）与 `FluentMHD导入磁场-复矢量表示与AC幅相换算公式`（33.6-1～33.6-4）。其余页面只有正文行内符号，不设编号公式表。
- 说明：P-05 在本书本批实际使用 1 页（`Fluent纤维模型-熔融纺干法纺及物理选项选型`）；若总管统一登记新页型，可将其作为 P-05 样例，本批未另写页型提案文件。

## 三、逐节去向表

| 节 | 源行范围 | 去向页（新页） | 页型 |
|:---|:---|:---|:---|
| §33.1 Introduction | #L101462–#L101467 | [[FluentMHD模型-导电流体定义兼容范围与求解域]] | P-01 |
| §33.2 Implementation（§33.2.2–§33.2.5 等） | #L101468–#L101519 | [[FluentMHD实现-UDF钩子与方程变量分工速查]]；§33.2.1 边界条件部分并入 [[FluentMHD边界-壁面类型与材料可设置项速查]] | P-04 |
| §33.3 Using the Ansys Fluent MHD Module | #L101520–#L101849 | [[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]]（整节单条 sources 主去向）；子节细分见下 | P-04 |
| §33.3.1–§33.3.2 | #L101524–#L101596 | [[FluentMHD模块加载-有效case前提与绝对路径重载]] | P-01 |
| §33.3.3.1–§33.3.3.2 | #L101636–#L101672 | [[FluentMHD方法-磁感应与电势法的UDS标量速查]]；Enable MHD 步骤并入 [[FluentMHD建模流程-从加载模块到后处理]] | P-04 |
| §33.3.3.3 | #L101674–#L101714 | [[FluentMHD外磁场施加-B0的Patch与Import选项速查]] | P-04 |
| §33.3.3.4 | #L101716–#L101764 | [[FluentMHD边界-壁面类型与材料可设置项速查]] | P-04 |
| §33.3.3.5 | #L101766–#L101778 | [[FluentMHD求解控制-方程开关源项与比例因子速查]] | P-04 |
| §33.3.4.1 | #L101792–#L101796 | [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]] | P-01 |
| §33.3.4.2 | #L101798–#L101800 | [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]] | P-01 |
| §33.3.4.3 | #L101802–#L101834 | [[FluentMHD后处理-向量场名称单位与UDM导出速查]] | P-04 |
| §33.3.5 Limitations | #L101836–#L101846 | [[FluentMHD模型限制-足够导电常数物性与低频交流前提]] | P-01 |
| §33.4 Guidelines | #L101850–#L101971 | [[FluentMHD建模流程-从加载模块到后处理]]（含导入/求解/后处理主线） | P-02 |
| §33.5 Definitions of the Magnetic Field | #L101972–#L101985 | [[FluentMHD外加磁场-正弦与方波磁场定义式]] | P-01 |
| §33.6 External Magnetic Field Data Format | #L101986–#L102025 | [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]；[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]] | P-04 / P-01 |
| §34.1 Installing the Continuum Fiber Model | #L102068–#L102071 | [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] | P-04 |
| §34.2 Loading the Continuum Fiber Model | #L102072–#L102123 | [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] | P-04 |
| §34.3 Getting Started（含 §34.3.1–§34.3.2） | #L102124–#L102181 | [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] | P-02 |
| §34.4 Fiber Models and Options | #L102182–#L102247 | [[Fluent纤维模型-熔融纺干法纺及物理选项选型]]（§34.4.1–§34.4.5）；[[Fluent纤维传递系数-可选关联式与常数单位速查]]（§34.4.6） | P-05 / P-04 |
| §34.5 Fiber Material Properties | #L102248–#L102337 | [[Fluent纤维材料-单一fluid口径与物性字段速查]] | P-04 |
| §34.6 Defining Fibers（§34.6.1–§34.6.8） | #L102338–#L102683 | [[Fluent纤维注射属性-定义流程与单孔口径]]（§34.6.1、§34.6.4）；[[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]]（§34.6.2、§34.6.5–§34.6.7）；[[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]（§34.6.3）；[[Fluent纤维网格-四种GridType参数与加密方向速查]]（§34.6.8） | P-02 / P-04 |
| §34.7 UDFs for the Continuous Fiber Model | #L102684–#L102843 | [[Fluent纤维UDF-模板定制编译与属性启用流程]] | P-02 |
| §34.8 Fiber Model Solution Controls | #L102844–#L102907 | [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]] | P-04 |
| §34.9 Postprocessing for the Continuous Fibers（§34.9.1–§34.9.3） | #L102908–#L103123 | [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]（§34.9.1–§34.9.3）；[[Fluent纤维并行-纤维迭代全在host进程执行]]（§34.9.4） | P-04 / P-01 |
| §35.1 Defining a ROM | #L103138–#L103213 | [[FluentROM定义-启用插件到选择变量区域流程]] | P-02 |
| §35.2 ROM Evaluation in Fluent | #L103214–#L103299 | [[FluentROM评估-从WorkBench导入到Fluent评估流程]] | P-02 |
| §35.3 Exporting ROM Results from Fluent | #L103300–#L103323 | [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]] | P-02 |
| §35.4 ROM Limitations | #L103324–#L103361 | [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]] | P-04 |

> 表中集合行（§33.3、§34.6、§34.9 等）与子节行有重叠，仅为阅读方便；19 节最终每节均有至少一个落点页。§33.3.3.1 Enabling the MHD Model 的入口与 Enable MHD 勾选并入 MHD 建模流程页，不单独建页；§33.3.3.4 的壁面类型与材料口径落在 MHD 边界页。

## 四、新页清单（按章分组）

### MHD（16 页）

1. [[FluentMHD模型-导电流体定义兼容范围与求解域]] — P-01；§33.1。
2. [[FluentMHD实现-UDF钩子与方程变量分工速查]] — P-04；§33.2。
3. [[FluentMHD边界-壁面类型与材料可设置项速查]] — P-04；§33.2.1、§33.3.3.4。
4. [[FluentMHD模块加载-有效case前提与绝对路径重载]] — P-01；§33.3.1–§33.3.2。
5. [[FluentMHD方法-磁感应与电势法的UDS标量速查]] — P-04；§33.3.3.2。
6. [[FluentMHD外磁场施加-B0的Patch与Import选项速查]] — P-04；§33.3.3.3。
7. [[FluentMHD求解控制-方程开关源项与比例因子速查]] — P-04；§33.3.3.5。
8. [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]] — P-01；§33.3.4.1。
9. [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]] — P-01；§33.3.4.2。
10. [[FluentMHD后处理-向量场名称单位与UDM导出速查]] — P-04；§33.3.4.3。
11. [[FluentMHD模型限制-足够导电常数物性与低频交流前提]] — P-01；§33.3.5。
12. [[FluentMHD建模流程-从加载模块到后处理]] — P-02；§33.4（全流程枢纽，入链 14）。
13. [[FluentMHD外加磁场-正弦与方波磁场定义式]] — P-01；§33.5；公式 3 对。
14. [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]] — P-04；§33.6。
15. [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]] — P-01；§33.6；公式 4 对。
16. [[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]] — P-04；§33.3 整节（t55 增补；整节单条 sources 主去向）。

### Continuous Fibers（13 页）

17. [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] — P-04；§34.1–§34.2。
18. [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] — P-02；§34.3。
19. [[Fluent纤维模型-熔融纺干法纺及物理选项选型]] — P-05；§34.4.1–§34.4.5。
20. [[Fluent纤维传递系数-可选关联式与常数单位速查]] — P-04；§34.4.6。
21. [[Fluent纤维材料-单一fluid口径与物性字段速查]] — P-04；§34.5。
22. [[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]] — P-04；§34.6.2、§34.6.5–§34.6.7。
23. [[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]] — P-04；§34.6.3。
24. [[Fluent纤维注射属性-定义流程与单孔口径]] — P-02；§34.6.1、§34.6.4（Fiber 页面的枢纽，入链 12）。
25. [[Fluent纤维网格-四种GridType参数与加密方向速查]] — P-04；§34.6.8。
26. [[Fluent纤维UDF-模板定制编译与属性启用流程]] — P-02；§34.7。
27. [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]] — P-04；§34.8。
28. [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]] — P-04；§34.9.1–§34.9.3。
29. [[Fluent纤维并行-纤维迭代全在host进程执行]] — P-01；§34.9.4。

### ROM（4 页）

30. [[FluentROM定义-启用插件到选择变量区域流程]] — P-02；§35.1。
31. [[FluentROM评估-从WorkBench导入到Fluent评估流程]] — P-02；§35.2。
32. [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]] — P-02；§35.3。
33. [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]] — P-04；§35.4。

## 五、查重与边界处理

- 与既有页面查重：MHD 与 Continuous Fibers 为新增主题；ROM 方向复用已有页面 [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]、[[Fluent自定义场函数-创建步骤与管理操作]]、[[Fluent参数化研究-更新流程与数据初始化]]；未发现与这 33 个页同 question/同结论的既有页。
- 界面截图：按规则不引用（ROM、纤维定义/后处理、MHD 截图均未嵌入）；原书示意图只转述其几何/结构口径（如纤维 line/matrix 布置、三种网格加密方向）。
- 纯界面按钮清单中承载独立口径的页面（如 FiberInjections 按钮空选默认范围、求解控制默认值）按 P-04 保留；纯过场性说明并入主线页（§33.3.3.1、§34.6.5–7 等）。
- 页面入链：t20 时 32 页全部 ≥2 个入链（MHD 建模流程 14、纤维注射属性 12；最低 2）；t55 新增的 §33.3 总览页由 [[FluentMHD建模流程-从加载模块到后处理]] 与 [[FluentMHD模块加载-有效case前提与绝对路径重载]] 入链；`related` 均 ≥2 且含书级来源页；全库无死链（书级来源页除外，待总管建）。
- 未写页型提案文件；未修改其他批次页面。B08 返工追加通知（t42）未在本批处理，本批只完成 t20/B24。

## 六、校验与修复记录

### 自检脚本（frontmatter / 链接 / 公式 / 入链）

最终一轮自检结果：**32/32 通过，0 个问题**（以下为 t20 初版口径；t55 修订与 33 页复验见文末）。检查项与结果：

| 检查项 | 结果 |
|:---|:---|
| frontmatter 字段顺序（type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated） | 32/32 通过 |
| type 值 | 32 页均为 `concept` |
| question 以 ？ 结尾且全库唯一 | 通过，无重复 |
| description ≤200 字 | 通过（最长 200） |
| 单页 ≤300 行 | 通过（最长 79 行） |
| related ≥2、无自链 | 通过 |
| 正文/related 死链 | 0 |
| 三列表公式成对、每节页内从 1 连号 | 2 页共 7 对，通过 |
| 入链 ≥2（全库反向统计） | 32/32 通过 |

### 修复过的问题

1. **description 超 200**：初稿有 8 页 description 为 201–298 字（ROM 定义/评估/限制，纤维 UDF、传递系数、后处理、注射操作、网格）；逐页压缩至 ≤200（ROM 定义 163、结果导出 200、评估 200、限制 191；纤维页均 ≤199）。`FluentROM评估...` 首次压缩后仍 205→213→最终 200；`Fluent纤维注射操作...` 201→199。
2. **公式表夹带已删公式的说明**：MHD 外加磁场页删去自造的 (33.5-4) 行后，解释段仍留一条“式（33.5-4）”说明，已删除；导入磁场页正文把“式33.1”改为“式（33.5-1）”，与页内编号一致。
3. **死链**：`FluentMHD模型限制...` 的 related 与相关区引用了不存在的旧名 `FluentMHD后续-磁场定义与复矢量导入公式`，改为真实存在的 `FluentMHD导入磁场-复矢量表示与AC幅相换算公式` 后死链为 0。
4. **sources 覆盖不足**：`Fluent纤维注射属性...` 补第二来源块 §34.6.4 #L102544–#L102600；`Fluent纤维注射类型...` 补第二来源块 §34.6.5–§34.6.7 #L102602–#L102634。
5. **sources.lines 格式**：`FluentMHD边界...` 的 §33.2.1 来源原写单行 `#L101496`，官方 judged 检查判 BAD；改为 `#L101496-#L101496` 后通过。

### 官方覆盖率门（--judged）

命令：

```powershell
$env:PYTHONIOENCODING='utf-8'
python D:\Shervon_KnowledgeBase\90-tool\scripts\coverage.py -Book "Ansys Fluent User's Guide_Ansys_2024 R2_2024" --judged
```

最终输出：

```text
exit=0
book=Ansys Fluent User's Guide_Ansys_2024 R2_2024 sections=492 covered=492 uncovered=0
judged: rows=73 judged_sections=492 unjudged=0 bad=0
```

说明：修复 `FluentMHD边界...` 的 sources.lines 前，该命令报 `bad=1`，唯一 BAD 就是本页；修复后 `bad=0`。

### 未做的检查

- 未运行 `90-tool/scripts/wiki-lint.ps1`（本批只做了自检脚本与 coverage --judged；若总管另有全库 lint 以总管结果为准）。
- 未做 git 提交/推送（按规则留给总管）。

## 七、OCR / 待核对清单（供总管汇总）

1. **§33.5 公式排版**：`FluentMHD外加磁场-正弦与方波磁场定义式`（#L101976-#L101984）——抽取文本式（33.1）有缺字、式（33.2）等号左侧印作 `B_0`（平均线上划线疑丢失）；页面按正文对 B0、平均 B0、A0 的说明整理为 33.5-1～33.5-3，应用前对照原书 PDF。
2. **§33.6 点索引式（33.3）**：`FluentMHD磁场数据文件...`（#L101998）——索引表达式 OCR 错乱，未作为公式收录；仅保留“按升序、逐点、每点 6 分量”的结构；式（33.3）请核对原书。
3. **§33.2.1 DEFINE_PROFILE 宏**：`FluentMHD实现...`（#L101496）——OCR 断字作 `DEFINE_PRO-FILE`，按 `DEFINE_PROFILE` 理解；原书未给各 `mhd_bc_...` 完整后缀，不补猜。
4. **§33.3.3.2 电势标量名**：`FluentMHD方法...`（#L101656、#L101672）——抽取文本标量名/符号缺印，以 Table 33.1 的名称 `Phi` 与单位 Volt 为准。
5. **§33.3.4.3 Table 33.2 向量场名/单位**：`FluentMHD后处理...`（#L101822-#L101828）——`Induced- -Field`、`External- -Field` 缺 B 符号，按命名规则补为 Induced-B-Field、External-B-Field；`Current-Density`、`Lorentz-Force` 单位栏为空，未自行补单位。
6. **§34.7.3.2 Windows 编译命令**：`Fluent纤维UDF...`（#L102798-#L102830）——摘录 OCR 缺失命令文本；页面保留步骤与 FLUENT_INC/FLUENT_ADDONS 设置，具体编译命令待核对原书。
7. **§34.5.2 粘度梯度参数名**：`Fluent纤维材料...`（#L102324-#L102332）——Melt Spun 与 Dry Spun 提到“使粘度为速度梯度函数需把某参数设为不等于 1”，该参数名 OCR 不清，页面未补名。

其他非阻塞备注：`Fluent纤维注射类型...` 图34.5/34.6 为结构示意，只转述等距线/等距多行的几何口径，未嵌图；`Fluent纤维模块加载...` 不引用对话框截图，数值与菜单名按正文转录。

## 八、边界与遗留

- 本批 19 节全部完成；未建、并入、待决均为 0。
- 页面内所有待核对均属上述 OCR/排印问题，不影响已落页结论的可用性；但第 1、2 项公式在用于数值计算前建议按原书 PDF 复核。
- 无页面型提案；无改动其他批次页面；无改动书级 sources 页。台账 judged 覆盖由现有 sources 页承担，最终结果见上（bad=0）。

## 九、t55 集成订正与复验（2026-12-31）

- 背景：t55 由 builder-02 执行（attempt_id `4386f55e-1f3e-4da0-beac-0c44ed12c323`）。本报告为 B24 的唯一台账；B28 §41.2/§41.3/§41.4/§41.9 的整节补强与 B24 一并记入 `B24b-B28b-report.md`。B08 §5.5 见 `B08b-report.md`，B28 §42.3/§42.4 见 `B28b-report.md`，均不在此改其报告。
- §33.3 主去向：新建 P-04 导航速查页 [[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]]，`type: concept`，`sources.section: §33.3 Using the Ansys Fluent MHD Module`，`sources.lines: "#L101520-#L101849"`，单条整节覆盖。页内按“加载模块 → MHD Model 配置 → 初始化 → 迭代 → 标准后处理”组织，并为各子节指向对应细分页。原“见下 10 页”的不可解析写法已替换为该校验可解析的主去向页。
- §34.1/§34.2 拆行：原主台账合并的 `§34.1–§34.2 Installing / Loading (#L102068–#L102123)` 已按规范节起始拆为 `§34.1 Installing the Continuum Fiber Model #L102068–#L102071` 与 `§34.2 Loading the Continuum Fiber Model #L102072–#L102123` 两行，两行主去向同为 [[Fluent纤维模块加载-有效case前提交互应答与重载速查]]（其 sources 仍完整覆盖两节）。B24 19 节逐节对应 19 条主去向，均有一页的单条 sources 范围覆盖规范节起止。
- 顺带入链（不改既有正文）：为 MHD 既有页补 `related` 指向总览页，实际写入 2 页：`FluentMHD建模流程-从加载模块到后处理.md`、`FluentMHD模块加载-有效case前提与绝对路径重载.md`。
- sources 规范范围对齐（不改正文）：将 17 个既有主去向页的 `sources` 对齐为规范节完整起止（单条整节覆盖），全部 `type: concept`、正文未改：`FluentMHD模型-导电流体定义兼容范围与求解域.md`（§33.1 `#L101462-#L101467`）、`FluentMHD实现-UDF钩子与方程变量分工速查.md`（§33.2 `#L101468-#L101519`）、`FluentMHD建模流程-从加载模块到后处理.md`（§33.4 `#L101850-#L101971`）、`FluentMHD外加磁场-正弦与方波磁场定义式.md`（§33.5 `#L101972-#L101985`）、`FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查.md`（§33.6 `#L101986-#L102025`）、`Fluent纤维模块加载-有效case前提交互应答与重载速查.md`（单条 §34.1–§34.2 `#L102068-#L102123`，覆盖拆开的 §34.1 与 §34.2）、`Fluent纤维模型设置-UDM挂钩与源项UDF流程.md`（§34.3 `#L102124-#L102181`）、`Fluent纤维模型-熔融纺干法纺及物理选项选型.md`（§34.4 `#L102182-#L102247`）、`Fluent纤维材料-单一fluid口径与物性字段速查.md`（§34.5 `#L102248-#L102337`）、`Fluent纤维注射属性-定义流程与单孔口径.md`（§34.6 `#L102338-#L102683`）、`Fluent纤维UDF-模板定制编译与属性启用流程.md`（§34.7 `#L102684-#L102843`）、`Fluent纤维求解控制-方程开关收敛与更新频率参数速查.md`（§34.8 `#L102844-#L102907`）、`Fluent纤维后处理-位置显示交换项与XY绘图变量速查.md`（§34.9 `#L102908-#L103123`）、`FluentROM定义-启用插件到选择变量区域流程.md`（§35.1 `#L103138-#L103213`）、`FluentROM评估-从WorkBench导入到Fluent评估流程.md`（§35.2 `#L103214-#L103299`）、`FluentROM结果导出-通过WriteProfile写ROM的cellfunctions.md`（§35.3 `#L103300-#L103323`）、`FluentROM限制-模型前提几何更新与报告定义禁用清单速查.md`（§35.4 `#L103324-#L103361`）。另 `FluentMHD模块加载-有效case前提与绝对路径重载.md` 只补 related，来源范围未改。
- 复验（本次新建/改写页）：33 页口径通过独立脚本校验。全部 t55 改动合计 5 新 +27 既有 =32 页，`type: concept`、frontmatter 12 键顺序、title=页名、question 全角且全库唯一、description≤200、正文≤300 行、related≥2、无自链、related/正文 wikilinks 有效（书页 `Ansys Fluent User's Guide` 尚未建，按预期跳过）、sources 非空，`errors=0`。B24 子集（1 新 +18 既有 =19 页）全通过；新页入链：MHD 总览页 2 条（建模流程、模块加载）。
- 统计修正：本批交付 33 页（P-01 8、P-02 7、P-04 17、P-05 1）；33 页 `type: concept`。t20 原页正文与公式未变（仅补 related 入链），原 32 页初验记录保留作历史审计。
