# B07 批次报告（t25 建页 + t40 收尾，32 节）

- 执行者：builder-07
- 原 attempt_id：c8badf5e-6fa1-4103-9801-50b69b8017ad；收尾 attempt_id：685a8b69-e7e4-4df2-b4af-c644f2d769c9
- 批次文件：`40-scratch/batches/B07.json`
- 范围：第 1 章 §1.1–§1.6（6 节）+ 第 3 章 §3.1–§3.26（26 节），共 32 节；原文 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`，约 3924 行。
- 结果：**建页 33 篇，覆盖 32/32 节，无未覆盖节**；其中 P-01 断言页 1 篇、P-02 操作流程页 8 篇、P-04 查表页 24 篇。新增页型提案 0 个（均用 rules-page v0.8 已有页型）。所有新页 `updated: 2026-12-31`，未修改其他批次页面。

## 一、逐节台账（五列：节号｜行范围｜判定｜摘要｜去向）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §1.1 | #L30279-#L31288 | 建页 | GUI 七组件、Ribbon、Outline View、图形窗口、Quick Search、工具栏、Task Pages、Console、对话框、边界快捷属性编辑器的入口与行为 | [[Fluent图形界面-主要组件与操作入口速查]] |
| §1.2 | #L31289-#L31324 | 建页 | Dark 主题、面板拖放/折叠与恢复、Application Font Size 作用范围及 Simulation Reports 例外、Colormap 字体、`cxdisplay.qss` | [[Fluent界面定制-字体颜色与布局恢复规则]] |
| §1.3 | #L31325-#L31364 | 建页 | Preferences 全局作用域、会话本地覆盖、Apply 生效条件与存储位置 | [[Fluent偏好设置-作用范围与存储位置]] |
| §1.4 | #L31365-#L31424 | 建页 | 界面语言由启动前环境变量控制，本地化范围与不支持项 | [[Fluent界面语言-多语言设置与本地化范围]] |
| §1.5 | #L31425-#L31468 | 建页 | 空闲自动退出架构、偏好项、环境变量与平台/启动方式限制 | [[Fluent空闲超时-自动退出机制与限制]] |
| §1.6 | #L31469-#L31514 | 建页 | 任务页/对话框 Help 按钮、Reference Guide 组成、Learning and Support、支持浏览器、许可证与 Version 入口 | [[Fluent帮助系统-任务页帮助浏览器与版本信息]] |
| §3.1 | #L31545-#L31700 | 建页 | 文件读写默认后缀、二进制、格式探测、最近文件、压缩、`%N` 自动编号、覆盖确认 | [[Fluent文件读写-快捷约定与自动编号]] |
| §3.2 | #L31701-#L31740 | 建页 | msh/cas 读写、替换网格、读网格选项与显示/重网格限制 | [[Fluent网格读入-格式选择与替换规则]] |
| §3.3 | #L31741-#L31962 | 建页 | 主去向 P-04 [[Fluent文件格式-CFF与legacy读写规则]] 的 `sources.lines` 设为整节 `#L31741-#L31962`（单条），正文详述 §3.3–§3.3.4：默认 CFF/HDF5、二进制、压缩仅 legacy、case/data 分写合写、旧格式读入；§3.3.5 Autosave 根名/后缀、`.flprj`、保留个数见副页 [[Fluent自动保存-命名与保留规则]] | [[Fluent文件格式-CFF与legacy读写规则]] |
| §3.4 | #L31963-#L32002 | 建页 | 只读设置跳过网格/数据、可查看内容、add-on 例外与写回风险 | [[Fluent只读设置模式-不读网格的设置审查]] |
| §3.5 | #L32003-#L32012 | 建页 | UNS/RAMPANT 旧 case 的求解模式判定与压力基限制 | [[Fluent旧case读入-UNS与RAMPANT的求解模式映射]] |
| §3.6 | #L32013-#L32126 | 建页 | 主去向 P-02 [[Fluent边界Profile-读写规则与限制]] 的 `sources.lines` 设为整节 `#L32013-#L32126`（单条），正文详述 §3.6.1–§3.6.2：Profile 读/写条件、列格式、暂存写、点 Profile 轴/参考系限制；§3.6.2.1 周向平均 Profile 的生成前提、变量平均与选项见副页 [[Fluent周向平均Profile-生成条件与选项]] | [[Fluent边界Profile-读写规则与限制]] |
| §3.7 | #L32127-#L32182 | 建页 | Matrix 表插件读入与文件命名、RGP 表要求 | [[Fluent表格函数文件-Matrix与RGP格式]] |
| §3.8 | #L32183-#L32212 | 建页 | write-settings/read-settings 区选取、不保留项、跨网格迁移 | [[Fluent边界条件设置-写出与读入规则]] |
| §3.9 | #L32213-#L32220 | 建页 | P-01：boundary mesh 写出 boundary zones 表面网格供 meshing mode 生成体网格；入口 File → Write → Boundary Mesh... | [[Fluent边界网格-写出用途与入口]] |
| §3.10 | #L32221-#L32234 | 建页 | Scheme 源文件加载入口、journal 逐字符回显差异、批处理/启动配合 | [[Fluent Scheme源文件-载入方式与回显差异]] |
| §3.11 | #L32235-#L32350 | 建页 | P-02：Journal 录制内容/时间戳、默认格式、回放、服务端-客户端路径、通配符与 TUI 版本兼容 | [[Fluent Journal文件-录制与回放规则]] |
| §3.12 | #L32351-#L32382 | 建页 | Transcript 录什么/不录什么、默认文件名、偏好项与开关 | [[Fluent Transcript文件-录制规则与命名]] |
| §3.13 | #L32383-#L32638 | 建页 | CAD/网格/数据第三方格式清单、导入方式、替换/附加与读入后限制 | [[Fluent第三方网格与数据-导入格式及限制]] |
| §3.14 | #L32639-#L32726 | 建页 | Export Solution Data 通用流程、串并行与 VKI/多面体/多文件成套/2GB/节点力口径 | [[Fluent后处理导出-一般限制与节点力口径]] |
| §3.15 | #L32727-#L33230 | 建页 | ABAQUS、Mechanical APDL、ASCII、CDAT、CGNS、CFF-Post、EnSight、FAST、FieldView、NASTRAN、TAITherm、Tecplot 各选项、文件与限制 | [[Fluent后处理数据导出-各格式选项与限制]] |
| §3.16 | #L33231-#L33284 | 建页 | P-02：稳态/单步轨迹导出步骤、选择粒子变量、文件格式与限制 | [[Fluent粒子历史数据-稳态导出步骤与格式]] |
| §3.17 | #L33285-#L33422 | 建页 | P-02：Automatic Export 设置、命名后缀、Separate Files、格式限制及 EnSight `.encas` 行为 | [[Fluent瞬态计算-自动导出设置与限制]] |
| §3.18 | #L33423-#L33452 | 建页 | CFD-Post 导出入口、`.res`/`.cdat` 目的与限制 | [[Fluent联动导出-CFD-Post与EnSight并行]] |
| §3.19 | #L33453-#L33488 | 建页 | 并行 EnSight 导出入口、分片/集合步骤与限制 | [[Fluent联动导出-CFD-Post与EnSight并行]] |
| §3.20 | #L33489-#L33514 | 建页 | Solution Files 列表、读入/删除规则、Workbench 缺失解恢复通道 | [[Fluent自动保存解的管理-Solution Files对话框]] |
| §3.21 | #L33515-#L33632 | 建页 | P-02：零阶插值、流/固分文件写、新算例须启用旧算例全部模型、读入步骤与先降欠松弛；插值文件版本 2–5 与分节边界 | [[Fluent网格间解插值-操作流程与文件格式]] |
| §3.22 | #L33633-#L33798 | 建页 | P-02：FEA 兼容格式与后缀、3D 体积/表面、空间重合与编号一致、变量矩阵、温度单位表、HTC 三口径、映射步骤 | [[Fluent FSI映射-格式变量与换热系数口径]] |
| §3.23 | #L33799-#L34058 | 建页 | Save Picture 步骤与最佳实践、各格式性质、AVZ/GLB/VRML 限制、颜色/矢量/分辨率/PostScript/Window Dump | [[Fluent图片保存-格式选择与限制]] |
| §3.24 | #L34059-#L34100 | 建页 | P-02：legacy data 默认标准量、附加量给 CFD-Post 的原因、EnSight 改用 EnSight Case Gold/CFF-Post、设置与自动保存入口 | [[Fluent legacy附加量-Data File Quantities设置]] |
| §3.25 | #L34101-#L34114 | 建页 | home folder `.fluent`/`.tgrid` 用途、求解模式加载优先级、`.fluent` 可含 Scheme 与经 `ti-menu-load-string` 执行的 TUI 命令、不自动加载 | [[Fluent启动文件-fluent与tgrid加载规则]] |
| §3.26 | #L34115-#L34232 | 建页 | P-02：仅 FMI 2.0 co-simulation、压力基、单 FMU、restart 与 `*.h5` 限制；导入映射、FMU 参数/局部变量、挂能量源项、初始化与每步调用、重启要求 | [[Fluent FMU联合仿真-限制与设置步骤]] |

