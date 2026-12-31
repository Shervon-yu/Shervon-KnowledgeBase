# B27 批次报告（Chapter 40 Displaying Graphics 全 13 节）

- 执行者：builder-05（建页执行 Agent）
- 任务：t18 [B27]（attempt_id `7badfa6c-668c-4dfc-8f05-9310f90e5629`）
- 批次清单：`D:\Shervon_KnowledgeBase\40-scratch\batches\B27.json`（13 节，原文 L111293–L116699）
- 日期：2026-12-31
- 说明：按 `ug-brief.md` §5，逐节台账交付到本报告文件，未改 `30-wiki\sources\` 页；未运行 git、wiki-index、kb-search。

## 统计

- 细读：13 节全部逐节读完（L111293–L116699，含 §40.12 全部 437 行与 22 张表）。
- 建页：13 节 → 新建 **21 页**（其中 P-01 12 页、P-04 9 页）；含公式的页 2 页（公式表 13 条）。
- 并入旧页：0 节。
- 未建：0 节。
- 页型提案：0 项（P-01/P-04 已在 rules-page 登记，未新设页型）。
- 待决问题：0 项；OCR 待核 5 条（见 §五）。
- 修改既有旧页：0 页（仅对本批新建页的 related 补入链，见 §三）。

## 一、逐节台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §40.1 | #L111293-#L112916 | 建页 | 图形对象分持久（随 case 保存）与非持久（默认隐藏、Edit/全局对话框入口）；数据缺失处理；[Out of Date] 刷新与右键菜单失效处理。并含性能预设入口、网格显示/颜色、真实材质渲染、网格透明与收缩、等值线与 profile、矢量、迹线及导出、LIC、Scene、Sweep Surface、隐藏图形。 | [[Fluent图形显示对象-持久与非持久及刷新规则]] |
| §40.2 | #L112917-#L114237 | 建页 | 嵌入仪表盘：自动/手工嵌入、Dashboard 定义对话框、布局保存与动画限制；Overlays、多窗口同步、边界标记、标题/图例/注释；Colormap 类型与刻度设置；光照 Gouraud/Phong/Flat 与平滑着色条件；渲染选项与隐藏面剔除。 | [[Fluent嵌入仪表盘-布局保存与动画限制]] |
| §40.3 | #L114238-#L114333 | 建页 | 三种性能预设（Automatic/Enhanced Graphics/Enhanced Performance）对 Graphics Effects 与 Fast Interactive Display 的开关；Fast Interactive 的启用条件、鼠标交互对象消失与 Minimum Frame Rate 不兼容等禁用判据。 | [[Fluent图形性能-增强效果预设与FastInteractive禁用条件]] |
| §40.4 | #L114334-#L114675 | 建页 | Raytracing Display 对话框的启用与显示设置；动画两条路径；保存含嵌入图的真实感图片；正交视图、单色保存、2D 窗口、关键帧动画等限制与适用范围。 | [[Fluent光线追踪渲染-启用入口与限制]] |
| §40.5 | #L114676-#L114765 | 建页 | 鼠标按键功能分配：Box Select 三态、Pan、Probe、Roll-Zoom、Rotate、Set View Center、Zoom 等可分配功能表；滚轮、探针与 3Dconnexion 注意事项。 | [[Fluent图形窗-鼠标按键功能速查]] |
| §40.6 | #L114766-#L114777 | 建页 | 工具栏、任务页、控制台、图形窗口等组件的显隐开关，以及永不隐藏的部分；与 §40.7 同页。 | [[Fluent界面-应用窗口显隐与距离角度测量]] |
| §40.7 | #L114778-#L114819 | 建页 | Measure 对话框的入口、选项、两点距离/三点角度选择与清除方法；与 §40.6 同页。 | [[Fluent界面-应用窗口显隐与距离角度测量]] |
| §40.8 | #L114820-#L115250 | 建页 | Display State 与 View 的保存范围：state 含视图/投影/光照等属性，除 view 外作用于所有用户窗口；view 存入 case，默认名视图读取时自动重算；镜像与周期重复不随 view 保存。 | [[Fluent显示状态与视图-镜像周期不随view保存]] |
| §40.9 | #L115251-#L115458 | 建页 | 高级场景编排：对象选择与类型、Display Properties、Transformations（不累积）、Iso-Value 取新值、Pathline Attributes 步数、删除对象与边界框设置。 | [[Fluent高级场景编排-对象显隐变换与边界框速查]] |
| §40.10 | #L115459-#L115630 | 建页 | 关键帧动画（Scene Animation）的帧号与插值规则、添加覆盖陷阱、关键帧不可新增几何体、兼容性限制、播放模式；Key Frames / Picture Files / MPEG 三种写出格式。 | [[Fluent关键帧动画-帧号插值与三种写出格式]] |
| §40.11 | #L115631-#L116214 | 建页 | XY 图、残差图、直方图、周向平均图与 Profile XY 图的数据来源与选项；Plot Data Sources 统一按 SI 单位；XY 文件格式；坐标轴与曲线外观；节点值与单元值的选择判据。 | [[FluentXY图与直方图-数据来源与选项速查]] |
| §40.12 | #L116215-#L116651 | 建页 | FFT 输入限制、主因子 FFT 点数上限与允许点数表、信号裁剪与分段平滑；四种窗函数定义（默认 None）；单边谱 PSD/Magnitude、倍频程带、SPL 与声幅值级、A/B/C 计权及 A 计权适用响度；X/Y 轴函数与输出；Ansys Sound 指标与输出文件。 | [[FluentFFT后处理-输入限制与轴函数速查]] |
| §40.13 | #L116652-#L116699 | 建页 | Cumulative Plot 四类输出（力/力矩/系数/混合）、Direction 与 Number of Divisions（切片垂直于 Direction，切片数为穿过所选壁面的数量）；Force Statistics 开启后才可用平均值替代瞬时值。 | [[Fluent累积力与力矩图-类型方向与切片口径速查]] |

## 二、新建页清单（21 页）

路径前缀：`D:\Shervon_KnowledgeBase\30-wiki\pages\`

| 页名 | 判定页型 | sources.section | sources.lines |
|---|---|---|---|
| Fluent图形显示对象-持久与非持久及刷新规则.md | P-01 | §40.1；§40.2 | #L111293-#L112916；#L112917-#L112953 |
| Fluent真实材质渲染-启用限制与颜色指派层级.md | P-01 | §40.1.2.3 | #L111545-#L111802 |
| Fluent等值线取值-节点值与边界值口径.md | P-01 | §40.1.3.3.4 | #L112093-#L112142 |
| Fluent迹线导出-FieldView与EnSight格式.md | P-04 | §40.1.5.2.12 | #L112617-#L112693 |
| FluentLIC-方向不敏感与使用限制.md | P-01 | §40.1.6 | #L112713-#L112768 |
| Fluent嵌入仪表盘-布局保存与动画限制.md | P-01 | §40.2 | #L112917-#L114237 |
| Fluent光照-三种插值方法与平滑着色条件.md | P-01 | §40.2.8 | #L114084-#L114167 |
| Fluent色标-Colormap分类与刻度设置速查.md | P-04 | §40.2.7 | #L113457-#L114083 |
| Fluent图形性能-增强效果预设与FastInteractive禁用条件.md | P-01 | §40.3；§40.1.1 | #L114238-#L114333；#L111339-#L111371 |
| Fluent光线追踪渲染-启用入口与限制.md | P-01 | §40.4 | #L114334-#L114675 |
| Fluent图形窗-鼠标按键功能速查.md | P-04 | §40.5 | #L114676-#L114765 |
| Fluent界面-应用窗口显隐与距离角度测量.md | P-04 | §40.6；§40.7 | #L114766-#L114777；#L114778-#L114819 |
| Fluent显示状态与视图-镜像周期不随view保存.md | P-01 | §40.8 | #L114820-#L115250 |
| Fluent高级场景编排-对象显隐变换与边界框速查.md | P-04 | §40.9 | #L115251-#L115458 |
| Fluent关键帧动画-帧号插值与三种写出格式.md | P-04 | §40.10 | #L115459-#L115630 |
| FluentXY图与直方图-数据来源与选项速查.md | P-04 | §40.11 | #L115631-#L116214 |
| FluentXY图-节点值与单元值的选择判据.md | P-01 | §40.11.2.2.2 | #L115827-#L115833 |
| FluentFFT后处理-输入限制与轴函数速查.md | P-04 | §40.12 | #L116215-#L116651 |
| FluentFFT-单边谱的PSD与Magnitude定义.md | P-01 | §40.12.4.3.1 | #L116404-#L116485 |
| FluentFFT-窗函数只修改两端各八分之一数据.md | P-01 | §40.12.2 | #L116243-#L116275 |
| Fluent累积力与力矩图-类型方向与切片口径速查.md | P-04 | §40.13 | #L116652-#L116699 |

## 三、修改清单

- 只修改了本批新建页：在上述 6 页的 `related` 各追加 1–2 条本批页内链，用于消除「仅靠索引页入链」的弱入链：
  - `Fluent光照-三种插值方法与平滑着色条件.md` +[[Fluent光线追踪渲染-启用入口与限制]]
  - `Fluent真实材质渲染-启用限制与颜色指派层级.md` +[[Fluent光线追踪渲染-启用入口与限制]]
  - `Fluent图形显示对象-持久与非持久及刷新规则.md` +[[Fluent关键帧动画-帧号插值与三种写出格式]]、+[[Fluent显示状态与视图-镜像周期不随view保存]]
  - `Fluent高级场景编排-对象显隐变换与边界框速查.md` +[[Fluent关键帧动画-帧号插值与三种写出格式]]、+[[Fluent显示状态与视图-镜像周期不随view保存]]
  - `FluentXY图与直方图-数据来源与选项速查.md` +[[Fluent累积力与力矩图-类型方向与切片口径速查]]
  - `FluentXY图-节点值与单元值的选择判据.md` +[[Fluent累积力与力矩图-类型方向与切片口径速查]]
- 未修改其他批次页面；未修改 `Fluent周向平均Profile-生成条件与选项`（既有页仅覆盖 §3.6.2.1 turbo profile，与 §40.11.5 周向平均 XY 图不重叠）。

## 四、页型提案

无。本批 13 节均落在已登记的页型内：P-01 断言页 12 页（定义/判据/公式/限制类），P-04 查表页 9 页（按键、入口、格式、选项、类型速查类）；无 P-02 流程页、P-03 排查树页、P-05 选型对照页，也无需要新页型的结构。

## 五、待决问题与 OCR 待核

- 待决问题：0 项。
- OCR 待核（均已在对应页按原文保留或标注，不编造）：
  1. §40.12 声幅值级式（40.16）原文印作 `A_sp = 10 log(A/p_ref) dB`，按量纲应为 `10 log((A/p_ref)^2)` 或 `20 log(A/p_ref)`；页内按原文转录并标待核。
  2. §40.12 式（40.15）（40.16）的编号环境在抽取文本中缺失，编号依据上下文推断，标 OCR 待核。
  3. §40.12.4.4 Articulation Index 的适用上限数字在抽取文本中缺印，页内不给具体上限。
  4. §40.12.2 末段部分空格缺印，窗函数分段区间按可读符号（j≤N/8、j≥7N/8）录入。
  5. §40.12.3 表 40.2 允许点数按原表转录；个别数字如与纸质书不一致属 OCR 层面的待核，不另造值。

## 六、自查（入链 / 死链 / 结构）

- 校验方式：Python 脚本扫描 `30-wiki\**\*.md` 的 B27 页（section 含 §40.x）与全库链接表；另跑 `python 90-tool\scripts\coverage.py -Book "Ansys Fluent User's Guide_Ansys_2024 R2_2024" --judged`。
- 结果：21 页全部 description ≤200（最长 112 字符）、正文 ≤300 行（最长 155 行）、related ≥2（3–8 条）、question 全库唯一、无死链（`[[Ansys Fluent User's Guide]]` 指向 `30-wiki\sources\Ansys Fluent User's Guide.md`，为全库既有约定）。
- 入链：21 页除索引页外均有 ≥1 个知识页入链；在补 6 页内链后，光线追踪渲染、关键帧动画、显示状态与视图、累积力矩图 4 页的知识页入链由 1 升为 2；按本报告台账去向，13 节均有去向页。**孤儿页 0，死链 0。**
- 公式编号：2 个含公式页均为页内连号——`FluentFFT-单边谱的PSD与Magnitude定义`（40.12-1…7）、`FluentFFT-窗函数只修改两端各八分之一数据`（40.12-1…6），均按三列表「符号式/文字式」编写。
- coverage.py 输出：`book=Ansys Fluent User's Guide_Ansys_2024 R2_2024 sections=492 covered=492 uncovered=0`；`judged: rows=73 judged_sections=492 unjudged=0 bad=2`。2 条 BAD 属其他批次页（`FluentDPM-耦合热质解的极限变化与限制因子.md`、`FluentMC模型-每体积簇目标单元数粗化.md` 的 sources.lines 格式），本批 21 页无 BAD。注意：`-Book` 需用入库夹完整名 `Ansys Fluent User's Guide_Ansys_2024 R2_2024`，用简称会报找不到 md。

## 七、更正记录

- 曾误将 `FluentFFT-单边谱的PSD与Magnitude定义.md` 写到拼写错误的路径 `D:\Shervon_KnownledgeBase\30-wiki\pages\`；已删除误建目录树中的该文件并确认目录不存在，正确文件在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`，本报告所有统计不含误写副本。
