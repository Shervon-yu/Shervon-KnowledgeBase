---
type: concept
title: Fluent网格变形优化器-变形区域控制点与优化设置
question: Fluent 网格变形/优化器（Mesh Morpher/Optimizer）从读入 case 到运行优化、手动变形或 Workbench 设计探索的完整操作流程是什么？
description: 依据用户指南 §48.5（#L132446-#L132951），给出 Mesh Morpher/Optimizer 的完整流程：读 case、目标函数、Optimizer 对话框、控制点分布、变形区域、边界约束、参数值与运动、手动 Deform/Reset、Optimizer 页设置与运行、保存重启及 Workbench 设计探索。
aliases: [Mesh Morpher Optimizer dialog, deformation region, control points, optimizer workflow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132446-#L132951"
related: ["[[Fluent网格变形优化器-任务范围与六算法速查]]", "[[Fluent网格变形优化器-目标函数定义口径]]", "[[Fluent网格变形优化器-控制点分布选型]]", "[[Fluent网格变形优化器-边界约束默认口径]]", "[[Fluent网格变形优化器-参数值与运动口径]]", "[[Fluent网格变形优化器-优化器设置与文件默认值速查]]", "[[Fluent网格变形优化器-非梯度优化算法选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-变形区域控制点与优化设置

> 覆盖：《Ansys Fluent User's Guide》§48.5 完整任务页与操作（`#L132446-#L132951`，17 步）。子页：[[Fluent网格变形优化器-目标函数定义口径]]、[[Fluent网格变形优化器-控制点分布选型]]、[[Fluent网格变形优化器-边界约束默认口径]]、[[Fluent网格变形优化器-参数值与运动口径]]、[[Fluent网格变形优化器-优化器设置与文件默认值速查]]；算法总览见 [[Fluent网格变形优化器-任务范围与六算法速查]]。

## 目标与前提

用非梯度直接搜索优化几何形状，或手动指定参数值与方向做变形分析（`#L132336-#L132446`）。开始前：已有 case；若用内置优化器而非手动变形/Workbench 设计探索，须准备目标函数（UDF、Scheme 或输出参数自定义函数）（`#L132446-#L132470`）。

## 有序步骤（§48.5 原文 1–17）

1. **读 case**：File → Read → Case...（`#L132450-#L132453`）。
2. **准备目标函数**（内置优化器必需；NEWUOA 只能用 UDF；优化器最小化该值，每个设计阶段先收敛流场再检查目标函数）（`#L132454-#L132474`）：
   - UDF：`DEFINE_ON_DEMAND`，函数名必须 `objective_function`，末尾把 `rpvar morpher/objective_function` 设为 (current − target)；用 Compiled UDFs 编译，Library Name 为 `libudf`（`#L132458-#L132469`）。
   - Scheme：过程名必须 `objective-function`，末尾把 `rpvar morpher/objective-function` 设为 (current − target)；加载 Scheme 源文件（`#L132470-#L132474`）。
3. **打开对话框**：Design 功能区 → Optimizer...（Parameter-Based 组）；本次会话首次点击会问是否启用 mesh morpher/optimizer，选 Yes 加载库并打开（`#L132476-#L132485`）。
4. **选 Control Point Distribution**（Regions 页；所有区域共用同一选择，更改会删除 Regions 页全部设置）（`#L132486-#L132508`）：
   - Regular：规则铺满整个变形区域，只需给各方向点数；控制点组只能平移（无旋转/径向）；适合整个区域网格可变形（管内/风道内流）；变形基于 Bernstein 多项式，计算便宜但不能精确控制特定节点（`#L132486-#L132498`）。
   - Unstructured：在边界 zone 右键探针、按近似数量分布或输入坐标定义控制点；可平移、绕点/轴旋转、绕点/轴径向；可定位特定节点/区域并保留特征（参数值 0 使节点静止），便于扭转与轴对称运动；适合外流与气动；变形基于径向基函数，计算更贵但能精确控制节点（`#L132500-#L132508`）。
5. **建变形区域**（每区为 2D 矩形/3D 长方体“box”；建议区域大于关注区域以保持变形区与非变形区连续）（`#L132516-#L132520`）：
   - a 命名（`#L132522`）；b Update from Zones：选代表边界的 Boundary Zones → 点 Define 更新 Origin、Direction-1/2（3D）、Size；包围盒绿色预览；Enlarge/Reduce 缩放（缩放因子可用 TUI `define → mesh-morpher-optimizer → region → scaling-enlarge / scaling-reduce`）（`#L132526-#L132536`）；c 可用 line（2D）/plane（3D）工具 → Update from Line Tool / Update from Plane Tool 更新方向向量（`#L132538-#L132540`）；d 手动输入 Origin 的 X/Y/Z，Preview 绿色预览（`#L132542`）；e Direction-1 相对 Origin；2D 第二方向自动取其法向并显示于不可编辑框（`#L132544-#L132546`）；f 3D Direction-2：若不垂直于 Direction-1，自动改定义为 Direction-2 在 Direction-1 垂直平面上的投影；不能与 Direction-1 共线；第三方向 = 前两者叉积（`#L132548-#L132552`）；g Size of Region 沿各方向长度（`#L132554`）；
   - h 建控制点：Regular → 给 Direction-1/2（3D 含 3）点数，总点数 = 乘积；点数越多控制越强但计算越贵；**多个变形区域的总控制点数必须相同**；点 Create 保存，区域名加入列表并选中，控制点与包围盒蓝色显示（`#L132556-#L132570`）。Unstructured → 先 Create 保存区域；Boundary Continuity 组默认 Smooth Transitions 开启（在区域边界交点自动建静止控制点，默认隐藏，可勾 Display Control Points 查看），关闭则允许更陡的过渡（`#L132574-#L132580`）；点 Control Points 组 Define... → Define Control Points 对话框：Mouse-Probe（默认右键）在区域探针，3D 在已显示边界上探针会落在边界上；Zones 列表 + Approximate Number → Distribute（BSP 按点数聚合包围盒内 cell faces 并分配到最接近聚合质心的节点；点数可能超出输入值；曲面分布不如平面均匀）；输入 X/Y/Z 坐标 + Create（可精确落在网格节点，需先用 Probe 的 long description 取节点坐标）；Read.../Write... ASCII 控制点定义文件（见 Mesh Morpher/Optimizer File Formats）；控制点绿色，被选中变红；可 Delete 或改坐标后 Modify；建议在要变形处与要保留特征处都布控制点（参数值 0 静止）；OK 关闭（`#L132582-#L132608`）；
   - i 重复建更多区域；**不支持重叠变形区域**（`#L132610-#L132614`）；j 修改区域：选中后在 Name 列表改设置 → Modify（不要点 Create，否则会新建区域）（`#L132618-#L132622`）；k Delete 删除（`#L132624`）。
6. **边界约束**（可选；Constraints 页；默认全部 wall 为 Unconstrained、全部非 wall 边界为 Passive、无 Fixed；若区域内设了 Fixed，必须保证同区域至少有一个 Unconstrained 边界）（`#L132626-#L132642`）：a 打开 Constraints 页；b 选 zone → 选 Unconstrained / Passive / Fixed；c Display 查看选中 zone；d Summary 控制台列出全部约束定义（`#L132646-#L132658`）。
7. **定义参数**（Deformation 页）：a 打开 Deformation 页；b 输入 Number of Parameters（最小可为单控制点最大参数数，最大为全部控制点参数总和）；c 仅当 Optimizer 下拉为 none 或 workbench 时可编辑 Parameter Values（平移/径向为米、旋转为度，不受 case 单位影响；常数、表达式或输入参数；0 值使控制点静止；Apply 保存）；d Set Bounds... 设每参数 Min/Max（Unbounded 取消后填值；Apply、Summary、OK；workbench 时不可用）（`#L132660-#L132694`）。
8. **Regular 分布的运动设置**（Motion Settings...；可行话先 Read... ASCII 文本；刚读入后对话框不显示已应用设置，需在 Region/Control Points/Parameters 列表选择后显示）：c 选 Region；d 选控制点（Control Points ID 列表、Mouse-Probe、或 Indexed Grouping 的 i/j/k 索引下拉 + Select/Deselect：3D 中 k=2 选第二张垂直于 direction-3 的平面上的点，i=1 与 j=1 同时选得沿两方向第一平面对交线上的点，三者全选得单点）；e 选 Parameters（用内置优化器时参数值无关）；f 输 Translation Direction 的 X/Y/Z（无需单位向量；内置优化器下只给方向、幅值由优化器定；手动/设计探索下与参数值相乘得位移）；g Apply；h–j 重复给其他参数-方向组合、其他控制点组、其他区域；k Write... 保存 ASCII；l Summary；m OK（`#L132696-#L132750`）。
9. **Unstructured 分布的运动设置**（Motion Settings...；单个控制点关联多运动时，每个运动位移都从原始位置算再求和，创建顺序不影响最终位置）：b Read... 文本（可选）；c 选 Parameter；d 选 Type：Translation、Rotation about point（2D）/axis（3D）、Radial about point/axis；e 给 Direction 或 Axis Origin 与 Axis Direction 的 X/Y/Z（无需单位向量；内置优化器给方向、幅值由优化器定；手动/设计探索下幅值 = 参数值，平移为特例：方向值与参数值相乘）；f 选控制点；g 默认生成 Name 可改写；h Create 创建；i 重复新建；j 修改：在下方列表选中→改设置→**点 Modify 而非 Create**（点 Create 会新增运动）；k 删除：选中→Delete；l Summary；m Write...（`#L132752-#L132808`）。
10. **手动变形**（Optimizer 下拉选 none）：a Deform 应用当前 Parameter Values 与 Motion Settings 并显示变形网格；b Check 控制台打印当前显示网格的网格检查报告（同 General 页 Check；若保存参数但未点 Deform，报告不计该变形的网格）；c Reset 恢复原始网格（`#L132810-#L132820`）。
11. **内置优化器专用：是否禁用在每个设计阶段变形后自动做的常规网格检查**（同 General 页 Check；发现错误则拒绝该网格并尝试下一设计阶段）：禁用后可在 Optimizer 页 Initial Commands 中用网格修复 TUI 命令修复网格；禁用命令 `define → mesh-morpher-optimizer → optimizer-parameters → disable-meshcheck`（`#L132822-#L132828`）。
12. **定义优化器设置并启动优化**（Optimizer 页；详见 [[Fluent网格变形优化器-优化器设置与文件默认值速查]]）：
    - a 打开 Optimizer 页；b Optimizer 下拉选非梯度优化器（compass、newuoa、powell、rosenbrock、simplex、torczon；算法见 [[Fluent网格变形优化器-非梯度优化算法选型]]）；c Objective Function Definition...：Options 选 User-Defined Function / Scheme Procedure / Custom Calculator（应与第 2 步一致）；Custom Calculator 用 GUI 按钮拼 Function to Minimize（不可直接编辑，可用 DEL/Clear），Output Parameters 列表 Select、Parameters... 新建/查看后 Refresh、Operators 操作；Apply/OK（`#L132830-#L132858`）；
    - d Optimizer Settings：Maximum Number of Designs（最大收敛设计阶段数，不是控制台 Run 号；每个设计阶段含若干设计修改 runs）、Maximum Iterations per Design、Optimizer Convergence Criteria；选 newuoa 时还有 Initial Parameter Variation（非严格上下界，只用于捕获极小值；估计越小收敛越快）（`#L132860-#L132868`）；e Mesh Quality：默认在初始与每轮网格上计算 orthogonal quality，单元低于 Minimum Orthogonal Quality（0–1，0 最差）则拒绝该网格进入下一阶段；可禁用 Reject Poor Quality Meshes；建议用 General 页 Report Quality 查初始网格后取足够低的值（`#L132870-#L132872`）；f Case and Data File Set：Save Every（设计迭代数计；默认 0 = 不存中间文件；newuoa 频率可能略不符）；Maximum Number Retained（超限后覆盖最早文件）；File Name 根名（追加设计迭代号、自动加 .cas.h5/.dat.h5；可含文件夹路径）（`#L132874-#L132882`）；g Initialization：Initialize Data After Morphing / Continue with Current Data（迭代更少；中间阶段发散时会改为初始化并重试）/ Read Data File After Morphing（读 Data File Name 指定数据；比前两种迭代更少；newuoa 不可用）（`#L132884-#L132890`）；h Execute Commands（newuoa 不可用；命令以分号分隔）：Initial Commands 在设计已修改、该阶段计算开始前执行（可读已保存数据、FMG 初始化、独立 on-demand UDF、Scheme 例程），End Commands 在该阶段收敛后执行（后处理、监控 contours/vectors、快照）；注意 `%i` 迭代号文件名：默认每次变形后重新初始化并重置迭代计数 → 文件名不能标识设计阶段，且两阶段同迭代数收敛会互相覆盖；选 Continue with Current Data 则不重置迭代计数、不重名（`#L132892-#L132908`）；i Monitor...（newuoa 不可用）→ Optimization History Monitor：Plot 自动画图、Write 存盘并给 File Name；即使计算中未启用 Plot/Write，只要未 Clear 也可点 Plot 显示上次计算历史（`#L132910-#L132924`）；j Apply；k Summary；l Optimize 启动：控制台显示每个 run（设计修改）信息，图形窗口更新每次变形的网格；若在 f 设置了中间文件保存且优化中断，可用最新中间文件重启，且**不得改变形区域或约束设置**（`#L132926-#L132932`）。
13. **Workbench Design Exploration**：a Optimizer 页；b Optimizer 下拉选 workbench（仅从 Workbench 启动 Fluent 时可用）；c 必要时改 Mesh Quality（低质量网格所在设计点不会在 Workbench 更新）（`#L132934-#L132941`）。
14. 点 OK 关闭 Mesh Morpher/Optimizer 对话框（`#L132942-#L132943`）。
15. 用 Workbench 设计探索时：保存 case 并关闭 Fluent，回到 Workbench 定义设计点（为第 7.c 创建的输入参数提供多组值）（`#L132944-#L132947`）。
16. 手动变形或使用内置优化器后：用变形后的网格运行 case（`#L132948-#L132949`）。
17. 若重跑经 Optimizer 页 Optimize 变形过的 case：不要修改该变形网格的变形区域或约束设置（`#L132950-#L132951`）。

## 完成判据与注意

- 手动路径：点 Deform 后变形网格显示，Check 报告基于当前显示网格；Reset 可还原（`#L132810-#L132820`）。
- 内置优化器路径：目标函数满足优化器收敛判据（`#L132454-#L132474`，`#L132860-#L132868`）；中间文件可重启但不能改区域/约束（`#L132926-#L132932`）；重跑经 Optimize 变形的 case 亦不得改区域/约束（`#L132950-#L132951`）。
- 区域间不得重叠（`#L132612-#L132614`）；多区域总控制点数相同（`#L132564-#L132570`）；固定边界与自由边界须并存（`#L132638-#L132642`）。

## 相关

- [[Fluent网格变形优化器-任务范围与六算法速查]]：§48.4 限制、优化流程与六算法总表。
- [[Fluent网格变形优化器-目标函数定义口径]]、[[Fluent网格变形优化器-控制点分布选型]]、[[Fluent网格变形优化器-边界约束默认口径]]、[[Fluent网格变形优化器-参数值与运动口径]]、[[Fluent网格变形优化器-优化器设置与文件默认值速查]]。
