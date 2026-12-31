# B04 批次细读建页报告（t30；t50 补建后终稿）

- 批次文件：`40-scratch/batches/B04.json`；范围：§4.1–§4.30，共 30 节、原书行 L14856–L17732。
- 执行口径：按 Captain 2026-12-31 通知的 B 口径（P-01 断言页 / P-02 操作流程页 / P-03 诊断排查树页 / P-04 查表页 / P-05 选型对照页）。补建后本批实际使用 **P-01、P-02、P-04、P-05**，所有页 `type: concept`。
- 产出（t50 补建后终稿）：新建 **37** 页（P-01 19 页、P-02 6 页、P-04 9 页、P-05 3 页；P-03 0 页）；并入既有页 0；修改既有新页 2（仅为本批 Collar 两页补 `related` 入链，不改断言）；未建 **0** 节（原 t30 未建 10 节已全部补建；另按 Captain 要求把 §4.20.2 Component Mesh 单建 P-04 页）。

## 一、台账（30 节全节）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:--|:--|:--|:--|:--|
| 4.1. Fault-tolerant Meshing Workflow Limitations | #L14856-#L14923 | 建页 | 局部 growth rate 若小于全局增长率会扩展到整个域、并非只作用局部；同节其它限制未并入单点页  | [[Fluent容忍网格工作流-局部增长率扩展至全域]] |
| 4.2. Importing CAD Geometries and Managing CAD Parts | #L14924-#L15808 | 建页 | Extract Edges=auto 在 meshing objects 少于 10,000 时提取、超限不提取；yes 始终、no 不提取；Feature Extraction Angle 默认 40°；键值并入查表页  | [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]] |
| 4.3. Describing the Geometry and the Flow | #L15809-#L15856 | 建页 | Add local refinement 选 Yes 且类型 Offset Surface 时保留局部加密 face zones；选 No 删除现有未被引用的 face zones  | [[Fluent引导工作流-局部加密面区的保留与删除条件]] |
| 4.4. Enclosing Fluid Regions | #L15857-#L15950 | 建页 | 倾斜 annular faces 不支持封盖，工作流会生成两个 cap，相交的多余 cap 须手动删除；嵌入原书图4.15、图4.16  | [[Fluent引导工作流-倾斜环形开口的封盖限制]] |
| 4.5. Creating External Flow Boundaries | #L15951-#L15998 | 建页 | P-02 外流边界创建流程：默认名 tunnel、Method（Create new / Use existing）、Ratio 或 Direct 坐标、Extraction 选 surface mesh object 或 wrap、Box Parameters 与 Create External Flow Boundary；嵌入图4.18、图4.19、图4.20 | [[Fluent引导工作流-创建外流边界的任务流程]] |
| 4.6. Creating Local Refinement Regions | #L15999-#L16114 | 建页 | Offset Surface 局部加密区参数；汽车算例 base 8 mm、Boundary Layer Levels=2、Wake Levels=4 自动生成 soft 8 与 BOI 16/32/64/128/256/512 mm；避免加密区相交；嵌入图4.22、图4.23  | [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]] |
| 4.7. Identifying Construction Surfaces | #L16115-#L16172 | 建页 | P-02 Existing/Box/Offset Surface 三种构造面识别步骤与参数；Defeaturing Size、Height 等；薄包覆区无法正确连接构造面作为边界 | [[Fluent引导工作流-识别构造面的任务流程]] |
| 4.8. Extracting Edge Features | #L16173-#L16240 | 建页 | P-04 边缘特征提取方法键值：Feature Angle、Intersection Loops、Sharp Angle（默认 110°，夹角达到/超过阈值提取）、Intersected By（individually/collectively）、Separate by Feature Angle?、Seal Sharp Angles、Allow Features in Edge Extraction?；嵌入图4.25、图4.26；未定项列 Feature Angle 默认值等 | [[Fluent引导工作流-边缘特征提取方法与参数速查]] |
| 4.9. Adding Thickness to Your Geometry | #L16241-#L16274 | 建页 | 零厚度几何沿面片法向加厚；Offset Distance 正负可向任一方向加厚，负值预览为相反/flipped 方向，原面法向保留  | [[Fluent引导工作流-零厚度几何的加厚方向规则]] |
| 4.10. Creating Porous Regions | #L16275-#L16366 | 建页 | 多孔区缓冲层两优点：wrapper 不检测核心区进出口、避免 zone recovery 问题并更干净地重划包面；宏换热器模型不允许核区进出口有 mesh interface，缓冲层使进出口共形且可薄至 1–2 mm；Nonrectangular 默认值另入查表页；嵌入图4.30  | [[Fluent多孔区域-缓冲层的作用与厚度]] |
| 4.11. Identifying Regions | #L16367-#L16416 | 建页 | Link to Construction Surface(s) 默认 No；识别构造面内部/相邻的附加流体区时应设 Yes，以便用 surface mesh 正确划分；构造面只关联主区域  | [[Fluent引导工作流-构造面关联的取值条件]] |
| 4.12. Defining Leakage Thresholds | #L16417-#L16466 | 建页 | P-02 泄漏检查流程：默认 no 直接下一步；Add Leakage Threshold? yes→选 leakage-1 并设 Max Leakage Size→Preview Leakages 查缺失或错位零件→调整阈值或 Geometry→Fix Leakage Preview；Leakage Plane 构造；嵌图4.32；L16425 不完整句列未定项 | [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]] |
| 4.13. Updating Your Region Settings | #L16467-#L16532 | 建页 | 自动检测区域默认以 hexcore 填充、指定为 fluid、给单层棱柱边界层（L16469）  | [[Fluent引导工作流-自动检测区域的默认填充与边界层]] |
| 4.14. Choosing Mesh Control Options | #L16533-#L16622 | 建页 | wrap 较细决定特征捕获、节点吸附特征边，再按较粗 target 重划；默认 Both 质量同读入工作流；Target Only/Wrap Only 各只算一种、得到两种不同网格；比例默认 2/3，BOI/soft 设为 1  | [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]] |
| 4.15. Adding Local Size Controls | #L16623-#L16690 | 建页 | P-04 Add Local Sizing 字段速查：Size Functions（curvature/proximity/soft/boi）、Minimum/Maximum Size、Growth Rate、Cells Per Gap（实数，最小 0.01）、Curvature Normal Angle、Ignore Self 默认启用、Scope Proximity To、Show Size Box / Show Wrap Size Box / Show Wrap Settings 的 Wrap 专用字段；未定项列默认名与数值缺省 | [[Fluent引导工作流-Add-Local-Sizing参数速查]] |
| 4.16. Creating Contact Patches | #L16691-#L16736 | 建页 | Contact Patch 的 Offset Distance 与补片厚度关系：补片几何加厚量为 2×Offset Distance（公式 （4.16-1））；负值可反向但接触/相交须按该距离发生；Defeaturing Size 默认 0 等不并为本页结论  | [[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]] |
| 4.17. Creating Gap Covers | #L16737-#L16806 | 建页 | Create Gap Cover 仅能在 Describe Geometry and Flow 之后、Generate the Surface Mesh 之前添加且只允许一个；位于 Choose Mesh Control Options 之前时仅可用 Uniform Wrapper；各参数键值另入查表页  | [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]] |
| 4.18. Generating the Surface Mesh | #L16807-#L16938 | 建页 | Global Minimum 默认值算法：所有 wrap/target 尺寸最小值中的最小者 0.167，最小 BOI=1 反复减半至 0.125<0.166667，故默认 0.125；Auto Assign Zone Types 表属按名查值未并入本页  | [[Fluent引导工作流-Global-Minimum默认值的推导规则]] |
| 4.19. Updating Boundaries | #L16939-#L16990 | 建页 | P-04 Update Boundaries 任务键值：Boundary Type 的 12 个可选值（velocity-inlet 至 overset）、双击或右键 Set Boundary Name、批量 Set Boundary Type、默认只列 external wall boundaries、List All Boundaries、Draw Boundaries 范围（All/Inlet/Outlet/Wall Zones）、Draw Selections、Filter、Update Boundaries；可多次添加另见 §2.3 | [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]] |
| 4.20. Describing Overset Features | #L16991-#L17114 | 建页 | §4.20.1 Collar Mesh：Automatic 仅预览位置，实际位置用 Numerical Inputs（P-01，嵌图4.34）；Total Thickness 默认 4×Max Cell Size，仅 Intersected Objects / Edge Based Collar 可指定（P-01）；§4.20.2 Component Mesh：回答 Yes 加入 Create Component Mesh 任务，Creation Method（Overset Offset Surface / Background Box / Existing）、Max Cell Size、Fill With、Total Thickness、Box Parameters Ratio/Direct 参数（P-04，嵌图4.35） | [[Fluent引导工作流-Collar-Mesh的定位规则]]、[[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]、[[Fluent引导工作流-Component-Mesh创建参数速查]] |
| 4.21. Adding Boundary Layers | #L17115-#L17232 | 建页 | Continuous 不支持 baffles，区域含 baffles 应改用支持它的 Stair Step；Continuous 只适用于 manifold 区域，若检测到 non-manifold surface mesh 则不创建边界层；拆分表述有歧义列待决  | [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]] |
| 4.22. Identifying Deviated Faces | #L17233-#L17264 | 建页 | P-02 偏差面识别流程：前提为已生成表面网格并设好边界层；Name、Select By（object/zone）、Auto Compute（关闭则自填 Min/Max Deviation）、Overlay with Mesh/Geometry、Include Gap Cover Geometry、Deviation→Draw Contours/Compute、Identify Deviated Faces；嵌图4.36 | [[Fluent引导工作流-偏差面识别流程]] |
| 4.23. Generating the Volume Mesh | #L17265-#L17360 | 建页 | Use Size Field 尺寸场按核复制（未正确分布式存储），核数越多额外内存越大并受机器规模限制；关闭更省内存可用更多核加速（P-01）。关闭后的 Octree/Boundary Size Ratio 默认 2.5、Buffer Layers 无尺寸控制时默认 2 否则按最大增长尺寸计算、Tet/Poly Growth Rate 默认对应 1.2 等键值入 P-04  | [[Fluent引导工作流-Use-Size-Field的内存限制]] |
| 4.24. Creating Overset Mesh Interfaces | #L17361-#L17374 | 建页 | P-02 重叠网格界面创建流程：默认名 overset-interface-1、从列表选 two or more mesh objects、点击 Create Overset Interface；Revert and Edit → Update 或 Cancel | [[Fluent引导工作流-创建Overset网格界面的流程]] |
| 4.25. Identifying Orphans | #L17375-#L17412 | 建页 | orphan cells 存在通常说明网格间重叠不足或网格分辨率不匹配（P-01，嵌图4.37）；Donor Priority Method 两取值依据、Overlap Boundaries?、Enable Grid Priorities 默认值、Check Overset Interface Intersection 默认行为入 P-04  | [[Fluent引导工作流-孤儿单元的含义与成因]] |
| 4.26. Transforming the Volume Mesh | #L17413-#L17442 | 建页 | P-02 体网格变换流程：体网格生成后 Type Translational/Rotational，默认名 translate_copy_1/rotate_copy_1；填平移量或旋转角与轴；Create a Copy and Translate? yes→复制数，No→原地；Preview Transformation→Transform Mesh；界面提示措辞保留原文 | [[Fluent引导工作流-体网格变换任务流程]] |
| 4.27. Extruding the Volume Mesh | #L17443-#L17544 | 建页 | periodic 或 shadow face zones 不能挤出；若被选中，Fluent 警告并自动把这些区类型改为 wall，使挤出任务完成；预览框限 Cartesian 法向对齐、圆柱挤出过远可无效等列边界；公式 OCR 异常未用  | [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]] |
| 4.28. Managing Zones | #L17545-#L17602 | 建页 | P-04 Manage Zones 键值：Type Cell/Face、Type Filter、Volume/Area Filter（Equal to 带百分比区间）、Merge / Change Prefix / Rename、重名自动加数字后缀如 my_label_1/my_label_2；Merge 可选合并相邻面；带 face labels（named selections）的 zones 不支持 face merge；名称含 fluid 的 body 自动判 fluid region | [[Fluent引导工作流-Manage-Zones区域管理选项速查]] |
| 4.29. Separating Contacts | #L17603-#L17614 | 建页 | 任务完成生成 Scheme 文件 out_solver_f2f_set_nci.scm；网格缩放完成后在 Fluent 求解器经 File > Read > Scheme 加载，自动设置 mesh interfaces  | [[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]] |
| 4.30. Choosing Part Replacement Options | #L17615-#L17732 | 建页 | §4.30.2 两方法：Volume Mesh Based 需外面围绕替换区的 construction surfaces、仅重划该区更快、检测到已有构造面时默认选它；Surface Mesh Based 不需构造面但重划全部 volume regions、适合较小细微替换（P-05）。边界层仅支持 all-zones/only-walls，不支持 selected-zones/selected-labels（另页 P-01）  | [[Fluent引导工作流-零件替换的Volume与Surface策略选择]] |

