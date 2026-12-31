# B03 批次报告（t27，27 节）

- 执行者：builder-07
- attempt_id：306de9d4-ecdd-4ba6-82fa-6e51573cb4f0
- 批次文件：`40-scratch/batches/B03.json`（根数组，共 27 节）
- 范围：Chapter 3 Using the Watertight Geometry Meshing Guided Workflows，§3.1–§3.27，原文行段 #L12000–#L14789；原文 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`
- 执行口径：按 Captain 2026-12-31 新规（`90-tool/rules-page.md` v0.8 §3.2–§3.5、§6）使用 P-01/P-02/P-04；未修改 rules-page。
- 结果：**建页 22 篇**（P-01 3 篇、P-02 15 篇、P-04 4 篇；P-03/P-05 本批无匹配材料）；**覆盖 27/27 节**；**未建 0 节**；**页型提案 0 个**（新页型已由 Captain 登记）。所有页面 `type: concept`，`updated: 2026-12-31`。未修改其他批次页面。

## 一、逐节台账（27 节）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §3.1 | #L12000-#L12159 | 建页 | P-04 任务限制速查（另拆 2 篇 P-01）：总体约束（共形、命名、持久性、单网格对象）与按任务（导入、表面网格、周期、共享拓扑、边界层、体网格、挤出、细化）的硬限制；单点判据另见共享拓扑最大间隙上限、无效法向超万时的修改开关 | [[Fluent水密工作流-任务限制速查]] |
| §3.2 | #L12160-#L12273 | 建页 | P-02：File Format/Import Type/单位、Use Body Labels、shrink-wrapped 命名、Separate Zone By 四种方式、custom faceting、.scdoc/.pmdb 平台与伴随文件规则 | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.3 | #L12274-#L12311 | 并入 | P-02：须在 Import Geometry 后；可多文件；禁导入 connected bodies/regions；单位沿用；完成后自动启 Add Local Sizing | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.4 | #L12312-#L12439 | 建页 | P-02：须在表面网格前；Edge/Face/Body/BOI/FOI/Curvature/Proximity 七类控制及专属字段；BOI 三个必须与对齐警告；Proximity Refine Thin Regions；加后改回规则 | [[Fluent水密工作流-几何与局部尺寸导入流程]] |
| §3.5 | #L12440-#L12693 | 建页 | P-02：尺寸文件、重划范围、尺寸函数/曲率 18°/邻近、Ignore Proximity、按角分、自交检查三分支、质量改进四次/120°、体网格最大尺寸、Remove Steps/Auto Remesh；另拆 P-04 边界名称自动类型映射速查 | [[Fluent水密工作流-表面网格生成流程]] |
| §3.6 | #L12694-#L12813 | 建页 | P-02：须在共享拓扑后；自动/手动分支与失败情形；旋转小角建议手动；多周期仅平移自动；Tagging Paired/Alphabetical；非对称重划与完成核验 | [[Fluent水密工作流-周期边界设置流程]] |
| §3.7 | #L12814-#L12889 | 建页 | P-02：三种几何类型对应子任务；wall→internal 边界转换规则；共享拓扑/多区/非共形选择；非共形最佳实践（各 conformal part、边标签、flow volume 限制、CAD 共享层级） | [[Fluent水密工作流-几何描述与共享拓扑应用流程]] |
| §3.8 | #L12890-#L13017 | 建页 | P-02：最大间隙上限、标记间隙排错、Join-Intersect/Interface Connect 分支、Interface Labels 三模式、周期声明、Join 调参、内部边界命名；另拆 P-01 最大间隙距离上限判据 | [[Fluent水密工作流-几何描述与共享拓扑应用流程]] |
| §3.9 | #L13018-#L13111 | 并入 | P-02：cap 的 Name/Zone Type、single/annular 开口、labels 环唯一选择、倾斜环不支持与手删、自交检查/边数上限、多孔面全封只取所需 | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.10 | #L13112-#L13151 | 并入 | P-02：估计流体区数；只检测与 caps 相连的流体；默认 bodies=solid、voids=dead；三种转 fluid 判定；dead 名保留规则；Draw Regions | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.11 | #L13152-#L13193 | 并入 | P-02：表格改名/改类型（fluid/solid/dead）；dead 不入 solver；批量右键设置；body label 名只读；Print Summary/Draw Selections | [[Fluent水密工作流-封盖与区域创建更新流程]] |
| §3.12 | #L13194-#L13343 | 建页 | P-04：厚度比 <5（除堆叠板）、BL/周期/串行等约束；Growth Rate 默认 1、Double Biasing 自动 1.3；源/目标面尺寸 1–2 倍厚度；Parallel Zones、Stacked Plates 与 Key Source Face；另拆 P-01 薄区厚度比上限 5 判据 | [[Fluent薄体积网格-水密工作流参数与约束速查]] |
| §3.13 | #L13344-#L13487 | 建页 | P-02：开/关/prism control file；四种 Offset Method Type 与专属参数；Add in/Grow on；锐角忽略与缓冲层；无效法向球半径因子 0.8、切向度、局部重划；prism 控制文件不支持高级项；另拆 P-01 无效法向超万时的修改开关判据 | [[Fluent水密工作流-边界层添加流程]] |
| §3.14 | #L13488-#L13689 | 建页 | P-02：区域/边控制；Standard/Thin volume；Fill With 四种；Fixed Sweep Size；源-目标与 Select Parallel Zones；边尺寸三方式、Growth Rate/Bias Factor、Show edge biasing；sweep 机制与多区策略；多区 BL 策略 | [[Fluent水密工作流-多区控制与网格生成流程]] |
| §3.15 | #L13690-#L13719 | 并入 | P-02：Quality Improve Limit 推荐 0.04；非共形选项与不可用情形；Size Function Scale Factor 推荐 0.7–0.8；全区域多区时取代体网格任务 | [[Fluent水密工作流-多区控制与网格生成流程]] |
| §3.16 | #L13720-#L13889 | 建页 | P-02：Solver Fluent/CFX；Fill With 四类及参数；流/固区域开关；Global/Region-based Sizing；target mesh size vs region max cell length；并行；Quality Method；Persistent Renaming；Merge Body Label Bodies；Avoid 1/8 octree、Fill Polyhedra in Solids、Solid Growth 1.5；全局 BL 设置与作废/覆盖规则 | [[Fluent水密工作流-体网格生成与改进流程]] |
| §3.17 | #L13890-#L13973 | 建页 | P-02：label/zone 选择、改名改类型、List All Boundaries 切换丢改动、Extrude/Transform 后需查内外归属、显示与提交步骤；20 种边界类型清单 | [[Fluent水密工作流-边界类型更新与添加流程]] |
| §3.18 | #L13974-#L14035 | 并入 | P-02：Face Quality Limit；Quality Method 继承可改；Max Angle/Iterations/Collapse 默认随 Face Quality Limit 变；Remove Steps 的 Max Step Width 与 Step Skewness Quality Limit；保护规则；过激设置会大改表面网格 | [[Fluent水密工作流-表面网格生成流程]] |
| §3.19 | #L14036-#L14077 | 并入 | P-02：新建边界 Name、10 种可选类型、从列表选 zone、Merge zones 默认开、提交/回退 | [[Fluent水密工作流-边界类型更新与添加流程]] |
| §3.20 | #L14078-#L14103 | 并入 | P-02：Quality Method 默认继承；Cell Quality Limit；Quality Improve Min Angle/Iterations；Allow Smoothing of Features for Remaining Bad Cells? | [[Fluent水密工作流-体网格生成与改进流程]] |
| §3.21 | #L14104-#L14169 | 建页 | P-02：Translational/Rotational、默认名；自动用周期时 360° 与自动份数、多周期禁用自动；Manual 参数；复制/仅变换；合并 cell/face zones 与重命名（下划线 vs 冒号 ID） | [[Fluent体网格变换-旋转平移复制流程]] |
| §3.22 | #L14170-#L14265 | 建页 | P-02：共面边界、预览限制、Total/First Height、Normal Based vs 方向基、层数/增长率；非矩形自动合侧、仅 90° 分侧、periodic/shadow 改 wall；新 zone 按任务名命名；式(3.1) OCR 疑点已标 | [[Fluent体网格挤出-操作流程与限制]] |
| §3.23 | #L14266-#L14507 | 建页 | P-02：插入位置与面网格前插入例外；轴/Pitch、Unit 数、预览、对齐高亮；First/Second Number 命名示例；另拆 P-04 自定义图案脚本规则速查（Singular/Dual、regular/explicit/flip 及键值表；模板 OCR 缺失已标） | [[Fluent水密工作流-线性网格阵列创建流程]] |
| §3.24 | #L14508-#L14631 | 建页 | P-02：体积网格前 Separate Zones（默认 40°）、Split Cylinders、Split normal、Extract Edges；后段 Type/Type Filter/Volume/Area Filter；Merge/Change Prefix/Rename/Body Labels 合并；名称冲突追加数值；face labels 限制 | [[Fluent水密工作流-管理区域操作流程]] |
| §3.25 | #L14632-#L14667 | 并入 | P-02：不建议局部粗化（改用 Add Local Sizing）；Add vs Add & Remesh 与新 label 规则；默认 labelsize_1；Target Mesh Size；特征/角点角；以现有网格为基准 | [[Fluent水密工作流-局部网格细化创建流程]] |
| §3.26 | #L14668-#L14773 | 并入 | P-02：Box/Offset Surface；Ratio/Direct 坐标与默认扩展比；Flow Direction/Flip、Defeaturing Size、Total Thickness、BL Levels、Wake/Cross Wake Growth Factor、Wake Levels；汽车 8→512 自动尺寸示例 | [[Fluent水密工作流-局部网格细化创建流程]] |
| §3.27 | #L14774-#L14789 | 建页 | P-02：复制自有 journal 片段→粘贴→Run Custom Journal→Edit/Update；可多次但不可作自定义工作流首任务；需熟悉 meshing 命令；自定义 journal 用于持久变更 | [[Fluent水密工作流-自定义Journal任务流程]] |

