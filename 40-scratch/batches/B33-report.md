# B33 细读建页报告（B 口径返工版）

- 批次：B33（`40-scratch/batches/B33.json`，2 节，L158375–L169643）
- 原文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`（共 171005 行）
- 阅读方式：按清单 start/end 逐节读完；§52.1 共 1306 行、§52.2 共 9963 行，合计 11269 行。节内界面截图与控件罗列只作理解背景，不嵌入页面。
- 返工依据：用户 2026-12-31 对“B”的粒度裁决及 `90-tool/rules-page.md` v0.8（§2.4–§2.6、§3.2–§3.5、§6）。P-01 只收一个单点断言；流程→P-02、诊断→P-03、查表/键值集合→P-04、多候选项按多准则选型→P-05。每页只保留一个可独立引用的单点或一个结构。
- 返工结论：原 15 页（均 P-01、多结论聚合）→ 返工后 **20 页**：**P-04 11 页、P-01 9 页**；新建 5 页、更名替换 2 页（旧文件名删除、旧题名挂 aliases）、同文件改型/收窄 10 页、复核保留 3 页。原 15 页内容均保留或拆分到对应新页，未丢内容；未修改其他批次页面与 rules-page。

## 1. 旧页 → 新页映射（15 旧页 → 20 新页）

| 旧页（旧型） | 处理方式 | 新页（新型）与说明 |
|:---|:---|:---|
| `Fluent写Case与Data文件-扩展名与压缩规则`（P-01） | 同文件改型 | [[Fluent写Case与Data文件-扩展名与压缩规则]]（**P-04**）：只保留写 Case/Data 的扩展名自动补全与 `.gz`/`.Z` 压缩前提，按 Write/Case、Write/Data 为键查表。 |
| `FluentFSI映射HTC-三种温度口径`（P-01） | 同文件改型 | [[FluentFSI映射HTC-三种温度口径]]（**P-04**）：改为按 `HTC Type` 的 ref-temp、cell-temp、wall-func-htc 三键查温度/定义口径的键值表。 |
| `Fluent云图与矢量图-范围显示规则`（P-01） | 同文件改型 | [[Fluent云图与矢量图-范围显示规则]]（**P-04**）：按 Contours、Turbo 2D、Turbo Averaged、Vectors 各控件（Global Range、Auto Range、Clip to Range）为键查默认与显示行为；保留 Clip 仅在 Auto Range=off 对矢量适用的边界。 |
| `Fluent收敛条件-All与Any判定口径`（P-01） | 同文件改型 | [[Fluent收敛条件-All与Any判定口径]]（**P-04**）：按 All Conditions are Met / Any Condition is Met 两键查判定逻辑及均含 Residual Monitors 判据的口径。 |
| `Fluent报告定义-汇总与滑动平均口径`（P-01，旧文件名已删除） | 更名替换 + 拆为 3 页 | 主承接页（旧题名 alias 挂此）：[[Fluent报告定义-多区域与表面默认合并口径]]（**P-01**）：只收“8 类报告定义 Per Zone/Per Surface 默认关、所选项合并为一个值”；另拆出新建页 [[Fluent报告定义-Average Over滑动平均口径]]（**P-01**：默认 1 不平均，>1 为最近 N 次滑动平均且样本不足用已有值）与 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]（**P-01**：仅 Average Over>1 出现/可用，保留全部瞬时值并使报告图启用 Plot Instantaneous Values）。 |
| `Fluent海绵层-推荐参数取值`（P-01） | 同文件改型 | [[Fluent海绵层-推荐参数取值]]（**P-04**）：改为按 Far-Field Density、Ramping Distance、Total Thickness 三键查推荐取值及适用前提。 |
| `Fluent二次曲面-单位与方程`（P-01，旧文件名已删除） | 更名替换 + 拆为 2 页 | 主承接页（旧题名 alias 挂此）：[[Fluent二次曲面-Type对应方程与系数写法速查]]（**P-04**）：按 Type=Line/Plane、Circle/Sphere、Quadric 查方程/系数写法与 Update 行为（公式表见页内 52.2-1、52.2-2）；新建页 [[Fluent二次曲面-输入必须使用SI单位]]（**P-01**：Quadric Surface 输入必须用 SI 单位）。 |
| `FluentUDM-legacy数据后处理输出条件`（P-01） | 复核保留 | [[FluentUDM-legacy数据后处理输出条件]]（**P-01**，正文未改）：已是单点断言（legacy `.dat` 后处理 UDM 须在 Data File Quantities 选中或改用 `.cdat`）。 |
| `Fluent网格Morpher-变形参数单位口径`（P-01） | 同文件收窄 | [[Fluent网格Morpher-变形参数单位口径]]（**P-01**）：只留 translations/radial motions 用米、rotations 用度且不受 case 单位制影响；质量与保存内容移至新建页 [[Fluent网格Morpher-质量门控与中间保存默认值速查]]（**P-04**：Minimum Orthogonal Quality、Save Every、Maximum Number Retained 三键默认/判据/可用条件）。 |
| `Fluent动态负载平衡-默认权重与触发间隔`（P-01） | 同文件改型 | [[Fluent动态负载平衡-默认权重与触发间隔]]（**P-04**）：按 Across Zones、Pre-Test、Faces per Cell、Solid Zones、VOF、DPM、Balance Interval、Reporting Verbosity 八键查默认值/生效条件。 |
| `FluentDPM-Madabhushi破碎推荐常数`（P-01） | 同文件改型 + 拆出 1 页 | [[FluentDPM-Madabhushi破碎推荐常数]]（**P-04**）：只留 B0=2.44、B1=10、C0=3.44 推荐值及 Jet Diameter、Ligament Factor、Column Drag Cd 无推荐值说明；新建页 [[FluentDPM-Madabhushi破碎-适用注入类型限制]]（**P-01**：仅 single、group、cone 可用，solid cone 推荐）。 |
| `Fluent网格界面Static选项-兼容限制`（P-01） | 复核保留 | [[Fluent网格界面Static选项-兼容限制]]（**P-01**，正文未改）：已是单点断言（Static 结果正确的条件与不兼容项）。 |
| `Fluent通量报告-压力功与黏性功适用条件`（P-01） | 同文件改型 | [[Fluent通量报告-压力功与黏性功适用条件]]（**P-04**）：按 Pressure Work Rate、Viscous Work Rate 两键查物理口径、启用条件与读入已有结果后行为；并链接 B32 的 P-01 黏性功副作用页与 Flux Reports P-04 总表。 |
| `FluentUDS对流项选项-全局适用规则`（P-01） | 同文件改型 | [[FluentUDS对流项选项-全局适用规则]]（**P-04**）：按 Flux Function=none、mass flow rate、user-defined flux function 查方程中对流项含义、全局作用范围与必须自定义通量的判定。 |
| `FluentDPM随机轨道追踪-CL默认与RSM推荐值`（P-01） | 复核保留 | [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]（**P-01**，正文未改）：已是单点断言（C_L 默认 0.15，RSM 推荐 0.3）。 |

汇总：**新建 5 页**（Average Over 滑动平均、RetainInstantaneousValues、二次曲面 SI 单位、Morpher 质量门控与中间保存、Madabhushi 适用注入类型）；**更名替换 2 页**（旧报告定义汇总页 → 多区域/表面默认合并页；旧二次曲面单位与方程页 → Type 方程写法速查页）；**同文件改型/收窄 10 页**；**复核保留 3 页**（旧 8/12/15）。旧文件名 `Fluent报告定义-汇总与滑动平均口径.md`、`Fluent二次曲面-单位与方程.md` 已删除，其题名已写入对应新页 `aliases`，旧 wikilink 可解析。

## 2. 页型分布与 B 口径自审

| 页型 | 页数 | 页面 | 结构核对 |
|:---|:---:|:---|:---|
| **P-04 查表/键值集合页** | **11** | [[Fluent写Case与Data文件-扩展名与压缩规则]]、[[FluentFSI映射HTC-三种温度口径]]、[[Fluent云图与矢量图-范围显示规则]]、[[Fluent收敛条件-All与Any判定口径]]、[[Fluent海绵层-推荐参数取值]]、[[Fluent二次曲面-Type对应方程与系数写法速查]]、[[Fluent网格Morpher-质量门控与中间保存默认值速查]]、[[Fluent动态负载平衡-默认权重与触发间隔]]、[[FluentDPM-Madabhushi破碎推荐常数]]、[[Fluent通量报告-压力功与黏性功适用条件]]、[[FluentUDS对流项选项-全局适用规则]] | 11/11 具 `## 查询对象与口径`、`## 键值表`、`## 未定项与边界`；按控件名/选项名/报告项名/常数名等键组织，可独立查找。 |
| **P-01 单点断言页** | **9** | [[Fluent报告定义-多区域与表面默认合并口径]]、[[Fluent报告定义-Average Over滑动平均口径]]、[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]、[[Fluent二次曲面-输入必须使用SI单位]]、[[FluentUDM-legacy数据后处理输出条件]]、[[Fluent网格Morpher-变形参数单位口径]]、[[FluentDPM-Madabhushi破碎-适用注入类型限制]]、[[Fluent网格界面Static选项-兼容限制]]、[[FluentDPM随机轨道追踪-CL默认与RSM推荐值]] | 6 个新建/改写 P-01 均有 `## 单点断言` 且只断言一个独立结论；3 个复核保留页维持原单点结构。 |
| **P-02 步骤流程页** | 0 | — | 本批无“按固定顺序执行、后步依赖前步”的独立可复用流程；原多结论聚合已拆为单点/查表。 |
| **P-03 诊断分支页** | 0 | — | 本批无“症状→原因分支→处置”的原始内容。 |
| **P-05 多候选项多准则选型页** | 0 | — | 本批无按多准则在多个候选项中选型的原文；报告项/控件对照属查表，不升格为选型。 |