## 二、新建页清单（37 页，实际页型）

### P-01 断言页（19 页）

| 页名 | 页型 | 单点结论（一句话） | sources |
|:--|:--|:--|:--|
| Fluent容忍网格工作流-局部增长率扩展至全域 | P-01 | 局部 growth rate 小于全局增长率时会扩展到整个域 | §4.1 #L14856-#L14923 |
| Fluent容忍网格工作流-Extract-Edges的Auto阈值 | P-01 | Extract Edges=auto 仅在 meshing objects 少于 10,000 时提取边，超限不提取 | §4.2 #L14924-#L15808 |
| Fluent引导工作流-局部加密面区的保留与删除条件 | P-01 | Add local refinement Yes+Offset Surface 保留局部加密 face zones，No 删除现有未引用 face zones | §4.3 #L15809-#L15856 |
| Fluent引导工作流-倾斜环形开口的封盖限制 | P-01 | 倾斜 annular faces 不支持封盖，额外相交 cap 须手动删除 | §4.4 #L15857-#L15950 |
| Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制 | P-01 | 给定算例中 Offset Surface 自动尺寸控制按 base 8 mm、BL levels/wake levels 生成 soft 8 与 6 个 BOI | §4.6 #L15999-#L16114 |
| Fluent引导工作流-零厚度几何的加厚方向规则 | P-01 | Offset Distance 正负决定加厚方向（负值预览反向），原面法向保留 | §4.9 #L16241-#L16274 |
| Fluent多孔区域-缓冲层的作用与厚度 | P-01 | 多孔区缓冲层避免 wrapper 区恢复并适配宏换热器模型，可薄至 1–2 mm | §4.10 #L16275-#L16366 |
| Fluent引导工作流-构造面关联的取值条件 | P-01 | Link to Construction Surface(s) 默认 No，要为构造面内/邻接附加流体区建网时设 Yes | §4.11 #L16367-#L16416 |
| Fluent引导工作流-自动检测区域的默认填充与边界层 | P-01 | 自动检测区域默认 hexcore 填充、fluid 类型、单层棱柱边界层 | §4.13 #L16467-#L16532 |
| Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系 | P-01 | 补片几何加厚量 = 2×Offset Distance，负值反向须按该距离接触相交 | §4.16 #L16691-#L16736 |
| Fluent引导工作流-Gap-Cover任务的位置与方法约束 | P-01 | Gap Cover 任务仅可加在 Describe Geometry and Flow 后、Surface Mesh 前且唯一；在 Choose Mesh Options 前仅 Uniform Wrapper | §4.17 #L16737-#L16806 |
| Fluent引导工作流-Global-Minimum默认值的推导规则 | P-01 | Global Minimum 默认值由最小最小尺寸与最小 BOI 反复减半推导（示例 0.125） | §4.18 #L16807-#L16938 |
| Fluent引导工作流-Collar-Mesh的定位规则 | P-01 | Automatic 仅预览 collar mesh 位置，实际位置用 Numerical Inputs | §4.20 #L16991-#L17114 |
| Fluent引导工作流-Collar-Mesh的Total-Thickness默认值 | P-01 | Total Thickness 默认 4×Max Cell Size，仅 Intersected Objects/Edge Based Collar 可指定 | §4.20 #L16991-#L17114 |
| Fluent引导工作流-Use-Size-Field的内存限制 | P-01 | 尺寸场按核复制使内存随核数增长并受机器规模限制；关闭可省内存用更多核 | §4.23 #L17265-#L17360 |
| Fluent引导工作流-孤儿单元的含义与成因 | P-01 | orphan cells 通常提示重叠不足或网格分辨率不匹配 | §4.25 #L17375-#L17412 |
| Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出 | P-01 | periodic/shadow face zones 不能挤出，被选中则警告并自动改类型为 wall | §4.27 #L17443-#L17544 |
| Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机 | P-01 | 任务完成生成 out_solver_f2f_set_nci.scm，网格缩放后在求解器 File>Read>Scheme 加载自动设 mesh interfaces | §4.29 #L17603-#L17614 |
| Fluent引导工作流-零件替换的边界层适用限制 | P-01 | 零件替换只支持 all-zones/only-walls 边界层，不支持 selected-zones/selected-labels | §4.30 #L17615-#L17732 |

