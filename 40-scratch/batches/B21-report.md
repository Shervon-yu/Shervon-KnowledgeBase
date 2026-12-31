# B21 细读建页报告（t32）

- 批次：B21（`40-scratch/batches/B21.json`，14 节，原文 L93438–L94719，共约 1254 行）
- 执行：builder-08；attempt id `0d655a5f-9429-40eb-a677-415e0770b681`
- 实际统计：细读 **14 节**；新建 **31 页**；并入/修改既有页 **0**；未建 **0**。实际页型：**P-01 × 13、P-02 × 5、P-03 × 0、P-04 × 11、P-05 × 2**（31 页全部 `type: concept`，均在 `30-wiki/pages/`）。

## 一、台账（14 节，五列）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:--|:--|:--|:--|:--|
| 27.1. Setup Procedure | #L93438-#L93515 | 建页 | 凝固/熔化模型启用流程与选项（Energy、solidification-melting、Include Lever Rule、back diffusion、compression、mushy zone、solidus/liquidus 等）；纯溶剂熔化潜热不能为 0；糊状区参数取值与过小阻尼导致振荡风险；液相分率欠松弛公式与降低时机；后处理变量  | [[Fluent凝固熔化模型-设置流程与关键门槛]] |
| 27.2. Procedures for Modeling Continuous Casting | #L93516-#L93541 | 建页 | 连续铸造拉坯速度三种处理：手动指定/全域 patch（Compute Pull Velocities 禁用）、全程由 Fluent 计算（昂贵，仅强依赖液固界面位置时推荐）、首次迭代计算一次后禁用该选项  | [[Fluent连续铸造-拉坯速度的三种建模策略选择]] |
| 27.3. Modeling Thermal and Solutal Buoyancy | #L93542-#L93569 | 建页 | 热/溶质浮力启用流程：重力开启、能量/组分输运、密度模型（Boussinesq 或可压缩/理想气体等）、material properties 的 thermal expansion coefficient 与 species 的 solute expansion coefficient，浮力项与压力分布关系  | [[Fluent凝固热浮力与溶质浮力-启用流程与条件]] |
| 27.4. Solution Procedure | #L93570-#L93587 | 建页 | 液相分率欠松弛因子 α_β 的更新式 β_{n+1}=β_n+α_β Δβ；对强耦合凝固问题通常需降低，并说明降低后的影响  | [[Fluent液相分率欠松弛-更新公式与降低时机]] |
| 27.5. Postprocessing | #L93588-#L93613 | 建页 | Solidification/Melting 后处理变量（Liquid Fraction、Solidification/Melting Time、Liquidus Temperature、Solidus Temperature 等）及可用条件；引用原书图 27.4  | [[Fluent凝固熔化-后处理变量与可用条件速查]] |
| 28.1. Overview and Limitations | #L93622-#L93681 | 建页 | 内禀 FSI 是结构模型与流体流动之间的双向/单向耦合；单向/双向与稳态/瞬态选择；结构模型支持的单元类型（多面体排除）；限制与不支持功能清单（UDF/平台/网格/动网格等）  | [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]] |
| 28.2. Setting Up an Intrinsic Fluid-Structure Interaction (FSI) Simulation | #L93682-#L93991 | 建页 | 17 步完整设置流程（双精度、固体区、结构模型、弹性模量/泊松比/热膨胀/起始温度、壁面位移边界、动网格、求解控制、初始化、后处理）；结构求解器默认 BCGSTAB、GMRES 回退与最大内迭代 500；结构模型启用时写 case/data 仅支持 CFF；非协调界面仅支持流固、不支持固-固  | [[Fluent内禀FSI-完整设置流程]] |
| 29.1. Limitations | #L94012-#L94043 | 建页 | 欧拉壁膜 EWF 仅 3D、单组分、单组分流体；与 VOF/辐射等模型需 UDF 修改边界条件、挡板零厚度交界与孤立膜壁不共边、不兼容非协调界面/重叠网格/一般网格操作/运动变形网格/拉格朗日壁膜；启用后 Wall 的 wall-film 选项不出现  | [[Fluent欧拉壁膜-限制与不兼容功能速查]] |
| 29.2. Overview of Using the Eulerian Wall Film Model | #L94044-#L94081 | 建页 | EWF 建模七步总流程；网格/区域操作尽量在设置 EWF 前完成；Make Polyhedra 自动禁用再自动重启用、cell zone Merge/Separate 需手动重启用、face zone Merge/Separate 保留 EWF 但相关壁膜需手动重启用并重新初始化，三者丢弃已有液膜数据；网格自适应保留数据  | [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]] |
| 29.3. Setting Eulerian Wall Film Model Options | #L94082-#L94281 | 建页 | Solve Momentum/Energy/Scalar、DPM Coupling、Phase Coupling、Treat Sharp Edge 等模型选项与可用条件；Momentum Options 的 Analytical Solution 与 Momentum Equation 各力项（Spreading 需 Pressure Gradient+Gravity Term，Surface Tension 需 Pressure Gradient）；DPM Interaction（Particle Splashing、Source Smoothing 默认 level 2/factor 0.5、Edge Separation、Particle Stripping）与 Phase Interaction（Phase Change、Phase Accretion、VOF Coupling、Solve Wall Film）；单组分、材料类型、物性定义方法；DPM 注射命名与材料一致性；Spreading/Surface Tension 前提  | [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]] |
| 29.4. Setting Eulerian Wall Film Solution Controls | #L94282-#L94367 | 建页 | 时间离散（First/High Order Explicit、First/Second Order Implicit；高阶显式默认阶数 2）、空间迎风选项、Maximum Thickness、Coupled Solution、Curvature Smoothing；稳态也需膜时间步或自适应步，Increase/Decrease Factor >1；瞬态 Per Flow Iterations（0 表示流时间步末）、Sub-Time Steps 与自适应步、报告间隔（首尾必报）；隐式格式子迭代终止阈值/子迭代数；DPM Film Steps per DPM Step 与 Relaxation Factor（Interaction with Continuous Phase 禁用时）  | [[Fluent欧拉壁膜-求解控制参数与时间步速查]] |
| 29.5. Setting Eulerian Wall Film Boundary, Initial, and Source Term Conditions | #L94368-#L94591 | 建页 | 膜壁指定（Eulerian Film Wall）与膜壁边缘对称/周期/出口判定；Boundary Type 输入量、移动壁相对量与 Flow Momentum Coupling 双向/单向；Source Terms 仅 Initial Condition 下可用；Phase Change 三模型与接触角范围；DPM 撞击模型与参数；VOF 两方向转捩判据与松弛因子  | [[Fluent欧拉壁膜-膜壁边界与初始条件速查]] |
| 29.6. Coupling of Eulerian Wall Film with the VOF Multiphase Model | #L94592-#L94609 | 建页 | EWF 与 VOF 耦合六步启用流程：设 EWF 与 VOF → 启用 Phase Coupling → 启用 VOF Coupling → 选 Transition Base（Volume Fraction/Height Fraction）→ 进 Wall 的 Wall Film → 在 VOF Interaction 标签启用 Film VOF Coupling 并设参数  | [[Fluent欧拉壁膜-与VOF耦合的启用流程]] |
| 29.7. Postprocessing the Eulerian Wall Film | #L94610-#L94719 | 建页 | EWF 后处理变量按启用条件分类（始终可用基础量；Solve Energy/Scalar/Momentum、非常数密度；DPM、分离/剥离、相变、相积聚、VOF Coupling 条件变量）；Flux Reports 提供 Film Mass Flow Rate 与 Film Heat Transfer Rate，TUI `report/fluxes/film-mass-flow`、`report/fluxes/film-heat-transfer`；能量通量报告仅计外边界传热，不含气液界面/相变/膜-DPM 传热  | [[Fluent欧拉壁膜-后处理变量与启用条件速查]] |