- **自审判定**：20 页均为单一结构——11 页 P-04 为一个“键→值/条件”查表结构；9 页 P-01 为一个单点断言。未再出现“旧页同时给默认值 + 推荐值 + 副作用”式多结论聚合。
- **页型提案**：0 项。P-04 与 P-01 现有骨架足以承载本批查表与单点内容，未提出新页型、未修改 rules-page。
- **跨页互链**：拆分族内部已双向链接（报告定义三页互链；二次曲面 Type↔SI 单位；Morpher 单位↔质量门控；Madabhushi 常数↔注入类型；通量报告页↔B32 的 Flux Reports P-04 与黏性功 P-01 页）。所有 20 页 `related` 均 ≥2 且含真实页面链接。

## 3. 逐节台账（五列；每行只填一个主去向页）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| 52.1 File Ribbon Tab | L158375-L159680 | 建页 | File 功能区参考（1306 行）：Read/Write Case、Data、Mesh、Settings、Profile 等读写入口与格式；Write Case 追加 `.cas.h5`（已以后缀结尾除外）、Write Data 追加 `.dat.h5`，`.gz`/`.Z` 压缩以请求 legacy 格式读写为前提；Surface FSI Mapping 的 HTC Type 有 ref-temp/cell-temp/wall-func-htc 三口径；其余为 Export/Import 格式、Batch Options、Idle Timeout 及控件罗列。有效内容拆为 2 页（本批全部 20 页清单见第 4 节）；Batch Options 与既有批处理页重复，不另建。 | [[Fluent写Case与Data文件-扩展名与压缩规则]] |
| 52.2 Dialog Boxes Available from the Ribbon | L159681-L169643 | 建页 | Ribbon 各对话框参考（138 个二级条目，9963 行）：云图/Turbo 云图/矢量图 Global Range、Auto Range、Clip 口径；收敛条件 All/Any；Drag/Force/Lift/Moment/Flux/Surface/Volume/DPM/UDM/Expression/Face Count 等报告定义的 Per Zone/Per Surface 合并、Average Over 滑动平均与 Retain Instantaneous Values；Sponge Layer 三项推荐值；Quadric Surface 的 SI 单位与各 Type 方程；UDM legacy `.dat` 后处理输出条件；Mesh Morpher 变形参数单位与质量门控/中间保存；Dynamic Load Balancing 默认权重、触发间隔与报告详细度；Madabhushi 推荐常数与适用注入类型、DPM 随机轨道追踪 C_L；Mesh Interfaces Static 兼容限制；Flux Report 的 Pressure/Viscous Work Rate 口径与条件；UDS Flux Function 全局适用规则。有效内容拆为 18 页（见第 4 节）；其余控件罗列/重定向不单独建页，Residual Monitors 与既有残差页重复不另建。 | [[Fluent报告定义-多区域与表面默认合并口径]] |

