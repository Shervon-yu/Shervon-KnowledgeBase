# B02 细读建页报告（粒度返工 v2 + §2.1/§2.4 补建 v3 + 未建 6 节补建 v4）

- 批次：B02（`40-scratch/batches/B02.json`，19 节，L9644–L11939）
- 本次任务：t51 [B02 未建 6 节补建（§1.1/1.2/2.5/2.8/2.9/2.13）并补 §1.6.5/§2.2 子条目]，attempt `84973774-bec3-44e7-bfa7-387cbff6014d`，执行 builder-07
- 前序任务：t47 [B02 补建 §2.1/§2.4 并统一 B02/B04/B21 报告台账]，attempt `1ee10760-d7d5-48d6-8f46-b8953732f4b8`，builder-08；t36 [B02 粒度返工]，attempt `e424a5bb-afa4-4ee3-b0be-7787672f7648`；原建页任务 t29，attempt `6126904d-7569-4dc0-9d7f-a9062957b81b`
- 书：`Ansys Fluent User's Guide`（2024 R2）
- 已逐节读完 B02 全部 19 节原文；历经 t36 粒度返工、t47 补建与 t51 补建，共 31 页：按登记页型 P-01/P-04/P-05 重写 16 页、新增 15 页（t36 8 页 + t47 2 页 + t51 5 页）；t51 另将 §1.6.5 Scheme 加载三途径并入既有 [[Fluent Scheme源文件-载入方式与回显差异]] 并补 sources，并更新 §2.2 既有页指向字段级帮助新页；修改他批既有页 1 页（仅追加 sources 与覆盖行）；未建 0 节。
- 实际页型统计（31 页均为 schema 的 `type: concept`，下表“页型”为知识页型分类）：P-01 断言页 15；P-04 查值页 13（t36 6 + t47 2 + t51 5）；P-05 选型页 3；P-02 流程页 0；P-03 诊断树页 0。