### P-02 操作流程页（6 页）

| 页名 | 页型 | 流程主线 | sources |
|:--|:--|:--|:--|
| Fluent引导工作流-创建外流边界的任务流程 | P-02 | 外流边界创建：默认 tunnel、Method（Create new/Use existing）、Ratio/Direct 坐标、Extraction（surface mesh object/wrap）、Box Parameters、Create External Flow Boundary | §4.5 #L15951-#L15998 |
| Fluent引导工作流-识别构造面的任务流程 | P-02 | Existing/Box/Offset Surface 三种构造面识别步骤与参数、Defeaturing Size/Height、薄包覆区边界 | §4.7 #L16115-#L16172 |
| Fluent引导工作流-泄漏检查与泄漏阈值设置流程 | P-02 | 是否加阈值→leakage-1→Max Leakage Size→Preview Leakages→调整阈值/Geometry→Fix Leakage Preview；Leakage Plane | §4.12 #L16417-#L16466 |
| Fluent引导工作流-偏差面识别流程 | P-02 | 表面网格与边界层后 Auto Compute 或自填偏差、Overlay、Include Gap Cover Geometry、Draw Contours/Compute、Identify Deviated Faces | §4.22 #L17233-#L17264 |
| Fluent引导工作流-创建Overset网格界面的流程 | P-02 | 默认名 overset-interface-1、选 two or more mesh objects、Create Overset Interface、Revert and Edit/Update/Cancel | §4.24 #L17361-#L17374 |
| Fluent引导工作流-体网格变换任务流程 | P-02 | Type Translational/Rotational、平移量或转角与轴、Create a Copy and Translate? 复制数/原地、Preview Transformation→Transform Mesh | §4.26 #L17413-#L17442 |

