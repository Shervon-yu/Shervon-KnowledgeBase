---
type: source
title: Ansys Fluent User's Guide
question: Ansys Fluent 2024 R2 用户手册从求解器设置到多相流、燃烧与网格质量各讲了什么，492 个三级节分别建到哪些知识页？
description: Ans《Ansys Fluent User's Guide》（2024 R2）全书 62 章与 7 个附录 492 个三级节的逐节建页台账：每节给出原文行范围、建页或并入判定与去向页，§18.9 参考文献不建页；用于书级覆盖与查重。
aliases: [Ansys Fluent User's Guide, Fluent 用户手册, Fluent 2024 R2 用户手册]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: 全书
    lines: "#L1-#L171005"
related: ["[[Fluent空间离散格式的选择]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent湍流模型选择要点]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Fluent非预混燃烧设置步骤]]", "[[Fluent单参考系MRF设置]]", "[[Fluent网格质量评价指标]]", "[[Fluent模拟气液两相流的设置]]"]
supersedes: []
updated: 2026-12-31
---

# Ansys Fluent User's Guide

## 书目信息

| 项 | 内容 |
|:---|:---|
| 书名 | Ansys Fluent User's Guide |
| 著者 | Ansys（ANSYS, Inc.） |
| 版次 | 2024 R2（Release 2024 R2，July 2024） |
| 出版 | ANSYS, Inc., Southpointe 2600 Ansys Drive, Canonsburg, PA 15317 |
| 入库夹 | `Ansys Fluent User's Guide_Ansys_2024 R2_2024` |
| 正文 md | 171005 行，5758 个页锚点，1175 个公式，3253 张图 |
| 引用格式 | 《Ansys Fluent User's Guide》§节号（#L绝对行号） |

## 这本书的定位

Ansys Fluent 2024 R2 官方用户手册，覆盖 Part I 入门、Part II 网格模式与 Part III 求解模式：从启动、网格质量与读入网格，到物理模型（湍流、传热、燃烧、多相流、离散相、动网格、MHD、电池、纤维、ROM 等）、求解器设置、并行与后处理。全书偏界面操作步骤与选项参考。

## 覆盖概况

- 全书共 62 章与 7 个附录，492 个三级节（`###`）；逐节台账在下方完整列出，节号在 Part I/II/III 间有重复，按原文行范围定位。
- 判定口径：建页 = 该节细读后形成独立知识页（含拆分为多页）；并入 = 该节内容并入既有页并由单条整节 sources 覆盖；未建 = 按规则不建知识页并写明原因。
- 校验口径：每条去向页的第一条完整覆盖区间必须包住本节起止行（`coverage.py --judged --strict`）；每行只有一个主去向页，子页专述在对应知识页正文中展开。

## 逐节台账（492 节）

| 节 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---:|:---|:---|
| §1.1 The Ansys Product Improvement Program | #L7292-#L7473 | 建页 | 产品改进计划的数据范围、opt-in 与退出入口。 | [[Ansys产品改进计划的数据范围与退出]] |
| §1.2 Program Capabilities | #L7474-#L7615 | 建页 | 按模式、维度、网格、流动传热、组分燃烧、多相离散相、多孔集总、声学运动与扩展逐项查 solution 能力；许可与批处理子项另页展开。 | [[Fluent求解模式与分析能力范围]] |
| §1.3 Known Limitations in Ansys Fluent 2024 R2 | #L7616-#L8253 | 建页 | 已知限制按模型兼容、文件 IO/网格、后处理、图形驱动、MPI 并行、求解控制、UDF/表达式、Workbench 等主题拆页；模型兼容性主页覆盖整节。 | [[Fluent模型兼容性限制]] |
| §1.4 Supported Third-Party Software | #L8254-#L8293 | 建页 | 按软件/格式名查受支持版本，并查 LSF/SGE、GT-POWER/WAVE 与 Workbench 的平台边界。 | [[Fluent支持的第三方软件与耦合边界]] |
| §2.1 Steps in Solving Your CFD Problem | #L8304-#L8323 | 并入 | 六步 CFD 分析流程总纲与建模准备。 | [[Fluent CFD分析流程与规划检查表]] |
| §2.2 Planning Your CFD Analysis | #L8324-#L8509 | 建页 | 分析规划问题单与每步检查项：目标、几何网格、求解器模型、监控、保存与修正。 | [[Fluent CFD分析流程与规划检查表]] |
| §4.1 Starting Ansys Fluent | #L8584-#L9247 | 建页 | 启动命令行、许可等级、单双精度选择、模式切换、GUI/驱动与并行选项分主题拆页；启动选项主页覆盖整节。 | [[Fluent启动命令行关键选项与默认值]] |
| §4.2 Running Ansys Fluent in Batch Mode | #L9248-#L9367 | 建页 | 批处理运行步骤、journal 与 ExitOnError 行为、批处理退出码与默认值查表。 | [[Fluent批处理运行与ExitOnError]] |
| §4.3 Switching Between Meshing and Solution Modes | #L9368-#L9385 | 建页 | 网格与求解模式互相切换的步骤、方向性前提；切换限制与进程数约束拆为断言页。 | [[Fluent网格与求解模式切换流程]] |
| §4.4 Checkpointing an Ansys Fluent Simulation | #L9386-#L9429 | 建页 | 用 check-fluent/exit-fluent 做检查点保存、时间步触发与多会话控制。 | [[Fluent检查点与保存退出流程]] |
| §4.5 Cleaning Up Processes From an Ansys Fluent Simulation | #L9430-#L9455 | 建页 | 异常残留进程清理脚本的生成位置、调用方式与安全删除边界。 | [[Fluent异常残留进程清理流程]] |
| §4.6 Exiting Ansys Fluent | #L9456-#L9461 | 并入 | 正常退出与未保存确认并入保存退出流程。 | [[Fluent检查点与保存退出流程]] |
| §1.1 Meshing Approach | #L9644-#L9655 | 建页 | 两类起始输入的体网格生成路线查值：已有边界网格经 `File → Import` 或独立 grid filter 导入后生成四面体/hexcore/混合网格；faceted geometry（CAD/.tgf）先经 object wrapping/sewing 成共形表面网格再生成，或用 CutCe | [[FluentMeshing-体网格生成两类起始输入与路线速查]] |
| §1.2 Meshing Mode Capabilities | #L9656-#L9705 | 建页 | 按能力/算法查值：Delaunay 四面体、advancing layer 棱柱、hexcore、surface wrapper、size functions、CutCell、Rapid Octree、多面体导出、边界网格检查修复、face/cell zones 操作；混合网格棱柱层/流向对齐/拉伸 | [[FluentMeshing-网格模式能力与适用网格速查]] |
| §1.3 Starting Fluent in Meshing Mode | #L9706-#L9801 | 建页 | 启动时 `.fluent` 先加载、`.tgrid` 后加载，网格模式下 `.tgrid` 函数优先；切换到求解模式不会自动重载 `.fluent`，需显式 Scheme load。同节的双进程构建与 Linux 动态派生求解进程不在本页范围（另见待决 1、2） | [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] |
| §1.4 Graphical User Interface | #L9802-#L10677 | 建页 | 主体为 86 幅图、菜单/功能区/工具条/控制台式界面组件参考，未逐图建页；抽取 §1.4.3 Preferences 的全局（case-independent）、本地覆盖仅本会话有效、Apply 不覆盖本地值等规则成 P-01 页。同节 Switch to Solution 仅传体积网格、悬挂节点 | [[Fluent首选项-全局设置与会话本地覆盖规则]] |
| §1.5 Text User Interface | #L10678-#L10687 | 建页 | TUI（Console）以 Lisp 方言 Scheme 编写，是底层过程式接口的层级文本菜单；输入可保存到文件、用文本编辑器修改、读回执行；与 Scheme 扩展语言紧密集成，可编程控制与定制 | [[Fluent文本用户界面-基于Scheme的TUI定义]] |
| §1.6 Reading and Writing Files | #L10688-#L11545 | 建页 | 文件 I/O 总节：默认二进制/CFF(HDF5) 与 legacy 格式；.z/.gz 自动调用 zcat/gunzip、Windows 限制与 legacy/CFF 压缩差异；journal 无状态、只记成功完成的命令，transcript 记录全部输入输出与时间、不能读回；悬挂节点自适应网格不 | [[Fluent文件格式-默认CFF与压缩读写规则]] |
| §2.1 Prerequisites for the Fluent Guided Workflows | #L11588-#L11657 | 建页 | 按 P-04 查表页补建：16 条边界名称模式→Fluent 边界类型、内部区/流体区命名规则（`*internal*`/`*interior*`→internal zone、`wall`→wall zone、`fluid`/`enclosure`/`air`→fluid region）；`mult | [[Fluent引导工作流-区命名模式与类型映射速查]] |
| §2.2 Limitations of the Fluent Guided Workflows | #L11658-#L11677 | 建页 | 任务中 zone 名称与列表可能不同于旧版本，导致引用具体 zone 名的 journal 与工作流模板 `.wft`；2020 R1 之前录制的 journal/模板将不能工作，需用新版 zone 名替换旧名。§2.2 的字段级帮助限制（许多字段有、非全部；Linux 与 ACT 不可用；需 Op | [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] |
| §2.3 Customizing Workflows | #L11678-#L11735 | 建页 | 任务有输入/输出依赖，可用任务取决于前序步骤；可多次添加的任务仅 4 个：Update Regions、Add Boundary Type、Update Boundaries、Run Custom Journal；自定义 journal 必须在全新 Fluent Meshing 会话从头创建；标准  | [[Fluent引导工作流-可重复添加的任务]] |
| §2.4 Understanding Task States | #L11736-#L11749 | 建页 | 按 P-04 查表页补建：任务树四种状态图标→状态/含义/后续操作与 Show Errors and Warnings 入口（绿勾=完成；带星绿勾=完成但有警告，仍可继续定义其他任务；闪电=未完成；感叹号=需处理，须先解决有问题的设置才能继续）；图标字形取自英文文字，OCR 数学符号不作精确图形 | [[Fluent引导工作流-任务状态图标与含义速查]] |
| §2.5 Operating on Tasks | #L11750-#L11769 | 建页 | 任务树右键菜单查值：Insert Next Task（可选任务按推荐排列）、Create Group、Update（完成/执行）、Delete、Rename；悬停任务并点击出现图标可预览任务对象，无需进入详情；大模型在 Fault-tolerant Meshing 中自动显示受 Task based | [[Fluent引导工作流-任务树右键操作与对象预览速查]] |
| §2.6 Grouping Tasks | #L11770-#L11777 | 建页 | Create Group 右键命令；组任务是成组的标准任务集合；更新组任务按顺序更新组内全部任务；标准任务未编辑时只能更新一次，组任务可随时更新 | [[Fluent引导工作流-组任务与标准任务的更新差异]] |
| §2.7 Editing Tasks | #L11778-#L11803 | 建页 | 完成且 up-to-date 的任务控件禁用；Edit→Update 更新本任务并使后续原本最新任务 out-of-date（下游须手动更新），Cancel 丢弃改动且保持 up-to-date；含 zone/label 选择列表的任务用 Revert and Edit 先恢复先前状态并使后续任务  | [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]] |
| §2.8 Monitoring Task Updates | #L11804-#L11811 | 建页 | 任务更新时在 Fluent 窗口底部显示相关消息与进度条以跟踪进度；与 §2.9 的高级选项查值合页（两节连续来源行段） | [[Fluent引导工作流-任务进度与高级选项提示速查]] |
| §2.9 Accessing Advanced Options | #L11812-#L11819 | 建页 | Advanced Options 收纳面向高级用户/功能、任务实际使用但因多数应用不常改而隐藏的属性；展开时“+”图标变为“−”图标；无具体默认值 | [[Fluent引导工作流-任务进度与高级选项提示速查]] |
| §2.10 Filtering Lists and Using Wildcards | #L11820-#L11837 | 建页 | 任务列表默认 Filter Text 下拉，可选 Use Wildcard（`?`/`*` 匹配项自动选中）；Use Wildcard 录入的 journal 捕获通配符，回放时动态考虑所有匹配该通配符字符串的标签/区（如 in*）；Filter Text 录入的 journal 只使用显式选中项（ | [[Fluent引导工作流-通配符录入对journal回放的影响]] |
| §2.11 Saving and Loading Workflows | #L11838-#L11859 | 建页 | Save/Load Workflow、Delete、Reset Workflow；写 mesh 时当前工作流随 mesh 信息一并保存，任务编辑数据复制到 workflow_files 专用文件夹（受首选项控制）；`.wft` 含版本号（2024 R2 内部 `"version": "24.2"`） | [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]] |
| §2.12 Setting Preferences for Workflows | #L11860-#L11933 | 建页 | General 与 Meshing Workflow 分类；Dockable Workflow Editor 需重启会话生效；Save task editing data with mesh file 启用后自动令 Saving data for editing tasks=Write mesh f | [[Fluent引导工作流-编辑数据保存三档选项的行为]] |
| §2.13 Getting Help for Workflow Tasks | #L11934-#L11939 | 建页 | 字段级帮助入口查值：悬停字段旁并点击暴露的帮助图标，可在不离开工作流时查看工作流及关联任务的通用/专用文档；与 §2.2 #L11670 的 Linux/ACT 不可用、OpenGL≥2.1 加速图形及字段覆盖边界同页 | [[Fluent引导工作流-字段级帮助入口与可用性速查]] |
| §3.1 Watertight Geometry Workflow Limitations | #L12000-#L12159 | 建页 | P-04 任务限制速查（另拆 2 篇 P-01）：总体约束（共形、命名、持久性、单网格对象）与按任务（导入、表面网格、周期、共享拓扑、边界层、体网格、挤出、细化）的硬限制；单点判据另见共享拓扑最大间隙上限、无效法向超万时的修改开关 | [[Fluent水密工作流-任务限制速查]] |
| §3.2 Importing Geometries | #L12160-#L12273 | 建页 | P-02：File Format/Import Type/单位、Use Body Labels、shrink-wrapped 命名、Separate Zone By 四种方式、custom faceting、.scdoc/.pmdb 平台与伴随文件规则 | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.3 Importing Body of Influence Geometries | #L12274-#L12311 | 并入 | P-02：须在 Import Geometry 后；可多文件；禁导入 connected bodies/regions；单位沿用；完成后自动启 Add Local Sizing | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.4 Adding Local Sizing | #L12312-#L12439 | 建页 | P-02：须在表面网格前；Edge/Face/Body/BOI/FOI/Curvature/Proximity 七类控制及专属字段；BOI 三个必须与对齐警告；Proximity Refine Thin Regions；加后改回规则 | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.5 Generating the Surface Mesh | #L12440-#L12693 | 建页 | P-02：尺寸文件、重划范围、尺寸函数/曲率 18°/邻近、Ignore Proximity、按角分、自交检查三分支、质量改进四次/120°、体网格最大尺寸、Remove Steps/Auto Remesh；另拆 P-04 边界名称自动类型映射速查 | [[Fluent水密工作流-表面网格生成流程]] |
| §3.6 Setting Up Periodic Boundaries | #L12694-#L12813 | 建页 | P-02：须在共享拓扑后；自动/手动分支与失败情形；旋转小角建议手动；多周期仅平移自动；Tagging Paired/Alphabetical；非对称重划与完成核验 | [[Fluent水密工作流-周期边界设置流程]] |
| §3.7 Describing the Geometry | #L12814-#L12889 | 建页 | P-02：三种几何类型对应子任务；wall→internal 边界转换规则；共享拓扑/多区/非共形选择；非共形最佳实践（各 conformal part、边标签、flow volume 限制、CAD 共享层级） | [[Fluent水密工作流-几何描述与共享拓扑应用流程]] |
| §3.8 Applying Share Topology | #L12890-#L13017 | 建页 | P-02：最大间隙上限、标记间隙排错、Join-Intersect/Interface Connect 分支、Interface Labels 三模式、周期声明、Join 调参、内部边界命名；另拆 P-01 最大间隙距离上限判据 | [[Fluent水密工作流-几何描述与共享拓扑应用流程]] |
| §3.9 Enclosing Fluid Regions | #L13018-#L13111 | 并入 | P-02：cap 的 Name/Zone Type、single/annular 开口、labels 环唯一选择、倾斜环不支持与手删、自交检查/边数上限、多孔面全封只取所需 | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.10 Creating Regions | #L13112-#L13151 | 并入 | P-02：估计流体区数；只检测与 caps 相连的流体；默认 bodies=solid、voids=dead；三种转 fluid 判定；dead 名保留规则；Draw Regions | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.11 Updating Regions | #L13152-#L13193 | 并入 | P-02：表格改名/改类型（fluid/solid/dead）；dead 不入 solver；批量右键设置；body label 名只读；Print Summary/Draw Selections | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.12 Adding Thin Volume Meshing Controls | #L13194-#L13343 | 建页 | P-04：厚度比 <5（除堆叠板）、BL/周期/串行等约束；Growth Rate 默认 1、Double Biasing 自动 1.3；源/目标面尺寸 1–2 倍厚度；Parallel Zones、Stacked Plates 与 Key Source Face；另拆 P-01 薄区厚度比上限 5 | [[Fluent薄体积网格-水密工作流参数与约束速查]] |
| §3.13 Adding Boundary Layers | #L13344-#L13487 | 建页 | P-02：开/关/prism control file；四种 Offset Method Type 与专属参数；Add in/Grow on；锐角忽略与缓冲层；无效法向球半径因子 0.8、切向度、局部重划；prism 控制文件不支持高级项；另拆 P-01 无效法向超万时的修改开关判据 | [[Fluent水密工作流-边界层添加流程]] |
| §3.14 Adding Multizone Controls | #L13488-#L13689 | 建页 | P-02：区域/边控制；Standard/Thin volume；Fill With 四种；Fixed Sweep Size；源-目标与 Select Parallel Zones；边尺寸三方式、Growth Rate/Bias Factor、Show edge biasing；sweep 机制与多 | [[Fluent水密工作流-多区控制与网格生成流程]] |
| §3.15 Generating the Multizone Mesh | #L13690-#L13719 | 并入 | P-02：Quality Improve Limit 推荐 0.04；非共形选项与不可用情形；Size Function Scale Factor 推荐 0.7–0.8；全区域多区时取代体网格任务 | [[Fluent水密工作流-多区控制与网格生成流程]] |
| §3.16 Generating the Volume Mesh | #L13720-#L13889 | 建页 | P-02：Solver Fluent/CFX；Fill With 四类及参数；流/固区域开关；Global/Region-based Sizing；target mesh size vs region max cell length；并行；Quality Method；Persistent Rena | [[Fluent水密工作流-体网格生成与改进流程]] |
| §3.17 Updating Boundaries | #L13890-#L13973 | 建页 | P-02：label/zone 选择、改名改类型、List All Boundaries 切换丢改动、Extrude/Transform 后需查内外归属、显示与提交步骤；20 种边界类型清单 | [[Fluent水密工作流-边界类型更新与添加流程]] |
| §3.18 Improving the Surface Mesh | #L13974-#L14035 | 并入 | P-02：Face Quality Limit；Quality Method 继承可改；Max Angle/Iterations/Collapse 默认随 Face Quality Limit 变；Remove Steps 的 Max Step Width 与 Step Skewness Quali | [[Fluent水密工作流-表面网格生成流程]] |
| §3.19 Adding Boundary Types | #L14036-#L14077 | 并入 | P-02：新建边界 Name、10 种可选类型、从列表选 zone、Merge zones 默认开、提交/回退 | [[Fluent水密工作流-边界类型更新与添加流程]] |
| §3.20 Improving the Volume Mesh | #L14078-#L14103 | 并入 | P-02：Quality Method 默认继承；Cell Quality Limit；Quality Improve Min Angle/Iterations；Allow Smoothing of Features for Remaining Bad Cells? | [[Fluent水密工作流-体网格生成与改进流程]] |
| §3.21 Transforming the Volume Mesh | #L14104-#L14169 | 建页 | P-02：Translational/Rotational、默认名；自动用周期时 360° 与自动份数、多周期禁用自动；Manual 参数；复制/仅变换；合并 cell/face zones 与重命名（下划线 vs 冒号 ID） | [[Fluent体网格变换-旋转平移复制流程]] |
| §3.22 Extruding the Volume Mesh | #L14170-#L14265 | 建页 | P-02：共面边界、预览限制、Total/First Height、Normal Based vs 方向基、层数/增长率；非矩形自动合侧、仅 90° 分侧、periodic/shadow 改 wall；新 zone 按任务名命名；式(3.1) OCR 疑点已标 | [[Fluent体网格挤出-操作流程与限制]] |
| §3.23 Adding Linear Mesh Patterns | #L14266-#L14507 | 建页 | P-02：插入位置与面网格前插入例外；轴/Pitch、Unit 数、预览、对齐高亮；First/Second Number 命名示例；另拆 P-04 自定义图案脚本规则速查（Singular/Dual、regular/explicit/flip 及键值表；模板 OCR 缺失已标） | [[Fluent水密工作流-线性网格阵列创建流程]] |
| §3.24 Managing Zones | #L14508-#L14631 | 建页 | P-02：体积网格前 Separate Zones（默认 40°）、Split Cylinders、Split normal、Extract Edges；后段 Type/Type Filter/Volume/Area Filter；Merge/Change Prefix/Rename/Body La | [[Fluent水密工作流-管理区域操作流程]] |
| §3.25 Modifying Mesh Refinement | #L14632-#L14667 | 并入 | P-02：不建议局部粗化（改用 Add Local Sizing）；Add vs Add & Remesh 与新 label 规则；默认 labelsize_1；Target Mesh Size；特征/角点角；以现有网格为基准 | [[Fluent水密工作流-局部网格细化创建流程]] |
| §3.26 Creating Local Refinement Regions | #L14668-#L14773 | 并入 | P-02：Box/Offset Surface；Ratio/Direct 坐标与默认扩展比；Flow Direction/Flip、Defeaturing Size、Total Thickness、BL Levels、Wake/Cross Wake Growth Factor、Wake Levels | [[Fluent水密工作流-局部网格细化创建流程]] |
| §3.27 Running Custom Journal Commands | #L14774-#L14789 | 建页 | P-02：复制自有 journal 片段→粘贴→Run Custom Journal→Edit/Update；可多次但不可作自定义工作流首任务；需熟悉 meshing 命令；自定义 journal 用于持久变更 | [[Fluent水密工作流-自定义Journal任务流程]] |
| §4.1 Fault-tolerant Meshing Workflow Limitations | #L14856-#L14923 | 建页 | 局部 growth rate 若小于全局增长率会扩展到整个域、并非只作用局部；同节其它限制未并入单点页 | [[Fluent容忍网格工作流-局部增长率扩展至全域]] |
| §4.2 Importing CAD Geometries and Managing CAD Parts | #L14924-#L15808 | 建页 | Extract Edges=auto 在 meshing objects 少于 10,000 时提取、超限不提取；yes 始终、no 不提取；Feature Extraction Angle 默认 40°；键值并入查表页 | [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]] |
| §4.3 Describing the Geometry and the Flow | #L15809-#L15856 | 建页 | Add local refinement 选 Yes 且类型 Offset Surface 时保留局部加密 face zones；选 No 删除现有未被引用的 face zones | [[Fluent引导工作流-局部加密面区的保留与删除条件]] |
| §4.4 Enclosing Fluid Regions | #L15857-#L15950 | 建页 | 倾斜 annular faces 不支持封盖，工作流会生成两个 cap，相交的多余 cap 须手动删除；嵌入原书图4.15、图4.16 | [[Fluent引导工作流-倾斜环形开口的封盖限制]] |
| §4.5 Creating External Flow Boundaries | #L15951-#L15998 | 建页 | P-02 外流边界创建流程：默认名 tunnel、Method（Create new / Use existing）、Ratio 或 Direct 坐标、Extraction 选 surface mesh object 或 wrap、Box Parameters 与 Create External  | [[Fluent引导工作流-创建外流边界的任务流程]] |
| §4.6 Creating Local Refinement Regions | #L15999-#L16114 | 建页 | Offset Surface 局部加密区参数；汽车算例 base 8 mm、Boundary Layer Levels=2、Wake Levels=4 自动生成 soft 8 与 BOI 16/32/64/128/256/512 mm；避免加密区相交；嵌入图4.22、图4.23 | [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]] |
| §4.7 Identifying Construction Surfaces | #L16115-#L16172 | 建页 | P-02 Existing/Box/Offset Surface 三种构造面识别步骤与参数；Defeaturing Size、Height 等；薄包覆区无法正确连接构造面作为边界 | [[Fluent引导工作流-识别构造面的任务流程]] |
| §4.8 Extracting Edge Features | #L16173-#L16240 | 建页 | P-04 边缘特征提取方法键值：Feature Angle、Intersection Loops、Sharp Angle（默认 110°，夹角达到/超过阈值提取）、Intersected By（individually/collectively）、Separate by Feature Angle? | [[Fluent引导工作流-边缘特征提取方法与参数速查]] |
| §4.9 Adding Thickness to Your Geometry | #L16241-#L16274 | 建页 | 零厚度几何沿面片法向加厚；Offset Distance 正负可向任一方向加厚，负值预览为相反/flipped 方向，原面法向保留 | [[Fluent引导工作流-零厚度几何的加厚方向规则]] |
| §4.10 Creating Porous Regions | #L16275-#L16366 | 建页 | 多孔区缓冲层两优点：wrapper 不检测核心区进出口、避免 zone recovery 问题并更干净地重划包面；宏换热器模型不允许核区进出口有 mesh interface，缓冲层使进出口共形且可薄至 1–2 mm；Nonrectangular 默认值另入查表页；嵌入图4.30 | [[Fluent多孔区域-缓冲层的作用与厚度]] |
| §4.11 Identifying Regions | #L16367-#L16416 | 建页 | Link to Construction Surface(s) 默认 No；识别构造面内部/相邻的附加流体区时应设 Yes，以便用 surface mesh 正确划分；构造面只关联主区域 | [[Fluent引导工作流-构造面关联的取值条件]] |
| §4.12 Defining Leakage Thresholds | #L16417-#L16466 | 建页 | P-02 泄漏检查流程：默认 no 直接下一步；Add Leakage Threshold? yes→选 leakage-1 并设 Max Leakage Size→Preview Leakages 查缺失或错位零件→调整阈值或 Geometry→Fix Leakage Preview；Leakag | [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]] |
| §4.13 Updating Your Region Settings | #L16467-#L16532 | 建页 | 自动检测区域默认以 hexcore 填充、指定为 fluid、给单层棱柱边界层（L16469） | [[Fluent引导工作流-自动检测区域的默认填充与边界层]] |
| §4.14 Choosing Mesh Control Options | #L16533-#L16622 | 建页 | wrap 较细决定特征捕获、节点吸附特征边，再按较粗 target 重划；默认 Both 质量同读入工作流；Target Only/Wrap Only 各只算一种、得到两种不同网格；比例默认 2/3，BOI/soft 设为 1 | [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]] |
| §4.15 Adding Local Size Controls | #L16623-#L16690 | 建页 | P-04 Add Local Sizing 字段速查：Size Functions（curvature/proximity/soft/boi）、Minimum/Maximum Size、Growth Rate、Cells Per Gap（实数，最小 0.01）、Curvature Normal An | [[Fluent引导工作流-Add-Local-Sizing参数速查]] |
| §4.16 Creating Contact Patches | #L16691-#L16736 | 建页 | Contact Patch 的 Offset Distance 与补片厚度关系：补片几何加厚量为 2×Offset Distance（公式 （4.16-1））；负值可反向但接触/相交须按该距离发生；Defeaturing Size 默认 0 等不并为本页结论 | [[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]] |
| §4.17 Creating Gap Covers | #L16737-#L16806 | 建页 | Create Gap Cover 仅能在 Describe Geometry and Flow 之后、Generate the Surface Mesh 之前添加且只允许一个；位于 Choose Mesh Control Options 之前时仅可用 Uniform Wrapper；各参数键值另入查 | [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]] |
| §4.18 Generating the Surface Mesh | #L16807-#L16938 | 建页 | Global Minimum 默认值算法：所有 wrap/target 尺寸最小值中的最小者 0.167，最小 BOI=1 反复减半至 0.125<0.166667，故默认 0.125；Auto Assign Zone Types 表属按名查值未并入本页 | [[Fluent引导工作流-Global-Minimum默认值的推导规则]] |
| §4.19 Updating Boundaries | #L16939-#L16990 | 建页 | P-04 Update Boundaries 任务键值：Boundary Type 的 12 个可选值（velocity-inlet 至 overset）、双击或右键 Set Boundary Name、批量 Set Boundary Type、默认只列 external wall boundari | [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]] |
| §4.20 Describing Overset Features | #L16991-#L17114 | 建页 | §4.20.1 Collar Mesh：Automatic 仅预览位置，实际位置用 Numerical Inputs（P-01，嵌图4.34）；Total Thickness 默认 4×Max Cell Size，仅 Intersected Objects / Edge Based Collar 可 | [[Fluent引导工作流-Collar-Mesh的定位规则]] |
| §4.21 Adding Boundary Layers | #L17115-#L17232 | 建页 | Continuous 不支持 baffles，区域含 baffles 应改用支持它的 Stair Step；Continuous 只适用于 manifold 区域，若检测到 non-manifold surface mesh 则不创建边界层；拆分表述有歧义列待决 | [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]] |
| §4.22 Identifying Deviated Faces | #L17233-#L17264 | 建页 | P-02 偏差面识别流程：前提为已生成表面网格并设好边界层；Name、Select By（object/zone）、Auto Compute（关闭则自填 Min/Max Deviation）、Overlay with Mesh/Geometry、Include Gap Cover Geometry、 | [[Fluent引导工作流-偏差面识别流程]] |
| §4.23 Generating the Volume Mesh | #L17265-#L17360 | 建页 | Use Size Field 尺寸场按核复制（未正确分布式存储），核数越多额外内存越大并受机器规模限制；关闭更省内存可用更多核加速（P-01）。关闭后的 Octree/Boundary Size Ratio 默认 2.5、Buffer Layers 无尺寸控制时默认 2 否则按最大增长尺寸计算、Te | [[Fluent引导工作流-Use-Size-Field的内存限制]] |
| §4.24 Creating Overset Mesh Interfaces | #L17361-#L17374 | 建页 | P-02 重叠网格界面创建流程：默认名 overset-interface-1、从列表选 two or more mesh objects、点击 Create Overset Interface；Revert and Edit → Update 或 Cancel | [[Fluent引导工作流-创建Overset网格界面的流程]] |
| §4.25 Identifying Orphans | #L17375-#L17412 | 建页 | orphan cells 存在通常说明网格间重叠不足或网格分辨率不匹配（P-01，嵌图4.37）；Donor Priority Method 两取值依据、Overlap Boundaries?、Enable Grid Priorities 默认值、Check Overset Interface In | [[Fluent引导工作流-孤儿单元的含义与成因]] |
| §4.26 Transforming the Volume Mesh | #L17413-#L17442 | 建页 | P-02 体网格变换流程：体网格生成后 Type Translational/Rotational，默认名 translate_copy_1/rotate_copy_1；填平移量或旋转角与轴；Create a Copy and Translate? yes→复制数，No→原地；Preview Tra | [[Fluent引导工作流-体网格变换任务流程]] |
| §4.27 Extruding the Volume Mesh | #L17443-#L17544 | 建页 | periodic 或 shadow face zones 不能挤出；若被选中，Fluent 警告并自动把这些区类型改为 wall，使挤出任务完成；预览框限 Cartesian 法向对齐、圆柱挤出过远可无效等列边界；公式 OCR 异常未用 | [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]] |
| §4.28 Managing Zones | #L17545-#L17602 | 建页 | P-04 Manage Zones 键值：Type Cell/Face、Type Filter、Volume/Area Filter（Equal to 带百分比区间）、Merge / Change Prefix / Rename、重名自动加数字后缀如 my_label_1/my_label_2；Me | [[Fluent引导工作流-Manage-Zones区域管理选项速查]] |
| §4.29 Separating Contacts | #L17603-#L17614 | 建页 | 任务完成生成 Scheme 文件 out_solver_f2f_set_nci.scm；网格缩放完成后在 Fluent 求解器经 File > Read > Scheme 加载，自动设置 mesh interfaces | [[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]] |
| §4.30 Choosing Part Replacement Options | #L17615-#L17732 | 建页 | §4.30.2 两方法：Volume Mesh Based 需外面围绕替换区的 construction surfaces、仅重划该区更快、检测到已有构造面时默认选它；Surface Mesh Based 不需构造面但重划全部 volume regions、适合较小细微替换（P-05）。边界层仅支持 | [[Fluent引导工作流-零件替换的Volume与Surface策略选择]] |
| §5.1 2D Meshing Workflow | #L17739-#L18146 | 建页 | 依据 §5.1 导语：2D meshing workflow 更新任务后，画出的边按邻接连通性着色——邻接 1 个面为红、同一面两侧为青、两侧为两个不同面为黑、连接 3 个面为品红、连接 4 个面为黄。 | [[Fluent2D网格工作流-边连通性着色规则]] |
| §6.1 Improving the Mesh | #L18157-#L18924 | 建页 | 依据 §6.1.3：Improve 迭代做折叠、面交换、节点平滑与新节点插入，只在网格明显改善时修改；比较操作前后偏斜度，涉及单元原偏斜度越低所需改善幅度越大；是 Remove Slivers 的更精细版本。 | [[FluentImprove网格-修改接受准则]] |
| §6.2 Examining the Mesh | #L18925-#L19563 | 建页 | 依据 §6.2.5：鼠标从左向右拖动只选完全被框包围的表面或体，从右向左拖动选与框有任何接触的表面或体；Add 把新选择追加到先前选择，Toggle 对已选框中的对象取消选择；这些鼠标功能仅用于图形窗口。 | [[Fluent网格显示-框选方向决定包含与接触]] |
| §6.3 Determining Mesh Statistics and Quality | #L19564-#L20253 | 建页 | 依据 §6.3.3.4：Orthogonal Quality = 1 − Inverse Orthogonal Quality，可由 Quality 选项或 General 任务页 Report Quality 报告；表 6.2 从 1（orthogonal）到 0（degenerate）按 7 档 | [[Fluent正交质量-分级表与简化关系]] |
| §7.1 CAD Assemblies | #L20288-#L20579 | 建页 | CAD Assemblies；建页（2 页） | [[FluentCAD装配树-组件体层级与命名选择标签]] |
| §7.2 Size Functions and Scoped Sizing | #L20580-#L21079 | 建页 | Size Functions and Scoped Sizing；建页（5 页） | [[Fluent尺寸函数-硬尺寸与软尺寸优先级]] |
| §7.3 Objects and Material Points | #L21080-#L21625 | 建页 | Objects and Material Points；建页（3 页） | [[Fluent网格对象-优先级与重叠归属规则]] |
| §7.4 Object-Based Surface Meshing | #L21626-#L22447 | 建页 | Object-Based Surface Meshing；建页（6 页） | [[Fluent对象表面网格-两条建网工作流]] |
| §7.5 Object-Based Volume Meshing | #L22448-#L22837 | 建页 | Object-Based Volume Meshing；建页（5 页） | [[Fluent体网格-体积区域的计算验证与更新]] |
| §7.6 Manipulating the Boundary Mesh | #L22838-#L24599 | 建页 | Manipulating the Boundary Mesh；建页（18 页） | [[Fluent网格模式周期边界的创建规则]] |
| §7.7 Wrapping Objects | #L24600-#L25135 | 建页 | Wrapping Objects；建页（4 页） | [[FluentWrapping-算法步骤与适用边界]] |
| §7.8 Creating a Mesh | #L25136-#L26064 | 建页 | Creating a Mesh；建页（9 页） | [[Fluent网格策略-黏性混合与区带混合网格]] |
| §7.9 Generating Prisms | #L26065-#L26898 | 建页 | Generating Prisms；建页（9 页） | [[FluentPrism-生成的新Zone命名与默认类型]] |
| §7.10 Generating Tetrahedral Meshes | #L26899-#L27384 | 建页 | Generating Tetrahedral Meshes；建页（5 页） | [[Fluent四面体-自动初始化流程与失败判据]] |
| §7.11 Generating the Hexcore Mesh | #L27385-#L27670 | 建页 | Generating the Hexcore Mesh；建页（4 页） | [[FluentHexcore-两种Type与BufferPeel层默认值]] |
| §7.12 Generating Polyhedral Meshes | #L27671-#L27852 | 建页 | Generating Polyhedral Meshes；建页（3 页） | [[Fluent多面体网格-前置条件与单元数优势]] |
| §7.13 Generating Poly-Hexcore Meshes | #L27853-#L27926 | 建页 | Generating Poly-Hexcore Meshes；建页（2 页） | [[FluentPolyHexcore-三项控制开关与适用条件]] |
| §7.14 Generating the CutCell Mesh | #L27927-#L28428 | 建页 | Generating the CutCell Mesh；建页（6 页） | [[FluentCutCell-基尺寸公式与网格细化]] |
| §7.15 Generating Rapid Octree Meshes | #L28429-#L28934 | 建页 | Generating Rapid Octree Meshes；建页（10 页） | [[FluentRapidOctree-边界处理方式与几何容差]] |
| §1.1 GUI Components | #L30279-#L31288 | 建页 | GUI 七组件、Ribbon、Outline View、图形窗口、Quick Search、工具栏、Task Pages、Console、对话框、边界快捷属性编辑器的入口与行为 | [[Fluent图形界面-主要组件与操作入口速查]] |
| §1.2 Customizing the Graphical User Interface | #L31289-#L31324 | 建页 | Dark 主题、面板拖放/折叠与恢复、Application Font Size 作用范围及 Simulation Reports 例外、Colormap 字体、`cxdisplay.qss` | [[Fluent界面定制-字体颜色与布局恢复规则]] |
| §1.3 Setting User Preferences/Options | #L31325-#L31364 | 建页 | Preferences 全局作用域、会话本地覆盖、Apply 生效条件与存储位置 | [[Fluent偏好设置-作用范围与存储位置]] |
| §1.4 Fluent Graphical User Interface Other Languages | #L31365-#L31424 | 建页 | 界面语言由启动前环境变量控制，本地化范围与不支持项 | [[Fluent界面语言-多语言设置与本地化范围]] |
| §1.5 Having the Session Close After Sitting Idle | #L31425-#L31468 | 建页 | 空闲自动退出架构、偏好项、环境变量与平台/启动方式限制 | [[Fluent空闲超时-自动退出机制与限制]] |
| §1.6 Using the Help System | #L31469-#L31514 | 建页 | 任务页/对话框 Help 按钮、Reference Guide 组成、Learning and Support、支持浏览器、许可证与 Version 入口 | [[Fluent帮助系统-任务页帮助浏览器与版本信息]] |
| §3.1 Shortcuts for Reading and Writing Files | #L31545-#L31700 | 建页 | 文件读写默认后缀、二进制、格式探测、最近文件、压缩、`%N` 自动编号、覆盖确认 | [[Fluent文件读写-快捷约定与自动编号]] |
| §3.2 Reading Mesh Files | #L31701-#L31740 | 建页 | msh/cas 读写、替换网格、读网格选项与显示/重网格限制 | [[Fluent网格读入-格式选择与替换规则]] |
| §3.3 Reading and Writing Case and Data Files | #L31741-#L31962 | 建页 | 主去向 P-04  的 `sources.lines` 设为整节 `#L31741-#L31962`（单条），正文详述 §3.3–§3.3.4：默认 CFF/HDF5、二进制、压缩仅 legacy、case/data 分写合写、旧格式读入；§ | [[Fluent文件格式-CFF与legacy读写规则]] |
| §3.4 Reading Settings Only for Mesh or Case Files with Large Cell Counts | #L31963-#L32002 | 建页 | 只读设置跳过网格/数据、可查看内容、add-on 例外与写回风险 | [[Fluent只读设置模式-不读网格的设置审查]] |
| §3.5 Reading Fluent/UNS and RAMPANT Case and Data Files | #L32003-#L32012 | 建页 | UNS/RAMPANT 旧 case 的求解模式判定与压力基限制 | [[Fluent旧case读入-UNS与RAMPANT的求解模式映射]] |
| §3.6 Reading and Writing Profile Files | #L32013-#L32126 | 建页 | 主去向 P-02  的 `sources.lines` 设为整节 `#L32013-#L32126`（单条），正文详述 §3.6.1–§3.6.2：Profile 读/写条件、列格式、暂存写、点 Profile 轴/参考系限制；§3.6.2.1  | [[Fluent边界Profile-读写规则与限制]] |
| §3.7 Reading Files in Tabular Format | #L32127-#L32182 | 建页 | Matrix 表插件读入与文件命名、RGP 表要求 | [[Fluent表格函数文件-Matrix与RGP格式]] |
| §3.8 Reading and Writing Boundary Conditions | #L32183-#L32212 | 建页 | write-settings/read-settings 区选取、不保留项、跨网格迁移 | [[Fluent边界条件设置-写出与读入规则]] |
| §3.9 Writing a Boundary Mesh | #L32213-#L32220 | 建页 | P-01：boundary mesh 写出 boundary zones 表面网格供 meshing mode 生成体网格；入口 File → Write → Boundary Mesh... | [[Fluent边界网格-写出用途与入口]] |
| §3.10 Reading Scheme Source Files | #L32221-#L32234 | 建页 | Scheme 源文件加载入口、journal 逐字符回显差异、批处理/启动配合 | [[Fluent Scheme源文件-载入方式与回显差异]] |
| §3.11 Creating and Reading Journal Files | #L32235-#L32350 | 建页 | P-02：Journal 录制内容/时间戳、默认格式、回放、服务端-客户端路径、通配符与 TUI 版本兼容 | [[Fluent Journal文件-录制与回放规则]] |
| §3.12 Creating Transcript Files | #L32351-#L32382 | 建页 | Transcript 录什么/不录什么、默认文件名、偏好项与开关 | [[Fluent Transcript文件-录制规则与命名]] |
| §3.13 Importing Files | #L32383-#L32638 | 建页 | CAD/网格/数据第三方格式清单、导入方式、替换/附加与读入后限制 | [[Fluent第三方网格与数据-导入格式及限制]] |
| §3.14 Exporting Solution Data | #L32639-#L32726 | 建页 | Export Solution Data 通用流程、串并行与 VKI/多面体/多文件成套/2GB/节点力口径 | [[Fluent后处理导出-一般限制与节点力口径]] |
| §3.15 Exporting Solution Data after a Calculation | #L32727-#L33230 | 建页 | ABAQUS、Mechanical APDL、ASCII、CDAT、CGNS、CFF-Post、EnSight、FAST、FieldView、NASTRAN、TAITherm、Tecplot 各选项、文件与限制 | [[Fluent后处理数据导出-各格式选项与限制]] |
| §3.16 Exporting Steady-State Particle History Data | #L33231-#L33284 | 建页 | P-02：稳态/单步轨迹导出步骤、选择粒子变量、文件格式与限制 | [[Fluent粒子历史数据-稳态导出步骤与格式]] |
| §3.17 Exporting Data During a Transient Calculation | #L33285-#L33422 | 建页 | P-02：Automatic Export 设置、命名后缀、Separate Files、格式限制及 EnSight `.encas` 行为 | [[Fluent瞬态计算-自动导出设置与限制]] |
| §3.18 Exporting to Ansys CFD-Post | #L33423-#L33452 | 建页 | CFD-Post 导出入口、`.res`/`.cdat` 目的与限制 | [[Fluent联动导出-CFD-Post与EnSight并行]] |
| §3.19 Parallel Exporting to Ansys EnSight | #L33453-#L33488 | 建页 | 并行 EnSight 导出入口、分片/集合步骤与限制 | [[Fluent联动导出-CFD-Post与EnSight并行]] |
| §3.20 Managing Solution Files | #L33489-#L33514 | 建页 | Solution Files 列表、读入/删除规则、Workbench 缺失解恢复通道 | [[Fluent自动保存解的管理-Solution Files对话框]] |
| §3.21 Mesh-to-Mesh Solution Interpolation | #L33515-#L33632 | 建页 | P-02：零阶插值、流/固分文件写、新算例须启用旧算例全部模型、读入步骤与先降欠松弛；插值文件版本 2–5 与分节边界 | [[Fluent网格间解插值-操作流程与文件格式]] |
| §3.22 Mapping Data for Fluid-Structure Interaction (FSI) Applications | #L33633-#L33798 | 建页 | P-02：FEA 兼容格式与后缀、3D 体积/表面、空间重合与编号一致、变量矩阵、温度单位表、HTC 三口径、映射步骤 | [[Fluent FSI映射-格式变量与换热系数口径]] |
| §3.23 Saving Picture Files | #L33799-#L34058 | 建页 | Save Picture 步骤与最佳实践、各格式性质、AVZ/GLB/VRML 限制、颜色/矢量/分辨率/PostScript/Window Dump | [[Fluent图片保存-格式选择与限制]] |
| §3.24 Setting Data File Quantities | #L34059-#L34100 | 建页 | P-02：legacy data 默认标准量、附加量给 CFD-Post 的原因、EnSight 改用 EnSight Case Gold/CFF-Post、设置与自动保存入口 | [[Fluent legacy附加量-Data File Quantities设置]] |
| §3.25 The .fluent File | #L34101-#L34114 | 建页 | home folder `.fluent`/`.tgrid` 用途、求解模式加载优先级、`.fluent` 可含 Scheme 与经 `ti-menu-load-string` 执行的 TUI 命令、不自动加载 | [[Fluent启动文件-fluent与tgrid加载规则]] |
| §3.26 Coupled Simulations in Ansys Fluent with Functional Mock-up Unit (FMU) Files | #L34115-#L34232 | 建页 | P-02：仅 FMI 2.0 co-simulation、压力基、单 FMU、restart 与 `*.h5` 限制；导入映射、FMU 参数/局部变量、挂能量源项、初始化与每步调用、重启要求 | [[Fluent FMU联合仿真-限制与设置步骤]] |
| §4.1 Restrictions on Units | #L34249-#L34268 | 建页 | SI 为求解器内部基准；有量纲输入须带单位或设为无量纲；温度换算不只看比例因子（多项式/分段线性/表达式另有口径）；角度等例外。 | [[Fluent单位制强制口径]] |
| §4.2 Units in Mesh Files | #L34269-#L34272 | 建页 | 读入网格文件时 Fluent 把节点坐标按米解释；mm 生成的网格须先转 m 或明确换算，否则尺寸差 1000 倍。旧版并入单位制页，本版独立成页。 | [[Fluent网格文件长度按米假定]] |
| §4.3 Built-In Unit Systems in Ansys Fluent | #L34273-#L34288 | 建页 | 内建 British、SI、CGS、default 四套；default 角度用度；入口 Setup→General→Units 或右键 General→Units；按源文，不写无依据的 USCS/TUI。 | [[Fluent内建单位制]] |
| §4.4 Customizing Units | #L34289-#L34346 | 建页 | §4.4.1 List；§4.4.2 选物理量选单位后 Factor 自动带出（0.0254 meters/inch；温度 c 的 Factor 1、Offset 273.15）；§4.4.3 Define Unit（hr=3600）；§4.4.3.1 Factor=SI units/custom  | [[Fluent自定义单位的换算系数与偏置]] |
| §5.1 Introduction to Expressions | #L34347-#L34560 | 建页 | 语法、数据类型/值、运算与函数（Table 5.1）、单位量纲校验。 | [[Fluent表达式语法与单位校验]] |
| §5.2 Expression Sources | #L34561-#L34672 | 建页 | 域变量、解变量、科学常数（Table 5.3）、别名（Table 5.4）、profile；变量带上下文/物种/相；常数 OCR 疑点显式标注。 | [[Fluent表达式的变量来源与引用语法]] |
| §5.3 Creating and Using Expressions | #L34673-#L35002 | 建页 | 直接应用、命名表达式、上下文、绘图、后处理与统计准入、Expression Manager；归约函数/加权规则与后处理准入单列。 | [[Fluent命名表达式的命名与使用约束]] |
| §5.4 Expression Examples | #L35003-#L35310 | 建页 | 抛物线入口、时变入口、受控出口温度、参数化攻角受力；主去向页给整节范围。 | [[Fluent表达式示例-受控出口温度]] |
| §5.5 Appendix: Supported Field Variables | #L35311-#L36745 | 并入 | 场变量分类、命名与缩写标志查表；由 t52 建页，本批不重复建页、不改其文件。 | [[Fluent支持的场变量-附录分类与命名速查]] |
| §6.1 Mesh Topologies | #L36776-#L37056 | 建页 | 网格拓扑与网格类型选择；单元连接速查（§6.1.1–6.1.2）单列。 | [[Fluent网格拓扑与网格类型选择]] |
| §6.2 Mesh Requirements and Considerations | #L37057-#L37188 | 并入 | 质量指标与评价；保留既有页，不属本批 50 页清单。 | [[Fluent网格质量评价指标]] |
| §6.3 Mesh Sources | #L37189-#L37532 | 建页 | Ansys Fluent Meshing/GAMBIT/GeoMesh/NASTRAN/CFX 等来源、格式读取及多文件合并（Solution/Meshing/tmerge）。 | [[Fluent网格来源与多网格合并导入]] |
| §6.4 Reference Frames | #L37533-#L37600 | 建页 | 局部参考系的定义类型与用途（P-01 重写）；创建字段与运动定义单列速查。 | [[Fluent局部参考系-定义类型与用途]] |
| §6.5 Curvilinear Coordinate Systems | #L37601-#L37725 | 建页 | 曲线坐标系方向定义方法与限制；三种方向定义方法与 Jump 限制单列速查。 | [[Fluent曲线坐标系-方向定义方法与限制]] |
| §6.6 Non-Conformal Meshes | #L37726-#L38461 | 建页 | 六种 interface 选项与算法（P-04、P-05 选型重写为 concept）、使用要求与限制、zone 归属周期与模型限制（新建）、创建编辑与运动传递（P-02→concept）及速查。 | [[Fluent非共形界面-六种选项与算法]] |
| §6.7 Overset Meshes | #L38462-#L39219 | 建页 | 拓扑约束与域连通性、单元类型与域连通速查；初始化故障诊断与自适应、自适应参数与调试速查；最佳实践与限制兼容性、最佳实践选型；设置后处理与文件读写、设置后处理与连通性速查。 | [[Fluent重叠网格-拓扑约束与域连通性]] |
| §6.8 Controlling Flow in Narrow Gaps for Valves and Pumps | #L39220-#L39523 | 建页 | 使用步骤与后处理、参数与后处理取值速查、适用限制与设置建议（整节主去向）。 | [[Fluent狭缝模型-适用限制与设置建议]] |
| §6.9 Checking the Mesh | #L39524-#L39667 | 并入 | 负体积/零面积/右手系判据等；保留既有页，不属本批 50 页清单。 | [[Fluent网格检查-负体积零面积与右手系判据]] |
| §6.10 Reporting Mesh Statistics | #L39668-#L39757 | 建页 | 网格规模、内存使用、zone 信息与分区统计。 | [[Fluent网格统计-规模内存与分区信息]] |
| §6.11 Converting the Mesh to a Polyhedral Mesh | #L39758-#L39933 | 建页 | 三种转换路线（全域、偏斜单元、带悬挂节点/边）与限制。 | [[Fluent网格转为多面体网格-三种转换与限制]] |
| §6.12 Modifying the Mesh | #L39934-#L40998 | 建页 | 分离/融合/周期/开缝的判据与容差（整节主去向）及硬限制；§6.12.1 合并含于判据页；§6.12.8–11、18–19 区替换删除；§6.12.14–16 变换；§6.12.17 光滑交换；新增 §6.12.12–13 相邻 zone 识别重命名与域重排序速查。 | [[Fluent网格修改-分离融合周期与开缝的判据与容差]] |
| §7.1 Overview | #L41027-#L41500 | 建页 | zone 类型三类（external/internal/periodic）、改型同类别规则与 wall/shadow 对、编辑/复制/CSV 导出/参数化/图形窗口选取等设置流程 | [[Fluent单元区与边界区类型分类及改型规则速查]] |
| §7.2 Cell Zone Conditions | #L41501-#L43408 | 建页 | 材料输入与求解方程范围；Laminar Zone；固区三种 Zone Motion；多孔动量源项、能量方程、表观/物理速度；§7.2.3.8 用户输入全段（阻力系数与方向、压损反推、Ergun、Van Winkle、玻璃纤维垫、幂律/孔隙率/相对粘度、Corey、非平衡热、相对渗透率、毛细压力模型与 | [[Fluent单元区材料输入与求解方程范围]] |
| §7.3 Operating Conditions | #L43409-#L43574 | 建页 | 封闭域自然对流瞬态/稳态 Boussinesq 选型；Boussinesq 近似公式与限制；浮升力驱动流动设置流程；操作密度与修正压力；高瑞利数求解策略与时间步估算 | [[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]] |
| §7.4 Boundary Conditions | #L43575-#L47427 | 建页 | 流动出入口边界条件选型（速度/压力/质量流/压力远场/outflow/vent/fan/degassing 等）；入口湍流参数估算公式；壁面热边界类型与输入项；多孔跃迁压降公式与要点 | [[Fluent流动入口出口边界条件选型]] |
| §7.5 Editing Multiple Boundary Conditions at Once | #L47428-#L47515 | 建页 | 多个同类型边界一次 Multi Edit 流程 | [[Fluent多边界一次编辑流程-MultiEdit]] |
| §7.6 Transient Cell Zone and Boundary Conditions | #L47516-#L47591 | 建页 | 瞬态 cell zone/边界条件的三种 profile 指定方式、格式规则（SI、小写名、周期标志）与读取命令；动网格 profile 变量名 | [[Fluent瞬态单元区与边界条件Profile-格式与读取速查]] |
| §7.7 Boundary Acoustic Wave Models | #L47592-#L48381 | 建页 | 边界声学波四模型选型（Turbo NRBC、General NRBC、IBC、TFF）；各模型限制、特征波/Fourier 修正与松弛系数、设置流程、阻抗数据拟合、入射波 profile 与 TUI/CFL 约束 | [[Fluent声学边界无反射模型选型]] |
| §7.8 User-Defined Fan Model | #L48382-#L48527 | 建页 | 用户自定义风扇模型：周期读写 fan profile 文件的外部可执行程序机制、步骤、设置项、初始化 `(update-userfans)`、profiles 选用与示例结果 | [[Fluent用户自定义风扇模型设置流程]] |
| §7.9 Profiles | #L48528-#L49089 | 建页 | Profiles 六种类型与插值口径、Standard/CSV 格式规则、读入使用与参考系、检查删除查看、重定向与周期复制（含复振型）流程 | [[FluentProfile配置与使用流程]] |
| §7.10 Coupling Boundary Conditions with GT-POWER | #L49090-#L49229 | 建页 | GT-POWER 耦合边界条件：要求与限制（非定常、理想气体、≤20 zones、面积差≤5% 等）、1D Coupling 生成 UDF 步骤、续算；torque-speed coupling（GT-POWER v2017.2+） | [[Fluent与GT-POWER耦合边界设置流程]] |
| §7.11 Coupling Boundary Conditions with WAVE | #L49230-#L49335 | 建页 | WAVE 耦合边界条件：要求与限制（5 species F1–F5、非定常、理想气体、≤20 zones 等）、1D Coupling 生成 UDF 步骤、续算与写盘频率一致 | [[Fluent与WAVE耦合边界设置流程]] |
| §8.1 Defining Materials | #L49372-#L49827 | 建页 | 材料定义入口与物性清单；六类材料、固体物性（稳态压力基仅导热必需）、Fluent 库约 675 种/GRANTA MDS 700+ 需独立许可、副本独立；Create/Edit 修改/重命名(≤29 字符)/复制/新建/删除/排序；用户自定义 .scm 库打开/复制/导出/修改/建库/删材 | [[Fluent材料创建编辑与用户数据库流程]] |
| §8.2 Defining Properties Using Temperature-Dependent Functions | #L49828-#L50011 | 建页 | polynomial/piecewise-linear/piecewise-polynomial/nasa-9 四形式；多项式温度恒按 K 或 Rankine 输系数；Cp 可用 NASA-9（极高温/双温度） | [[Fluent温度相关物性-函数类型与温度单位口径]] |
| §8.3 Density | #L50012-#L50361 | 建页 | 按流态选 constant/incompressible-ideal-gas/ideal-gas/温变/Boussinesq/可压缩液体；压力基混合材料时可压缩理想气体不可与其他密度法混用；操作温度与压力全局唯一 | [[Fluent密度模型选型-按流态与密度关系]] |
| §8.4 Viscosity | #L50362-#L50759 | 建页 | 动力黏度 μ（非 ν）；常值默认空气 1.7894e-5；温变三函数、Sutherland、幂律、动能理论、Gupta、非牛顿、混合物混合律 | [[Fluent黏度模型选型-温度函数动能理论与非牛顿]] |
| §8.5 Thermal Conductivity | #L50760-#L51051 | 建页 | 能量/黏性流需导热系数；常值/温变/动能理论 eq8.48/Gupta/混合物 eq8.49–8.51；固体各向异性六选项（anisotropic、biaxial 仅壳、orthotropic、cyl-orthotropic、principal-axes-values、user-defined）仅压 | [[Fluent导热系数模型选型-流体与固体各向异性]] |
| §8.6 User-Defined Scalar (UDS) Diffusivity | #L51052-#L51207 | 建页 | UDS 扩散率 user-defined 全局或 defined-per-uds 逐标量；各向同性 constant/polynomial/UDF；各向异性 anisotropic/orthotropic/cyl-orthotropic/user-defined-anisotropic；各向异性压力 | [[FluentUDS扩散率-各向同性与各向异性选项速查]] |
| §8.7 Specific Heat Capacity | #L51208-#L51293 | 建页 | Cp（J/(kg·K)）默认空气 1006.43；常数、温变三函数/NASA-9、动能理论 cp=½R/Mw(f+2)、mixing-law 质量分数平均 eq8.68；燃烧推荐温变 Cp | [[Fluent比热容-定义方式与混合物混合律]] |
| §8.8 Radiation Properties | #L51294-#L51405 | 建页 | 各辐射模型所需吸收/散射系数与折射率；吸收系数可为常数/温变/组分/WSGGM（domain-based、user-specified、user-defined，按路径长度分）/gray-band；散射相函数四项；折射率默认 1；Radiation… 后处理变量 | [[Fluent辐射物性-吸收散射系数与WSGGM路径口径]] |
| §8.9 Mass Diffusion Coefficients | #L51406-#L51613 | 建页 | Fickian 默认 vs Full Multicomponent（昂贵、湍流不推荐）；constant-dilute-appx、dilute-approx、unity-lewis-number（后三者不可用于 Full Multicomponent）、kinetic-theory（仅 ideal  | [[Fluent质量扩散系数-方法选型与输入流程]] |
| §8.10 Standard State Enthalpies | #L51614-#L51625 | 建页 | finite-rate 或 eddy-dissipation 反应流须给每物种标准态生成焓 h_j^0 与参考温度；H=ΣY_j[h_j^0/M_j+∫cp dT] eq8.72；SI 单位 J/(kg·mol) | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]] |
| §8.11 Standard State Entropies | #L51626-#L51635 | 建页 | finite-rate 可逆反应须给 s_j^0 与参考温度；S=ΣY_j[s_j^0/M_j+∫cp/T dT] eq8.73；SI 单位 J/(kmol·K) | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]] |
| §8.12 Unburnt Thermal Diffusivity | #L51636-#L51639 | 建页 | 预混燃烧流体材料赋未燃混合物物性，含热扩散率 α=k/(ρcp)；标准状态值查手册、非标准需第三方一维详细化学燃烧程序 | [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]] |
| §8.13 Kinetic Theory Parameters | #L51640-#L51685 | 建页 | ideal gas 前提下 kinetic theory 可算黏度/导热/Cp/质量扩散；黏度需 σ(Å)、ε/k_B(温度单位)；导热无需输入；Cp 需自由度 f；质量扩散需各物种 σ_i、(ε/k_B)_i | [[Fluent动能理论物性-所需LJ参数与自由度速查]] |
| §8.14 Operating Pressure | #L51686-#L51745 | 建页 | 默认 101325 Pa；incompressible ideal gas 直接定密度；低马赫可压缩取平均压力避舍入误差；高马赫可设 0 令表压=绝压；p_abs=p_op+p_gauge eq8.74；所有指定/计算/报告压力均为表压；Table 8.1 五种密度关系推荐 | [[Fluent操作压力-按密度关系与马赫数选取]] |
| §8.15 Using a Reference Pressure to Adjust the Gauge Pressure Field | #L51746-#L51777 | 建页 | 无压力边界的不可压/稳态可压缩域，每次迭代后减去参考压力单元压力；2020 R2 起按连通/断开区组分别修正（连通边界含 interior/fan/porous-jump/radiator/rans-les-interface/overset、共享 mesh interface）；参考压力位置默认  | [[Fluent参考压力修正-连通区组与参考位置]] |
| §8.16 Real Gas Models | #L51778-#L53390 | 建页 | 理想气体失效判据；三选项（立方 EOS 可气/液/超临界、非两相、可反应；NIST 液/气/超临界、不支持两相与多组分反应；UDRGM 全区间可定制）与共同限制；立方 EOS 四模型参数/限制/偏离函数/伪临界混合规则/输入与 Vapor-Liquid 根选择/DPM 液滴温度与沸点切换/后处理；N | [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]] |
| §9.1 User-Defined Scalar (UDS) Transport Equations | #L53407-#L53658 | 建页 | UDS 单相通量式 9.1–9.4；多相逐相式 9.5–9.6 与混合式 9.7–9.12；混合密度/速度/扩散系数/源项体积分数加权；固区不计随动系对流项。设置：最多 50 方程、多相选相（默认 mixture）、残差监控 | [[FluentUDS方程-单相通量与多相混合口径]] |
| §9.2 Periodic Flows | #L53659-#L53816 | 建页 | 流向周期流：不可压、无净质量加入；压力基可给质量流量或压力梯度（β 迭代默认 2），密度基只能给周期压力跳变；后处理辅助压力场与密度基只报线性分量 | [[Fluent周期流-压力基与密度基输入及限制]] |
| §9.3 Swirling and Rotating Flows | #L53817-#L54012 | 建页 | Swirl 数式 9.15；弱中旋流 RNG/realizable 优于标准 k-ε，强旋流强烈推荐 RSM；轴对称旋流开启、压力基分步求解与逐步提速、后处理 Swirl Velocity | [[Fluent旋流湍流模型-Swirl数与RSM选型]] |
| §9.4 Compressible Flows | #L54013-#L54234 | 建页 | 可压缩密度式 9.20、能量必开且需黏性加热、压力按表压、入口总温出口静压、超声速出口压力被忽略；浮压式 9.21–9.22，仅慢亚声速瞬态，不配压力入口/出口 | [[Fluent可压缩流-建模输入与边界条件口径]] |
| §9.5 Inviscid Flows | #L54235-#L54294 | 建页 | 无黏忽略黏性、滑移壁面；用于高 Re 快速估算或复杂问题初值；高速起算降动量欠松弛/Courant，残差单调后恢复 | [[Fluent无黏流-适用场景与设置策略]] |
| §10.1 Introduction | #L54307-#L54334 | 建页 | 动参考系动机：运动部件在静止系下多属非稳态，SRF 使恒速运动系可作稳态；SRF/MRF/滑移网格分工 | [[Fluent单参考系MRF设置]] |
| §10.2 Flow in Single Moving Reference Frames (SRF) | #L54335-#L54502 | 建页 | SRF 坐标与边界约束、绝对/相对速度公式选择、域/壁面/进出口设置、Copy To Mesh Motion、PRESTO! 与降欠松弛、10% 转速起步逐步加倍、相对/绝对速度后处理 | [[Fluent单参考系MRF设置]] |
| §10.3 Flow in Multiple Moving Reference Frames | #L54503-#L54688 | 建页 | MRF 冻结转子近似；各 zone 不同转速/平移速度；适用弱动静干扰与滑移网格初值；界面须无法向速度分量、轴对称旋流须绝对格式、与 mixture 不相容；设置步骤、界面与后处理 | [[Fluent多运动参考系MRF-冻结转子与适用限制]] |
| §13.1 Introduction | #L54877-#L54902 | 建页 | 滑移网格用于无网格变形的时间精确相对运动（如动静叶片干涉、旋转机械/泵/压缩机/风机轨迹）；适用动机与前提 | [[Fluent滑移网格-设置步骤与时间周期口径]] |
| §13.2 Sliding Mesh Examples | #L54903-#L54924 | 建页 | 刚体运动、网格随运连续；与动参考系/多参考系区别（无附加加速度项） | [[Fluent滑移网格-设置步骤与时间周期口径]] |
| §13.3 The Sliding Mesh Technique | #L54925-#L54942 | 建页 | 滑移网格界面需两侧网格独立、界面无法向相对速度；运动方式为刚体运动 | [[Fluent滑移网格-设置步骤与时间周期口径]] |
| §13.4 Sliding Mesh Interface Shapes | #L54943-#L54970 | 建页 | 滑移网格设置步骤：General 瞬态、各 zone Mesh Motion、interface、Mesh Interfaces、预览/计算、保存 case | [[Fluent滑移网格-设置步骤与时间周期口径]] |
| §13.5 Using Sliding Meshes | #L54971-#L55160 | 建页 | 时间步与旋转周期 T=θ/Ω；周期解判据（相邻周期报告值变化约 ≤5%）；网格界面位置与保存 | [[Fluent滑移网格-设置步骤与时间周期口径]] |
| §13.6 Using Dynamic Meshes | #L55161-#L57748 | 建页 | 动态网格更新方法体系：光顺（扩散/弹簧/线弹性/RBF/参考位置/拉普拉斯/边界层）、动态分层、重网格（统一重网格与方法型）、尺寸/棱柱控制、特征检测、缸内、六自由度、隐式更新、接触检测、事件、动态区运动、预览、稳态动网格 | [[Fluent滑移网格-动态网格更新方法与适用选择]] |
| §14.1 Using the Turbomachinery Guided Workflow | #L57775-#L58431 | 建页 | Turbo Workflow 启用、任务链与编辑/回退状态；组件与叶排行数、Tip Gap 默认；模型扇区限制与区域命名；三种进出口边界组合与区域合并默认；工作流保存与首选项。新建 5 页（P-02 1、P-04 3、P-01 1）。 | [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]] |
| §14.2 Frozen Gust / Inlet Disturbance Flow Modeling | #L58432-#L58467 | 建页 | 冻结阵风 A/B 配置及建模流程：转子尾迹施加到定子的 profile 参考系链接、定子势场施加到转子的标准 Mesh Motion。新建 1 页（P-02 1）。 | [[Fluent冻结阵风建模-转子尾迹与定子势场施加流程]] |
| §14.3 Blade Row Interaction Modeling | #L58468-#L58959 | 建页 | GTI 节距变化模型 PS/NPS/MP 的适用边界与界面检查项；Legacy 混合平面的启用前提与不兼容模型。新建 3 页（P-05 1、P-03 1、P-01 1）。 | [[FluentGTI节距变化模型-PS-NPS-MP适用范围]] |
| §14.4 Aerodynamic Damping (Blade Flutter Analysis) | #L58960-#L59708 | 建页 | 模态读取与动态网格设置流程；TWM 叶间相位角与周期功符号判据；ICM 实模态/奇数叶片限制；颤振后处理积分时间步与壁面功/功率密度。新建 4 页（P-02 1、P-01 2、P-04 1）。 | [[Fluent叶片颤振-模态读取与动态网格设置流程]] |
| §14.5 Phase-lag Method | #L59709-#L59961 | 建页 | Phase-lag 适用用例、DBNS/PBNS 移相变量与官方支持模型；接口创建、谱描述自动/手动条件与稳态→瞬态初始化流程。新建 2 页（P-04 1、P-02 1）。 | [[FluentPhase-lag方法-适用用例与官方支持模型]] |
| §14.6 Non-equilibrium Wet Steam Model for Steam Turbines | #L59962-#L59987 | 建页 | 非平衡湿蒸汽模型用途、Wet Steam 启用入口、压力基/密度基求解器与 Phase-lag 支持。新建 1 页（P-04 1）。 | [[Fluent非平衡湿蒸汽模型-支持求解器与相滞方法]] |
| §14.7 Blade Film Cooling for Gas Turbines | #L59988-#L60319 | 建页 | 虚拟孔 .csv 位置/参考系/孔几何朝向；流量、温度径向分布与总压/损失系数选项；Boundary Interface 创建、旋转周期处理、Outline 组成与运行限制。新建 3 页（P-04 2、P-02 1）。 | [[Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则]] |
| §14.8 Turbomachinery Description | #L60320-#L60347 | 建页 | 涡轮机械描述所需信息、Turbo Workflow 自动生成与 TUI 创建/list/delete 命令、谐波处理前置条件。新建 1 页（P-04 1）。 | [[Fluent涡轮机械描述-所需信息与TUI命令]] |
| §14.9 Turbomachinery-Specific Numerics | #L60348-#L60375 | 建页 | TSN 启用条件、激活的 HOTR 与 limiter filter 设置、收敛困难时的关闭与松弛回退。新建 1 页（P-04 1）。 | [[Fluent涡轮机械专用数值TSN-启用条件与内置设置]] |
| §14.10 Turbomachinery Postprocessing | #L60376-#L61336 | 建页 | 拓扑边界类型与闭合域要求、涡轮面/周期实例化/周向平均剖面、Fourier 系数变量与谱设置、平均/2D 云图与平均 XY 图、Turbo Report 公式、轴向力与扭矩、泵/压气机/透平效率、Turbo Performance 与命名表达式边界。新建 8 页（P-02 1、P-04 7）。 | [[Fluent涡轮拓扑-边界类型与闭合域要求]] |
| §15.1 Introduction | #L61383-#L61492 | 建页 | RANS 与 SRS 定义对比；7 步选型；近壁处理、网格、离散与时间步建议 | [[Fluent湍流建模-RANS与SRS的定义对比]] |
| §15.2 Choosing a Turbulence Model | #L61493-#L61870 | 建页 | 湍流模型总选型：物理现象/经验推荐表、近壁处理、RANS/SRS 网格、URANS/LES 混合、空间离散、时间步；拆为 7 页 | [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]] |
| §15.3 Steps in Using a Turbulence Model | #L61871-#L61944 | 建页 | 启用湍流模型的 7 步流程：模型选择、材料属性、边界条件、数值方法、初始化、计算、后处理 | [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]] |
| §15.4 Setting Up the Spalart-Allmaras Model | #L61945-#L61962 | 建页 | SA 模型设置选项速查（选项、UDF、壁面距离等） | [[FluentSpalartAllmaras模型设置选项速查]] |
| §15.5 Setting Up the k-ε Model | #L61963-#L62062 | 建页 | 标准/RNG/Realizable k-ε 三支的选项与六种近壁处理 | [[Fluentk-epsilon模型设置选项速查]] |
| §15.6 Setting Up the k-ω Model | #L62063-#L62284 | 建页 | k-ω 族（Standard/BSL/SST/GEKO/WJ-BSL-EARSM 等）的系数分层调优顺序与分工 | [[FluentGEKO模型-系数调优顺序与分工]] |
| §15.7 Setting Up the Transition k-kl-ω Model | #L62285-#L62298 | 建页 | Transition k-kl-ω 设置选项（近壁处理、黏性加热） | [[FluentTransition-k-kl-omega模型设置选项速查]] |
| §15.8 Setting Up the Transition SST Model | #L62299-#L62332 | 建页 | Transition SST 的选项与三类 DEFINE_TRANS UDF 钩子 | [[FluentTransitionSST模型设置与转捩关联UDF钩子速查]] |
| §15.9 Setting Up the Algebraic or Intermittency Transition Model | #L62333-#L62372 | 建页 | 代数/间歇转捩模型的挂载底层模型、启用项与选项 | [[Fluent代数与间歇转捩模型启用选项速查]] |
| §15.10 Setting Up the Reynolds Stress Model | #L62373-#L62450 | 建页 | ε 基（线性/二次压力应变）与 ω 基（Stress-Omega/Stress-BSL）RSM 选型 | [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]] |
| §15.11 Setting Up Scale-Adaptive Simulation (SAS) Modeling | #L62451-#L62474 | 建页 | SAS 启用流程、可用底层 ω 基模型与 BCD 建议 | [[FluentSAS启用流程与可用底层模型]] |
| §15.12 Setting Up the Detached Eddy Simulation Model | #L62475-#L62650 | 建页 | DES 五种底层 RANS 模型、默认 Cdes（SA 0.65；Realizable k-ε/SST/BSL 0.61）与选项速查 | [[FluentDES底层RANS模型与默认Cdes常数速查]] |
| §15.13 Setting Up the Large Eddy Simulation Model | #L62651-#L62700 | 建页 | LES 亚格子模型（Smagorinsky-Lilly/WALE/WMLES/WMLES S-Omega/Kinetic-Energy Transport）与近壁处理速查 | [[FluentLES亚格子模型与近壁处理速查]] |
| §15.14 Model Constants | #L62701-#L62704 | 建页 | 压力应变模型常量（C1-PS、C2-PS、C1'-PS、C2'-PS、SSG 系列）符号对照 | [[Fluent模型常量-压力应变常数符号对照]] |
| §15.15 Setting Up the Embedded Large Eddy Simulation (ELES) Model | #L62705-#L62794 | 建页 | ELES 四步启用流程：底层 RANS/混合模型、LES Zone、子格子模型、RANS-LES 接口与脉动速度算法 | [[FluentELES启用流程-从底层模型到RANS-LES接口]] |
| §15.16 Setup Options for All Turbulence Modeling | #L62795-#L63220 | 建页 | 公共选项默认值与可用模型/常数速查（浮力、曲率、压缩性、Production Limiter、Kato-Launder、DDES、低雷诺修正、SDES/SBES 等） | [[Fluent湍流公共选项-默认值与可用模型速查]] |
| §15.17 Defining Turbulence Boundary Conditions | #L63221-#L63306 | 建页 | 各模型入口必填变量、RSM 指定方法、层流区、粗糙度与模型组合禁用范围速查 | [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]] |
| §15.18 Providing an Initial Guess for k and ε (or k and ω) | #L63307-#L63332 | 建页 | k、ε、ω 初值估算公式（式 15.6–15.8）与典型湍流强度/黏度比范围 | [[Fluent湍流初始化-k与epsilon或omega的估算公式]] |
| §15.19 Solution Strategies for Turbulent Flow Simulations | #L63333-#L63454 | 建页 | LES 统计稳态模拟流程：RANS 预收敛、初始化脉动、统计采样到收敛判读 | [[FluentLES统计稳态模拟流程-初始化到统计采样]] |
| §15.20 Postprocessing for Turbulent Flows | #L63455-#L63962 | 建页 | 各模型专属可报告/绘制变量速查、时均统计口径与诊断经验 | [[Fluent湍流后处理-模型专属变量速查]] |
| §16.1 Introduction | #L63979-#L63982 | 建页 | 传热三种机理（导热/对流/辐射）与能量方程在压力基、密度基下的形式、简化与耦合关系 | [[Fluent传热-三种机理与能量方程变体]] |
| §16.2 Modeling Conductive and Convective Heat Transfer | #L63983-#L64733 | 建页 | 导热/对流换热求解设置（能量方程、黏性加热、欠松弛、分步/耦合 CHT、各向异性固体与 CCS 曲线坐标系、壳体导热、后处理报告与热流导出） | [[Fluent导热与对流传热求解设置流程]] |
| §16.3 Modeling Radiation | #L64734-#L66581 | 建页 | 辐射建模总览与模型选择、P-1/非灰 P-1、DO、S2S、DTRM、MC、Rosseland 的启用、物性、壁面/入口边界、求解参数与残差、后处理、DTRM 射线显示与热平衡、S2S 报告、太阳辐射（光线追踪与太阳辐照） | [[Fluent辐射模型-启用入口与六种可选模型]] |
| §16.4 Modeling Periodic Heat Transfer | #L66582-#L66775 | 建页 | 周期传热约束、恒壁温/恒热流壁面下的周期温度标度、稳态周期温度场两步设置、先流场后能量求解策略与收敛监控、实际温度场后处理 | [[Fluent周期传热-稳态周期温度场设置流程]] |
| §16.5 Modeling Heat Exchangers | #L66776-#L67724 | 建页 | 双单元换热器与宏换热器（分组/非分组）的选型、限制条件、设置流程、辅助流体物性与工况、核心孔隙参数、分组连接与辅助流体初温、后处理报告与 TUI | [[Fluent换热器-双单元与宏模型选型流程]] |
| §16.6 Thermal Analysis of Printed Circuit Boards | #L67725-#L67976 | 建页 | PCB 模型 ECAD 文件与板配置文件两种工作流、材料 subst 物性口径与保存、后处理变量与 powermap 热源报告、网格/平台/材料限制 | [[FluentPCB模型-ECAD文件工作流程]] |
| §17.1 Introduction to Hypersonic Flows | #L68001-#L68008 | 建页 | 高超声速连续介质假设、热化学非平衡与 DBNS 强耦合首选判据。1 页。 | [[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]] |
| §17.2 High Speed Numerics | #L68009-#L68070 | 建页 | HSN 的启用位置、耦合选项及自适应专家模式。1 页。 | [[Fluent高速数值HSN-启用流程与自适应专家模式]] |
| §17.3 Modeling Non-Equilibrium Gas Dissociation Using Finite Rate Chemistry | #L68071-#L68108 | 建页 | 空气解离的 Damkohler 数与温度区间、预定义混合气及物种清单。2 页。 | [[Fluent高超声速空气解离-Damkohler数与温度区间]] |
| §17.4 Modeling Transport Properties Using Gupta Curve Fits | #L68109-#L68138 | 建页 | Gupta 曲线拟合的 30000 K 上限、默认 air 混合物及材料中选择方式。1 页。 | [[FluentGupta曲线拟合-空气混合物默认与30000K上限]] |
| §17.5 Modeling Hypersonic Flows Using the Two-Temperature Model | #L68139-#L68378 | 建页 | 双温模型启用流程、适配物性混合律、后处理变量与总温口径。2 页。 | [[Fluent双温模型-启用流程与物性混合律设置]] |
| §17.6 Partial Slip for Rarefied Gases | #L68379-#L68416 | 建页 | 稀薄气体部分滑移的 Knudsen 区间与启用条件。1 页。 | [[Fluent稀薄气体部分滑移-Knudsen区间与启用条件]] |
| §17.7 Temperature Jump for Rarefied Gases | #L68417-#L68442 | 建页 | 温度跳跃的自动启用与壁面限制。1 页。 | [[Fluent稀薄气体温度跳跃-自动启用与壁面限制]] |
| §17.8 Partial Catalytic Boundary Condition for Walls | #L68443-#L68510 | 建页 | 部分催化壁的空气混合物前提、重组系数选项及经验模型。1 页。 | [[Fluent部分催化壁-空气混合物前提与重组系数选项]] |
| §17.9 The Ablation Condition at Wall Boundaries | #L68511-#L68612 | 建页 | 烧蚀模型启用流程与自动动网格。1 页。 | [[Fluent壁面烧蚀-Ablation模型启用流程与自动动网格]] |
| §17.10 Best Practices | #L68613-#L68720 | 建页 | 高超声速物性按最高温度三档选型，以及求解/FMG/监测后处理推荐设置。2 页。 | [[Fluent高超声速求解推荐设置-FMG初始化与监测后处理]] |
| §18.1 Introduction | #L68725-#L68744 | 并入 | VBM 时间平均动量源与压力盘区别（并入 VBM 选型页）。 | [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]] |
| §18.2 The Virtual Blade Model (VBM) | #L68745-#L68984 | 建页 | VBM 旋翼盘几何与旋转顺序、叶片桨距/挥舞、叶尖损失、载荷系数与配平。5 页。 | [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]] |
| §18.3 Meshing Guidelines and Creating the VBM Disk | #L68985-#L69036 | 建页 | EDM 网格连续性与盘厚范围；FDM 生成步骤与字段命名。2 页。 | [[FluentVBM嵌入盘EDM-网格连续性与盘厚范围]] |
| §18.4 Airfoil File Format | #L69037-#L69073 | 建页 | 翼型数据文件表项上限与攻角范围。1 页。 | [[FluentVBM翼型数据文件格式-表项上限与攻角范围]] |
| §18.5 Enabling the VBM | #L69074-#L69091 | 建页 | VBM 启用条件：仅 3D 并行，不支持多相与无黏。1 页。 | [[FluentVBM启用条件-仅3D并行且不支持多相无黏]] |
| §18.6 VBM Configuration | #L69092-#L69203 | 建页 | 旋翼输入默认参数、上限与 Change/Create、Apply 保存口径。1 页。 | [[FluentVBM旋翼输入-默认参数与保存口径]] |
| §18.7 VBM Field Variables | #L69204-#L69234 | 建页 | 15 项 cell-based VBM 场变量清单。1 页。 | [[FluentVBM场变量-15项单元变量清单]] |
| §18.8 VBM Monitoring and Report Definition | #L69235-#L69271 | 建页 | Rotor_xx_Loads 报告、逐项报告定义与读入 data 后桨距更新注意。1 页。 | [[FluentVBM报告-Rotor_xx_Loads与逐项报告定义]] |
| §18.9 References | #L69272-#L69311 | 未建 | References（参考文献）纯文献列表，按建页规则不建知识页。 | — |
| §19.1 Modeling Species Transport and Finite-Rate Chemistry | #L69322-#L71788 | 建页 | 组分输运与有限速率化学：物种模型选择与适用边界、CHEMKIN 机理导入与加密机理限制、输入单位与速率指数、化学求解器/湍流-化学相互作用/化学加速选型、化学更新默认值、点火与刚性化学稳定化、壁面/颗粒反应限制、电化学/水腐蚀/反应通道/反应器网络边界，以及表面位点、初始覆盖度、净反应速率后处理等单 | [[Fluent组分输运-物种数上限与超限禁用模型]] |
| §19.2 Modeling a Composition PDF Transport Problem | #L71789-#L72132 | 建页 | 组分 PDF 输运：Lagrangian/Eulerian 选型、Eulerian 模型参数与默认值、Lagrangian 稳态收敛判据/后处理与迭代平均默认值、非稳态不做迭代平均、Eulerian 初始化与派生场。新建 6 页（P-01 3、P-04 2、P-05 1）。 | [[Fluent拉格朗日PDF稳态-收敛判据与后处理]] |
| §19.3 Using Chemistry Acceleration | #L72133-#L72536 | 建页 | 化学加速：ISAT/DMR/化学聚集候选选型，ISAT 容差/存储/日志默认值与稳态收敛后收紧误差容限，DMR 默认参数/目标物种与零查找计数含义，化学聚集默认容差与温度分箱，维度约简代表物种数边界。新建 7 页（P-01 3、P-04 3、P-05 1）。 | [[FluentISAT-稳态收敛后必须收紧误差容限]] |
| §20.1 Modeling Non-Premixed Combustion | #L72547-#L74247 | 建页 | 非预混建模：化学模型选择（平衡/稳态小火焰/非稳态小火焰/柴油非稳态小火焰/经验燃料/RFL）、次要流、操作压力与可压缩性、边界物种与煤燃烧、小火焰生成与 PDF 查表、惰性模型与 EGR 重置、边界/物性/欠松弛、稳健数值与后处理 | [[Fluent非预混燃烧-模型启用与求解全流程]] |
| §20.2 Modeling Premixed Combustion | #L74248-#L74467 | 建页 | 预混 G 方程模型：限制（压力基、非稳态、污染物与颗粒限制）、启用与求解步骤、Zimont/Peters/湍流火焰速度与方差选项、未燃混合物性、进度变量边界与初始化、后处理变量与物种浓度自定义场函数 | [[Fluent预混燃烧-启用与求解流程]] |
| §20.3 Modeling Partially Premixed Combustion | #L74468-#L75183 | 建页 | 部分预混：三模型状态关系（P-05 对照）、入口流股数与 FGM 方程限制、预混入口设定、导入已建小火焰、预混/扩散/非绝热 FGM 小火焰参数、FGM 查表与标量输运/后处理、FGM 标准文件关键字、Premix 页参数与物性多项式、应变层流火焰速度、内燃机多循环与 FGM 标量后处理 | [[Fluent部分预混-启用与求解流程]] |
| §21.1 Using the Spark Model | #L75194-#L75261 | 建页 | 火花模型：瞬态、Species Transport（Volumetric）或预混 C/G 前提、最多 16 个火花、逐个启停、中心/初始半径/起始时间/持续时间/能量/火焰速度模型字段、缸内起燃角与循环换算、R14.5 旧 spark 模型切换 | [[Fluent火花模型-启用与火花设置流程]] |
| §21.2 Using the Autoignition Models | #L75262-#L75367 | 建页 | 自燃模型：knock 与 ignition delay 现象与适用发动机、与 Species Transport/Premixed/Partially Premixed 的兼容矩阵、Hardenburg 与 Generalized 相关性参数及默认值 | [[Fluent自燃模型-敲缸与诱导期模型选型对照]] |
| §21.3 Using the Crevice Model | #L75368-#L75459 | 建页 | 缝隙模型：TUI 启用 ring pack geometry、多环复制几何规则、Crevice Model Sources 欠松弛、求解与后处理（缸质量/缸压、crev.out 列含义、绘图导入格式） | [[Fluent缝隙模型-环组几何设置与求解流程]] |
| §22.1 NOx Formation | #L75472-#L76035 | 建页 | NOx 模型作燃烧后处理器：先算主燃烧（预混不兼容、SNCR 须先加 NH3/尿素），启 NOx 设路径/燃料流、入口给 NO/HCN/NH3/N2O 质量分数，稳态只解 NO 等 species 方程、瞬态选 Postprocess Pollutants，收敛到 1e-6；含各区参数、变量与湍流  | [[FluentNOx模型后处理流程]] |
| §22.2 Soot Formation | #L76036-#L76553 | 建页 | 碳烟模型启用与主燃烧耦合前提；一步/两步/Moss-Brookes/Hall/矩方法选型；Moss-Brookes 前驱体关联与默认曲线限制；后处理变量与入口边界 | [[Fluent碳烟模型启用与主燃烧耦合条件]] |
| §22.3 Using the Decoupled Detailed Chemistry Model | #L76554-#L76599 | 建页 | 解耦详细化学污染物后处理：稳态燃烧存盘→Decoupled Detailed Chemistry 导入 CHEMKIN→建 pollutant-mixture 并开 Stiff Chemistry Solver、关闭其他输运方程→ISAT 与入口边界→迭代后看质量分数 | [[Fluent解耦详细化学污染物后处理流程]] |
| §23.1 Overview | #L76616-#L76689 | 建页 | 气动噪声四类方法选型：直接法（近场、细网格、非反射边界）、FW-H（中远场、自由空间）、波方程（低马赫混合、封闭空间）、宽带源（仅诊断不预测声压） | [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]] |
| §23.2 Using the Ffowcs Williams and Hawkings Acoustics Model | #L76690-#L77247 | 建页 | FW-H 时域积分声学类比适用条件与前提、计算流程、声源/接收点/信号数据与默认值、声压信号自动修剪、声源面选择与通透面、声学源 FFT/CGNS 导出、SPL 为表面压力级 | [[FluentFW-H声学模型-积分法适用条件与流动求解前提]] |
| §23.3 Using the Acoustics Wave Equation Model | #L77248-#L77445 | 建页 | 声学波方程模型：低马赫数 LES/SBES/DES/SAS、常密度常声速、仅瞬态 2D 轴对称不适用；源掩模/海绵区、求解控制与初始化、后处理场变量；Kirchhoff 仅三维波方程在线算远程接收点 | [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]] |
| §23.4 Using the Broadband Noise Source Models | #L77446-#L77541 | 建页 | 宽带噪声源模型：RANS 源诊断不预测接收点声压，三步流程与模型常数，Acoustics 类别后处理变量速查 | [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]] |
| §23.5 Sponge Layers | #L77542-#L77619 | 建页 | 密度基海绵层：单相可压缩+压力基瞬态、二次混合函数过渡到远场密度、替代粘性基海绵层/NRBCs、多相不支持；设置步骤、推荐值、重叠规则与场变量 | [[Fluent密度基海绵层设置流程与场变量]] |
| §24.1 Introduction | #L77644-#L77839 | 建页 | DPM 总览：耦合/非耦合、稳态/非稳态追踪概念、体积分数与 Knudsen 数适用边界、模型兼容性限制（3 页） | [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]] |
| §24.2 Steps for Using the Discrete Phase Models | #L77840-#L78957 | 建页 | DPM 设置：源项更新、Parcel 释放与粒子数、追踪参数/格式/高分辨率、各物理模型启用前提与湍流耦合、DEM 碰撞与平均（19 页） | [[FluentDPM-连续相相互作用与源项更新]] |
| §24.3 Setting Initial Conditions for the Discrete Phase | #L78958-#L80879 | 建页 | 离散相初始条件：注射类型、颗粒类型与定律、Group/Cone/表面/体积/雾化器/File 注射、粒径分布、物性曳力/传热/破碎/旋转/随机轨道（18 页） | [[FluentDPM-注射类型与初始条件概述]] |
| §24.4 Setting Boundary Conditions for the Discrete Phase | #L80880-#L81287 | 建页 | 离散相边界条件：反射/捕获/逃逸/补射等类型与默认赋值、恢复与摩擦系数、壁面传热、壁面侵蚀模型（4 页） | [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]] |
| §24.5 Particle Erosion Coupled with Dynamic Meshes | #L81288-#L81495 | 建页 | 侵蚀/动态网格耦合：准稳态原理与式 24.13、专用入口与稳态限制、设置项/默认值、设置步骤与运行流程、运行循环中断与结果读取（5 页） | [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]] |
| §24.6 Modeling Lagrangian Wall Films | #L81496-#L81839 | 建页 | 壁膜模型设置：既有 8 页已覆盖；本批只读原文核对主去向页 lines 覆盖整节，未改其内容 | [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]] |
| §24.7 Setting Material Properties for the Discrete Phase | #L81840-#L82344 | 建页 | 离散相材料属性：材料类型与先行规则、物性平均系数、蒸发扩散、热物性、燃烧/脱挥发选项、各颗粒类型输入对照表（6 页） | [[FluentDPM-各颗粒类型物性输入对照表]] |
| §24.8 Solution Strategies for the Discrete Phase | #L82345-#L82528 | 建页 | 求解策略：非耦合/耦合选择（主去向）、耦合两相流设置流程、相间交换项欠松弛与线性增长、随机追踪次数、Reset 源项、随机数播种/模型清单/逐迭代开关/两开关表（9 页） | [[FluentDPM-非耦合与耦合追踪计算的选择]] |
| §24.9 Postprocessing for the Discrete Phase | #L82529-#L84179 | 建页 | 离散相后处理：功能总览、轨迹显示与采样、直方图/样本归并、汇总报告与逐步行、蒸发质量扩展、场变量清单、事件时间统计公式与变量、Djk、SCR 风险因子/参数/流程（35 页） | [[FluentDPM-离散相后处理功能总览]] |
| §24.10 Parallel Processing for the Discrete Phase Model | #L84180-#L84271 | 建页 | 并行 DPM：三种追踪模式选择与限制、Use DPM Domain 与负载均衡、Hybrid 复现性与源项累加顺序（3 页） | [[FluentDPM-并行追踪模式选择与使用限制]] |
| §25.1 Overview and Limitations | #L84288-#L84311 | 建页 | MPM 适用范围、颗粒尺度前提、限制；主目标页 sources 覆盖 §25.1–§25.2（#L84288-#L84318） | [[Fluent宏观颗粒模型MPM-适用条件与限制]] |
| §25.2 Loading the MPM add-on Module | #L84312-#L84339 | 建页 | 加载 MPM add-on 的 TUI 与菜单途径及加载后变化 | [[Fluent宏观颗粒模型MPM-加载与启用流程]] |
| §25.3 Setting up Macroscopic Particle Model Simulations | #L84340-#L84367 | 建页 | 稳态必须全部 cemented 且先注入，瞬态才允许颗粒运动 | [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]] |
| §25.4 Modeling Macroscopic Particles | #L84368-#L84891 | 建页 | MPM 跟踪、子步、松弛、曳力、碰撞、沉积、注入、吸引力与 Initialize MPM；6 页组，组首页挂整节范围 | [[Fluent宏观颗粒模型MPM-曳力模型选择]] |
| §26.1 Introduction | #L84918-#L84923 | 并入 | 章导语：先判流型、按相间耦合程度选模型（原“未建”已并入主流程页“章导语”小节，sources 覆盖 #L84918-#L84923） | [[Fluent多相流模型设置流程与体积分数格式]] |
| §26.2 Steps for Using a Multiphase Model | #L84924-#L86595 | 并入 | 多相设置 9 步、体积分数格式/界面防扩散/离散、浮力可压与反应、传质、边界与初始化；旧页扩写并新增 3 页 | [[Fluent多相流模型设置流程与体积分数格式]] |
| §26.3 Setting Up the VOF Model | #L86596-#L88271 | 建页 | VOF 伪瞬态/CLS、相与表面张力黏附、明渠流与波浪、局部紧致/显式子步、VOF-DPM 双向转换；7 页组 | [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]] |
| §26.4 Setting Up the Mixture Model | #L88272-#L89143 | 建页 | Mixture 相定义、IAC、滑移、漂移力、流型建模、Singhal 空化、半机理沸腾；2 页 | [[Fluent混合物模型设置与流型建模]] |
| §26.5 Setting Up the Eulerian Model | #L89144-#L90950 | 建页 | Eulerian 相定义、相间作用力（曳力及修正、非曳力）、湍流/传热设置、AIAD/GENTOP、DDPM/沸腾/Multi-Fluid VOF；组首页挂整节范围 | [[FluentEulerian模型相定义与相间作用力]] |
| §26.6 Population Balance Model | #L90951-#L92082 | 建页 | PBM 启用/方法/现象核/边界/求解/后处理与 UDF 宏；4 页 | [[Fluent群体平衡模型PBM-方法选择与现象核设置]] |
| §26.7 Setting Up the Wet Steam Model | #L92083-#L92308 | 建页 | 湿蒸汽启用、生长公式、EOS/RGP、边界初始化/解限、收敛策略、UDWSPF；3 页 | [[Fluent湿蒸汽模型设置与求解策略]] |
| §26.8 Solution Strategies for Multiphase Modeling | #L92309-#L93079 | 建页 | 通用与模型专属求解策略、稳定性控制/TUI 参数与默认值；4 页 | [[Fluent多相流求解策略-耦合求解与稳定性控制]] |
| §26.9 Multiphase Case Check | #L93080-#L93131 | 并入 | mphase-summary 与 VOF Check 算例检查 | [[Fluent多相流后处理与算例检查]] |
| §26.10 Postprocessing for Multiphase Modeling | #L93132-#L93423 | 并入 | 各模型专属后处理变量、速度/通量/焓/壁面力/流量报告；主去向页 sources 覆盖 §26.9–§26.10（#L93080-#L93423） | [[Fluent多相流后处理与算例检查]] |
| §27.1 Setup Procedure | #L93438-#L93515 | 建页 | 凝固/熔化模型启用流程与选项（Energy、solidification-melting、Include Lever Rule、back diffusion、compression、mushy zone、solidus/liquidus 等）；纯溶剂熔化潜热不能为 0；糊状区参数取值与过小阻尼导致振 | [[Fluent凝固熔化模型-设置流程与关键门槛]] |
| §27.2 Procedures for Modeling Continuous Casting | #L93516-#L93541 | 建页 | 连续铸造拉坯速度三种处理：手动指定/全域 patch（Compute Pull Velocities 禁用）、全程由 Fluent 计算（昂贵，仅强依赖液固界面位置时推荐）、首次迭代计算一次后禁用该选项 | [[Fluent连续铸造-拉坯速度的三种建模策略选择]] |
| §27.3 Modeling Thermal and Solutal Buoyancy | #L93542-#L93569 | 建页 | 热/溶质浮力启用流程：重力开启、能量/组分输运、密度模型（Boussinesq 或可压缩/理想气体等）、material properties 的 thermal expansion coefficient 与 species 的 solute expansion coefficient，浮力项与压 | [[Fluent凝固热浮力与溶质浮力-启用流程与条件]] |
| §27.4 Solution Procedure | #L93570-#L93587 | 建页 | 液相分率欠松弛因子 α_β 的更新式 β_{n+1}=β_n+α_β Δβ；对强耦合凝固问题通常需降低，并说明降低后的影响 | [[Fluent液相分率欠松弛-更新公式与降低时机]] |
| §27.5 Postprocessing | #L93588-#L93613 | 建页 | Solidification/Melting 后处理变量（Liquid Fraction、Solidification/Melting Time、Liquidus Temperature、Solidus Temperature 等）及可用条件；引用原书图 27.4 | [[Fluent凝固熔化-后处理变量与可用条件速查]] |
| §28.1 Overview and Limitations | #L93622-#L93681 | 建页 | 内禀 FSI 是结构模型与流体流动之间的双向/单向耦合；单向/双向与稳态/瞬态选择；结构模型支持的单元类型（多面体排除）；限制与不支持功能清单（UDF/平台/网格/动网格等） | [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]] |
| §28.2 Setting Up an Intrinsic Fluid-Structure Interaction (FSI) Simulation | #L93682-#L93991 | 建页 | 17 步完整设置流程（双精度、固体区、结构模型、弹性模量/泊松比/热膨胀/起始温度、壁面位移边界、动网格、求解控制、初始化、后处理）；结构求解器默认 BCGSTAB、GMRES 回退与最大内迭代 500；结构模型启用时写 case/data 仅支持 CFF；非协调界面仅支持流固、不支持固-固 | [[Fluent内禀FSI-完整设置流程]] |
| §29.1 Limitations | #L94012-#L94043 | 建页 | 欧拉壁膜 EWF 仅 3D、单组分、单组分流体；与 VOF/辐射等模型需 UDF 修改边界条件、挡板零厚度交界与孤立膜壁不共边、不兼容非协调界面/重叠网格/一般网格操作/运动变形网格/拉格朗日壁膜；启用后 Wall 的 wall-film 选项不出现 | [[Fluent欧拉壁膜-限制与不兼容功能速查]] |
| §29.2 Overview of Using the Eulerian Wall Film Model | #L94044-#L94081 | 建页 | EWF 建模七步总流程；网格/区域操作尽量在设置 EWF 前完成；Make Polyhedra 自动禁用再自动重启用、cell zone Merge/Separate 需手动重启用、face zone Merge/Separate 保留 EWF 但相关壁膜需手动重启用并重新初始化，三者丢弃已有液膜数 | [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]] |
| §29.3 Setting Eulerian Wall Film Model Options | #L94082-#L94281 | 建页 | Solve Momentum/Energy/Scalar、DPM Coupling、Phase Coupling、Treat Sharp Edge 等模型选项与可用条件；Momentum Options 的 Analytical Solution 与 Momentum Equation 各力项（Sp | [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]] |
| §29.4 Setting Eulerian Wall Film Solution Controls | #L94282-#L94367 | 建页 | 时间离散（First/High Order Explicit、First/Second Order Implicit；高阶显式默认阶数 2）、空间迎风选项、Maximum Thickness、Coupled Solution、Curvature Smoothing；稳态也需膜时间步或自适应步，Inc | [[Fluent欧拉壁膜-求解控制参数与时间步速查]] |
| §29.5 Setting Eulerian Wall Film Boundary, Initial, and Source Term Conditions | #L94368-#L94591 | 建页 | 膜壁指定（Eulerian Film Wall）与膜壁边缘对称/周期/出口判定；Boundary Type 输入量、移动壁相对量与 Flow Momentum Coupling 双向/单向；Source Terms 仅 Initial Condition 下可用；Phase Change 三模型与接 | [[Fluent欧拉壁膜-膜壁边界与初始条件速查]] |
| §29.6 Coupling of Eulerian Wall Film with the VOF Multiphase Model | #L94592-#L94609 | 建页 | EWF 与 VOF 耦合六步启用流程：设 EWF 与 VOF → 启用 Phase Coupling → 启用 VOF Coupling → 选 Transition Base（Volume Fraction/Height Fraction）→ 进 Wall 的 Wall Film → 在 VOF  | [[Fluent欧拉壁膜-与VOF耦合的启用流程]] |
| §29.7 Postprocessing the Eulerian Wall Film | #L94610-#L94719 | 建页 | EWF 后处理变量按启用条件分类（始终可用基础量；Solve Energy/Scalar/Momentum、非常数密度；DPM、分离/剥离、相变、相积聚、VOF Coupling 条件变量）；Flux Reports 提供 Film Mass Flow Rate 与 Film Heat Transf | [[Fluent欧拉壁膜-后处理变量与启用条件速查]] |
| §30.1 Simulating the Electric Potential Field | #L94732-#L94801 | 建页 | 电势模型启用、限制与边界设置流程（P-02）；Specified Flux / Specified Value / Coupled 边界与 Contact Resistance（P-04） | [[Fluent电势模型-启用与边界设置流程]] |
| §30.2 Simulating the Lithium-ion Battery | #L94802-#L94995 | 建页 | 详细锂离子电池模型：全电极/固液分区限制（P-01）；15 步设置流程（P-02）；Butler-Volmer 与平衡电势参数（P-04） | [[Fluent锂离子电池-启用与设置流程]] |
| §30.3 Setting the Electrolysis and H2 Pump Model | #L94996-#L95578 | 建页 | 电解与 H2 泵：几何区域识别；启用与分区设置流程；Model 页选项；Parameters 页电化学参数；Resolved 与 Unresolved 膜电极层方法（P-05）；初始化阶段关闭电化学源项策略 | [[Fluent电解与H2泵-启用与分区设置流程]] |
| §30.4 Postprocessing Electric Potential Field and Li-ion Battery Quantities | #L95579-#L95648 | 建页 | 电势、电解与 H2 泵、锂离子电池/电池模型后处理变量清单（P-04） | [[Fluent电势与锂电-后处理变量清单]] |
| §31.1 Introduction | #L95657-#L95712 | 建页 | 电池模型总览、NTGK/DCIR、ECM、Newman P2D 三种子模型选型与总体流程（P-05） | [[FluentMSMD电池模型-三种子模型选型与建模流程]] |
| §31.2 Using the MSMD-Based Battery Models | #L95713-#L98637 | 建页 | MSMD 电池模型全节：Battery Model 对话框各页、Model Options 求解方法与 ROM/子步、限制清单、导电区与电接触、CHT/FMU-CHT 耦合热源、NTGK/DCIR/ECM/Newman P2D 参数与查表、User-Defined 电化学模型、UDF/Advance | [[FluentMSMD电池模型-设置流程总览]] |
| §32.1 Using the PEMFC Model | #L98656-#L100102 | 建页 | PEMFC 附加模块：仅三维双精度、各向异性组分扩散率不兼容；安装位置/加载入口；Model 选项卡开关与前提；各向异性电子电导率以 UDS diffusivity 施加；电气系统三种外端子与 UDS-0 电压/电流边界、接触电阻单侧施加；冷却通道自动混合材料；入口条件计算器；UDS 0–4 与 U | [[FluentPEMFC附加模块-三维双精度与不兼容项]] |
| §32.2 Using the Fuel Cell and Electrolysis Model | #L100103-#L100992 | 建页 | Fuel Cell and Electrolysis 模型：PEMFC/SOFC/SOEC 分支与默认；电解模式阳极负电压约定；孔隙堵塞修正 (1−s)^r；电流收集器允许固体/流体/多孔区及 UDS Diffusivity `user-defined cond::fuelcells`；Sugges | [[Fluent燃料电池电解模型-模型选项与默认状态速查]] |
| §32.3 Using the Solid Oxide Fuel Cell With Unresolved Electrolyte Model | #L100993-#L101445 | 建页 | SOFC 未解析电解质附加模块：加载入口与三维双精度/不兼容项；首次启用自动切换的求解与组分设置；Eq 32.2 电导率温度式与 1073–1373 K 适用范围；Model Parameters 与 Electrochemistry 默认值速查；式 32.3 迂曲度缩放与 Knudsen r_e； | [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]] |
| §33.1 Introduction | #L101462-#L101467 | 建页 | §33.1/§33.2.1：MHD 研究外加电磁场与导电流体的相互作用，支持 DC/AC 外场及 DPM、VOF、Eulerian 多相；感应/电势方程可扩到固体区但多相只在 mixture 域求解。 | [[FluentMHD模型-导电流体定义兼容范围与求解域]] |
| §33.2 Implementation | #L101468-#L101519 | 并入 | §33.2：感应/电势方程经 UDS 求解，其余 MHD 变量存 UDM；按 UDF 钩子查 UDS 通量、扩散、源项、非稳态项、每迭代更新及动量/能量/DPM 源项分工。 | [[FluentMHD实现-UDF钩子与方程变量分工速查]] |
| §33.3 Using the Ansys Fluent MHD Module | #L101520-#L101849 | 建页 | §33.3 导航：MHD 模块位于 addons/mhd，加载后经 MHD Model 完成启用、方法选择、外场 B0、边界条件与求解控制；初始化只清 MHD 标量和多数内存而保留外场，迭代可由已收敛流场起步，后处理查向量场与 UDM。 | [[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]] |
| §33.4 Guidelines For Using the Ansys Fluent MHD Model | #L101850-#L101971 | 建页 | §33.4：MHD 标准流程 10 步——启动 Fluent、读网格/case、TUI 加载模块、进入 MHD Model、选方法、Patch 或 Import 外磁场、设材料与壁面边界、设求解控制并初始化、Run Calculation、Contours/Vectors 后处理。 | [[FluentMHD建模流程-从加载模块到后处理]] |
| §33.5 Definitions of the Magnetic Field | #L101972-#L101985 | 建页 | §33.5 式(33.1)(33.2)：时变磁场 = 平均矢量 + 幅值矢量余弦项（或余弦除以其绝对值成方波）；传播矢量由波长与 x/y/z 方向余弦构成，非移动场为零，正弦/方波共用其定义。 | [[FluentMHD外加磁场-正弦与方波磁场定义式]] |
| §33.6 External Magnetic Field Data Format | #L101986-#L102025 | 建页 | §33.6 表：首行 MAG-DATA，第2行点数 nX nY nZ，随后 x/y/z 范围三行，第6行 nAC 与 Freq，其余行为各点磁场实部/虚部六分量；nAC=0 为静场、1 为 AC，DC+AC 混合时整段重复。 | [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]] |
| §34.1 Installing the Continuous Fiber Module | #L102068-#L102071 | 建页 | §34.1–§34.2：模块位于 addons/fiber，须已设置或读入有效 case；经 Fiber Model 或 TUI 模块号 2 加载。预置源项问询：新 case 可答 yes；已有 case 答 no 以免覆盖。遇 mixture 且干法纺丝答 yes。路径变化后用 UDF Libra | [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] |
| §34.2 Loading the Continuous Fiber Module | #L102072-#L102123 | 建页 | §34.1–§34.2：模块位于 addons/fiber，须已设置或读入有效 case；经 Fiber Model 或 TUI 模块号 2 加载。预置源项问询：新 case 可答 yes；已有 case 答 no 以免覆盖。遇 mixture 且干法纺丝答 yes。路径变化后用 UDF Libra | [[Fluent纤维模块加载-有效case前提交互应答与重载速查]] |
| §34.3 Getting Started With the Continuous Fiber Module | #L102124-#L102181 | 建页 | §34.3：把 User-Defined Memory 的位置数增至 8，初始化流场以正确分配 UDM，并在 Function Hooks 的 Adjust 选 fm_adjust::fiber；再逐 fluid zone 在 Fluid 对话框勾 Source Terms，为质量、动量、能量与 D | [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] |
| §34.4 Fiber Models and Options | #L102182-#L102247 | 建页 | §34.4.1–§34.4.5 选型：聚合物可熔融而不热破坏选 Melt Spun，可溶剂液化或工艺含溶剂选 Dry Spun；流动受纤维强影响选交互；错流冷却/干燥重要选 Include Lateral Drag；P-1/DO 下可考虑纤维辐射交互；高拉伸速率且大黏度时可考虑黏性加热。 | [[Fluent纤维模型-熔融纺干法纺及物理选项选型]] |
| §34.5 Fiber Material Properties | #L102248-#L102337 | 建页 | §34.5：所有纤维共用同一纤维材料，一次模拟不能混用不同材料；在 Create/Edit Materials 以 Material Type=fluid 定义 Polymer（干法另选 Solvent 与溶剂蒸气组分）。物性分布在 Create/Edit Materials 与 Fiber Mod | [[Fluent纤维材料-单一fluid口径与物性字段速查]] |
| §34.6 Defining Fibers | #L102338-#L102683 | 建页 | §34.6.1、§34.6.4：纤维组主输入含起点、每组纤维数、喷嘴直径、单喷嘴质量流率、温度、溶剂质量分数、收卷点及速度或力，并需网格参数。定义流程依次设名称、类型、起点、每组纤维数、直径、每孔流量、温度、溶剂分数、收卷点、边界条件与网格；每组数对整条注射统一生效，流量按单孔而非总流量。 | [[Fluent纤维注射属性-定义流程与单孔口径]] |
| §34.7 User-Defined Functions (UDFs) for the Continuous Fiber Model | #L102684-#L102843 | 建页 | §34.7：复制整个 fiber 目录到工作目录，编辑 fiber/src/fiber_fluent_interface.c 底部所需函数（不得改名或改头文件）；Linux 在 fiber 下 make，Windows 用 VS .NET 提示符设 FLUENT_INC/FLUENT_ADDONS； | [[Fluent纤维UDF-模板定制编译与属性启用流程]] |
| §34.8 Fiber Model Solution Controls | #L102844-#L102907 | 建页 | §34.8：可分别启停纤维动量、能量与组分方程并设离散格式、欠松弛；每条方程有独立收敛阈值，所有残差低于阈值才停；Check Convergence 关闭则跑满指定迭代；Reporting Interval=0 只输出最后一步；Flow-Fiber 耦合时设定每多少步 Fluent 迭代更新纤维；源 | [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]] |
| §34.9 Postprocessing for the Continuous Fibers | #L102908-#L103123 | 建页 | §34.9：Contours 有 fiber-location（0 到单元内纤维单元数），Fiber Mesh 显示 Nodes/Edges 与线宽；交换项含 fiber 质量、x/y/z 动量、能量与 DOM 吸收/发射源项，仅耦合计算时更新；TUI print-xy 导出变量；Fiber Dis | [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]] |
| §35.1 Defining a ROM | #L103138-#L103213 | 建页 | §35.1：2024 R2 的 ROM 仅适用稳态、牛顿流体、无激波 Ma<1、无辐射。控制台 define/models/addon-module/11 加载，初始化或读 data，建输入参数与至少一个输出参数，再在 Reduced Order Model 对话框选 Variables/Zones | [[FluentROM定义-启用插件到选择变量区域流程]] |
| §35.2 Reduced Order Model (ROM) Evaluation in Fluent | #L103214-#L103299 | 建页 | §35.2：Workbench 对 ROM Builder 单元 Export ROM 存 romz（不可导入产生它的同一实例）；Fluent Setup 单元 Import ROM 并 Update Project；打开 Solution，ROM Edit... 的 Evaluate 标签输入允许 | [[FluentROM评估-从WorkBench导入到Fluent评估流程]] |
| §35.3 Exporting Reduced Order Model (ROM) Results from Fluent | #L103300-#L103323 | 建页 | §35.3：用 Write Profiles（Write Profile）对话框把 ROM 标量值导出为 Profiles。Workbench 内的 Fluent 走 File→Export→Profile...，stand-alone Fluent 走 File→Write→Profile...； | [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]] |
| §35.4 ROM Limitations | #L103324-#L103361 | 建页 | §35.4：启用前至少 1 个输入参数和 1 个输出参数；interface zones 不可用；3D ROM 不支持几何参数更新；仅稳态；不支持燃烧、辐射、移动/变形网格及经 Fluent 做 ROM 参数优化。Expression/User-Defined 报告定义不能用于 ROM 变量；不建议 | [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]] |
| §36.1 Overview of Using the Solver | #L103410-#L103531 | 建页 | 两类求解器（压力基/密度基）及算法（segregated/coupled、implicit/explicit）选型三要素：模型可用性、流况性能、网格规模与内存；模型可用性清单 | [[Fluent求解器导言-压力基与密度基及算法选型]] |
| §36.2 Choosing the Spatial Discretization Scheme | #L103532-#L103761 | 建页 | 空间离散格式选择 | [[Fluent空间离散格式的选择]] |
| §36.3 Pressure-Based Solver Settings | #L103762-#L104257 | 建页 | 压力-速度耦合算法与欠松弛；本页为 §36.3 整节主去向页，sources.lines 单条覆盖 §36.3 全段 L103762–L104257；§36.3.4 见下行 NITA 页、§36.3.5–§36.3.6 见下下行压力基设置页 | [[Fluent压力速度耦合算法与欠松弛]] |
| §36.4 Density-Based Solver Settings | #L104258-#L104509 | 并入 | 密度基设置总览：Solution Methods 可选组合、Solution Controls 可设项；本页为 §36.4 整节主去向页，sources.lines 单条覆盖 §36.4 全段 L104258–L104509；§36.4.3–§36.4.6 见 CASM 页、§36.4.7 见 FA | [[Fluent密度基求解器-CFL库朗数与通量格式]] |
| §36.5 Setting Algebraic Multigrid Parameters | #L104510-#L104753 | 建页 | AMG 循环类型、判据、稳定化方法、固定/柔性周期参数、粗化、光滑器、FAS 参数对照表 | [[Fluent代数多重网格AMG-循环类型与粗化松弛参数]] |
| §36.6 Setting Solution Limits | #L104754-#L104823 | 建页 | 求解限值项含义与正性速率限制、重置默认 | [[Fluent求解限制-绝对压力温度与正性速率限制]] |
| §36.7 Setting Multi-Stage Time-Stepping Parameters | #L104824-#L104867 | 建页 | 多阶段默认系数、耗散/粘性更新复选项、阶段数 TUI | [[Fluent多阶段时间推进-阶段系数与耗散粘性更新]] |
| §36.8 Selecting Gradient Limiters | #L104868-#L104907 | 建页 | 梯度限制器三类型、三限制方向、滤波开关的选型对照 | [[Fluent梯度限制器-类型限制方向与滤波]] |
| §36.9 Initializing the Solution | #L104908-#L105043 | 并入 | 初始化导语：三种全流场初始化、补丁前先全流场初始化、UDRGM/UDF 密度/解依赖表达式先标准初始化；本页为 §36.9 整节主去向页，sources.lines 单条覆盖 §36.9 全段 L104908–L105043；§36.9.2 见区域补丁页 | [[Fluent标准初始化-初值来源与重置口径]] |
| §36.10 Full Multigrid (FMG) Initialization | #L105044-#L105127 | 建页 | FMG 初始化流程、默认参数、调参策略、密度基 Viscous FMG/物种反应初始化 | [[FluentFMG初始化-默认参数与调参判据]] |
| §36.11 Hybrid Initialization | #L105128-#L105209 | 建页 | Hybrid 默认适用与 Standard 的默认边界、More Settings 设置、多孔介质限制 | [[Fluent混合初始化-默认适用与多孔介质限制]] |
| §36.12 Performing Steady-State Calculations | #L105210-#L105339 | 建页 | 稳态运行：Number of Iterations、Reporting Interval 兼作残差收敛检查频率及不影响定义；Profile Update Interval 默认 1；Reset Data 重新初始化 | [[Fluent稳态运行-Profile更新间隔与数据重置口径]] |
| §36.13 Performing Time-Dependent Calculations | #L105340-#L106147 | 建页 | 瞬态适用场景；求解器/湍流模型与其耦合方式可不同但要适配特殊物理与时间步；本页为 §36.13 整节主去向页，sources.lines 单条覆盖 §36.13 全段 L105340–L106147；§36.13.4–§36.13.6 见下三行 | [[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]] |
| §36.14 Performing Calculations with a Pseudo Time Method | #L106148-#L106362 | 建页 | 伪时间方法：Local vs Global Time Step 适用与不适用清单、自动/用户时间尺度、长度尺度方法、固相时间尺度 | [[Fluent伪时间方法-局部与全局时间步及松弛]] |
| §36.15 Monitoring Solution Convergence | #L106363-#L106689 | 建页 | 残差监控参数速查：存储 1000、归一化/缩放、收敛准则四选项（含适用求解器）、绘图点数、后处理残差保留 | [[Fluent残差监控参数速查]] |
| §36.16 Convergence Conditions | #L106690-#L106793 | 建页 | 收敛条件：条件/组合选项、Ignore 与 Use 次数、Np 残差与停止判据 | [[Fluent收敛条件-Res-m报告定义残差与停止判定]] |
| §36.17 Executing Commands During the Calculation | #L106794-#L106943 | 建页 | Execute Commands：Active 列、Repeatedly（Every+When 五种）、Once（At+Number）、At End、命令文本/宏、宏定义与读写 | [[FluentExecuteCommands-When选项与执行时机速查]] |
| §36.18 Automatic Initialization of the Solution and Case Modification | #L106944-#L107099 | 建页 | 自动初始化与算例修改：三初始化方法、迭代计数归零、提示回复、Original Settings 先于首迭代、命令顺序与导入导出 | [[Fluent自动初始化与算例修改-设置顺序与重置口径]] |
| §36.19 Animating the Solution | #L107100-#L107411 | 建页 | 求解动画：五步创建、五存储类型、对象清单、回放控制、.cxa/.hmf/.png 等导出、视频格式、读回 | [[Fluent求解动画-存储类型与回放导出速查]] |
| §36.20 Checking Your Case Setup | #L107412-#L107813 | 建页 | Check Case 触发、问题分级（设置问题/仅最佳实践建议）、五标签、Automatic 与 Manual 分工、放弃保存退出丢失改动 | [[Fluent案例检查CaseCheck-建议分类与实施分工]] |
| §36.21 Convergence and Stability | #L107814-#L108053 | 建页 | 收敛与稳定性诊断树：残差不可信→稳态/瞬态分步→数值方法（AMG/多阶段/伪时间/劣质网格/WFGC/能量噪声滤波）→工具确认；停止边界 | [[Fluent收敛与稳定性-残差判读与逐方程开关]] |
| §36.22 Solution Steering | #L108054-#L108264 | 建页 | 解导向：启用条件（密度基隐式稳态）、五流型、两阶段策略与 FMG、分页详细参数 | [[Fluent解导向SolutionSteering-流型分档与两阶段策略]] |
| §37.1 Introduction to the Fluent GPU Solver | #L108297-#L108300 | 建页 | Fluent Native GPU Solver 简介与定位：原生 GPU 求解器与传统 CPU 求解器并列，需匹配 GPU 与驱动 | [[FluentGPU求解器定义与驱动要求]] |
| §37.2 Supported GPUs and Drivers | #L108301-#L108310 | 建页 | 支持的 GPU 型号/显存与驱动版本要求速查 | [[FluentGPU求解器定义与驱动要求]] |
| §37.3 Basic Steps for CFD Analysis Using the Fluent GPU Solver | #L108311-#L108336 | 建页 | GPU 求解器基本 CFD 分析流程：读入/设置/计算/后处理各步与 CPU 协作分工 | [[FluentGPU求解器基本分析流程]] |
| §37.4 Starting the Fluent GPU Solver | #L108337-#L108412 | 建页 | 启动 Fluent GPU 求解器的命令行/界面选项与启动参数 | [[FluentGPU求解器启动与退出流程]] |
| §37.5 Exiting the Fluent GPU Solver | #L108413-#L108416 | 建页 | 退出 GPU 求解器的方式与会话结束行为 | [[FluentGPU求解器启动与退出流程]] |
| §37.6 Graphical User Interface (GUI) | #L108417-#L108422 | 建页 | GPU 求解器的 GUI 可做设置与后处理、求解在 GPU 上执行 | [[FluentGPU求解器CPU进程与界面规则]] |
| §37.7 Using CPU Processes for Setup and Postprocessing | #L108423-#L108428 | 建页 | 用 CPU 进程承担设置向导与后处理，GPU 负责数值计算 | [[FluentGPU求解器CPU进程与界面规则]] |
| §37.8 Reading Fluent Case Files Into the Fluent GPU Solver | #L108429-#L108438 | 建页 | 读入 Fluent case 文件进入 GPU 求解器时的自动转换与禁用规则 | [[FluentGPU求解器读入Case的自动转换与禁用规则]] |
| §37.9 Features Supported by the Fluent GPU Solver | #L108439-#L108786 | 建页 | GPU 求解器支持的功能、模型、边界条件与设置范围全清单 | [[FluentGPU求解器支持的功能与设置范围速查]] |
| §37.10 Fluent GPU Solver Limitations | #L108787-#L108840 | 建页 | GPU 求解器限制清单与与 CPU 求解器口径偏差速查 | [[FluentGPU求解器限制与口径偏差速查]] |
| §37.11 Transitioning from a Steady-State Solution to a Transient Calculation | #L108841-#L108854 | 建页 | 由稳态解转为瞬态计算的步骤与注意（稳态流场作为瞬态初场） | [[FluentGPU求解器稳态解转瞬态流程]] |
| §37.12 Troubleshooting Cases | #L108855-#L108888 | 建页 | GPU 求解器故障排查树：发散/不稳定/报错症状与处理分支 | [[FluentGPU求解器发散与性能问题排查]] |
| §37.13 Resolving GPU Solver Performance Issues | #L108889-#L108928 | 建页 | 解决 GPU 求解器性能问题：GPU 利用率、数据传输、精度与内存因素 | [[FluentGPU求解器发散与性能问题排查]] |
| §37.14 GPU Memory Usage | #L108929-#L108948 | 建页 | GPU 显存用量估算与降低显存占用的手段 | [[FluentGPU求解器GPU显存用量估算与降存]] |
| §38.1 Using Adaption | #L108961-#L109046 | 建页 | 网格自适应（求解自适应）的优势/用途、透平叶栅五步实例与使用准则（先合理收敛、选对变量、勿过度细化、保存 case/data、并行负载均衡等）；子页记叶栅实例 | [[Fluent求解自适应网格使用准则与适用边界]] |
| §38.2 Refining and Coarsening | #L109047-#L109580 | 建页 | 细化/粗化设置总流程：Manual/Automatic、General Adaption Controls（PUMA/2.5D PUMA/hanging node、Reconstruct Geometry、Adaption Interval、Min/Max Cell Count、质量限值）、Mana | [[Fluent网格细化与粗化设置流程]] |
| §38.3 Adaption Examples | #L109581-#L109706 | 建页 | 四类自适应实例：Boundary Cell Register（体积距离/增长因子）、Region Cell Register、Field Variable Cell Register（缩放梯度阈值 0.3–0.5 或 0.7–0.9 等）、Expression Adaption | [[Fluent网格自适应实例]] |
| §38.4 Geometry-Based Adaption with the Hanging Node Method | #L109707-#L109762 | 建页 | 基于几何的悬挂节点法自适应：基础网格、Hanging Node 对话框中投影传播层级、投影方向、Background Mesh、Disable 等参数与步骤 | [[Fluent悬挂节点法几何自适应流程]] |
| §39.1 Using Surfaces | #L109797-#L110726 | 建页 | Surfaces 全类型与创建入口总览（Zone/Partition/Imprint/Point/Structural Point/Line-Rake/Plane/Quadric/Iso-Surface/Iso-Clip/Transform/Expression Volumes），以及分组、重命名/ | [[Fluent数据表面类型总览与创建入口速查]] |
| §39.2 Using Cell Registers | #L110727-#L111262 | 建页 | Cell Registers 定义、用途（自适应/patch/删单元/后处理）、随 case 保存、上限 16、命名规则、并行核数差异、Overlays；Region/Boundary/Variable Limiter/Field Variable/Residuals(仅压力基)/Volume/Yp | [[Fluent单元寄存器类型与用途总览]] |
| §40.1 Basic Graphics Generation | #L111293-#L112916 | 建页 | 图形对象分持久（随 case 保存）与非持久（默认隐藏、Edit/全局对话框入口）；数据缺失处理；[Out of Date] 刷新与右键菜单失效处理。并含性能预设入口、网格显示/颜色、真实材质渲染、网格透明与收缩、等值线与 profile、矢量、迹线及导出、LIC、Scene、Sweep Surfa | [[Fluent图形显示对象-持久与非持久及刷新规则]] |
| §40.2 Customizing the Graphics Display | #L112917-#L114237 | 建页 | 嵌入仪表盘：自动/手工嵌入、Dashboard 定义对话框、布局保存与动画限制；Overlays、多窗口同步、边界标记、标题/图例/注释；Colormap 类型与刻度设置；光照 Gouraud/Phong/Flat 与平滑着色条件；渲染选项与隐藏面剔除。 | [[Fluent嵌入仪表盘-布局保存与动画限制]] |
| §40.3 Enhanced Graphics Visual Effects | #L114238-#L114333 | 建页 | 三种性能预设（Automatic/Enhanced Graphics/Enhanced Performance）对 Graphics Effects 与 Fast Interactive Display 的开关；Fast Interactive 的启用条件、鼠标交互对象消失与 Minimum Fra | [[Fluent图形性能-增强效果预设与FastInteractive禁用条件]] |
| §40.4 Realistic Rendering Using Raytracing | #L114334-#L114675 | 建页 | Raytracing Display 对话框的启用与显示设置；动画两条路径；保存含嵌入图的真实感图片；正交视图、单色保存、2D 窗口、关键帧动画等限制与适用范围。 | [[Fluent光线追踪渲染-启用入口与限制]] |
| §40.5 Controlling the Mouse Button Functions | #L114676-#L114765 | 建页 | 鼠标按键功能分配：Box Select 三态、Pan、Probe、Roll-Zoom、Rotate、Set View Center、Zoom 等可分配功能表；滚轮、探针与 3Dconnexion 注意事项。 | [[Fluent图形窗-鼠标按键功能速查]] |
| §40.6 Viewing the Application Window | #L114766-#L114777 | 建页 | 工具栏、任务页、控制台、图形窗口等组件的显隐开关，以及永不隐藏的部分；与 §40.7 同页。 | [[Fluent界面-应用窗口显隐与距离角度测量]] |
| §40.7 Measuring Distance and Angle | #L114778-#L114819 | 建页 | Measure 对话框的入口、选项、两点距离/三点角度选择与清除方法；与 §40.6 同页。 | [[Fluent界面-应用窗口显隐与距离角度测量]] |
| §40.8 Controlling the Display State and Modifying the View | #L114820-#L115250 | 建页 | Display State 与 View 的保存范围：state 含视图/投影/光照等属性，除 view 外作用于所有用户窗口；view 存入 case，默认名视图读取时自动重算；镜像与周期重复不随 view 保存。 | [[Fluent显示状态与视图-镜像周期不随view保存]] |
| §40.9 Advanced Scene Composition | #L115251-#L115458 | 建页 | 高级场景编排：对象选择与类型、Display Properties、Transformations（不累积）、Iso-Value 取新值、Pathline Attributes 步数、删除对象与边界框设置。 | [[Fluent高级场景编排-对象显隐变换与边界框速查]] |
| §40.10 Animating Graphics | #L115459-#L115630 | 建页 | 关键帧动画（Scene Animation）的帧号与插值规则、添加覆盖陷阱、关键帧不可新增几何体、兼容性限制、播放模式；Key Frames / Picture Files / MPEG 三种写出格式。 | [[Fluent关键帧动画-帧号插值与三种写出格式]] |
| §40.11 Histogram and XY Plots | #L115631-#L116214 | 建页 | XY 图、残差图、直方图、周向平均图与 Profile XY 图的数据来源与选项；Plot Data Sources 统一按 SI 单位；XY 文件格式；坐标轴与曲线外观；节点值与单元值的选择判据。 | [[FluentXY图与直方图-数据来源与选项速查]] |
| §40.12 Fast Fourier Transform (FFT) Postprocessing | #L116215-#L116651 | 建页 | FFT 输入限制、主因子 FFT 点数上限与允许点数表、信号裁剪与分段平滑；四种窗函数定义（默认 None）；单边谱 PSD/Magnitude、倍频程带、SPL 与声幅值级、A/B/C 计权及 A 计权适用响度；X/Y 轴函数与输出；Ansys Sound 指标与输出文件。 | [[FluentFFT后处理-输入限制与轴函数速查]] |
| §40.13 Cumulative Force, Moment, and Coefficients Plots | #L116652-#L116699 | 建页 | Cumulative Plot 四类输出（力/力矩/系数/混合）、Direction 与 Number of Divisions（切片垂直于 Direction，切片数为穿过所选壁面的数量）；Force Statistics 开启后才可用平均值替代瞬时值。 | [[Fluent累积力与力矩图-类型方向与切片口径速查]] |
| §41.1 Reporting Conventions | #L116736-#L116749 | 建页 | 2D 积分量按单位深度 1 m 计，仅能在 Reference Values 手改 Depth；DPM 与 fluid massflow 输入恒按 1 m 深并随 Reference Depth 缩放（Depth=0.5 m 时体积积分质量流减半）；轴对称按弧度角计；Depth 单位独立于 Leng | [[Fluent二维与轴对称积分量-单位深度与弧度口径]] |
| §41.2 Monitoring and Reporting Solution Data | #L116750-#L117483 | 建页 | §41.2 导航：报告定义在每次迭代/时间步末计算一个量或一组值，可分表面、体积、力/力矩、通量、网格、气动阻尼、DPM、UDF、表达式九类；报告文件写盘、报告图显示，时间平均在瞬态中须按时间步或流动时间取样。 | [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]] |
| §41.3 Creating Output Parameters | #L117484-#L117571 | 建页 | §41.3：输出参数是多种报告/报告定义生成的单值，用于跨 case 比较或优化目标；从 Parameters 或报告对话框创建，多选面/区只生成一个综合值，Average Over 必须为 1；More 菜单可删除、改名、打印控制台或写文件。 | [[Fluent输出参数-41.3单值报告来源与保存管理]] |
| §41.4 Fluxes Through Boundaries | #L117572-#L117831 | 建页 | §41.4 导航：Flux Reports 仅在边界算质量流、总热/显热、辐射、压力功、黏性功、液膜与电流等；能流只含边界+DPM+用户源，其他体积源会表现为净不平衡；各模型分支看专门页。 | [[Fluent边界通量报告-41.4通用选项与模型分支总览]] |
| §41.5 Forces on Boundaries | #L117832-#L117923 | 建页 | 力报告 Options（Forces/Moments/Center of Pressure）；壁面可含多孔壁；Save Output Parameter 可用但 CoP 为坐标集合不可保存；输出 pressure/viscous/total 力与系数；CoP 定义（绕该点压力力矩为零）；系数依赖 R | [[Fluent力报告-压力中心定义与不能保存为输出参数]] |
| §41.6 Projected Surface Area Calculations | #L117924-#L117949 | 建页 | Projected Surface Areas 对话框（方向 X/Y/Z、面、Min Feature Size）；从初始值逐次减半 Min Feature Size，直至 Area 不再变化（或内存上限）的收敛判据；仅 3D。 | [[Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据]] |
| §41.7 Surface Integration | #L117950-#L118009 | 建页 | 面积分报告类型列表、自定义矢量/相/场变量/面选择；写出与保存；质量加权 vs 面积加权的适用口径——质量加权反映通量变化、面积加权反映组分浓度等量变化；均匀性指数 1 为最高；面积分流量精度低于 Flux Reports；零面积面建议 facet/vertex average。 | [[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]] |
| §41.8 Volume Integration | #L118010-#L118055 | 建页 | 体积分报告类型（Volume、Sum、2D 轴对称专用 Sum*2Pi、Maximum、Minimum、Volume Integral、Volume-Average、Mass、Mass Integral、Mass-Average）及输入项（Field Variable、Phase、Cell Zone | [[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]] |
| §41.9 Efficiency Calculations | #L118056-#L118137 | 建页 | §41.9：Device Efficiency 在 Results→Reports→Efficiency 选等熵/多变、膨胀/压缩、总总/总静/静静；Named Expressions 的 Reduction 函数可算两效率。仅限可压缩理想气体、单组分真实气体或湿蒸汽；多进出口合成单一平均流股。 | [[Fluent效率计算-41.9设备效率与命名表达式入口]] |
| §41.10 Histogram Reports | #L118138-#L118149 | 建页 | 直方图可打印到控制台或绘出；报告单元格总数、所选变量/函数的数值范围、各区间单元格占总数的百分比；Results → Plots → Histogram Edit；点 Print 而非 Plot 即控制台报告。 | [[Fluent直方图-控制台报告内容与Print入口]] |
| §41.11 Discrete Phase | #L118150-#L118153 | 并入 | 将颗粒状态（位置、速度、直径、温度、质量流率）在边界面和平面（2D 为线）采样写文件；与旧页 §24.9「轨迹采样」内容同口径。 | [[FluentDPM-轨迹采样操作与样本文件用途]] |
| §41.12 S2S Information | #L118154-#L118157 | 并入 | S2S Information 对话框查看视因子与 zone-to-zone 辐射发射；旧页 §16.3.10.5 已覆盖报告流程。 | [[FluentS2S信息报告-视因子与辐射量报告流程]] |
| §41.13 Reference Values | #L118158-#L118217 | 并入 | 参考值只影响后处理：力/力矩系数、Reynolds、压力系数、总压系数、熵、表面摩擦系数、传热系数、涡轮效率等的参考量；Setup → Reference Values；Compute From 边界只取部分值，参考长度/面积不自动设定；Reference Zone 用于多参考系/滑移网格；2D D | [[Fluent参考值-各参考量对应的后处理量速查]] |
| §41.14 Summary Reports of Case Settings | #L118218-#L118277 | 建页 | 输入摘要含物理模型、边界条件、材料属性、求解器控制；Modified Settings Summary（当前 case 非默认设置）入口与用法；Input Summary 对话框选择 Models/Boundary Conditions/Solver Controls/Material Proper | [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]] |
| §41.15 System Resource Usage | #L118278-#L118402 | 建页 | Parallel 功能区：CPU Info→CPU Info（主机、Sock×Core、超线程、Clock MHz、Load、System Mem Total/Available；示例含汇总）；CPU Info→GPU Info（可用 GPU 列表及 AMG 加速）；Memory Usage（按节点 | [[Fluent并行CPUInfo报告-处理器内存与GPU信息速查]] |
| §42.1 Node, Cell, and Facet Values | #L118419-#L118472 | 建页 | 后处理“surface”= facets/lines/points 集合；Cell Values：变量存于单元，表面单元值取相交面所属单元，边界单元值通常取邻单元，face-only 函数（如 Wall Shear Stress）单元值为定义该单元面的面值面积加权平均，边界面上实际显示/使用精确面值 | [[Fluent后处理值类型-单元值节点值与面值计算口径速查]] |
| §42.2 Velocity Reporting Options | #L118473-#L118514 | 建页 | 速度报告分量：Cartesian X/Y/Z Velocity；Cylindrical axial/radial/tangential（单 cell zone 时旋转轴/原点在 Fluid 对话框设；多区 MRF/滑移网格由 Reference Zone 定义；2D 只设轴原点、方向恒轴向）；正方向 | [[Fluent速度报告-柱坐标分量与相对速度参考系速查]] |
| §42.3 Field Variables Listed by Category | #L118515-#L119033 | 建页 | 22 张按类别排列的场变量表 + 缩写标志图例（类别表与查表入口）。 | [[Fluent场变量分类-22类变量表与缩写标志速查]] |
| §42.4 Alphabetical Listing of Field Variables and Their Definitions | #L119034-#L122219 | 建页 | 字母序场变量定义字典（3186 行、627 个加粗词条，部分含单位与公式）。 | [[Fluent场变量定义-字母序条目与命名族速查]] |
| §42.5 Custom Field Functions | #L122220-#L122385 | 建页 | CFF 可保存于 case 或另存供其他 case 加载；计算与显示统一用 SI 单位（求解器流量变量自动换算、常数须输 SI）；显式节点值不可用于 CFF；CFF 先算单元值再插值到面/节点（与 Expressions 先算表达式再插值不同），陡梯度可能误差；创建流程（Parameters & C | [[Fluent自定义场函数-SI单位口径与面值限制]] |
| §43.1 Introduction to Parallel Processing | #L122408-#L122457 | 建页 | Cortex/host 管界面不存网格；host 只经 compute-node-0 与计算节点通信；partition 数≤可用处理器/核数；节点增多通信计算比上升、扩展效率下降；异构 OS/CPU 性能风险及推荐流程 | [[Fluent并行架构-主机与计算节点职责及扩展性边界]] |
| §43.2 Starting Parallel Ansys Fluent Using Fluent Launcher | #L122458-#L122757 | 建页 | Launcher 并行设置；每机 solver processes 相同且可被机器数与每机 GPGPU 数整除的双条件及表 43.1；主机名单/块分配 X:Y；LSF/SGE/PBSPro/Slurm/MS HPC 调度器、远程 Linux 节点与混合 OS UDF 规则 | [[Fluent并行启动-GPGPU数与进程数整除条件]] |
| §43.3 Starting Parallel Ansys Fluent on a Windows System | #L122758-#L122942 | 并入 | Windows 命令行 -t/-gpgpu/-p/-mpi/-cnf；hosts 文件格式；默认 ethernet/Intel MPI（>64 logical cores 用 MS MPI）；Microsoft Job Scheduler -ccp/-jobid 流程 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.4 Starting Parallel Ansys Fluent on a Linux System | #L122943-#L123073 | 并入 | Linux 命令行与环境变量；默认互联与 Intel/OpenMPI 表；Omni-Path 仅 Intel；-scheduler_tight_coupling；无密码 SSH 配置 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.5 Mesh Partitioning and Load Balancing | #L123074-#L123783 | 建页 | 自动分区默认 Metis+Laplace smoothing；architecture-aware 重映射通信降幅>5% 才采用；方法矩阵与 Pre-Test 2D 3x/3D 4x；权重（Faces per Cell 附加 2、Solid 30%–70% 门槛、VOF/DPM/ISAT）与动态负载 | [[Fluent网格分区-自动分区与Laplace平滑判据]] |
| §43.6 Using General Purpose Graphics Processing Units (GPGPUs) With the Algebraic Multigrid (AMG) Solver | #L123784-#L123853 | 建页 | AMG GPGPU offload 每系统最多 5 coupled equations；需 HPC licenses；PBM/Eulerian multiphase 激活即禁用；parallel/gpgpu/show 与 select；默认只加速 coupled，不可 coupled/scalar  | [[FluentGPGPU加速-AMG禁用模型与方程数上限]] |
| §43.7 Controlling the Threads | #L123854-#L123879 | 并入 | Thread Control：默认 Node Processes on Machine；可改 Cores on Machine；Fixed Number 仅细控且通常不推荐 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.8 Checking Network Connectivity | #L123880-#L123907 | 并入 | Network Connectivity：host 恒为 host，计算节点从 node-0 编号，全互连且 node0 连 host；打印各节点 hostname/架构/PID 与连接 ID | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.9 Checking and Improving Parallel Performance | #L123908-#L124183 | 建页 | Parallel Check 项；计时器指标口径（Total wall-clock 最关键、Simulation=Total+后处理）；Latency 星号标每行最大且越小越好、Bandwidth 标每行最小且越大越好；Reporting Interval 增大减通信但无法中途 interrupt； | [[Fluent并行性能-计时器指标与缓存报告规则]] |
| §44.1 Setting up Fluent for Arm | #L124212-#L124237 | 建页 | Fluent for Arm 仅 aarch64/Armv8.2-A、仅 batch 无 UI/图形、不支持 Windows；安装包与推荐 Rocky Linux 8.9/RHEL 8.8/9.3、先决库 libICE/libnsl2/libSM/pcre2-utf16 | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.2 Message Passing Interface (MPI) Supported with Fluent for Arm | #L124238-#L124241 | 并入 | 内置 Open MPI 4.0.5，为唯一且默认 MPI | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.3 Starting Fluent for Arm | #L124242-#L124249 | 并入 | 仅命令行启动；默认 -g、无图形/GUI（示例命令 OCR 缺失） | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.4 Running Fluent for Arm with a Job Scheduler | #L124250-#L124255 | 并入 | 可用 Slurm 调度：fluent 3ddp -i fluid_flow.jou -scheduler=slurm | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.5 Fluent for Arm Known Limitations | #L124256-#L124339 | 并入 | Known limitations：GUI/图形/Launcher/Meshing mode、MC radiation、RBF 动网格、interpreted UDF、CFF S2S、native GPU solver、GPGPU offload、MKL、参数化研究等不支持 | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §45.1 Overview of Simulation Reports | #L124360-#L124421 | 建页 | Simulation Reports 入口/Generate Options；同目录多 session 共享 report server 时首个启动者关闭会停服并可能损坏第二会话报告；Linux H264/图形加速/QtWebEngine 残留；字体大小不适用、BC 不显示 species mass | [[Fluent仿真报告-多会话服务器风险与已知限制]] |
| §45.2 Preparing Simulation Reports | #L124422-#L124509 | 建页 | 报告 Header 与各段；拖放 Report Sections 重排；Header 必居最前、container 节点内容不可改；默认 tabs 布局、columns=1；Dark Theme；首次生成启动 report server、可 Stop；保留 FluentReportServer 可免 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.3 Generating Simulation Reports | #L124510-#L124525 | 并入 | Generate 按钮位置、首次启动报告服务器较慢、进度条与 Stop；生成后示例内容与交互查看 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.4 Viewing Simulation Reports | #L124526-#L124935 | 并入 | 生成报告独立 tab；report settings 随 case 保存；FluentReportServer 保留可 View 免重生成；TOC 超链接；System/Geometry/Setup/Run/Solution/Named Expressions 各节显示与 Plots 工具 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.5 Saving Simulation Reports | #L124936-#L124943 | 并入 | 导出 PDF、standalone HTML、PowerPoint；默认保存工作目录或指定位置；Linux PDF 需 X11 环境 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.6 Additional Simulation Report Options | #L124944-#L124957 | 并入 | Delete Report 删关联图像/文件；Duplicate 副本名末尾加 "1"；Current Report 切换；Reset to Default Settings | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.7 Customizing Simulation Reports | #L124958-#L125033 | 并入 | Image Settings 默认 Object State View、分辨率默认同 Save Picture；Layout tabs/columns；*.fsrt 模板与 journal 本地模板跟踪；User Data 加外部图像或右键 Add to Report；默认包含所有 sections | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.8 Generating Reports Using the Text User Interface (TUI) | #L125034-#L125039 | 并入 | TUI /report/simulation-reports/ 菜单提供仿真报告命令，详见 report/ | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §46.1 Prerequisites | #L125096-#L125107 | 建页 | P-01 已声明的已知限制清单：前提与限制断言；起始 case、先读 case/初始化后加参数等入门上下文另见 P-02 入门流程与功能区 | [[Fluent参数化研究-已声明的已知限制清单]] |
| §46.2 Limitations | #L125108-#L125131 | 建页 | P-01 已声明的已知限制清单：全部明文限制（串行报告状态文件、170 字符、meshing mode、distributed base、Linux 批处理、PPT 长表、约 256 字符、optiSLang 停止标 Failed 等）；许可与并行限制另见 P-05 更新方式页 | [[Fluent参数化研究-已声明的已知限制清单]] |
| §46.3 Getting Started With Your Parametric Study | #L125132-#L125149 | 建页 | P-02 入门流程与功能区：五步起步流程与初始化前置 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.4 Using the Parametric Ribbon | #L125150-#L125179 | 建页 | P-02 入门流程与功能区：Ribbon 分区/按钮与 Outline 视图；Sequential/Concurrent 许可边界另见 P-05 更新方式与并行更新页 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.5 Using the Outline View for Parametric Studies | #L125180-#L125235 | 建页 | P-02 入门流程与功能区：Outline 的 Case View 与 Parametric Study View；设计点表/右键/CSV 速查另见 P-04 设计点表与 CSV 导入导出页 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.6 Working With the Design Point Table | #L125236-#L126087 | 建页 | 主去向 P-04  的 `sources.lines` 设为整节 `#L125236-#L126087`（单条）；本页正文详述表列、可见列、手动加点、右键操作、CSV 规则，并以文末「§46.6 全节范围索引」按子节链接各详述页；更新方式、自动 | [[Fluent参数化研究-设计点表与CSV导入导出]] |
| §46.7 Monitoring and Viewing Design Point Update Status | #L126088-#L126318 | 建页 | P-04 界面控件与状态：状态集合、禁用规则、Refresh/Show Summary、Show 监控/残差、Comparison Plot 与图形自定义；optiSLang 导出入口另见 P-02 optiSLang 自动生成与优化页 | [[Fluent参数化研究-界面控件与状态]] |
| §46.8 Creating Simulation Reports for Design Points and Parametric Studies | #L126319-#L126620 | 建页 | P-04 单点与参数化报告（旧页重写）：两类报告结构/章节/入口；Save Settings 须早于更新、条件格式与 Named Expressions 差异、图像滑块与导出交互差异另见 P-01 各页 | [[Fluent参数化研究报告-单点与参数化报告]] |
| §46.9 Setting Preferences for Parametric Studies | #L126621-#L126652 | 建页 | P-01 偏好默认值与刷新间隔：偏好默认值、最小值、布局开关 | [[Fluent参数化研究-偏好默认值与刷新间隔]] |
| §46.10 Viewing the Current Case Parameters | #L126653-#L126671 | 建页 | P-04 项目管理与当前参数表：Current Case Parameters 表列与只读当前值 | [[Fluent参数化研究-项目管理与当前参数表]] |
| §46.11 Managing Files for Your Parametric Studies | #L126672-#L126765 | 建页 | P-04 项目管理与当前参数表：项目文件 `*.flprj`、Project View 可见性、轻量项目；DP 工作目录切换与初始化后动画存储规则另见 P-01 页 | [[Fluent参数化研究-项目管理与当前参数表]] |
| §47.1 Overview | #L126778-#L126869 | 建页 | P-05 启动连接与远程访问：启动/连接/远程访问与能力总览；Pro 许可边界、桌面/Web 不同步与求解中禁令、浏览器/环境/显示限制另见 P-01 各页 | [[Fluent Web界面-启动连接与远程访问]] |
| §47.2 Getting Started With Ansys Fluent's Web Interface | #L126870-#L126967 | 建页 | P-05 启动连接与远程访问：三种启动方式、`-ws*`、Home 页 token 连接；Port Span、批处理/空闲超时与远程文件规则另见 P-01 页；Job Service URL 注册入口见 P-02 部署与 HTTPS 证书页 | [[Fluent Web界面-启动连接与远程访问]] |
| §47.3 Using Ansys Fluent's Web Interface | #L126968-#L128248 | 建页 | P-04 结果后处理与报告（整节主去向，`sources` §47.3 #L126968-#L128248）：正文详述 §47.3.4–§47.3.5 的 surface、图形对象、绘图、Scenes、Reports、Parameters；§47.3.1–§47.3.3 的界面控件/Setup/So | [[Fluent Web界面-结果后处理与报告]] |
| §47.4 Setting Up Your Environment (System Administrators) | #L128249-#L128328 | 建页 | P-02 Job Service 部署与 HTTPS 证书：Job Service 作用/RESTful 注册流程/免费与容量/单 CPU 4 GB 硬件/部署目录与 `-u`/Linux 自启/HTTPS 两套证书目录与缺文件不启动 | [[Fluent Job Service-部署与HTTPS证书]] |
| §48.1 The Adjoint Solver | #L128351-#L128926 | 建页 | 离散伴随原理与增益公式；适用假设与边界；稳定化 Dissipation/Residual Minimization；网格变形 Polynomials/Direct Interpolation/RBF 与 Standard/Enhanced 约束法 | [[Fluent伴随求解器-离散伴随原理]] |
| §48.2 Using the Adjoint Solver | #L128927-#L132253 | 建页 | 全节子页导航：模型边界限制、源项 UDF、观测量与表达式、求解稳定化与残差、后处理、梯度优化器设置/步长/监控/保存、湍流模型优化在线离线选型 | [[Fluent伴随求解-§48.2子页导航与主题速查]] |
| §48.3 Geometry Parameterization and Exploration | #L132254-#L132335 | 建页 | P-02 流程：不需伴随求解器；Design→Geometry→Parameterize and Explore；Region→Region Conditions→Design Conditions→Numerics→Design Change 五步与完成判据 | [[Fluent几何参数化与探索-设置流程]] |
| §48.4 The Mesh Morpher/Optimizer | #L132336-#L132445 | 建页 | P-04 总览：用途与三条限制、优化过程（控制点+用户运动+RBF/Bernstein）；六种零阶优化器（Compass、NEWUOA 推荐多参数、Simplex、Torczon、Powell、Rosenbrock）速查表与选型提示；算法选择子页 Fluent网格变形优化器-非梯度优化算法选型] | [[Fluent网格变形优化器-任务范围与六算法速查]] |
| §48.5 Using the Mesh Morpher/Optimizer | #L132446-#L132951 | 建页 | P-02 流程：读 case、目标函数 UDF/Scheme、Optimizer 对话框、控制点分布、区域盒、边界约束、参数与运动、优化器设置与保存/重启 | [[Fluent网格变形优化器-变形区域控制点与优化设置]] |
| §49.1 Supported Capabilities and Limitations | #L132992-#L133097 | 建页 | 支持力/位移/热（T、热流、HTC、热率）、Maxwell 电弧、时间平均 HTC/T_ref；限制（无 RSM、须 3D、无悬挂节点、FSI 边界不可重划、无 NITA、无壳导热等） | [[FluentSystemCoupling耦合-支持能力与限制]] |
| §49.2 Performing System Coupling in the GUI or CLI | #L133098-#L133182 | 建页 | Write SCP/Auto-write SCP、2020 R1 起元素数据映射、Fluent Input 三选项、GenerateInputFile() | [[FluentSystemCoupling耦合-运行方式与输入文件]] |
| §49.3 Performing System Coupling in Ansys Workbench | #L133183-#L133224 | 建页 | Workbench 连接 SC 组件与 Mechanical/Fluent；更新 SC Solution 单元；Export System Coupling Setup；OutOfDate 报错条件 | [[FluentSystemCoupling耦合-运行方式与输入文件]] |
| §49.4 Variables Available for System Coupling | #L133225-#L133355 | 建页 | 壁面/单元/多孔跳跃耦合变量；壁面力公式与参考压力口径；多孔跳跃两种情形；位移为增量且首迭代为 0；滑移网格；110/100 bar 示例 | [[FluentSystemCoupling耦合-力与位移的传递定义]] |
| §49.5 System Coupling Related Settings in Fluent | #L133356-#L133425 | 建页 | 双精度建议；动网格/传热 System Coupling 选项；HTC 壁面函数法与常数参考温度口径；UDM；瞬态/稳态时间步与迭代口径 | [[FluentSystemCoupling耦合-Fluent侧设置要点]] |
| §49.6 FSI Setup Recommendations for Fluent-Mechanical Couplings | #L133426-#L133765 | 建页 | 诊断页：CDAT 前置；接触检测阈值对齐；扩散光顺 α=1.5；重划 0.4Lmin/1.4Lmax；四类病态（折叠、棱柱层、内部畸变、堵塞发散）分支与对策 | [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]] |
| §49.7 How Fluent's Execution is Affected by System Couplings | #L133766-#L133769 | 建页 | Fluent 执行由 System Coupling 管理耦合分析演进（并入重启页定义段） | [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]] |
| §49.8 Restarting Fluent Analyses as Part of System Couplings | #L133770-#L133867 | 建页 | 重启点须服务与各参与方一致；Fluent 按请求自动生成 cas/dat；Solution Files 选点（双击 Solution 单元）；重启前改设置；Recover Missing Solution；.backup 不可用于重启 | [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]] |
| §49.9 System Coupling case with Fluent using Patched Data | #L133868-#L133893 | 建页 | 清生成数据丢 patch（VOF 体积分数）；Workbench 开插值文件生成 *.ip；清数据后 File/Interpolate 读 *.ip 无需初始化；不适用于 Design Point updates | [[FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程]] |
| §49.10 Running Fluent as a Participant from System Coupling's GUI or CLI | #L133894-#L133919 | 建页 | SC GUI/CLI 中 Prepared/Created 流程按 SC 文档；Workbench 设置导出后在 SC 界面执行；重启见 SC 文档 | [[FluentSystemCoupling耦合-在SC界面作为参与方运行流程]] |
| §49.11 Troubleshooting Two-Way Coupled Analysis Problems | #L133920-#L133931 | 建页 | 排错日志速查：cortexerror.log（含 Negative cell volume 示例）、solution 1.log（仅当前运行）、solution.trn（完整摘要最有用）；提交服务请求附全部 | [[FluentSystemCoupling耦合-排错日志文件速查]] |
| §49.12 Product Licensing Considerations when using System Coupling | #L133932-#L133937 | 建页 | 每个参与方产品需独立许可；System Coupling 基础设施无需额外许可 | [[FluentSystemCoupling耦合-许可口径]] |
| §51.1 Meshing Task Page | #L133950-#L133953 | 并入 | 3句导语：Meshing 任务页介绍最常用网格任务，无控件/默认值/流程。并入相邻 §51.3 主去向页（其 sources 覆盖 L133950–L134467）。 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| §51.2 Setup Task Page | #L133954-#L133959 | 并入 | 导语：Setup 任务页汇集 CFD 模拟设置主任务，无具体设置判据。并入 §51.3 通用设置主去向页。 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| §51.3 General Task Page | #L133960-#L134467 | 建页 | General 任务页与 Scale Mesh/Mesh Display/Set Units/Define Unit/Mesh Colors：Solver Type 默认 Pressure-Based、Velocity Formulation 默认 Absolute（Relative 仅压力基）、2 | [[Fluent通用设置-求解器网格显示与单位默认值速查]] |
| §51.4 Models Task Page | #L134468-#L141595 | 建页 | Models 任务页模型启用/互斥条件（Spark Ignition/Autoignition 仅瞬态、Inert/NOx/Soot 条件、Energy Two-Temperature 仅密度基），以及多相（Transition Factor 0.75、Packing Limit≈0.63、Fric | [[Fluent模型列表-模型启用与互斥条件速查]] |
| §51.5 Materials Task Page | #L141596-#L143923 | 建页 | Materials 任务页与 Create/Edit Materials：Name 点 Change/Create 后生效、Material Type 默认 fluid/solid、纯流体与 mixture 中 species 独立、Change/Create 本地不存在则建/存在则更新、Delet | [[Fluent材料物性-默认值与本地数据库生效规则速查]] |
| §51.6 Cell Zone Conditions Task Page | #L143924-#L145115 | 建页 | Cell Zone Conditions/Fluid/Solid：Porous Formulation 默认 Superficial Velocity（Physical Velocity 仅压力基）、Fixed Values 仅压力基、Electrolyte 默认全部 fluid zone、Coni | [[Fluent单元区条件-多孔介质与工作条件默认值速查]] |
| §51.7 Boundary Conditions Task Page | #L145116-#L149685 | 建页 | 保持 t33：Wall/Thermal 页热边界条件 8 类、Heat Flux 零值=绝热/正值=热量入域、薄壁、接触热阻等输入项条件。同节另见 。 | [[Fluent壁面热条件-类型与输入项出现条件速查]] |
| §51.8 Overset Interfaces Task Page | #L149686-#L149751 | 建页 | Overset Interfaces 任务页/Create-Edit 对话框：建立接口→选 background（可多个，但任一 background 不能属多个接口）/component（可多个，但任一 component 不能属多个接口；可只含 components 无 background）→ | [[FluentOverset界面-创建与网格优先级设置流程]] |
| §51.9 Dynamic Mesh Task Page | #L149752-#L149985 | 建页 | Dynamic Mesh 任务页：Dynamic Mesh 开启才激活后续、Smoothing/Layering/Remeshing、Options（Implicit Update 时间步内更新等）、Dynamic Mesh Zones；Mesh Method Settings 的平滑方法、Heig | [[Fluent动态网格任务页-方法选项与重划默认值速查]] |
| §2 5D | #L149986-#L151381 | 建页 | 原书 §51.9 内伪三级标题 `### 2.5D`：2.5D 仅 3D、Methods-Based 参数组条件、Minimum/Maximum Length Scale、Maximum Cell/Face Skewness、Size Remeshing Interval、Default/Reset | [[Fluent2.5D与动态网格选项-默认值与条件速查]] |
| §51.10 Reference Values Task Page | #L151382-#L151479 | 建页 | 保持 t33：11 个参考量对应后处理量、Reference Zone 条件、Compute from 不自动给参考长度/面积。同节另见 。 | [[Fluent参考值-各参考量对应的后处理量速查]] |
| §51.11 Solution Task Page | #L151480-#L151491 | 并入 | 仅 2 句导语/导航：Solution 任务页介绍求解主任务，Solving 标签提供同样页面，另提示 adaption/surface 入口；无控件/默认值/流程。并入 §51.12 主去向页（其 sources 覆盖 L151480–L151704）。 | [[Fluent求解方法任务页-格式默认值与出现条件速查]] |
| §51.12 Solution Methods Task Page | #L151492-#L151704 | 建页 | Solution Methods 任务页：SIMPLE/SIMPLEC/PISO/Coupled 与 NITA 下 Fractional Step/Phase Coupled SIMPLE、Skewness Correction 默认 0（SIMPLEC）/1（PISO）、Neighbor Corr | [[Fluent求解方法任务页-格式默认值与出现条件速查]] |
| §51.13 Solution Controls Task Page | #L151705-#L152206 | 建页 | Solution Controls：Courant Number 用途（density-based fine-grid/pressure-based steady+Coupled）、Volume Fraction Courant Number 默认 200、URF 出现条件（pressure-bas | [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]] |
| §51.14 Solution Initialization Task Page | #L152207-#L152476 | 建页 | 保持 t33：Hybrid 默认参数、FMG 默认参数与密度基附加选项。同节另见 。 | [[FluentHybrid初始化-默认值与选项速查]] |
| §51.15 Calculation Activities Task Page | #L152477-#L153160 | 建页 | 保持 t33：Autosave Every 默认值、命名/保留规则；Retain Only 丢弃并重置内存解历史单点。同节另见 。 | [[FluentAutosave-控件默认值与文件命名速查]] |
| §51.16 Run Calculation Task Page | #L153161-#L154242 | 建页 | 保持 t33：Time Advancement 三类与 Method 选型；自适应默认值、初始步长区间约束。同节另见 、。 | [[Fluent时间推进-固定自适应与UDF方法选型]] |
| §51.17 Results Task Page | #L154243-#L154252 | 并入 | 仅导语/导航：Results 任务页设置并显示后处理结果，另提 surface 入口；无独立参数/判据。并入 §51.18 主去向页（其 sources 覆盖 L154243–L156132）。 | [[Fluent图形与动画任务页-显示与保存默认值速查]] |
| §51.18 Graphics and Animations Task Page | #L154253-#L156132 | 建页 | Graphics and Animations：Animate 格式（Windows 不可用 Video）、Picture Options 条件；Save Picture 的 DPI 默认 75（EPS/PostScript）、Width/Height 默认 0、Landscape 默认关、Whit | [[Fluent图形与动画任务页-显示与保存默认值速查]] |
| §51.19 Plots Task Page | #L156133-#L157294 | 建页 | Plots：XY Plot legacy 默认隐藏与暴露开关、XY Plot Name 默认 xy-plot-id、Position on X/Y 互斥、Write to File 才可用 Order Points、Plot Direction Default/Reverse 口径、Curve Le | [[Fluent绘图任务页-XY与FFT默认值速查]] |
| §51.20 Reports Task Page | #L157295-#L158356 | 建页 | 保持 t33：Flux Reports 报告项与启用条件、压力功/黏性功条件与黏性功读入后为零须重算；输入输出参数默认命名/不复用、输入参数表达式限制、输出参数保存/覆盖。同节另见 、Fluent输入输出参数-默认命名与删除 | [[FluentFluxReports-报告项启用条件速查]] |
| §51.21 Parameters and Customization Task Page | #L158357-#L158366 | 建页 | Parameters and Customization 任务页两句介绍（页面用途：介绍 Ansys Fluent 中求解 CFD 模拟可用的参数化与自定义工具；入口方式：Parameters and Customization 下分支通过右键快速访问用于定义和/或管理对象的对话框）及右键分支集合  | [[Fluent参数化与自定义任务页-右键分支入口速查]] |
| §52.1 File Ribbon Tab | #L158375-#L159680 | 建页 | File 功能区参考（1306 行）：Read/Write Case、Data、Mesh、Settings、Profile 等读写入口与格式；Write Case 追加 `.cas.h5`（已以后缀结尾除外）、Write Data 追加 `.dat.h5`，`.gz`/`.Z` 压缩以请求 lega | [[Fluent写Case与Data文件-扩展名与压缩规则]] |
| §52.2 Dialog Boxes Available from the Ribbon | #L159681-#L169643 | 建页 | Ribbon 各对话框参考（138 个二级条目，9963 行）：云图/Turbo 云图/矢量图 Global Range、Auto Range、Clip 口径；收敛条件 All/Any；Drag/Force/Lift/Moment/Flux/Surface/Volume/DPM/UDM/Expres | [[Fluent报告定义-多区域与表面默认合并口径]] |

## 图索引与无题图声明

- 图索引：`30-wiki/figures/figures-Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`，表体 3253 行，与 20-md 图片链接 3253 条一致。
- 全书 3253 张图中，有题图 1702 张、无题图 1551 张（MinerU 未给图题的整页图，文件名为 `整页图-pNN_n`）；无题图不是缺图。

## 与既有页的分工

- 算例操作步骤见 [[Ansys Fluent Tutorial Guide]]（2024 R2 教程）。
- [[Fluent模拟气液两相流的设置]] 来自《气液搅拌釜γ-CT测量、成像与模拟》§7.5，聚焦搅拌釜双流体+PBM 设置；本手册页组覆盖通用操作、模型选项与界面口径，不混同。
- CFD 理论页（如 [[CFD边界条件与守恒控制方程]]、[[压力修正法与SIMPLE算法]]）给出方程与推导；本手册页组给出 Fluent 2024 R2 的操作、默认值、限制与判据。