## 一、全节台账（19 行，五列：节号 | 行范围 | 判定 | 摘要 | 去向）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:--|:--|:--|:--|:--|
| 1.1. Meshing Approach | #L9644-#L9655 | 建页 | 两类起始输入的体网格生成路线查值：已有边界网格经 `File → Import` 或独立 grid filter 导入后生成四面体/hexcore/混合网格；faceted geometry（CAD/.tgf）先经 object wrapping/sewing 成共形表面网格再生成，或用 CutCell 直接建六面体主导体网格；完成后经 Mode 工具栏或 `switch-to-solution-mode` 转求解模式 | [[FluentMeshing-体网格生成两类起始输入与路线速查]] |
| 1.2. Meshing Mode Capabilities | #L9656-#L9705 | 建页 | 按能力/算法查值：Delaunay 四面体、advancing layer 棱柱、hexcore、surface wrapper、size functions、CutCell、Rapid Octree、多面体导出、边界网格检查修复、face/cell zones 操作；混合网格棱柱层/流向对齐/拉伸棱柱单元与非共形网格适用场景；不推选型排序 | [[FluentMeshing-网格模式能力与适用网格速查]] |
| 1.3. Starting Fluent in Meshing Mode | #L9706-#L9801 | 建页 | 启动时 `.fluent` 先加载、`.tgrid` 后加载，网格模式下 `.tgrid` 函数优先；切换到求解模式不会自动重载 `.fluent`，需显式 Scheme load。同节的双进程构建与 Linux 动态派生求解进程不在本页范围（另见待决 1、2）  | [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] |
| 1.4. Graphical User Interface | #L9802-#L10677 | 建页 | 主体为 86 幅图、菜单/功能区/工具条/控制台式界面组件参考，未逐图建页；抽取 §1.4.3 Preferences 的全局（case-independent）、本地覆盖仅本会话有效、Apply 不覆盖本地值等规则成 P-01 页。同节 Switch to Solution 仅传体积网格、悬挂节点网格转多面体等实质规则留待并入既有切换页（见待决 2）  | [[Fluent首选项-全局设置与会话本地覆盖规则]] |
| 1.5.Text User Interface | #L10678-#L10687 | 建页 | TUI（Console）以 Lisp 方言 Scheme 编写，是底层过程式接口的层级文本菜单；输入可保存到文件、用文本编辑器修改、读回执行；与 Scheme 扩展语言紧密集成，可编程控制与定制  | [[Fluent文本用户界面-基于Scheme的TUI定义]] |
| 1.6. Reading and Writing Files | #L10688-#L11545 | 建页 | 文件 I/O 总节：默认二进制/CFF(HDF5) 与 legacy 格式；.z/.gz 自动调用 zcat/gunzip、Windows 限制与 legacy/CFF 压缩差异；journal 无状态、只记成功完成的命令，transcript 记录全部输入输出与时间、不能读回；悬挂节点自适应网格不可读入，需在求解器粗化到原始未自适应网格；CAD 导入默认按 mm 缩放且仅本 Meshing 会话有效，转入求解模式回退原 CAD 单位；多匝线圈的投影歧义与平面切分对策等。§1.6.5 Scheme 源文件三种加载方式（Scheme 文件、journal 文件、Scheme 自身）已并入既有 [[Fluent Scheme源文件-载入方式与回显差异]]（补 sources §1.6.5 #L11062-#L11070）。主落地 D，E–I 为同节分主题单点页 | [[Fluent文件格式-默认CFF与压缩读写规则]] |
| 2.1. Prerequisites for the Fluent Guided Workflows | #L11588-#L11657 | 建页 | 按 P-04 查表页补建：16 条边界名称模式→Fluent 边界类型、内部区/流体区命名规则（`*internal*`/`*interior*`→internal zone、`wall`→wall zone、`fluid`/`enclosure`/`air`→fluid region）；`multiple-types` 冲突标签、`wrap` 仅用于 shrink-wrapped bodies、文件名/body/part/边界名命名禁忌、`origin-`/`object` 前缀变化与本页未定项 | [[Fluent引导工作流-区命名模式与类型映射速查]] |
| 2.2. Limitations of the Fluent Guided Workflows | #L11658-#L11677 | 建页 | 任务中 zone 名称与列表可能不同于旧版本，导致引用具体 zone 名的 journal 与工作流模板 `.wft`；2020 R1 之前录制的 journal/模板将不能工作，需用新版 zone 名替换旧名。§2.2 的字段级帮助限制（许多字段有、非全部；Linux 与 ACT 不可用；需 OpenGL≥2.1 加速图形）已补建至 [[Fluent引导工作流-字段级帮助入口与可用性速查]]（含 §2.13 入口） | [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] |
| 2.3. Customizing Workflows | #L11678-#L11735 | 建页 | 任务有输入/输出依赖，可用任务取决于前序步骤；可多次添加的任务仅 4 个：Update Regions、Add Boundary Type、Update Boundaries、Run Custom Journal；自定义 journal 必须在全新 Fluent Meshing 会话从头创建；标准 journal 在工作流中只记录改动值、工作流相关命令用 workflow 前缀；zone 按包围盒位置而非名称识别；§2.3.1 Python `TaskObject.help()` 查询命令/参数/示例。拆为 5 页：K 为主页，K2–K5 各承载一个可独立引用规则  | [[Fluent引导工作流-可重复添加的任务]] |
| 2.4. Understanding Task States | #L11736-#L11749 | 建页 | 按 P-04 查表页补建：任务树四种状态图标→状态/含义/后续操作与 Show Errors and Warnings 入口（绿勾=完成；带星绿勾=完成但有警告，仍可继续定义其他任务；闪电=未完成；感叹号=需处理，须先解决有问题的设置才能继续）；图标字形取自英文文字，OCR 数学符号不作精确图形 | [[Fluent引导工作流-任务状态图标与含义速查]] |
| 2.5. Operating on Tasks | #L11750-#L11769 | 建页 | 任务树右键菜单查值：Insert Next Task（可选任务按推荐排列）、Create Group、Update（完成/执行）、Delete、Rename；悬停任务并点击出现图标可预览任务对象，无需进入详情；大模型在 Fault-tolerant Meshing 中自动显示受 Task based display 偏好影响 | [[Fluent引导工作流-任务树右键操作与对象预览速查]] |
| 2.6. Grouping Tasks | #L11770-#L11777 | 建页 | Create Group 右键命令；组任务是成组的标准任务集合；更新组任务按顺序更新组内全部任务；标准任务未编辑时只能更新一次，组任务可随时更新  | [[Fluent引导工作流-组任务与标准任务的更新差异]] |
| 2.7. Editing Tasks | #L11778-#L11803 | 建页 | 完成且 up-to-date 的任务控件禁用；Edit→Update 更新本任务并使后续原本最新任务 out-of-date（下游须手动更新），Cancel 丢弃改动且保持 up-to-date；含 zone/label 选择列表的任务用 Revert and Edit 先恢复先前状态并使后续任务 out-of-date，其 Cancel 丢弃改动但不恢复状态（当前及下游仍 out-of-date）；带单位字段改单位后数值自动换算（M2）。Dockable Workflow Editor 属界面截图/偏好项，未引图  | [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]] |
| 2.8. Monitoring Task Updates | #L11804-#L11811 | 建页 | 任务更新时在 Fluent 窗口底部显示相关消息与进度条以跟踪进度；与 §2.9 的高级选项查值合页（两节连续来源行段） | [[Fluent引导工作流-任务进度与高级选项提示速查]] |
| 2.9. Accessing Advanced Options | #L11812-#L11819 | 建页 | Advanced Options 收纳面向高级用户/功能、任务实际使用但因多数应用不常改而隐藏的属性；展开时“+”图标变为“−”图标；无具体默认值 | [[Fluent引导工作流-任务进度与高级选项提示速查]] |
| 2.10. Filtering Lists and Using Wildcards | #L11820-#L11837 | 建页 | 任务列表默认 Filter Text 下拉，可选 Use Wildcard（`?`/`*` 匹配项自动选中）；Use Wildcard 录入的 journal 捕获通配符，回放时动态考虑所有匹配该通配符字符串的标签/区（如 in*）；Filter Text 录入的 journal 只使用显式选中项（如 in1,in2），更静态、灵活性低；通配符语法（`*` `?` `[]` `^` OR 符号 `&`）拆为 P-04 查值页 N2  | [[Fluent引导工作流-通配符录入对journal回放的影响]] |
| 2.11. Saving and Loading Workflows | #L11838-#L11859 | 建页 | Save/Load Workflow、Delete、Reset Workflow；写 mesh 时当前工作流随 mesh 信息一并保存，任务编辑数据复制到 workflow_files 专用文件夹（受首选项控制）；`.wft` 含版本号（2024 R2 内部 `"version": "24.2"`）；工作流文件/journal 的默认设置基于模型，应用于新模型时默认值改变；用户显式改过的值作为用户设置跨模型保留。拆为 O（单点断言）与 O2（保存/加载/版本查值）  | [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]] |
| 2.12. Setting Preferences for Workflows | #L11860-#L11933 | 建页 | General 与 Meshing Workflow 分类；Dockable Workflow Editor 需重启会话生效；Save task editing data with mesh file 启用后自动令 Saving data for editing tasks=Write mesh files；Saving data for editing tasks 三档行为（Write mesh files 默认：临时文件夹存 mesh、禁用则编辑时自动顺序更新此前各任务重生成；Write into memory：FTM 不完全支持而改用 Write mesh files；Do not save data：回退改动后更新会连带更新此前所有任务）；另含 .wft 随 mesh 自动保存（默认开、中间文件不生成）、临时/模板文件夹路径语法、同名 .scm 自动加载、Verbosity 默认 off、Task based display auto/yes/no 及阈值键。拆为 P（三档查值）与 P2（其他首选项查值）  | [[Fluent引导工作流-编辑数据保存三档选项的行为]] |
| 2.13. Getting Help for Workflow Tasks | #L11934-#L11939 | 建页 | 字段级帮助入口查值：悬停字段旁并点击暴露的帮助图标，可在不离开工作流时查看工作流及关联任务的通用/专用文档；与 §2.2 #L11670 的 Linux/ACT 不可用、OpenGL≥2.1 加速图形及字段覆盖边界同页 | [[Fluent引导工作流-字段级帮助入口与可用性速查]] |

