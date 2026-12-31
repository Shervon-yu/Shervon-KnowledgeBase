---
type: concept
title: Fluent多孔介质阻力系数与方向输入速查
question: Fluent 多孔区对话框里阻力系数方向向量、各向异性选项、圆锥/曲线坐标系和 Alternative Formulation 分别是什么规则？
description: 多孔区阻力系数按方向输入：2D 给 Direction-1、3D 给 Direction-1/2，其余方向 Fluent 自动正交确定；可选用圆锥/圆柱、曲线坐标系或 UDF 给定，惯性系数单位为 1/长度；强各向异性惯性阻力可启 Alternative Formulation（仅压力基，S_i=½ρC_i|v_i|v_i）。
aliases: [Fluent多孔阻力方向, Fluent惯性阻力系数输入, Fluent多孔Alternative Formulation, Fluent阻力系数方向向量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.1–§7.2.3.8.6
    lines: "#L42123-#L42289"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent多孔介质收敛困难排查树]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质阻力系数与方向输入速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.1–§7.2.3.8.6（#L42123-#L42289）。页型：P-04 查表页。

## 查询对象与口径

多孔区 Fluid 对话框的 Porous Zone/相对速度等开关、方向定义方式、阻力系数输入单位与各向异性选项。阻力系数一般基于多孔介质表观速度（《Ansys Fluent User's Guide》#L42193）。

## 键值表

| 键/控件 | 取值、含义与行为 | 出处 |
|:---|:---|:---|
| Porous Zone | 勾选后 Fluid 对话框展开多孔介质输入；多孔区视为特殊 fluid zone | #L42125 |
| 零厚度 porous jump | Fluent–System Coupling 耦合分析中可置于多孔区旁，用于多孔区与 System Coupling 系统间传数据 | #L42127-#L42131 |
| Porous Formulation | Cell Zone Conditions 任务页选 Superficial Velocity（默认）或 Physical Velocity | #L42135 |
| Material Name | Fluid 对话框选流过介质流体，Edit... 可改属性；组分输运用 Species Model 指定 mixture，多相在定义相时指定（列表不出现） | #L42139-#L42143 |
| Reaction / Reaction Mechanism | 组分输运带反应时启 Reaction 选机理 | #L42147 |
| Surface-to-Volume Ratio | 机理含壁面表面反应时必填：单位体积孔壁表面积 $(A/V)_i$，可视为催化剂负载量；反应总面积=$(A/V)\times$ cell 体积 $\times$ 孔隙率 | #L42149 |
| 壁面表面反应 | 多孔介质中壁面表面反应仅压力基求解器可用 | #L42153 |
| Relative Velocity Resistance Formulation | 默认开；移动网格/动网格/MRF 时用相对速度算多孔源项；动/静多孔介质均适用 | #L42157-#L42161 |
| 上述选项限制 | axisymmetric-swirl 且存在非零 swirl 阻力时不支持 | #L42165 |
| Direction-1 Vector | 通常取主流方向（平行多孔区轴） | #L42173 |
| Direction-2 Vector | 3D 给，须垂直于 Direction-1；不垂直时 Fluent 先减去 Direction-2 在 Direction-1 上投影再算第三向（正交化），故须先确保 Direction-1 正确 | #L42179 |
| 自动确定的方向 | 2D：第二方向垂直于 Direction-1 与 z 轴张成的平面；3D：第三方向垂直于 Direction-1、Direction-2 张成的平面 | #L42177-#L42179 |
| 平面/线工具 | 方向与全局笛卡尔轴不齐时可借助 3D Plane 或 2D Line/Rake 工具；Update From Plane/Line Tool 把红箭头设 Direction-1、绿箭头（3D）设 Direction-2；须保持 Plane Surface/Line-Rake 对话框开 | #L42181、#L42205-#L42215 |
| UDF | 各向异性阻力系数可用 UDF：数组须用 DEFINE_PROFILE 宏，加载后在下拉出现 | #L42183 |
| 轴对称旋流 | 可额外指定一个方向分量（黏性/惯性阻力），总与另两方向切向；密度基与压力基均可用 | #L42185 |
| 惯性阻力系数单位 | 1/长度；可在 Units 对话框选 resistance 量类改单位 | #L42203 |
| 圆锥/圆柱坐标系（3D） | 勾 Conical；设 Cone Half Angle（锥轴与锥面夹角；设 0 即圆柱坐标）；设 Cone Axis Vector 与 Point on Cone Axis（轴可不过原点）；方向映射：Direction-1 切向，Direction-2 垂直锥面（圆柱为径向），Direction-3 周向 | #L42217-#L42225、#L42277 |
| Snap to Zone / Plane Tool | 选垂直于锥轴的边界 Snap to Zone 自动设轴向量与轴上点（Cone Half Angle 仍手设）；或摆好 Plane tool 红箭头指向锥轴、origin 在轴上后 Update From Plane Tool | #L42231-#L42243 |
| Curvilinear Coordinate System（3D） | Direction Specification 选 Curvilinear Coordinate System，选已有或 New... 新建曲线坐标系；黏性/惯性阻力方向分量对应所选坐标系 | #L42251-#L42255 |
| Alternative Formulation | 强各向异性惯性阻力时在 Inertial Resistance 下启用；源项 $S_i=\frac12\rho C_i|v_i|v_i$（式7.24），用速度分量幅值；仅压力基可用 | #L42261-#L42275 |
| Alternative 与默认 | 是否启用取决于实验压降数据与 Fluent 模型拟合程度；流动与网格对齐时两者无差别；一般二者不等价，切换会产生解差异；切换后须重算以得一致 force reports 与 cumulative plots（多孔力按需重算多孔源项） | #L42265-#L42269 |
| 系数类别（3D 三类/2D 两类） | 各向同性：所有方向系数相同——须显式逐向设相同值；两向相同/第三方不同或 2D 两向不同：逐向正确设；3D 三向全不同（如不规则针阵）：逐向设不同系数 | #L42281-#L42287 |

## 例外与未定项

- 原文 Figure 7.23 锥角示意图为 GUI 图，不引；Direction-2 在圆锥坐标原文括注径向字母 OCR 缺失，按“圆柱径向”理解（#L42277）。
- 2D 自动第二方向公式中“z-direction”依原文（#L42177）。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent多孔介质收敛困难排查树]]
- [[Ansys Fluent User's Guide]]