## 二、新建页清单（22 篇，均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`）

| # | 页名（.md） | 页型 | question（全库唯一，完整见页） |
|---:|:---|:---|:---|
| 1 | Fluent水密工作流-任务限制速查 | P-04 | 水密工作流总体约束及各任务分别有哪些硬性限制？ |
| 2 | Fluent水密工作流-几何与局部尺寸导入流程 | P-02 | Import Geometry、Import BOI Geometry 与 Add Local Sizing 依次如何设置并完成？ |
| 3 | Fluent水密工作流-表面网格生成流程 | P-02 | Generate Surface Mesh 与 Improve Surface Mesh 的顺序、关键选项和完成判据是什么？ |
| 4 | Fluent水密工作流-边界名称自动类型映射速查 | P-04 | Auto Assign Zone Types 按边界名称子串各映射为何种边界类型？ |
| 5 | Fluent水密工作流-边界类型更新与添加流程 | P-02 | Update Boundaries 与 Add Boundary Type 如何按顺序修改、新增或合并边界类型？ |
| 6 | Fluent水密工作流-周期边界设置流程 | P-02 | Set Up Periodic Boundaries 如何选类型、自动/手动、参数和多周期选项？ |
| 7 | Fluent水密工作流-几何描述与共享拓扑应用流程 | P-02 | Describe Geometry 如何判定几何类型与选项，Apply Share Topology 如何设间隙并共形化？ |
| 8 | Fluent水密工作流-封盖与区域创建更新流程 | P-02 | 如何封盖开口并经 Create/Update Regions 得到正确流体、固体和 dead 区域？ |
| 9 | Fluent薄体积网格-水密工作流参数与约束速查 | P-04 | Growth Rate、Double Biasing、Stairstep、源/目标面、并行区与堆叠板参数各取何值、有何约束？ |
| 10 | Fluent水密工作流-边界层添加流程 | P-02 | Add Boundary Layers 如何选偏移方法、层数与增长参数，并处理锐角和无效法向？ |
| 11 | Fluent水密工作流-多区控制与网格生成流程 | P-02 | Add Multizone Controls 如何定义区域/边控制，Generate Multizone Mesh 如何设置并生成？ |
| 12 | Fluent水密工作流-体网格生成与改进流程 | P-02 | Generate the Volume Mesh 如何选求解器、填充类型与尺寸，Improve Volume Mesh 如何设置？ |
| 13 | Fluent体网格变换-旋转平移复制流程 | P-02 | 如何用 Transform Volume Mesh 做平移/旋转复制，周期、命名和合并选项如何处理？ |
| 14 | Fluent体网格挤出-操作流程与限制 | P-02 | Extrude Volume Mesh 如何选边界、总高/首层高、层数与增长率，并处理合并、命名和无效挤出？ |
| 15 | Fluent水密工作流-线性网格阵列创建流程 | P-02 | Add Linear Mesh Pattern 如何从 CAD 对象创建线性阵列，自定义编号/pattern 怎么启用？ |
| 16 | Fluent线性网格阵列-自定义图案脚本规则速查 | P-04 | 自定义脚本各键含义是什么，Singular 与 Dual 的 regular/explicit/flip 有何不同？ |
| 17 | Fluent水密工作流-管理区域操作流程 | P-02 | Manage Zones 在体网格前后分别能做什么，合并/改前缀/重命名/Body Labels 合并如何执行？ |
| 18 | Fluent水密工作流-局部网格细化创建流程 | P-02 | Modify Mesh Refinement 与 Create Local Refinement Regions 如何操作，区域用什么参数定义？ |
| 19 | Fluent水密工作流-自定义Journal任务流程 | P-02 | Run Custom Journal 如何把自定义 journal 加入工作流，有什么顺序/首任务限制？ |
| 20 | Fluent共享拓扑-最大间隙距离上限判据 | P-01 | Max Gap Distance 同时受哪两个上限约束，超过会怎样？ |
| 21 | Fluent边界层-无效法向超万时的修改开关判据 | P-01 | 无效法向数量超过多少时 Modify Surface Mesh at Invalid Normals? 应设为 No？ |
| 22 | Fluent薄体积网格-薄区厚度比上限5判据 | P-01 | 薄体积网格对结构有什么 height/base 上限，哪些结构例外？ |