## 二、新建/返工页清单（31 页：原 26 页 + t51 补建 5 页）

| # | 页面 | 页型 | 本次状态 | 来源（sources.lines） | 一句话说明 |
|:--|:--|:--|:--|:--|:--|
| 1 | [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] | P-01 | 重写 | §1.3 `#L9706-#L9801` | 启动先 `.fluent` 后 `.tgrid`，网格模式 `.tgrid` 函数优先；切求解模式不自动重载 `.fluent` |
| 2 | [[Fluent首选项-全局设置与会话本地覆盖规则]] | P-01 | 重写 | §1.4 `#L9802-#L10677` | Preferences 全局且 case-independent；本地覆盖仅本会话，Apply 只在全局值相对原值有变时生效 |
| 3 | [[Fluent文本用户界面-基于Scheme的TUI定义]] | P-01 | 重写 | §1.5 `#L10678-#L10687` | TUI/Console 基于 Scheme，可存盘、编辑、读回、编程定制 |
| 4 | [[Fluent文件格式-默认CFF与压缩读写规则]] | P-04 | 重写改型 | §1.6 `#L10688-#L11545` | 默认二进制/CFF(HDF5)、`.msh.h5`/`.cas.h5`、`.z`/`.gz`、Windows 与 CFF/legacy 压缩规则查值 |
| 5 | [[Fluent会话记录-journal与transcript的范围差异]] | P-05 | 重写改型 | §1.6.6 `#L11072-#L11134`；§1.6.7 `#L11136-#L11158` | journal 记录命令且无状态/可回放，transcript 记录全部输入输出与时间/不可读回；按用途二选一或并用 |
| 6 | [[Fluent网格读入-悬挂节点自适应网格的限制]] | P-01 | 重写 | §1.6.2.1 `#L10804-#L10842` | 不能读入求解器用悬挂节点自适应过的网格；在求解器粗化到原始未自适应网格再读 |
| 7 | [[Fluent几何导入-默认长度单位与尺度回退规则]] | P-01 | 重写 | §1.6.9.1 `#L11208-#L11234`；§1.6.4 `#L11050-#L11060` | CAD 导入默认按 mm 缩放，仅本 Meshing 会话有效；转入求解模式回退原 CAD 单位 |
| 8 | [[Fluent几何导入-多匝线圈类表面的切分对策]] | P-01 | 重写 | §1.6.9.1 `#L11398-#L11418` | 多匝线圈的表面网格困难来自面积/包围盒对角比与投影歧义；用平面把面切成上下两半消除歧义；含图 1.21/1.22 |
| 9 | [[Fluent journal录制-TUI版本兼容指令set-tui-version]] | P-01 | 重写 | §1.6.6 `#L11108-#L11118` | 录制 journal 自动加 `/file/set-tui-version "XX.X"`，版本限两个大版本内，2024 R2 填 "24.2" |
| 10 | [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] | P-01 | 重写 | §2.2 `#L11658-#L11677` | 2020 R1 之前录制的 journal 与 `.wft` 模板引用旧 zone 名将不能工作，需替换为新版名 |
| 11 | [[Fluent引导工作流-可重复添加的任务]] | P-04 | 重写改型 | §2.3 `#L11678-#L11735` | 仅 Update Regions、Add Boundary Type、Update Boundaries、Run Custom Journal 四个任务可重复添加 |
| 12 | [[Fluent引导工作流-组任务与标准任务的更新差异]] | P-01 | 重写 | §2.6 `#L11770-#L11777` | 组任务更新会顺序更新全部组内任务且可随时更新；标准任务未编辑时只能更新一次 |
| 13 | [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]] | P-05 | 重写改型 | §2.7 `#L11778-#L11803` | 对照 Edit 与 Revert and Edit 在进入、Update、Cancel、下游 out-of-date 上的差异并给选择分支 |
| 14 | [[Fluent引导工作流-通配符录入对journal回放的影响]] | P-05 | 重写改型 | §2.10 `#L11820-#L11837` | Use Wildcard 录入的 journal 回放时动态匹配 in* 等模式；Filter Text 只记显式选中项（in1,in2） |
| 15 | [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]] | P-01 | 重写 | §2.11 `#L11838-#L11859` | `.wft`/journal 的默认设置基于模型、换模型会变；用户显式改过的值作为用户设置跨模型保留 |
| 16 | [[Fluent引导工作流-编辑数据保存三档选项的行为]] | P-04 | 重写改型 | §2.12 `#L11860-#L11933` | Saving data for editing tasks 的 Write mesh files／Write into memory／Do not save data 三档行为与回退 |
| 17 | [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]] | P-01 | 新增 | §2.3 `#L11700` | 自定义 journal 文件须从全新 Fluent Meshing 会话从头创建，可加入两类工作流之一 |
| 18 | [[Fluent引导工作流-标准journal只记录改动值]] | P-01 | 新增 | §2.3 `#L11696` | 工作流中的标准 journal 只记录发生改变的值，相关命令使用 workflow 前缀 |
| 19 | [[Fluent引导工作流-zone按包围盒而非名称识别]] | P-01 | 新增 | §2.3 `#L11702` | 自定义脚本或上游任务改 zone 名后，工作流按包围盒位置而非名称识别 zone |
| 20 | [[Fluent引导工作流-Python接口与TaskObject帮助查询]] | P-01 | 新增 | §2.3.1 `#L11704-#L11734` | Python 控制台对 `TaskObject <task-name>` 调 `help()` 可查命令、参数允许值/默认值与示例 |
| 21 | [[Fluent引导工作流-带单位字段改单位后数值自动换算]] | P-01 | 新增 | §2.7 `#L11784` | 带单位字段修改单位指定后数值自动换算为新单位对应值，并更新后续任务 |
| 22 | [[Fluent引导工作流-通配符语法速查]] | P-04 | 新增 | §2.10 `#L11826-#L11836` | `*`、`?`、`[]`、`^`、`\|`、`&` 六个通配符的含义与示例查值 |
| 23 | [[Fluent引导工作流-模板保存加载与任务编辑数据速查]] | P-04 | 新增 | §2.11 `#L11838-#L11859` | Save/Load/Reset Workflow、workflow_files 任务编辑数据、`.wft` 版本号等保存加载规则查值 |
| 24 | [[Fluent引导工作流-其他首选项与默认值速查]] | P-04 | 新增 | §2.12 `#L11860-#L11933` | Save task editing data with mesh file、Dockable Workflow Editor、.wft 自动保存、文件夹语法、Verbosity、Task based display 查值 |
| 25 | [[Fluent引导工作流-区命名模式与类型映射速查]] | P-04 | 新增 | §2.1 `#L11588-#L11657` | 16 条边界命名模式→边界类型、内部区/流体区规则、multiple-types 冲突与命名禁忌、origin-/object 前缀变化；含未定项 |
| 26 | [[Fluent引导工作流-任务状态图标与含义速查]] | P-04 | 新增 | §2.4 `#L11736-#L11749` | 四种任务状态图标→状态、含义、能否继续定义任务与 Show Errors and Warnings 入口 |


