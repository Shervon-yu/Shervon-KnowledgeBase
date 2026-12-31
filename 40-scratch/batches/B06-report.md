# B06 批次报告（t8 初建；t37 粒度返工后版本）

- 执行者：builder-03
- 原任务：t8，attempt_id `a341b003-bfca-4ea8-a763-904277eda258`（初建 51 页）
- 返工任务：t37，attempt_id `71cf539d-2d87-4a88-970b-d56a8a372697`（按 B 口径拆页、补缺页、重写本报告）
- 批次文件：`40-scratch/batches/B06.json`
- 范围：第 7 章 §7.1–§7.15（15 节，约 8647 行）；原文 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`（`#L20288-#L28934`）
- 结果：**B06 现有 91 篇页面**（全部 `type: concept`，页型仅为报告口径）；**15 节主去向页全部存在且其 `sources.lines` 单条覆盖本节起止行**；无占位页、无未建页节；**未改其他批次页面**，未改 `30-wiki/rules-page.md` 与来源 md。

## 一、逐节台账（15 节，可直接并入 sources 页台账）

| 节号 | 行范围 | 判定 | 原书主题 | 页数 | 主去向页 |
|:---|:---|:---|:---|---:|:---|
| §7.1 | #L20288-#L20579 | 建页 | CAD Assemblies；建页（2 页） | 2 | [[FluentCAD装配树-组件体层级与命名选择标签]] |
| §7.2 | #L20580-#L21079 | 建页 | Size Functions and Scoped Sizing；建页（5 页） | 5 | [[Fluent尺寸函数-硬尺寸与软尺寸优先级]] |
| §7.3 | #L21080-#L21625 | 建页 | Objects and Material Points；建页（3 页） | 3 | [[Fluent网格对象-优先级与重叠归属规则]] |
| §7.4 | #L21626-#L22447 | 建页 | Object-Based Surface Meshing；建页（6 页） | 6 | [[Fluent对象表面网格-两条建网工作流]] |
| §7.5 | #L22448-#L22837 | 建页 | Object-Based Volume Meshing；建页（5 页） | 5 | [[Fluent体网格-体积区域的计算验证与更新]] |
| §7.6 | #L22838-#L24599 | 建页 | Manipulating the Boundary Mesh；建页（18 页） | 18 | [[Fluent网格模式周期边界的创建规则]] |
| §7.7 | #L24600-#L25135 | 建页 | Wrapping Objects；建页（4 页） | 4 | [[FluentWrapping-算法步骤与适用边界]] |
| §7.8 | #L25136-#L26064 | 建页 | Creating a Mesh；建页（9 页） | 9 | [[Fluent网格策略-黏性混合与区带混合网格]] |
| §7.9 | #L26065-#L26898 | 建页 | Generating Prisms；建页（9 页） | 9 | [[FluentPrism-生成的新Zone命名与默认类型]] |
| §7.10 | #L26899-#L27384 | 建页 | Generating Tetrahedral Meshes；建页（5 页） | 5 | [[Fluent四面体-自动初始化流程与失败判据]] |
| §7.11 | #L27385-#L27670 | 建页 | Generating the Hexcore Mesh；建页（4 页） | 4 | [[FluentHexcore-两种Type与BufferPeel层默认值]] |
| §7.12 | #L27671-#L27852 | 建页 | Generating Polyhedral Meshes；建页（3 页） | 3 | [[Fluent多面体网格-前置条件与单元数优势]] |
| §7.13 | #L27853-#L27926 | 建页 | Generating Poly-Hexcore Meshes；建页（2 页） | 2 | [[FluentPolyHexcore-三项控制开关与适用条件]] |
| §7.14 | #L27927-#L28428 | 建页 | Generating the CutCell Mesh；建页（6 页） | 6 | [[FluentCutCell-基尺寸公式与网格细化]] |
| §7.15 | #L28429-#L28934 | 建页 | Generating Rapid Octree Meshes；建页（10 页） | 10 | [[FluentRapidOctree-边界处理方式与几何容差]] |

口径：主去向页是 `sources.lines` 覆盖整节起止行的 B06 页面；同节其余页面引用节内子范围。15 节核对结果：