## 二、页面清单（33 篇，均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`）

### P-02 操作流程页（8 篇）

1. `Fluent边界Profile-读写规则与限制.md`
2. `Fluent Journal文件-录制与回放规则.md`
3. `Fluent粒子历史数据-稳态导出步骤与格式.md`
4. `Fluent瞬态计算-自动导出设置与限制.md`
5. `Fluent网格间解插值-操作流程与文件格式.md`
6. `Fluent FSI映射-格式变量与换热系数口径.md`
7. `Fluent legacy附加量-Data File Quantities设置.md`
8. `Fluent FMU联合仿真-限制与设置步骤.md`

### P-04 查表页（24 篇）

1. `Fluent图形界面-主要组件与操作入口速查.md`（t40 新建）
2. `Fluent界面定制-字体颜色与布局恢复规则.md`（t40 新建）
3. `Fluent偏好设置-作用范围与存储位置.md`
4. `Fluent界面语言-多语言设置与本地化范围.md`
5. `Fluent空闲超时-自动退出机制与限制.md`
6. `Fluent帮助系统-任务页帮助浏览器与版本信息.md`（t40 新建）
7. `Fluent文件读写-快捷约定与自动编号.md`
8. `Fluent网格读入-格式选择与替换规则.md`
9. `Fluent文件格式-CFF与legacy读写规则.md`
10. `Fluent自动保存-命名与保留规则.md`
11. `Fluent只读设置模式-不读网格的设置审查.md`
12. `Fluent旧case读入-UNS与RAMPANT的求解模式映射.md`
13. `Fluent周向平均Profile-生成条件与选项.md`
14. `Fluent表格函数文件-Matrix与RGP格式.md`
15. `Fluent边界条件设置-写出与读入规则.md`
16. `Fluent Scheme源文件-载入方式与回显差异.md`
17. `Fluent Transcript文件-录制规则与命名.md`
18. `Fluent第三方网格与数据-导入格式及限制.md`
19. `Fluent后处理导出-一般限制与节点力口径.md`
20. `Fluent后处理数据导出-各格式选项与限制.md`
21. `Fluent联动导出-CFD-Post与EnSight并行.md`
22. `Fluent自动保存解的管理-Solution Files对话框.md`
23. `Fluent图片保存-格式选择与限制.md`
24. `Fluent启动文件-fluent与tgrid加载规则.md`