### t51 补建页（5 页，均为 P-04 查值页）

| # | 页面 | 页型 | 本次状态 | 来源（sources.lines） | 一句话说明 |
|:--|:--|:--|:--|:--|:--|
| 27 | [[FluentMeshing-体网格生成两类起始输入与路线速查]] | P-04 | 新增 | §1.1 `#L9644-#L9655` | 按起始输入查体网格生成路线；已有边界网格 vs faceted geometry 的 wrap/sew 主路线或 CutCell 替代；完成后切求解模式 |
| 28 | [[FluentMeshing-网格模式能力与适用网格速查]] | P-04 | 新增 | §1.2 `#L9656-#L9705` | 按能力/算法查对应网格类型与适用场景；不推断排序或具体入口 |
| 29 | [[Fluent引导工作流-任务树右键操作与对象预览速查]] | P-04 | 新增 | §2.5 `#L11750-#L11769` | 右键任务树五项操作与悬停图标预览任务对象；大模型自动显示受偏好影响 |
| 30 | [[Fluent引导工作流-任务进度与高级选项提示速查]] | P-04 | 新增 | §2.8 `#L11804-#L11811`；§2.9 `#L11812-#L11819` | 任务更新消息/进度条位置；Advanced Options 隐藏属性语义与“+”→“−”图标 |
| 31 | [[Fluent引导工作流-字段级帮助入口与可用性速查]] | P-04 | 新增 | §2.13 `#L11934-#L11939`；§2.2 `#L11670` | 字段级帮助入口/文档范围与 Linux、ACT、OpenGL≥2.1 加速图形、字段覆盖边界 |
- §1.6.5（L11062–L11070）不新增页：按查重并入既有 [[Fluent Scheme源文件-载入方式与回显差异]] 并补 sources。
## 三、结构拆分与页型判定