主去向覆盖核对：§52.1 主去向页 sources 含 `#L158375-#L159680`（整节）；§52.2 主去向页 sources 含 `#L159681-#L169643`（整节）。逐节判定均为“建页”，无“未建”行。

## 4. 返工后 20 页清单（页名、页型、处理、内容要点）

| 页名 | 页型 | 处理 | 内容要点（来源） |
|:---|:---:|:---|:---|
| [[Fluent写Case与Data文件-扩展名与压缩规则]] | P-04 | 同文件改型 | 按 Write/Case、Write/Data 查扩展名自动补全；`.gz`/`.Z` 压缩需已请求 legacy 格式读写（§52.1.14–§52.1.15）。 |
| [[FluentFSI映射HTC-三种温度口径]] | P-04 | 同文件改型 | 按 HTC Type 三键查传热系数温度口径：ref-temp/cell-temp/wall-func-htc（§52.1.60.1）。 |
| [[Fluent云图与矢量图-范围显示规则]] | P-04 | 同文件改型 | Contours、Turbo 2D、Turbo Averaged、Vectors 各 Global Range/Auto Range/Clip to Range 的默认与超界显示；矢量 Clip 仅 Auto Range=off（§52.2.17、§52.2.122、§52.2.123、§52.2.134）。 |
| [[Fluent收敛条件-All与Any判定口径]] | P-04 | 同文件改型 | All Conditions are Met / Any Condition is Met 的判定逻辑，两者均包括 Residual Monitors 判据（§52.2.18）。 |
| [[Fluent报告定义-多区域与表面默认合并口径]] | P-01 | 更名替换+拆分 | 8 类报告定义 Per Zone/Per Surface 默认关，所选项合并为一个值；逐类给行号（§52.2）。 |
| [[Fluent报告定义-Average Over滑动平均口径]] | P-01 | 新建 | Average Over 默认 1 不平均；>1 为最近 N 次迭代/时间步滑动平均，样本不足 N 取已有样本均值（§52.2 11 类报告）。 |
| [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]] | P-01 | 新建 | 仅 Average Over>1 时出现/可用；启用后写全部瞬时值/新报告图启用 Plot Instantaneous Values；并给 11 条报告定义分别的限定（§52.2）。 |
| [[Fluent海绵层-推荐参数取值]] | P-04 | 同文件改型 | 按 Far-Field Density、Ramping Distance、Total Thickness 三键查推荐取值（平均密度；总厚度 80–100%；≥两倍压力波波长）（§52.2.112）。 |
| [[Fluent二次曲面-Type对应方程与系数写法速查]] | P-04 | 更名替换+拆分 | 按 Type 查 Line/Plane、Circle/Sphere 方程（符号式+文字式成对公式表，编号 52.2-1、52.2-2）、Quadric 系数输入与 Update 行为；通用 Quadric 方程 OCR 缺项不重建（§52.2.95 #L166636-#L166712）。 |
| [[Fluent二次曲面-输入必须使用SI单位]] | P-01 | 新建 | Quadric Surface 二次曲面函数输入必须使用 SI 单位，不随 case 单位制切换（§52.2.95 #L166640）。 |
| [[FluentUDM-legacy数据后处理输出条件]] | P-01 | 复核保留 | legacy `.dat` 后处理 UDM 须在 Data File Quantities 选中 UDM 量，或导出 `.cdat` 确保全部 UDM 可后处理（§52.2.131）。 |
| [[Fluent网格Morpher-变形参数单位口径]] | P-01 | 同文件收窄 | 只收 translations/radial motions 用米、rotations 用度，不受 case 单位制影响（§52.2.77 #L164830）；质量/保存移至下页。 |
| [[Fluent网格Morpher-质量门控与中间保存默认值速查]] | P-04 | 新建 | 按 Minimum Orthogonal Quality、Save Every、Maximum Number Retained 三键查取值/默认/行为：质量 0–1、0 最差，Reject Poor Quality Meshes 低于阈值不求解并进入下一设计；Save Every 默认 0；超上限覆盖最早中间文件集；并给 Optimizer=none/workbench 可用条件（§52.2.77 #L164890-#L164916）。 |
| [[Fluent动态负载平衡-默认权重与触发间隔]] | P-04 | 同文件改型 | 按 Across Zones、Pre-Test、Faces per Cell、Solid Zones、VOF、DPM、Balance Interval、Reporting Verbosity 八键查默认值/生效条件（§52.2.90）。 |
| [[FluentDPM-Madabhushi破碎推荐常数]] | P-04 | 同文件改型 | 按常数名查推荐值：B0=2.44、B1=10、C0=3.44；Jet Diameter/Ligament Factor/Column Drag Cd 无推荐数值（§52.2.110）。 |
| [[FluentDPM-Madabhushi破碎-适用注入类型限制]] | P-01 | 新建 | Madabhushi 仅可用于 single、group、cone 注入，推荐 solid cone（§52.2.110 #L167872）。 |
| [[Fluent网格界面Static选项-兼容限制]] | P-01 | 复核保留 | Static 结果正确的条件（界面两侧区域在界面上不发生相对运动或变形）与不兼容项（Periodic Boundary Condition、Periodic Repeats、Mapped）（§52.2.20）。 |
| [[Fluent通量报告-压力功与黏性功适用条件]] | P-04 | 同文件改型 | 按 Pressure Work Rate、Viscous Work Rate 两键查物理口径、启用条件、读入已有结果后行为；黏性功 P-01 单点链至 B32 页（§52.2.48）。 |
| [[FluentUDS对流项选项-全局适用规则]] | P-04 | 同文件改型 | 按 Flux Function=none、mass flow rate、user-defined flux function 查对流项含义与全局作用范围（§52.2.133）。 |
| [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]] | P-01 | 复核保留 | DPM 随机轨道追踪 C_L（Time Scale Constant）默认 0.15，使用 RSM 时推荐 0.3（§52.2.110）。 |