| 节号 | 台账期望行段 | 主去向页实际 `sources.lines` | 覆盖 |
|:---|:---|:---|:---|
| §7.1 | #L20288-#L20579 | `#L20288-#L20579` | 是 |
| §7.2 | #L20580-#L21079 | `#L20580-#L21079` | 是 |
| §7.3 | #L21080-#L21625 | `#L21080-#L21625` | 是 |
| §7.4 | #L21626-#L22447 | `#L21626-#L22447` | 是 |
| §7.5 | #L22448-#L22837 | `#L22448-#L22837` | 是 |
| §7.6 | #L22838-#L24599 | `#L22838-#L24599` | 是 |
| §7.7 | #L24600-#L25135 | `#L24600-#L25135` | 是 |
| §7.8 | #L25136-#L26064 | `#L25136-#L26064` | 是 |
| §7.9 | #L26065-#L26898 | `#L26065-#L26898` | 是 |
| §7.10 | #L26899-#L27384 | `#L26899-#L27384` | 是 |
| §7.11 | #L27385-#L27670 | `#L27385-#L27670` | 是 |
| §7.12 | #L27671-#L27852 | `#L27671-#L27852` | 是 |
| §7.13 | #L27853-#L27926 | `#L27853-#L27926` | 是 |
| §7.14 | #L27927-#L28428 | `#L27927-#L28428` | 是 |
| §7.15 | #L28429-#L28934 | `#L28429-#L28934` | 是 |

## 二、B 口径页型统计（实际页型，frontmatter 仍为 `type: concept`）

- **P-01 断言页：38 篇** — 一页一个可独立引用的单点结论/判据。
- **P-02 操作流程页：12 篇** — 前提 + 编号步骤 + 完成判据/注意。
- **P-03 诊断排查树页：2 篇** — 症状入口 + 分支/触发 + 停止与边界。
- **P-04 查表页：33 篇** — 查询对象与口径 + 键值表/选项表/清单 + 未定项与边界。
- **P-05 选型对照页：6 篇** — 选择任务与约束 + 候选×准则 + 推荐分支 + 检查。

本批未再提交新页型提案：t8 曾就地提案 P-02、P-03，总管已登记 P-02/P-03 并扩充 P-04/P-05；返工全部使用已登记的五种页型。

## 三、旧 51 页 → 新 91 页映射

净增 40 篇：51 个旧标题中 **44 个保留**（均逐页改写/校订并按 B 口径登记实际页型）、**7 个旧标题退休并拆改**，另 **新增 47 个标题**。

| 节号 | 旧 → 新 / 新增说明 |
|:---|:---|
| §7.1 | `FluentCAD装配树与FMDB文件` → `FluentCAD装配树-组件体层级与命名选择标签` + `FluentCAD-FMDB命名规则` |
| §7.2 | 5 个旧标题全部保留（正文改写；硬软优先级仍为 P-01，邻近/默认值为 P-04 等） |
| §7.3 | 2 个旧标题保留；新增 `Fluent材料点-CreateMaterialPoints创建流程` |
| §7.4 | 4 个旧标题保留；新增 `Fluent对象表面网格-Join与Intersect的执行顺序与限制`、`Fluent对象表面网格-Sew缝合流程与薄区选项` |
| §7.5 | 4 个旧标题保留；新增 `Fluent体积区域-重算覆盖命名与合并删共享面` |
| §7.6 | `Fluent边界连接三操作的交线构造` → `Fluent边界连接三操作的交线构造规则` + `Fluent边界连接-重划开关与重复面处置`；其余5个旧标题保留；另新增11页（BoundaryImprove质量度量与三手段、周期边界AxisPivot、FaceZone与FaceSeed选型、FaceZones管理、边Zone方向合并、SeparateFaceZones、ModifyBoundary操作清单、BoundingBox与Planar、CylinderFrustum、Swept与Revolved、RefineBoundaryZones七步） |
| §7.7 | 3 个旧标题保留；新增 `FluentWrapping-FixHoles孔洞探测与修补选项` |
| §7.8 | `Fluent金字塔过渡层-长宽比门槛与Zone禁区` → `Fluent金字塔过渡层-高长宽比四边形须先重建` + `Fluent金字塔过渡层-pyramid-side不得纳入四面体域`；其余5个旧标题保留；另新增 `Fluent金字塔过渡层-生成选项与新Zone命名`、`Fluent并行网格生成-ThreadControl三选项速查` |
| §7.9 | 6 个旧标题保留；新增 `FluentPrism-ZoneBasedPrisms生成流程`、`FluentPrism网格生成问题排查树`、`FluentScopedPrisms-控件选项与限制速查` |
| §7.10 | 3 个旧标题保留；新增 `Fluent四面体-多单元区激活三法与DeadZone边界`、`Fluent四面体-目标偏斜度可达值与改进算法速查` |
| §7.11 | 2 个旧标题保留；新增 `FluentHexcore-Cartesian与Octree选型对照`、`FluentHexcore-DefineExtents扩展到域边界流程` |
| §7.12 | 1 个旧标题保留；新增 `Fluent多面体网格-Poly对话框默认选项与质量度量速查`、`Fluent多面体网格-四面体对偶机理与单元数优势` |
| §7.13 | 1 个旧标题保留；新增 `FluentPolyHexcore-串行对象法前提与多面体过渡构成` |
| §7.14 | `FluentCutCell-零厚度壁面与重叠面恢复规则` → `FluentCutCell-零厚度壁面的恢复规则` + `FluentCutCell-重叠表面的恢复与优先级规则`；`FluentCutCell-后处理棱柱默认控制与限制` → `FluentCutCell-棱柱生长限制与后处理改进` + `FluentCutCell-默认棱柱控制参数速查`；其余1个旧标题保留；另新增 `FluentCutCell-网格生成与边界恢复流程` |
| §7.15 | `FluentRapidOctree-体积指定与BaseLength尺寸级别` → `FluentRapidOctree-VolumeSpecification五个选项速查` + `FluentRapidOctree-BaseLength与尺寸级别规则`；`FluentRapidOctree-ImproveGeometryResolution与坏单元修复阈值` → `FluentRapidOctree-ImproveGeometryResolution机理与代价` + `FluentRapidOctree-坏单元修复决策（500阈值）`；其余2个旧标题保留；另新增 `FluentRapidOctree-多面体过渡参数取值速查`、`FluentRapidOctree-尺寸与细化选项速查`、`FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）`、`FluentRapidOctree-层数不同的相邻区过渡处置` |