- **D（原“默认CFF与压缩读写规则”）**：同时包含二进制默认、CFF/HDF5 扩展名、`.z/.gz` 读写与 Windows 限制、CFF/legacy 压缩差异、legacy 切换与删除 dead zones 等多个独立键值，不满足单点断言，改型为 P-04 查值页；文件路径/恢复与 CFF/legacy 细节分别链接既有页，不重复建页。
- **E（journal 与 transcript）**：原页把两种记录的用途、完整性、可否回读、并发和启停规则混在一个“范围差异”页；现改为 P-05 选型页（两候选 × 准则对照 + 推荐分支），细节规则回链既有 Journal/Transcript 专页，且不再拆 E2/E3 以免与既有页重复。E 来源完整覆盖 §1.6.6–§1.6.7。
- **M（Edit 与 Revert and Edit）**：两种编辑入口对完成任务的进入条件、Update、Cancel、下游 out-of-date 状态处理不同，属两候选×准则对照，改型 P-05。
- **N（Use Wildcard 与 Filter Text）**：两类录入方式对 journal 回放时选择范围不同，属两候选对照，改型 P-05；纯符号语法拆为 P-04 的 N2。
- **§2.3 拆为 K + K2–K5**：K 承接“可重复添加任务”查值表，K2 自定义 journal 全新会话、K3 只记改动值/前缀、K4 bbox 识别、K5 Python 帮助查询各自单点成 P-01。
- **§2.7 拆出 M2**：带单位字段改单位后自动换算为独立 P-01；**§2.11 拆出 O2**：保存/加载/版本/workflow_files 为 P-04 查值；**§2.12 拆出 P2**：其余首选项与默认值为 P-04 查值。
- **§2.1（新页 25）**：原按“结构待页型”保留；P-04 查表页登记后补建为“区命名模式→区类型”映射速查，列 16 条边界模式、内部区/流体区规则、`multiple-types` 冲突、`wrap` 使用范围、文件名/body/part/边界名禁忌与 `origin-`/`object` 前缀变化；模式叠加优先级、大小写/glob 语义与 `fluid` 匹配位置原文未说明，列入未定项。
- **§2.4（新页 26）**：补建为 P-04 查表页：四种任务状态图标→状态、含义、能否继续定义任务、问题详情入口；图标按原文英文名称描述（OCR 数学符号不作精确图形），并与 §2.7 的 up-to-date/out-of-date 编辑状态区分。
- **t51 未建 6 节补建（§1.1/1.2/2.5/2.8/2.9/2.13）**：均按 P-04 查表页建。§1.1/1.2 按起始输入/能力键查路线或适用网格；§2.5 按右键操作/预览入口查行为；§2.8–§2.9 同一 UI 提示查值页保留两节连续 sources；§2.13 字段级帮助入口与 §2.2 的字段级帮助可用性边界同页双 sources。§1.6.5 与既有 §3.10 页同规则，按查重并入既有页并补 sources，不重复建页。
- P-02/P-03 本批未使用：B02 主要是文件 I/O 规则、可查键值与工作流两候选对照，没有需要按顺序状态机表达的多步流程，也没有分支诊断树。