注：表中“处理”与第 1 节一致；“更名替换+拆分”的两个主承接页即旧页题名 alias 所在页，旧题名不再占独立文件名。公式仅二次曲面 Type 页含两组成对三列表格，其余页面无独立编号计算式。

## 5. 统计

- 读节：2 节（§52.1 L158375–L159680、§52.2 L159681–L169643，共 11269 行，全部读完）。
- 返工前：15 页（均 P-01）。返工后：**20 页 = P-04 11 + P-01 9**。
- 文件动作：新建 5 页；更名替换 2 页（同时删除 2 个旧文件名）；同文件改型/收窄 10 页；复核保留 3 页。共写入/替换 17 个页面文件，保留 3 页未改，删除 2 个旧文件。
- 页型提案：0 项。P-02/P-03/P-05：0 页（本批无该类原文结构）。
- 逐节台账：2 行，均“建页”；每行唯一主去向页，其 sources 含整节行范围。

## 6. 校验结果（本机 pwsh + Python 只读检查；`ERRORS: 0`）

**未运行** `wiki-lint`、`wiki-index`、`kb-search` 与任何 git 命令；未写 `30-wiki/_lint.md`。以下为只读脚本实测：

1. **文件存在/清理**：20 个最终页面文件全部存在；旧 `Fluent报告定义-汇总与滑动平均口径.md`、`Fluent二次曲面-单位与方程.md` 已删除（`exists=False`）；两个旧题名均能经新页 `aliases` 解析。
2. **行数**（阈值 ≤300）：50–105 行，逐页 `56/53/92/54/86/105/105/53/87/50/57/57/56/66/59/52/58/59/56/54`，20/20 通过。
3. **description 长度**（阈值 ≤200 字）：逐页 `117/145/165/139/164/173/177/154/167/94/128/142/197/198/199/115/129/192/173/120`，最大 199，20/20 通过（返工初稿曾有两页超限，已压缩至 197 后复测）。
4. **question**：20/20 以中文“？”结尾；与全 `30-wiki/pages` + `30-wiki/sources` 去重无重复；B33 内部重复组 0。
5. **frontmatter**：20/20 字段顺序为 `type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated`；`type=concept`、`domain=计算流体力学`、`status=stable`、`confidence=high`、`updated=2026-12-31` 全部一致。
6. **related 与链接**：20/20 `related` ≥2（3–6 条）；B33 20 页正文与 `related` 的 `[[...]]` 全部解析到现有页面/源页或新页 `aliases`，B33 页面无死链；拆分族互相链接见第 2 节。
7. **sources**：所有条目 `book` 为 `Ansys Fluent User's Guide`、有 `section`；行段格式 `#L<start>-#L<end>` 且 `1 ≤ start ≤ end ≤ 171005`；20/20 至少含一个整节范围；§52.1 主去向页含 `#L158375-#L159680`、§52.2 主去向页含 `#L159681-#L169643`（均覆盖整节）。
8. **结构**：11/11 P-04 含 `## 查询对象与口径`、`## 键值表`、`## 未定项与边界`；6 个新建/改写 P-01 均含 `## 单点断言`，3 个保留页为原单点正文；二次曲面 Type 页含 2 组“符号式/文字式”成对公式表，编号 52.2-1、52.2-2。
9. **脚本输出合计**：`COUNTS: total 20 P-04 11 P-01 9 new/rewritten 17 retained 3`；`Question duplicates involving B33: []`；`B33 internal question duplicates: 0`；`old files removed: True`；`old titles resolve via alias: True True`；`ERRORS: 0`。