## 三、页型说明与提案

- 本批材料几乎全部是有序步骤、按任务/参数/名称查值，故按新规用 P-02（15 页）与 P-04（4 页）；仅抽取 3 条可独立引用的单点判据建 P-01。
- P-03 诊断排查树：本批无“从观察症状出发多分支找原因”为主的任务页（§3.8.1 间隙排错并入 P-02 步骤内），不硬套。
- P-05 选型对照：本批有方法分支（如 Manual/Automatic、Join-Intersect/Interface Connect、Fill With 选项），但原文未给出足以构成多候选×多准则权衡矩阵的对照材料；已作为 P-02 的分支步骤保留，不强行建 P-05。
- 页型提案：0（新页型已由 Captain 登记于 rules-page §3/§6；本批只按已登记型建页）。

## 四、待核与未定项

1. **§3.22 公式 (3.1) OCR 疑点**：抽取文本显示 `X_N = Σ_{N=2}^{N} x_0 R^{N-1}`（#L14216），下界「N=2」与重复上下标可疑；已在 P-02 挤出页标「OCR 待核」，未据此复算，需对照 PDF。
2. **§3.23 自定义 pattern 语法模板缺失**：原文 #L14360 附近只留下 `where` 与参数释义，完整语法/示例脚本被图像化或 OCR 丢失；P-04 脚本速查只写文字可确认的键值、默认值与行为规则，未编造语法行。示例图 3.30/3.31 的描述可读，已用于规则说明。
3. **§3.16 CFX 选项细节**：原文只列出 CFX 目标对 Fill With、Avoid 1/8 octree transition、stair-step handling 的三项变更；未给其他 CFX 兼容性矩阵，未补猜。
4. **§3.10 区域自动判定优先级**：原文列出三种 fluid region 转判规则，未规定同名同时命中多规则的优先级；页面按并列规则保留，不推断顺序。
5. **§3.5 名称自动映射冲突**：Auto Assign Zone Types 表只给包含模式，未给同时命中的优先级；P-04 标未定项。
6. **原书配图**：本批源行段内图多为界面截图/整页图或示例示意图。所建 22 页均以纯文字复述可结论；未引用原书图（无服务单页结论且不可由文字复现的图）。如后端复核认为图 3.6–3.8（gap marking 0.15/1.2/0.8）或图 3.16（source/target）必须入页，可据已标行号补引用。
7. **新规前已交页需返工（不在 t27 修改）**：已向 Captain 报告 B07/B30 多结论聚合/需改型页；t27 仅写 B03 页面与报告，未触碰 B07/B30/B32 或其他批次文件。