## 四、当前 91 页清单（按节号）

### §7.1（2 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentCAD-FMDB命名规则]] | P-04 | §7.1.1.1 | `#L20342-#L20356` |
| [[FluentCAD装配树-组件体层级与命名选择标签]] | P-01 | §7.1 | `#L20288-#L20579` |

### §7.2（5 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent尺寸函数-曲率与法向角]] | P-01 | §7.2.1.1 | `#L20580-#L20703` |
| [[Fluent尺寸函数-硬尺寸与软尺寸优先级]] | P-01 | §7.2 | `#L20580-#L21079` |
| [[Fluent尺寸函数-邻近间隙与面邻近选项]] | P-04 | §7.2.1.2 | `#L20670-#L20750` |
| [[Fluent尺寸场-计算后的锁定与缩放周期滤镜]] | P-01 | §7.2 | `#L20914-#L20984` |
| [[Fluent默认尺寸函数的缺省参数]] | P-04 | §7.2.1 | `#L20864-#L20878` |

### §7.3（3 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent材料点-CreateMaterialPoints创建流程]] | P-02 | §7.3.2.1 | `#L21600-#L21625` |
| [[Fluent材料点-单元区分离与双侧规则]] | P-01 | §7.3.2 | `#L21500-#L21625` |
| [[Fluent网格对象-优先级与重叠归属规则]] | P-01 | §7.3 | `#L21080-#L21625` |

### §7.4（6 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent对象表面网格-Join与Intersect参数与限制]] | P-04 | §7.4.4 | `#L21626-#L22447` |
| [[Fluent对象表面网格-Join与Intersect的执行顺序与限制]] | P-01 | §7.4.4 | `#L21626-#L22447` |
| [[Fluent对象表面网格-Sew与间隙厚度判别]] | P-01 | §7.4.5 | `#L21626-#L22447` |
| [[Fluent对象表面网格-Sew缝合流程与薄区选项]] | P-02 | §7.4.5 | `#L21626-#L22447` |
| [[Fluent对象表面网格-两条建网工作流]] | P-05 | §7.4.1 | `#L21626-#L22447` |
| [[Fluent网格生成-全局最小尺寸下限]] | P-01 | §7.4 | `#L21626-#L22447` |