## 四、查重与既有页边界

以下既有页为前序 t36/t47 已建立或引用的既有页（历史边界记录；t51 新增的既有页修改见本节末尾）：

- `Fluent偏好设置-作用范围与存储位置`（B 页删去首选项文件路径/Default 恢复段，仅保留全局/本地覆盖规则并链接该页）
- `Fluent Journal文件-录制与回放规则`、`Fluent Transcript文件-录制规则与命名`、`Fluent文件格式-CFF与legacy读写规则`、`Fluent文件读写-快捷约定与自动编号`（D、E、I 页仅作边界/深入链接）
- `Fluent启动文件-fluent与tgrid加载规则`（A 页链接其作平行页，不重复展开）
- `Fluent涡轮工作流-首选项与任务编辑数据保存`（O、O2、P2 仅链接，说明其为涡轮工作流平行主题）
- 其他链接到的既有页：`Fluent批处理运行与ExitOnError`、`Fluent网格与求解模式切换限制`、`Fluent求解模式与分析能力范围`、`Fluent网格质量评价指标`、`Fluent文件IO网格与FluentMeshing限制`、`Fluent网格拓扑与网格类型选择`、`Fluent许可等级与功能边界`、`Fluent界面显示与图形驱动已知限制` 等，均经文件存在校验。
- 本次 t47 仅在 4 个本批既有页的 `related` 追加新页入链：`Fluent引导工作流-可重复添加的任务`、`Fluent引导工作流-zone按包围盒而非名称识别`（追加新页 25）；`Fluent引导工作流-Edit与Revert-and-Edit的编辑语义`、`Fluent引导工作流-组任务与标准任务的更新差异`（追加新页 26）。未改动他批页面。