### P-04 查表页（9 页）

| 页名 | 页型 | 查值范围 | sources |
|:--|:--|:--|:--|
| Fluent引导工作流-几何准备参数速查 | P-04 | Extract Edges auto/yes/no 与 Feature Extraction Angle 默认 40°；多孔区 Nonrectangular 的 Mesh Size 8 mm、Thickness 8 mm、Number of Layers 3、Feature Extraction Angle 40°、Buffer Size 8 mm | §4.2 #L14924-#L15808；§4.10 #L16275-#L16366 |
| Fluent引导工作流-Gap-Cover参数速查 | P-04 | Gap Cover 的 Method 两取值、Max Gap Size、Max Gap Size Factor、Resolution Factor 0.0625–1 默认 1.0、Refine Factor、Project Nodes on Edge Features? 默认 No | §4.17 #L16737-#L16806 |
| Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查 | P-04 | Octree/Boundary Size Ratio 默认 2.5、Buffer Layers 默认条件、Tet/Poly Growth Rate 默认 1.2、Quality Improve Limit、Quality Method 默认 Orthogonal、并行说明、Conformal Prism Split、Tet-Prism Stairstep Exposed Quads 等 | §4.23 #L17265-#L17360 |
| Fluent引导工作流-Overset-供体优先级与检查参数速查 | P-04 | Donor Priority Method 两取值依据；Overlap Boundaries?、Enable Grid Priorities 默认 0 与求解器查看命令、Check Overset Interface Intersection 默认开启 | §4.25 #L17375-#L17412 |
| Fluent引导工作流-边缘特征提取方法与参数速查 | P-04 | Feature Angle / Intersection Loops / Sharp Angle（默认 110°）三种方法，Intersected By individually/collectively、Separate by Feature Angle?、Seal Sharp Angles、Allow Features in Edge Extraction?；图4.25–图4.26 | §4.8 #L16173-#L16240 |
| Fluent引导工作流-Add-Local-Sizing参数速查 | P-04 | Add Local Sizing 的 Name/Size Functions（curvature/proximity/soft/boi）、Minimum/Maximum Size、Growth Rate、Cells Per Gap 最小 0.01、Curvature Normal Angle、Ignore Self 默认启用、Scope Proximity To、Show Size Box / Show Wrap Settings 各 Wrap 字段 | §4.15 #L16623-#L16690 |
| Fluent引导工作流-Update-Boundaries边界类型与操作速查 | P-04 | Boundary Type 12 个可选值、双击/右键 Set Boundary Name、批量 Set Boundary Type、默认只列 external wall boundaries、List All Boundaries、Draw Boundaries 范围、Draw Selections、Update Boundaries | §4.19 #L16939-#L16990 |
| Fluent引导工作流-Manage-Zones区域管理选项速查 | P-04 | Type Cell/Face、Type Filter、Volume/Area Filter、Equal within range（%）、Merge/Change Prefix/Rename 重名后缀、Merge adjacent faces、带 face labels 的 face zones 不支持合并、fluid 名称自动判区 | §4.28 #L17545-#L17602 |
| Fluent引导工作流-Component-Mesh创建参数速查 | P-04 | Component Mesh 入口（Yes 加入任务）、Name 默认 component-mesh-1、Creation Method（Overset Offset Surface/Background Box/Existing）、Max Cell Size、Fill With、Total Thickness、Box Parameters Ratio/Direct、图4.35 | §4.20 #L16991-#L17114 |