## 二、新建页清单（31 页）

### P-02 操作流程页（5）
1. [[Fluent凝固熔化模型-设置流程与关键门槛]] — 凝固/熔化模型设置流程与关键门槛。
2. [[Fluent凝固热浮力与溶质浮力-启用流程与条件]] — 热浮力/溶质浮力启用流程与条件。
3. [[Fluent内禀FSI-完整设置流程]] — 内禀 FSI 17 步完整设置流程。
4. [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]] — EWF 七步总流程与网格/区域操作顺序。
5. [[Fluent欧拉壁膜-与VOF耦合的启用流程]] — EWF 与 VOF 耦合六步启用流程。

### P-05 选型/对照页（2）
6. [[Fluent连续铸造-拉坯速度的三种建模策略选择]] — 连续铸造三种拉坯速度建模策略对照与选择。
7. [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]] — 内禀 FSI 单向/双向与稳态/瞬态选型。

### P-04 速查表页（11）
8. [[Fluent凝固熔化-后处理变量与可用条件速查]] — 凝固熔化后处理变量与可用条件表。
9. [[Fluent内禀FSI-限制与不支持功能速查]] — 内禀 FSI 限制与不支持功能表。
10. [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]] — 结构求解器、增强应变、阻尼与 TUI 命令表。
11. [[Fluent欧拉壁膜-限制与不兼容功能速查]] — EWF 限制与不兼容项表。
12. [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]] — EWF 求解选项与动量项启用条件表。
13. [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]] — EWF DPM/Phase Interaction 选项表。
14. [[Fluent欧拉壁膜-求解控制参数与时间步速查]] — EWF 求解控制参数与时间步表。
15. [[Fluent欧拉壁膜-膜壁边界与初始条件速查]] — EWF 膜壁边界/初始/源项表。
16. [[Fluent欧拉壁膜-相变模型与接触角参数速查]] — EWF 相变模型与接触角参数表。
17. [[Fluent欧拉壁膜-DPM撞击模型与参数速查]] — EWF DPM 撞击模型与参数表。
18. [[Fluent欧拉壁膜-后处理变量与启用条件速查]] — EWF 后处理变量与通量报告表。

