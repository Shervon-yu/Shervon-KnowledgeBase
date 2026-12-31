---
type: concept
title: Fluent滑移网格-动态网格更新方法与适用选择
question: Fluent 动态网格有哪些体网格更新方法（光顺、分层、重网格），各自适用什么网格与运动，缸内、六自由度、接触检测、事件、稳态动网格等章节要点与去向是什么？
description: 依据 Fluent 2024 R2 §13.6，动态网格更新分光顺（扩散/弹簧/线弹性/RBF/拉普拉斯/边界层）、动态分层（棱柱层按高度分裂与坍塌）与重网格（统一重网格为默认推荐，方法型含局部/分区/面区域/2.5D）；并汇总特征检测、缸内、六自由度、隐式更新、接触检测、事件、运动定义、预览与稳态动网格。
aliases: [Dynamic Mesh, 动网格, 动态网格更新方法, 光顺, 动态分层, 重网格, 动网格任务页]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6
    lines: "#L55161-#L57748"
related: ["[[Fluent滑移网格-设置步骤与时间周期口径]]", "[[Fluent动网格光顺-扩散光顺与适用限制]]", "[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]", "[[Fluent动态分层-分裂坍塌判据与适用条件]]", "[[Fluent动态网格重网格-统一重网格与方法型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent滑移网格-动态网格更新方法与适用选择

## 单点断言

动态网格用于边界可刚性运动（平移/转动）和/或变形的情形；体网格更新只有三组方法——**光顺（Smoothing）**、**动态分层（Dynamic Layering）**、**重网格（Remeshing）**，它们与网格自适应不兼容；重网格设置推荐默认的**统一重网格（Unified Remeshing）**（§13.6.2，`#L55315-#L55325`、`#L55785-#L55789`）。本页为 §13.6 的主去向页（覆盖 §13.6 整节），各子方法要点见下列要点页。

## 动态网格设置总流程（§13.6 引言，`#L55161-#L55229`）

1. General 启用瞬态或稳态；2. 按需设 Cell Zone Conditions 与边界条件（壁面速度在创建动态 zone 并指定运动属性后自动设定）；3. **Setup → Dynamic Mesh → Dynamic Mesh** 启用并选 Options（In-Cylinder、Six DOF、Periodic Displacement、Implicit Update）与 Mesh Methods；4. **Create/Edit...** 建动态 zone；5. **Display Zone Motion...** 预览；6. 瞬态时设 **Events...**；7. 保存 case & data；8. **Preview Mesh Motion...** 预览；9. 脉动耦合推荐 PISO；10. 设置自动保存；11. 动画；12. 可选监控 Moving Mesh Courant Number。每次保存 data 须同时保存对应 case（网格位置在 case 中）。

## 方法选择判定

| 运动/网格情形 | 可用更新方法 | 依据 |
|:---|:---|:---|
| 四/六面体、楔形、多面体等棱柱层（2D 四边形）近壁层增删 | **Dynamic Layering**（按理想层高启发式分裂/坍塌） | §13.6.2.2 `#L55717` |
| 非结构三角/四面体，或与光顺配合的变形区域 | 光顺 + 局部/统一重网格；统一重网格默认 | §13.6.2.3 `#L55781-#L55789` |
| 大位移使仅光顺会退化（负体积） | 重网格：统一（默认）或方法型（Local Cell / Local Face / Cell Zone / Face Region / 2.5D） | §13.6.2.3 `#L55789-#L55801` |
| 仅旋转/拉伸但网格不可分层 | 光顺；旋转优先 RBF；平移可用弹簧/扩散 | §13.6.2.1 `#L55403` |
| 2.5D 拉伸等截面齿轮泵类 | 2.5D 表面重网格 + 仅拉普拉斯光顺 | §13.6.2.3.1.4 `#L56131-#L56143` |
| 网格更新方法何时作用 | Fluent 按已启用模型与单元形状自动 visit 相邻 zone 设标志；无运动边界的 zone 不更新 | §13.6.2.4 `#L56377-#L56383` |

## 更新方法要点索引

- **光顺**（§13.6.2.1，`#L55329-#L55713`）：节点数/连接不变，内部节点吸收边界运动。扩散光顺（边界距离 γ=1/d^α 或体积 γ=1/V^α；α 默认 0，旋转起步 1.5；计算贵但质量优于弹簧，旋转能力不如 RBF）；弹簧光顺（k=k_fac/√|x_i−x_j|，k_fac 0–1 默认 1）；线弹性实体（需泊松比 −1.0~0.5，仅常物性，不支持多面体/悬挂节点）；RBF（对旋转最好，支持多面体、变形共形周期、带运动壁的固体；仅 RBF 与线弹性可用未指定几何，唯一支持共形周期/运动固壁光滑）；拉普拉斯（仅三角/线性界面边界，仅当最大扭曲改善才移动）；边界层光顺（只与弹簧兼容）。详见 [[Fluent动网格光顺-扩散光顺与适用限制]]、[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]、[[Fluent动网格光顺-参考位置光顺]]、[[Fluent动网格光顺-拉普拉斯光顺]]、[[Fluent动网格光顺-边界层光顺]]。
- **动态分层**（§13.6.2.2，`#L55715-#L55773`）：仅棱柱单元（多边形、六面体、楔形/2D 四边形）；膨胀时 $h_{min}>(1+\alpha_s)h_{ideal}$ 按高度或比例分裂；压缩时 $h_{min}<\alpha_c h_{ideal}$ 与上层合并；近运动面所有单元须为棱柱（zone 可混合类型）；层须由单侧面边界围成（滑移界面除外）；通常不能与自适应同用。详见 [[Fluent动态分层-分裂坍塌判据与适用条件]]。
- **重网格**（§13.6.2.3，`#L55779-#L56374`）：当位移大、仅光顺会致负体积时，按扭曲/尺寸准则聚集并局部重网格，新网格满足扭曲准则才接受（解从旧单元插值），否则保留旧网格。方法型：Local Cell（三角/四面体，最大单元扭曲默认 3D 0.9、2D 0.7；尺寸/高度按 Size Remeshing Interval 标记）、Local Face（仅 3D，三角面，可重网格 BL 楔形层）、Cell Zone Remeshing（整体 zone 重网格；局部重网格无法把最大扭曲降到 0.98 以下时自动启用，可 TUI 关）、Face Region（2D 三角/3D 四面体，可带 BL 楔形）、2.5D（仅 3D，拉伸三角面/楔形，需 UDF DEFINE_GRID_MOTION，仅拉普拉斯兼容，周期不支持）。统一重网格：组合各法、默认 Retain Size Distribution 维持初始尺寸分布，并行更稳；Advanced 中最大单元扭曲 3D 0.9 / 2D 0.7；可关 Retain Size Distribution 改用初始 zone 的 min/max 长度或 TUI length-min/length-max；sizing controls/prism controls 为可选高级控制（通常不需要，误用会降低鲁棒性）。详见 [[Fluent动态网格重网格-统一重网格与方法型]]。
- **体网格更新与瞬态二阶**（§13.6.2.4–13.6.2.5，`#L56375-#L56405`）：Fluent 按启用模型与单元形状自动选方法（四面体→光顺+局部重网格；棱柱→分层；拉伸楔形→2.5D）；自适应与重网格/分层/光顺不兼容；二阶时间格式在分层/光顺时保持二阶，但发生重网格的步退回一阶，故仅在重网格频率很低（隔数步以上）时用二阶；每步重网格实际退为一阶；网格交换/手动网格操作也会触发退回一阶；`define/dynamic-mesh/transient-settings/verbosity` 设 1 可打印当前时间格式。并行下重网格结果与串行可有极微小差异；shell conduction 多时网格更新很慢（shell 在更新中删除重建）。

## 其余子节去向

- **特征检测**（§13.6.3，`#L56409-#L56430`）：Feature Angle 默认 180° 不保留任何角，0° 保留所有角；仅面区域重网格可做特征重网格，局部面重网格不跨特征，光顺不让特征边节点被光顺。→ [[Fluent动网格-特征检测与特征角口径]]
- **缸内设置**（§13.6.4，`#L56431-#L56702`）：In-Cylinder 选项、Crank Shaft Speed / Starting Crank Angle / Crank Period / Crank Angle Step Size（默认 0.5°）；piston-full $p_s$ 式 13.25、$\theta_c=\theta_s+t\Omega_{shaft}$ 式 13.26、Piston Stroke Cutoff 与 Minimum Valve Lift 式 13.27；piston-limit 用于分层区；阀门开闭靠事件增删滑移界面。→ [[Fluent缸内动网格-曲轴转角与活塞运动设置]]
- **六自由度**（§13.6.5，`#L56703-#L56778`）：对物体压力/剪切应力数值积分得力与力矩，可加载射流力、推力、弹簧力矩；每个运动物体恰一套属性或 UDF；Six DOF Properties 必填 Mass 与惯性张量（相对 Dynamic Mesh Zones 中的 COG 与 Rigid Body Orientation）；可选 One DOF Translation/Rotation、Hooke 弹簧与 Preload、Constrained 运动范围；Write Motion History 生成 .6dof。→ [[Fluent六自由度求解器-属性设置与单自由度约束]]
- **隐式更新**（§13.6.6，`#L56779-#L56823`）：在每个时间步内随流场收敛多次更新网格，仅对运动依赖流场（六自由度、流固耦合）有益；不可用于密度基显式瞬态、稳态、缸内；Update Interval、Motion Relaxation（式 13.29）、Residual Criteria；UDF 须用当前流场；用户定义运动不按式 13.29 松弛。→ [[Fluent动网格隐式更新-收敛判据与限制]]
- **接触检测**（§13.6.7，`#L56825-#L56910`）：Proximity Threshold 内触发 DEFINE_CONTACT UDF 与可选流动控制；控制方式 Contact Zones（独立 cell zone、默认多孔阻力、全部求解器兼容、不实现完全阻断、重划区昂贵）与 Contact Marks（标记区边界零质量通量、完全阻断、仅压力基、不支持 Green-Gauss Node Based/QUICK/NITA、不推荐 outflow）；完全阻断推荐 gap model（与 Flow Control 不兼容）。→ [[Fluent动网格接触检测-邻近阈值与阻断方式]]
- **事件**（§13.6.8，`#L56911-#L57150`）：控制瞬态过程中特定行为发生时刻；缸内按曲轴角、其他按时间（秒）；Define Event 类型 20 种；Preview 可回放；缸内事件每个完整循环定义一次，之后在 $\theta_{event}=\theta_c\pm n\theta_{period}$（式 13.30）执行；事件文件可 Write/Read。→ [[Fluent动态网格事件-类型清单与触发口径]]
- **动态区运动**（§13.6.9，`#L57151-#L57602`）：Stationary（仅排除节点更新）、Rigid Body（motion definition 名单以 motion:: 前缀、profile、UDF；In-Cylinder 的 piston-full；Six DOF 选 On/Off 与 Passive；Relative Motion），Deforming（几何与光顺/重网格参数），User-Defined（DEFINE_GRID_MOTION，做相对 cell zone 运动时须用 NODE_COORD_NEST 且先建相对刚体 zone），System Coupling Motion（未参与耦合时等同 stationary），Intrinsic FSI Motion（仅选结构模型后可用，须取紧邻流体侧的 wall/wall-shadow），边界层变形光顺设置，Solution Stabilization（$a_{ij,s}=a_{ij}+KV$ 或 $a_{ij}+Ka_{ij}$，默认 coefficient-based，Scale Factor 非零才生效，不建议用于 interior），Solid-Body Kinematics（式 13.34–13.39，DEFINE_CG_MOTION）。→ [[Fluent动态区运动-类型与设置口径]]
- **预览**（§13.6.10，`#L57603-#L57674`）：Display Zone Motion 仅更新选定 Rigid Body/User-Defined 面 zone 的图形位置（Start Time、Time Step、Number of Steps、Reset；可作六自由度后处理）；Preview Mesh Motion 会真实改变节点位置与网格连接，须先保存 case（之后只能靠重读 case 恢复）；可设 Display Mesh/频率、Save Picture、Enable Autosave、Update Mesh Interfaces、Update Overset Interfaces、Update Monitors；缸内 Time Step Size 由曲轴步长与转速换算；缸内报告的最大单元扭曲仅统计重网格区，全局弯斜率用 General → Report Quality。→ [[Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion]]
- **稳态动网格**（§13.6.11，`#L57675-#L57748`）：网格层面与瞬态无差别；边界运动须用 CG_MOTION UDF（瞬态 profile 不适用），传给 UDF 的 dtime 默认 1；运动不依赖流场；须用 journal/execute commands 或 Run Calculation → Update Dynamic Mesh...（TUI `solve → mesh-motion`）手动更新；In-Cylinder、Implicit Update 与 Events 对话框不可用；六自由度可能需调伪时间步长，建议先让稳态解较好收敛再更新；Update 按钮显示 min/max 体积与最大单元/面扭曲。→ [[Fluent稳态动网格-与瞬态差异及更新流程]]

相关：[[Fluent滑移网格-设置步骤与时间周期口径]]、[[Fluent重叠网格-拓扑约束与域连通性]]、[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]、[[Fluent网格变形优化器-变形区域控制点与优化设置]]。