### P-05 选型对照页（3 页）

| 页名 | 页型 | 选型问题 | sources |
|:--|:--|:--|:--|
| Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异 | P-05 | Both Wrap and Target / Target Only / Wrap Only 的尺寸来源、网格结果、成本与适用条件 | §4.14 #L16533-#L16622 |
| Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则 | P-05 | Continuous 与 Stair Step 对 baffles、non-manifold surface mesh 的适用性与推荐分支 | §4.21 #L17115-#L17232 |
| Fluent引导工作流-零件替换的Volume与Surface策略选择 | P-05 | Volume Mesh Based vs Surface Mesh Based 的构造面前提、重划范围、速度、适用场景与默认选择 | §4.30 #L17615-#L17732 |

## 三、页型使用与提案

- **实际页型（t50 补建后）**：P-01（19）、**P-02（6）**、P-04（9）、P-05（3），合计 37 页；未使用 P-03。原 t30 的 10 个未建节已按“操作流程→P-02、键值/字段查表→P-04”全部补建，未再硬套 P-01。
- **无新增页型提案**：B02 的映射查值/符号速查已由用户裁决归入 **P-04**，本批补建已按 P-04 建成字段速查页（边缘特征、Add Local Sizing、Update Boundaries、Manage Zones、Component Mesh 等）。
- **后续 P-04 候选（本批未新建，供总管统筹）**：
  1. §4.18 **Auto Assign Zone Types** 通配名→Fluent 区类型表（L16871–L16887）及 Surface Mesh Target Skewness 等参数，适合 P-04 查表页；
  2. §4.2 键鼠快捷键表与 Transform 对话框选项、Surface Mesh 其它参数，适合后续 P-04 键值速查（§4.8 Edge Features 已在 t50 建成 P-04 页）。