### §7.5（5 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent体积区域-重算覆盖命名与合并删共享面]] | P-01 | §7.5.2 | `#L22448-#L22837` |
| [[Fluent体网格-体积区域的计算验证与更新]] | P-04 | §7.5.2 | `#L22448-#L22837` |
| [[Fluent对象体网格-不支持的操作与限制]] | P-04 | §7.5.3 | `#L22448-#L22837` |
| [[Fluent对象体网格-单元区合并的前提]] | P-01 | §7.5 | `#L22448-#L22837` |
| [[Fluent对象体网格-表面备份与Restore Faces]] | P-01 | §7.5 | `#L22448-#L22837` |

### §7.6（18 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentBoundaryImprove-质量度量与三手段]] | P-04 | §7.6.4 | `#L23424-#L23458` |
| [[Fluent周期边界-AxisPivot定义与Shadow前提]] | P-01 | §7.6.15.6 | `#L24468-#L24522` |
| [[Fluent特征边创建-FaceZone与FaceSeed选型]] | P-05 | §7.6.6.1 | `#L23570-#L23630` |
| [[Fluent特征边提取的固定角判据]] | P-01 | §7.6.6.1 | `#L23556-#L23630` |
| [[Fluent网格模式FaceZones管理-改类型名称合并变换]] | P-04 | §7.6.13 | `#L24068-#L24100` |
| [[Fluent网格模式周期边界的创建规则]] | P-02 | §7.6.15.6 | `#L22838-#L24599` |
| [[Fluent边Zone-方向合并与分离限制]] | P-04 | §7.6.6 | `#L23632-#L23695` |
| [[Fluent边界分离SeparateFaceZones-六种方法与热键]] | P-04 | §7.6.10 | `#L23908-#L24025` |
| [[Fluent边界区域类型改为Interior的前提]] | P-01 | §7.6.13 | `#L24058-#L24100` |
| [[Fluent边界网格修复-ModifyBoundary操作清单]] | P-04 | §7.6.3 | `#L23038-#L23420` |
| [[Fluent边界网格改进-质量度量与边长交换判据]] | P-01 | §7.6.4.3 | `#L23438-#L23458` |
| [[Fluent边界表面创建-BoundingBox与Planar流程]] | P-02 | §7.6.15.1–§7.6.15.2 | `#L24112-#L24247` |
| [[Fluent边界表面创建-CylinderFrustum三定义法与操作]] | P-02 | §7.6.15.3 | `#L24248-#L24351` |
| [[Fluent边界表面创建-Swept与Revolved流程]] | P-02 | §7.6.15.4–§7.6.15.5 | `#L24352-#L24435` |
| [[Fluent边界连接-重划开关与重复面处置]] | P-04 | §7.6.2.4 | `#L22984-#L23002` |
| [[Fluent边界连接三操作的交线构造规则]] | P-05 | §7.6.2.4 | `#L22918-#L22998` |
| [[Fluent边界面局部加密-RefineBoundaryZones七步]] | P-02 | §7.6.5 | `#L23460-#L23478` |
| [[Fluent边界面重划的边界条件与限制]] | P-04 | §7.6.7.2–§7.6.7.4 | `#L23750-#L23872` |

### §7.7（4 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentWrapping-FixHoles孔洞探测与修补选项]] | P-04 | §7.7.1 | `#L24834-#L24960` |
| [[FluentWrapping-几何恢复等级与分辨率因子]] | P-04 | §7.7.1.3、§7.7.1.5 | `#L24600-#L25135` |
| [[FluentWrapping-尺寸下限与孔洞薄缝规则]] | P-01 | §7.7.1 | `#L24600-#L25135` |
| [[FluentWrapping-算法步骤与适用边界]] | P-01 | §7.7.1 | `#L24600-#L25135` |

### §7.8（9 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentAutoMesh-体积填充与棱柱选项限制]] | P-04 | §7.8.2 | `#L25406-#L25492` |
| [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]] | P-05 | §7.8.1.3–§7.8.1.5 | `#L25250-#L25292` |
| [[Fluent并行网格生成-AutoPartition适用与线程控制]] | P-01 | §7.8.7.1 | `#L25742-#L25770` |
| [[Fluent并行网格生成-ThreadControl三选项速查]] | P-04 | §7.8.7 | `#L26043-#L26064` |
| [[Fluent网格策略-黏性混合与区带混合网格]] | P-01 | §7.8 | `#L25136-#L26064` |
| [[Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数]] | P-02 | §7.8.3 | `#L25504-#L25534` |
| [[Fluent金字塔过渡层-pyramid-side不得纳入四面体域]] | P-01 | §7.8.4.2 | `#L25576-#L25672` |
| [[Fluent金字塔过渡层-生成选项与新Zone命名]] | P-04 | §7.8.4 | `#L25538-#L25672` |
| [[Fluent金字塔过渡层-高长宽比四边形须先重建]] | P-01 | §7.8.4.1 | `#L25538-#L25574` |