### P-01 断言页（1 篇）

1. `Fluent边界网格-写出用途与入口.md`（t40 新建）

## 三、页型重审与改写（t40）

- 按收尾口径逐页重审旧 29 页：P-02 仅 8 页（见清单），其余 21 页均改为 P-04 查表页；页型只写正文覆盖行，YAML 仍 `type: concept`，保留原有全部技术断言与出处行号。
- P-04 统一结构：覆盖行追加“页型：P-04 查表页”；正文设 `## 查询对象与口径`、`## 键值表`、`## 未定项`、`## 相关`；原小节降为键值表下条目，保留原断言。
- P-02 统一结构：覆盖行追加“页型：P-02 操作流程页”；首节改为 `## 目标与前提`，原操作小节降级归入 `## 有序步骤`，原“适用范围与边界”改为 `## 完成判据与注意`，保留 `## 相关`。
- 旧页“建议总管集成阶段合并两页”的尾注已改为与既有页的分工说明（不改既有页）：既有 `Fluent网格模式-tgrid与fluent启动文件的加载顺序.md`（§1.3）讲网格模式启动顺序；本批 `Fluent启动文件-fluent与tgrid加载规则.md`（§3.25）讲 `.fluent`/`.tgrid` 用途、求解模式优先级与 TUI 命令执行。
- 新增 4 页：§1.1、§1.2、§1.6 为 P-04 查表页，§3.9 为 P-01 单点断言页；未将多知识点堆入单页，未留“无页/提案另建”。