## 四、待决问题（5 条）

1. **§4.21 Stair Step 拆分表述歧义**：L17173 在同一句写 Stair Step 支持 baffles、“however, they cannot be split”；而 L17217 的 Note 又规定 Stair Step + Split Prisms? = Yes 时的 Number of Layers / 每层拆分约束。N15 的 P-05 页已显式标为歧义，不断言 Stair Step 一律不能拆分，建议核对 PDF 原文或厂商文档。
2. **§4.27 Growth Rate 公式 OCR 异常**：L17489 抽取为 `X_N = \sum_{N=2}^{N} x_0 R^{N-1}`，下标与上限同为 N 且 L17495 公式图像为空；无法可靠照录为公式表，本批未建公式页，建议核对 PDF 原式后再决定是否补页。
3. **§4.12 泄漏尺寸数值缺上下文**：L16425 “max leakage size is between 0.6 and 2” 脱离图注/上下文，量纲与条件不完整，未作为判据。
4. **§4.1 OCR 瑕疵**：L14902 出现 `~!00`（疑为 ~100），本批未使用该数值；同节部分段落受图片分页影响。
5. **图的取舍**：本批现共引用 **15** 张原书命名图——t30 的 7 张（图4.15、图4.16、图4.22、图4.23、图4.30、图4.34、图4.37）与 t50 的 8 张（§4.5 图4.18、图4.19、图4.20；§4.8 图4.25、图4.26；§4.12 图4.32；§4.22 图4.36；§4.20.2 图4.35），均按 `![](相对路径)` 紧接说明句。未引用：界面对话框/整页截图类 `整页图-pNNN_n`；§4.11 图4.31（说明车尾迹流体区识别）、§4.10 图4.27–4.29（多孔区一般示例/点位）等属其它主题例图，未服务于所建页面；若验收认为需补引可补。