### §7.9（9 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentPrism-ScopedPrisms与阶梯化规则]] | P-01 | §7.9.4 | `#L26747-#L26809` |
| [[FluentPrism-ZoneBasedPrisms生成流程]] | P-02 | §7.9.2 | `#L26169-#L26270` |
| [[FluentPrism-保持正交性的参数与风险]] | P-01 | §7.9.3.1.6 | `#L26497-#L26513` |
| [[FluentPrism-多Zone同时生长的层数规则]] | P-01 | §7.9.3.1.1 | `#L26311-#L26363` |
| [[FluentPrism-生成的新Zone命名与默认类型]] | P-04 | §7.9 | `#L26065-#L26898` |
| [[FluentPrism-相邻Zone作为棱柱侧面的判据]] | P-01 | §7.9.3.4 | `#L26619-#L26657` |
| [[FluentPrism-碰撞收缩与GapFactor规则]] | P-04 | §7.9.3.1.4 | `#L26431-#L26467` |
| [[FluentPrism网格生成问题排查树]] | P-03 | §7.9.5 | `#L26817-#L26898` |
| [[FluentScopedPrisms-控件选项与限制速查]] | P-04 | §7.9.4 | `#L26747-#L26809` |

### §7.10（5 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent四面体-NonFluidType与多单元区激活规则]] | P-01 | §7.10.1.3 | `#L27031-#L27037` |
| [[Fluent四面体-多单元区激活三法与DeadZone边界]] | P-04 | §7.10.3 | `#L27015-#L27221` |
| [[Fluent四面体-目标偏斜度可达值与改进算法速查]] | P-04 | §7.10.4 | `#L27067-#L27255` |
| [[Fluent四面体-细化层数与目标偏斜度]] | P-01 | §7.10.1.1 | `#L26975-#L26983` |
| [[Fluent四面体-自动初始化流程与失败判据]] | P-02 | §7.10.1.1 | `#L26899-#L27384` |

### §7.11（4 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentHexcore-Cartesian与Octree选型对照]] | P-05 | §7.11 | `#L27403-#L27533` |
| [[FluentHexcore-DefineExtents扩展到域边界流程]] | P-02 | §7.11.3.4 | `#L27569-#L27661` |
| [[FluentHexcore-两种Type与BufferPeel层默认值]] | P-04 | §7.11 | `#L27385-#L27670` |
| [[FluentHexcore-四边形边界与前界面延伸规则]] | P-01 | §7.11.2 | `#L27477-#L27487` |

### §7.12（3 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[Fluent多面体网格-Poly对话框默认选项与质量度量速查]] | P-04 | §7.12.2 | `#L27727-#L27851` |
| [[Fluent多面体网格-前置条件与单元数优势]] | P-01 | §7.12 | `#L27671-#L27852` |
| [[Fluent多面体网格-四面体对偶机理与单元数优势]] | P-01 | §7.12 | `#L27673-#L27725` |

### §7.13（2 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentPolyHexcore-三项控制开关与适用条件]] | P-04 | §7.13.1 | `#L27853-#L27926` |
| [[FluentPolyHexcore-串行对象法前提与多面体过渡构成]] | P-01 | §7.13 | `#L27855-#L27926` |

### §7.14（6 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentCutCell-基尺寸公式与网格细化]] | P-01 | §7.14 CutCell Meshing | `#L27927-#L28428` |
| [[FluentCutCell-棱柱生长限制与后处理改进]] | P-04 | §7.14 CutCell Meshing | `#L28277-#L28349` |
| [[FluentCutCell-网格生成与边界恢复流程]] | P-02 | §7.14 CutCell Meshing | `#L27953-#L28039` |
| [[FluentCutCell-重叠表面的恢复与优先级规则]] | P-01 | §7.14 CutCell Meshing | `#L28143-#L28145` |
| [[FluentCutCell-零厚度壁面的恢复规则]] | P-01 | §7.14 CutCell Meshing | `#L28121-#L28139` |
| [[FluentCutCell-默认棱柱控制参数速查]] | P-04 | §7.14 CutCell Meshing | `#L28095-#L28263` |