**入链为 0/1 的提示（非本任务硬性门槛，未记为错误）**：以全部 `30-wiki/pages` 现有页面统计入链，7 页外部入链 <2——`Fluent写Case与Data文件-扩展名与压缩规则`（0）、`Fluent海绵层-推荐参数取值`（0）、`Fluent动态负载平衡-默认权重与触发间隔`（0）、`Fluent网格界面Static选项-兼容限制`（0）、`Fluent二次曲面-输入必须使用SI单位`（1）、`Fluent网格Morpher-质量门控与中间保存默认值速查`（1）、`FluentDPM-Madabhushi破碎-适用注入类型限制`（1）。本批 `related≥2` 与拆分族互链均已满足；未为凑入链修改其他批次页面。若集成门要求全库入链≥2，请总管统一裁决补链来源。

## 7. 待决问题与遗留（供总管集成）

1. **§52.2.95 通用 Quadric 方程 OCR 缺项**：`#L166690` 处方程主体残句、缺变量名；[[Fluent二次曲面-Type对应方程与系数写法速查]] 只列系数输入项与 Update 行为，标注“不重建”，未杜撰通用方程；待原文 PDF 核对。
2. **报告绘图单位与 Face Count 适配性**：§52.2.46 `#L162920` 提示报告绘图所用单位对显示面数报表可能不一定合适，原文未展开具体单位与处理方式；未外推，待原文核对或保持边界备注。
3. **Average Over 符号丢失**：§52.2 多条报告定义的 Average Over 说明中，最近迭代/时间步数对应符号在 MD 中缺失（如 `#L161722`、`#L161936`、`#L168212`）；页面按“默认 1 不平均；最近 N 次；样本不足取已有值”的文字口径撰写并注明不补符号，原公式符号待原 PDF 核对。
4. **跨批重叠：Flux Reports / Viscous Work Rate（B32 vs B33）**：B32 已建 P-04 [[FluentFluxReports-报告项启用条件速查]] 与 P-01 [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]；B33 旧“通量报告”页改型为 P-04 [[Fluent通量报告-压力功与黏性功适用条件]]（按 §52.2.48 逐报告项给物理口径/启用条件/读入后行为）。已双向互链、B33 页注明黏性功副作用 P-01 由 B32 承载；两批 P-04 主题相交（报告项启用条件）仍在，是否合并/保留请总管集成裁量；未修改 B32 页面。
5. **与既有页重复的两个小节**：§52.1.63 Batch Options（Confirm File Overwrite、Hide Questions、Exit on Error 与退出码等）与既有 [[Fluent批处理运行与ExitOnError]] 重复；§52.2.103 Residual Monitors 与既有 [[Fluent残差定义与收敛判据]] 重复。两节按分工不另建重复页、不改旧页；精确行号如需补入请总管合并。
6. **界面截图未嵌入**：两节配图以对话框/功能区截图为主，本批页面结论均由文字正文重建、未引用界面截图；若集成时发现服务结论的曲线/结构图应引，请按 figures 索引复核。
7. **入链提示（见第 6 节）**：7 页入链 0/1，非返工任务门槛，留总管集成时统一决定补链。