- **t51 既有页查重处理**：§1.6.5 的三种 Scheme 源文件加载方式与既有 [[Fluent Scheme源文件-载入方式与回显差异]]（原 sources §3.10 #L32221-#L32234）为同一规则；t51 在其 `sources` 追加 §1.6.5 `#L11062-#L11070` 并更新覆盖行，不另建重复页。§2.2 的字段级帮助限制原指向 [[Fluent界面显示与图形驱动已知限制]]，t51 补建 [[Fluent引导工作流-字段级帮助入口与可用性速查]] 后更新 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] 的说明与 `related` 指向新页。

## 五、页型提案现状

- P-04 查值页与 P-05 选型页现已登记并投入使用：本批 P-04 13 页（t36 6 页 + t47 补建 2 页 + t51 补建 5 页）、P-05 3 页。
- 原 T2“通配符语法速查”提案已由 [[Fluent引导工作流-通配符语法速查]]（P-04）实现，不再是待页型提案。
- 原 T1“命名模式→边界类型映射表”（§2.1 L11596–L11646）已由 [[Fluent引导工作流-区命名模式与类型映射速查]]（P-04）实现，不再保留为待页型提案。
- 任务状态四态图标（§2.4）已由 [[Fluent引导工作流-任务状态图标与含义速查]]（P-04）实现。§2.5、§2.8–§2.9、§2.13 的界面操作/提示内容已在 t51 按 P-04 查值页补建（不硬套 P-01，也不以“纯界面”留未建）；无剩余页型提案。

## 六、待决问题与 OCR 缺口

1. **§1.3 双进程/动态派生进程**：`§1.3 #L9770-#L9801` 的 Linux 动态派生求解进程（仅 Linux default/intel MPI、Windows 不支持等）据查重由既有页 `Fluent并行计算与平台MPI限制` 承接；本批未修改该页，建议总管核对是否需要补 sources 覆盖。
2. **§1.4 Switch to Solution 实质规则**：`§1.4 #L9856-#L9884` 的仅体积网格可传、悬挂节点网格转多面体、部分配置设置在切换后可能不同等仍留待并入既有 `Fluent网格与求解模式切换限制`；本批 B 页只抽取 Preferences 规则。
3. **§1.6.6 OCR**：`#L11112` 的 TUI 命令 OCR 为 `/file/set-tuiversion`（缺连字符），页面以 `#L11108` 的正确形式为准并在正文说明。**t51 已解决 §1.6.5**：三种加载途径已并入既有 [[Fluent Scheme源文件-载入方式与回显差异]] 并补 sources（不再待建）。
4. **§1.4.3 首选项路径**：Linux 路径仅给出 `%HOMEPATH%/.fluentconf/24.2.0/preferences`，原文未给其他平台路径；B 页不编造，文件路径归属既有首选项页。
5. **§2.3 自定义 journal 示例**：Scoped Prism 控制示例代码块在 md 中为空，K2 未补写；**§2.3.1** Python 示例代码块在 md 中为空，K5 仅记录 `help()` 与任务对象命名，不重建示例代码。
6. **§2.12 缺省值缺口**：`Dockable Workflow Editor` 默认开关状态与 `Task based display` 的阈值数字原文未给，P2 页列为未定项；`workflow prefix` 的实际前缀字符串原文未印出，K3 只记概念。
7. **§2.2 字段级帮助（t51 已解决）**：`#L11670` 字段级帮助在 Linux/ACT 不可用且需 OpenGL≥2.1 加速图形、并非所有字段都有；已与 §2.13 入口合并补建为 P-04 页 [[Fluent引导工作流-字段级帮助入口与可用性速查]]。§2.1 命名约定映射表已在 t47 补建为 P-04（见第五节）。
8. **§1.4 界面参考**：86 幅图/大量 UI 控件未逐图建页；本批未引用 UI 整页截图。
9. **§2.1/§2.4 新页未定项**：§2.1 多条命名模式叠加时的优先级、大小写/glob 语义与 `fluid` 匹配位置原文未说明，列入新页未定项；§2.4 四种状态图标的原 md 字形为 LaTeX 数学符号 OCR，页面按英文文字（green check mark、green check mark with an asterisk、lightning bolt、exclamation point）描述，未把 OCR 符号当精确图形。