### §7.15（10 篇）

| 页名 | 页型 | 子节/节号 | sources.lines |
|:---|:---:|:---|:---|
| [[FluentRapidOctree-BaseLength与尺寸级别规则]] | P-01 | §7.15 Rapid Octree Meshing | `#L28591-#L28689` |
| [[FluentRapidOctree-ImproveGeometryResolution机理与代价]] | P-01 | §7.15 Rapid Octree Meshing | `#L28649-#L28677` |
| [[FluentRapidOctree-VolumeSpecification五个选项速查]] | P-04 | §7.15 Rapid Octree Meshing | `#L28489-#L28539` |
| [[FluentRapidOctree-坏单元修复决策（500阈值）]] | P-03 | §7.15 Rapid Octree Meshing | `#L28679-#L28895` |
| [[FluentRapidOctree-多面体过渡参数取值速查]] | P-04 | §7.15 Rapid Octree Meshing | `#L28793-#L28873` |
| [[FluentRapidOctree-尺寸与细化选项速查]] | P-04 | §7.15 Rapid Octree Meshing | `#L28695-#L28779` |
| [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]] | P-04 | §7.15 Rapid Octree Meshing | `#L28897-#L28929` |
| [[FluentRapidOctree-层数不同的相邻区过渡处置]] | P-04 | §7.15 Rapid Octree Meshing | `#L28871` |
| [[FluentRapidOctree-棱柱层细分与多面体过渡规则]] | P-01 | §7.15 Rapid Octree Meshing | `#L28805-#L28871` |
| [[FluentRapidOctree-边界处理方式与几何容差]] | P-05 | §7.15 Rapid Octree Meshing | `#L28429-#L28934` |

## 五、返工要点（相对 t8 的实质变化）

- **拆掉聚合页**：把 Type/Buffer、多面体前置/单元数、CutCell 零厚度/重叠面、Rapid Octree 功能/阈值、棱柱层细分/过渡、边界改进度量/交换、Wrapping 几何恢复等级/因子、CutCell 基尺寸/细化等混合结论页按单点拆成 P-01 与 P-04/P-05；单点页不再混装“默认值+操作+另一结论”。
- **升级操作与排查**：把原 P-02/P-03 提案内容落成真实页面并按骨架重写；新补 §7.6.3–7.6.5 边界修复/RefineBoundaryZones、§7.6.10 Separate Face Zones、§7.6.15 五类边界表面创建、§7.8.5 非一致界面、§7.8.6 换热器区、§7.8.1.6 隔离节点插入四面体、§7.9.2/§7.9.5/§7.10.5 排查、§7.14.6 Cut-Tet、§7.15.2 局限清单的主去向页或直接互链页。
- **默认值与选项清单改查表**：Hexcore Type/Buffer-Peel、ThreadControl、Poly 默认选项与质量度量、Rapid Octree Volume Specification/过渡参数/尺寸细化、CutCell 默认棱柱控制、金字塔生成选项、边界连接重划开关等均为 P-04 或独立 P-04 速查页。
- **候选对照改选型**：体网格类型、Hexcore Cartesian vs Octree、两条对象表面建网工作流、FaceZone vs FaceSeed、边界连接三操作、Rapid Octree 两种边界处理共 6 篇 P-05。
- **补足主去向覆盖**：返工时 §7.1、§7.3、§7.8、§7.9 因旧主去向页被拆分而一度无整节覆盖页，已将 `FluentCAD装配树-组件体层级与命名选择标签`、`Fluent网格对象-优先级与重叠归属规则`、`Fluent网格策略-黏性混合与区带混合网格`、`FluentPrism-生成的新Zone命名与默认类型` 的 `sources` 调整为主去向页（见 §一 覆盖表）；其余 11 节沿用原主去向页。
- **链接与入链**：按内容关系补齐 91 页双向可发现性；B06 内页入链最少的页面也有 2 条正文入链（见 §六），无自链接、无死链、无孤儿。

## 六、校验记录