### P-01 单点断言页（13）
19. [[Fluent凝固熔化-纯溶剂熔化潜热须为正非零]] — 纯溶剂熔化潜热须为正值且非零。
20. [[Fluent糊状区参数-阻尼曲线与振荡风险]] — 糊状区参数过小导致阻尼曲线振荡风险。
21. [[Fluent液相分率欠松弛-更新公式与降低时机]] — 液相分率欠松弛更新公式与降低时机。
22. [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]] — 内禀 FSI 支持/排除的单元类型。
23. [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]] — 启用结构模型后写 case/data 仅 CFF。
24. [[Fluent内禀FSI-非协调界面仅支持流固界面]] — 非协调界面仅流固支持、固-固不支持及启用顺序。
25. [[Fluent欧拉壁膜-多面体转换与合并分离后的模型状态差异]] — 三类网格/区域操作后的 EWF 模型状态与数据差异。
26. [[Fluent欧拉壁膜-单组分薄膜与材料类型限制]] — 单组分与膜材料类型/物性方法限制。
27. [[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]] — Spreading/Surface Tension 启用前提。
28. [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]] — 膜壁边缘对称/周期/出口判定。
29. [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]] — DPM Coupling 注射命名与材料一致性及自动注射。
30. [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]] — Film↔VOF 转捩方向判据与松弛因子。
31. [[Fluent欧拉壁膜-能量通量报告仅计外边界传热]] — 能量通量报告仅计外边界传热的口径。

## 三、孤儿/死链与格式自查

自查脚本按 31 个新页逐页检查（pages 与 sources 两个目录均作为合法链接目标）：

- **存在性**：31/31 文件存在；`title == 文件名`；`question` 均以全角“？”结尾；`type: concept`、`domain: 计算流体力学`、`status: stable`、`confidence: high`、`updated: 2026-12-31` 齐备；`sources` 的 `book/section/lines` 三要素均存在。
- **description 长度**：31 页全部 ≤200 字符（初检 16 页超长，已逐页改写并复核；最后一次 `ALL_OK`）。
- **行数**：全部 ≤300 行。
- **死链**：`related` 与正文 `[[...]]` 全部可解析；仅 `pages/` 目录查链时 `[[Ansys Fluent User's Guide]]` 会被误报，因对应页在 `30-wiki/sources/Ansys Fluent User's Guide.md`；合并 sources 后为 **0 死链**。
- **孤儿页**：以 31 个新页之间的入链计，最低入链 **2**（`Fluent凝固熔化-后处理变量与可用条件速查` 原为 1，已补入 `Fluent连续铸造-拉坯速度的三种建模策略选择` 的 related）；其余入链 2–12 不等；**0 孤儿页**。
- **图片**：31 页中仅 `Fluent凝固熔化-后处理变量与可用条件速查` 引用 1 张原书图（图 27.4），文件存在检查通过（`IMG_OK`）；第 28、29 章配图为对话框/界面截图，未作为结论性插图引用。
- **占位符/未完成标记**：全文检查无 `placeholder`。
- **聚合页**：无；每页为单点断言、单流程、单表或对照选型，未把整节多结论混装为一页。

## 四、给总管的说明与待决

1. **页型口径**：本批 31 页全部新建，未改既有页；P-04 速查表均为对应任务/模型的参数选项表，不涉及需登记的新页面结构；未新建 P-03。若全库要求每页 frontmatter 的 `type` 使用具体页型编号而非概念页 `concept`，请总管按全库统一口径处理（本批按 `schema` 的 `type` 现有概念值保持）。
2. **OCR 空白处未编造**（均已在相应页的适用范围中标注）：§27.1 的 Mushy Zone Parameter 上界、Back Diffusion Parameter 符号、Pure Solvent Melting Heat 符号缺失；参考溶质质量分数相关 TUI 在源 md 为空（#L93568）；§28.2 thermoelasticity、非恒定起始温度重指定、最大内迭代数修改的 TUI 命令在源 md 为空（#L93714、#L93748、#L93828）；§29.4 高阶显式提高阶数的 TUI 命令为空（#L94304–#L94306）。
3. **原文自身疑点**：§29.5.5 的 UDF 宏在源 md 中写作 `DEFINE_IM-PINGEMENT`（#L94564，疑 OCR 断行），已在 DPM 撞击页注明按语义记为 `DEFINE_IMPINGEMENT`；§29.6 与 §29.5 的交叉引用按原书标注。
4. **与既有页关系**：第 28 章内禀 FSI（intrinsic，结构模型内嵌于 Fluid 求解器）与既有 `FluentSystemCoupling耦合-*`、`Fluent映射*`（extrinsic/System Coupling 路线）属不同耦合路线，未重复建页；第 29 章欧拉壁膜（EWF）与既有 `Fluent拉格朗日壁膜-*`（LWF，DPM 壁膜）是不同模型且 §29.1 明示互不兼容，仅作对照相关链接，未重复建页。
5. **无待决阻断项**：本批 14 节均已建页覆盖，无未建节；上述 OCR 缺失仅影响对应 TUI 命令/符号照录，不影响已有文字可支撑的判据与页面结论。