## 七、自查与验证

- 31 个页面文件全部存在，`frontmatter` 字段与顺序完整；`title` 与文件名一致；`question` 均以“？”结尾且全库唯一；`description` 长度 70–199 字符（最长 199，全部 ≤200）；每页行数 ≤300（最长 86 行；t51 新页 49/68/60/53/57 行）。
- 正文引文均带《Ansys Fluent User's Guide》节号与 `#L` 行号；无未核实行号新增；所有多页覆盖关系：建页章节的主落地页 `sources.lines` 覆盖整节范围，次级单点页引用其单点来源行。
- 死链/孤儿自查（只读 Python，扫描全库 `pages/` 与 `sources/` 的 `[[wikilinks]]`）：t51 新页 5 页的向外死链 0；t51 新页彼此/与既有页互链，无孤儿（t51 新页入链已由新页互链及旧版 journal 页更新提供）；本批原有 26 页历史入链记录保留，前序 t36/t47 的入链统计见上文。
- 图像：H 页 2 个图片链接（图 1.21、图 1.22）经解码校验文件均存在；image 后紧跟说明句。其余页未引用 UI 截图整页图。
- 全库扫描发现的既有其他批次页面死链不属于本批改动范围；t51 仅按 captain 指示在他批既有页 [[Fluent Scheme源文件-载入方式与回显差异]] 追加 §1.6.5 sources 与覆盖行（同规则页查重并入，不另建重复页），其余未改他批页面；未运行 wiki-index/wiki-lint/kb-search，未改 rules-page，未执行 git。
- 台账格式自查：B02/B04/B21 三份报告台账仍为精确五列 `节号 | 行范围 | 判定 | 摘要 | 去向`；B02 19 行全部与 `B02.json` 的节号、起止行一致，行范围为 `#L起-#L止`，判定只为 建页/并入/未建，去向为唯一 `[[页名]]`（未建为 `—`）；t51 后 B02 19 行全部为建页，§1.6.5 子条目并入既有页不占独立台账行。
- 遗留：t51 已解决 §1.1/1.2/2.5/2.8/2.9/2.13 的未建与 §1.6.5、§2.2 字段级帮助两条子项；§1.3 双进程/§1.4 切换规则仍待并入既有页（见待决 1、2）；其余 OCR/缺省值见待决 3–9。

## 八、统计

| 项目 | 数量 |
|:--|--:|
| 逐节细读 | 19 节 |
| 新建/返工页面 | 31 页（16 页重写含 3 页改 P-04、3 页改 P-05；15 页新增：t36 8 页 + t47 2 页 + t51 5 页） |
| P-01 断言页 | 15 |
| P-04 查值页 | 13 |
| P-05 选型页 | 3 |
| P-02 / P-03 | 0 / 0 |
| 并入既有页 | 1 子条目（§1.6.5 → [[Fluent Scheme源文件-载入方式与回显差异]]；整节并入 0） |
| 修改本批既有页 | 5 页（t47 4 页仅 `related` 追加；t51 更新 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]] 的 `related` 与 1 句子条目指向新页） |
| 修改他批既有页 | 1 页（t51 在 [[Fluent Scheme源文件-载入方式与回显差异]] 追加 §1.6.5 sources 与覆盖行，不另建重复页） |
| 未建章节 | 0 节 |
| 建页覆盖章节 | 19 节（1.1、1.2、1.3、1.4、1.5、1.6、2.1、2.2、2.3、2.4、2.5、2.6、2.7、2.8、2.9、2.10、2.11、2.12、2.13） |
| 待决/OCR 缺口 | 9 条（t51 解决 §1.6.5 与 §2.2 字段帮助两条，余 7 条） |