## 五、自检与统计

- 数量：应处理 27 节；建页覆盖 27/27 节；未建 0 节；新页 22 篇。
- 页型：P-01 3；P-02 15；P-04 4；P-03 0；P-05 0；提案 0。
- 文件：22/22 存在；frontmatter 12 字段顺序通过；title 与文件名一致；question 以问号结尾且 22 问全库未撞题；description 长度最大 179 字（≤200）；行数 42–100（≤300）。
- 源覆盖：脚本将 B03.json 27 节 `[start,end]` 与 22 页 `sources.lines` 比对，27/27 节均被至少 1 页完整覆盖（共 29 条 sources 记录；§3.5/§3.8/§3.12/§3.23 等被多页覆盖）。
- 链接：22 页内 `[[...]]` 目标与 `30-wiki/pages` 实际文件名比对，除 brief 要求必写的 `[[Ansys Fluent User's Guide]]`（根页当前目录无同名文件，既有页同链，待总管集成）外无坏链；新页互链 ≥2。
- 验证方式：PowerShell 读取 22 页与 B03.json 完成上述检查；未运行 git/wiki-index/wiki-lint/kb-search（不在本批范围）。
- 交付：本报告 `40-scratch\batches\B03-report.md`；22 篇页面均在 `30-wiki\pages\`。