## 四、待核问题与人工复核项（共 7 项）

1. **§3.22 温度单位表 OCR 缺分母面积因子**：原文 Table 3.3 的 Heat Flux / HTC 单位在抽取文本中分母符号缺失（如 `W/ -K`）。页内已标「OCR 待核」，按量纲补了常规形式（W/m²、W/m²·K、BTU/ft²·hr 等），需对照 PDF 原表核对。
2. **§3.25 Scheme 函数名 OCR 分裂**：同一函数出现 `ti-menuload-string`、`timenu-load-string` 两种拼写，页内取规范名 `ti-menu-load-string` 并注明；与既有网格模式启动页已按分工说明区分。
3. **§3.26 FMU 步骤文本 OCR 缺字**：Import FMU File 对话框中输出变量对应表名称、`Open Fluent Parameter Dialog Box` 按钮文字及步骤编号顺序依上下文整理，未编造缺失的菜单路径；建议对照 PDF 复核。
4. **§3.21 插值文件示例缺失**：原文示例内容在抽取文本中被删，页内未复述示例，仅列格式定义。
5. **§3.11–§3.13 TUI 命令名 OCR 缺字**：Journal/Transcript/Import 部分命令 OCR 不完整，页内标「OCR 待核」，未补写猜测命令。
6. **§3.15 导出页行号重校**：已按原书 §3.15.1–§3.15.14 实际行段校正（如 FieldView #L33133-#L33178、NASTRAN #L33179-#L33198、TAITherm #L33199-#L33216、Tecplot #L33217-#L33230），删除原文未支持的“需 VKI license”表述；建议抽样对照原表复核 EnSight Case Gold 多文件 TUI 问句。
7. **主题交叠（未改动既有页）**：本批 §1.3/§3.3/§3.25 与既有首选项/文件格式/网格模式启动页来源不同节、有部分重叠；本批 §3.22 FSI 与既有 `FluentFSI映射HTC-三种温度口径.md`（§52.1.60.1 对话框参考）互补并互链。已按分工说明或在 related 互链，不重复合并证据。

## 五、自检与统计（t40 收尾）

- 台账：应处理 32 节，已处理 32 节；建页覆盖 32/32，无未覆盖，页型提案新增 0。
- 页数：33 篇（P-01 1、P-02 8、P-04 24）；原 29 篇已全部按 P-02/P-04 结构改写；新 4 篇已创建。未修改其他批次页面。
- 文件存在性：33/33 篇存在；frontmatter `updated` 均为 2026-12-31；P-01 新页 `Fluent边界网格-写出用途与入口.md` 单点断言仅 1 条（boundary mesh 用途与写出入口）。
- 链接自检：全目录 `[[...]]` 目标与本目录实际文件名比对，除 brief 规定必写的 `[[Ansys Fluent User's Guide]]`（本目录无同名 .md）外无坏链；全部 related ≥2 且含书目链接。原 `Fluent启动文件` 尾注已去除“建议合并/另建”表述。
- 校验方式：PowerShell 读取全批页面做标题结构/页型/日期/链接检查；原文行号对照 `read`/正则定位核对；未运行 git/index/lint（不在本批范围）。
- 交付路径：本报告 `D:\Shervon_KnowledgeBase\40-scratch\batches\B07-report.md`；33 篇页面均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`。

## 六、t57 主去向整节覆盖补正（2026-12-31）

- 应 t57 要求，§3.3 主去向 `Fluent文件格式-CFF与legacy读写规则.md` 与 §3.6 主去向 `Fluent边界Profile-读写规则与限制.md` 的 `sources.lines` 分别设为单条整节范围 `#L31741-#L31962`、`#L32013-#L32126`，覆盖说明行同步，并在正文覆盖说明中点名 §3.3.5 与 §3.6.2.1 的副页及 `related` 互链；正文内容与范围相符（主去向详述主体，细分主题链接副页）。
- B07 33 页 frontmatter `type` 全量核对：`concept` 33、非 `concept/entity` 0，无需改型。
- 严格复核：三节（含 B30 §46.6）的主去向页各有一条 `sources.lines` 自身覆盖整节；`sources` 并集缺口均为 0。