- **结构与引用自检** `python 40-scratch/batches/b06_audit.py`（结果 `40-scratch/batches/b06_audit_out.txt`）：91 个 B06 页面文件全部存在；`description` 最长 197 字符（≤200）；`confidence` 无非法值；死链 0；`sources.lines` 超界 0；正文入链最少 2、最多不限；无 `IN=` 告警。
- **主去向覆盖自检** `python 40-scratch/batches/b06_sections.py`（结果 `40-scratch/batches/b06_sections.txt`）：15 节每节均找到至少 1 篇 `sources.lines` 单条覆盖本节期望行段的主去向页（见 §一）。
- **wiki-index**：`powershell -NoProfile -ExecutionPolicy Bypass -File 90-tool\scripts\wiki-index.ps1` → 退出码 0；输出：`index.md 已写：页面 2283 个，按 8 个领域拆分，共 21 个分册`。
- **wiki-lint**：`powershell -NoProfile -ExecutionPolicy Bypass -File 90-tool\scripts\wiki-lint.ps1` → 退出码 0；输出：`lint 完成：页面 2283，错误 0 条，告警 0 条 → D:\Shervon_KnowledgeBase\30-wiki\_lint.md`；`description 覆盖 2269/2283，updated/opened 双缺 0`。
- **未运行项**：`coverage.py --judged --strict` 需要 `30-wiki/sources/` 下本书 sources 页由总管/书页负责人并入本报告 §一台账后再跑；本批未改 sources 页。B06 的主去向覆盖已由 `b06_sections.py` 按行段单独核对。

## 七、待决问题与人工复核项

1. **Hexcore 默认 Type 文本冲突**：§7.5.3.1 `#L22742` 与 §7.11.2 `#L27491` 写默认 Cartesian，§7.8.2 `#L25462` 写 “Retain the default selection of Octree”。相关页 `FluentHexcore-Cartesian与Octree选型对照`、`FluentHexcore-两种Type与BufferPeel层默认值`、`FluentAutoMesh-体积填充与棱柱选项限制` 已标冲突，不裁定默认值，建议记 openq。
2. **棱柱 Max Angle Change 默认值冲突**：§7.9.3.1.6 `#L26499` 写默认 60°，§7.9.5 `#L26875` 写 “from its default of 70 degrees”。`FluentPrism-保持正交性的参数与风险` 并列两值且 confidence 降为 medium，建议记 openq。
3. **Cells per Gap 下限冲突**：§7.2.1.2 `#L20698` 及 §7.7、§7.8、§7.14 多处写最小 0.01；§7.1.3 `#L20454` 等写最小 0.1。`Fluent尺寸函数-邻近间隙与面邻近选项` 曾按 0.01 记录并标冲突，请按 2024 R2 实际对话框复核。
4. **CutCell 重叠面距离句歧义**：§7.14.2.2 `#L28143` 原文 “The distance between such surfaces must be at least ten times smaller than the minimum size set to avoid 'trapped' cell zones.” 语法可疑；`FluentCutCell-重叠表面的恢复与优先级规则` 保留原文直引与歧义说明，需对照 PDF/实测确认。
5. **§7.6 主去向长行段**：§7.6 台账主去向页按整节登记 `#L22838-#L24599`（1762 行），覆盖合规但 `coverage.py --suspect` 可能提示单页合计引用超 1200 行；这是为满足 coverage 口径保留的整节主去向，实际内容由同节 18 页分担。
6. **术语口径建议进 glossary**：CAD Assemblies、FMDB、Size Functions、Scoped Sizing、Size Field、Wrapping、Volumetric Regions、Scoped Prisms、Hexcore、CutCell、Rapid Octree、Poly-Hexcore、Pyramid cap/side、prism-cap/prism-side、Restore Faces；本批页面按上述写法，总管统一译名后需同步改名与链接。

## 八、交付与范围声明

- 页面目录：`D:\Shervon_KnowledgeBase\30-wiki\pages\`（本批 91 页见 §四）。
- 报告路径：`D:\Shervon_KnowledgeBase\40-scratch\batches\B06-report.md`。
- 未修改 `30-wiki/rules-page.md`、`20-md` 原文、`30-wiki/sources/` 以及 B06 以外的其他批次页面；未执行 git commit/push（由总管统一集成提交）。
- 本批可复现脚本：`b06_gen1.py`–`b06_gen6b.py`、`b06_linkfix.py`、`b06_audit.py`、`b06_meta.py`、`b06_sections.py`、`b06_stats.py`、`b06_report.py`（均在 `40-scratch/batches/`）。