## 五、统计与校验

- 逐节细读：**30 节**（§4.1–§4.30），源行 L14856–L17732；所有节均已完成阅读、查重与建页判断。
- 新建页：**37 页**（P-01 19、P-02 6、P-04 9、P-05 3；P-03 0）；并入既有页：**0**；修改既有新页：**2**（Collar 两页仅在 `related` 追加 Component Mesh 新页入链，不改原断言）；删页：0。
- 未建：**0 节**（原 t30 未建 10 节 §4.5、§4.7、§4.8、§4.12、§4.15、§4.19、§4.22、§4.24、§4.26、§4.28 已全部补建；§4.20.2 Component Mesh 子项亦单建 P-04 页）。
- 页型提案：无新增（沿用 B 口径已登记的 P-01/P-02/P-04/P-05；后续 P-04 候选 2 条）。
- 待决问题：**5 条**；引用原书命名图：**15 张**。
- 自动化校验（t30 终检，只读脚本，2026-12-31）：26 页文件齐全；文件名=`title`；`type: concept`；`question` 均以全角问号结尾；`description` 均 ≤200 字符；26 页均含合法 `sources.lines` 行段；`related` 链接全部指向真实页面（含 `30-wiki/sources/Ansys Fluent User's Guide.md`）；每个新页被其它页面引用次数均 ≥2；全部图片链接解析到实际图片文件；旧占位页已删除、无旧标题死链。校验脚本结果：`TOTAL=26; failing=0; oldTitleHits=0`。
- 自动化校验（t50 补建复检，只读脚本，2026-12-31）：11 个补建页全部存在、`title`=`文件名`、`question` 全角问号结尾、`description` 最长 200 字符、行数 60–78（≤300）、`sources` 格式合法；所有 `[[...]]` 无死链；11 页入链计数 2–6（全部 ≥2）；7 个含图页的 8 个新增图片链接全部解析到实际文件；无 placeholder 或代码围栏残留；11 个补建页的 `sources.lines` 覆盖 B04.json 对应 11 个子项行段（含 §4.20 全段）；全库扫描旧标题死链 0。校验结果：`ISSUES: NONE`。

## 六、t50 补建记录与边界

- **补建范围**：原 t30 未建 10 节（§4.5、§4.7、§4.8、§4.12、§4.15、§4.19、§4.22、§4.24、§4.26、§4.28）按用户终版五类页型重判；全部改为建页，新建 **11** 页：P-02 6 页（§4.5、§4.7、§4.12、§4.22、§4.24、§4.26）＋ P-04 5 页（§4.8、§4.15、§4.19、§4.28，以及 §4.20.2 Component Mesh 单建页）。原 t30 页未删除、未改断言。
- **Component Mesh 子项边界**：按 Captain 2026-12-31 补充，核实 §4.20.2 原文后新建 P-04《Fluent引导工作流-Component-Mesh创建参数速查》（§4.20 #L16991-#L17114，重点 #L17075-#L17113），覆盖任务入口（add a component mesh? Yes）、默认名 `component-mesh-1`、Creation Method（Overset Offset Surface / Background Box / Existing）、Max Cell Size、Fill With、Total Thickness、Box Parameters Ratio/Direct、Revert/Update/Cancel，并嵌入直接对应的图4.35；同时更新两页 Collar Mesh 页的 `related` 增补入链。原报告中“Component Mesh 未单建”的边界已更新为已建。
- **已关闭的旧疑点**：§4.28 `fluid` 命名自动判区已入 P-04《Manage-Zones区域管理选项速查》；§4.8 Edge Features 三种方法已入 P-04《边缘特征提取方法与参数速查》；§4.20.2 Component Mesh 已单建。原待决第 5 条（§4.28 命名归属）关闭。
- **保留边界**：§4.27 Growth Rate 公式 OCR 异常仍不臆造，N18 页只作边界提及；§4.21 Stair Step 拆分表述歧义仍在 N15 页标注；待决项见 §四。