## 8. 实际写入/修改/删除路径

新建 5 页（均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`）：

- `Fluent报告定义-Average Over滑动平均口径.md`
- `Fluent报告定义-RetainInstantaneousValues启用条件与作用.md`
- `Fluent二次曲面-输入必须使用SI单位.md`
- `Fluent网格Morpher-质量门控与中间保存默认值速查.md`
- `FluentDPM-Madabhushi破碎-适用注入类型限制.md`

更名替换 2 页（新建新文件名 2 个 + 删除旧文件名 2 个）：

- 新 `Fluent报告定义-多区域与表面默认合并口径.md`；删 `Fluent报告定义-汇总与滑动平均口径.md`
- 新 `Fluent二次曲面-Type对应方程与系数写法速查.md`；删 `Fluent二次曲面-单位与方程.md`

同文件改型/收窄 10 页：

- `Fluent写Case与Data文件-扩展名与压缩规则.md`
- `FluentFSI映射HTC-三种温度口径.md`
- `Fluent云图与矢量图-范围显示规则.md`
- `Fluent收敛条件-All与Any判定口径.md`
- `Fluent海绵层-推荐参数取值.md`
- `Fluent网格Morpher-变形参数单位口径.md`（P-01 收窄）
- `Fluent动态负载平衡-默认权重与触发间隔.md`
- `FluentDPM-Madabhushi破碎推荐常数.md`
- `Fluent通量报告-压力功与黏性功适用条件.md`
- `FluentUDS对流项选项-全局适用规则.md`

复核保留（未写入）3 页：

- `FluentUDM-legacy数据后处理输出条件.md`
- `Fluent网格界面Static选项-兼容限制.md`
- `FluentDPM随机轨道追踪-CL默认与RSM推荐值.md`

报告（覆盖）：

- `D:\Shervon_KnowledgeBase\40-scratch\batches\B33-report.md`

未修改其他批次页面、rules-page、20-md/10-source/90-tool/30-wiki/_lint.md；未运行 git/wiki-index/wiki-lint/kb-search。
