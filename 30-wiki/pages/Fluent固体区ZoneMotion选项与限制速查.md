---
type: concept
title: Fluent固体区ZoneMotion选项与限制速查
question: Fluent 固体区的 Frame Motion、Solid Motion、Mesh Motion 各在什么条件下选，运动速度有什么必须满足的条件？
description: 固体区运动三选项：不相对相邻固体用 Frame Motion；相对相邻固体用 Solid Motion（耦合壁设速度 BC）；sliding mesh 用 Mesh Motion。frame/solid motion 速度须与边界相切；运动仅作用于能量方程与结构模型，不支持 UDS 与 solid 进出口，Solid Motion 不得用于开 smoothing/layering 的 zone。
aliases: [固体区运动, solid zone motion, Solid Motion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.2.1.5
    lines: "#L41675-#L41765"
related: ["[[Fluent单元区材料输入与求解方程范围]]", "[[Fluent流体区LaminarZone的作用与设置]]", "[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent固体区ZoneMotion选项与限制速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.2.1.5（#L41675-#L41765），节属 §7.2（#L41501-#L43408）

## 查询对象与口径

固体区运动（Zone Motion）在 Solid 对话框及 Reference Frame / Solid Mesh / Mesh Motion 标签中定义（《Ansys Fluent User's Guide》§7.2.2.1.5 #L41675-#L41687）。

## 选项对照

| 选项 | 选用条件 | 设置位置/附加要求 | 出处 |
|:---|:---|:---|:---|
| Frame Motion | moving reference frame（MRF）；且该 solid zone **不**相对相邻 solid zone 运动 | Reference Frame 标签 | #L41679 |
| Solid Motion | 该 solid zone 相对相邻 solid zone 运动 | Solid Motion 标签；须在 solid 与相邻 fluid 的耦合壁上定义速度边界条件（可用绝对速度或相对相邻 fluid zone）；solid-solid 壁不需；开能量方程时，在 Solid Mesh 标签定义平移/转动速度后，对热平流显著进出的壁开 Boundary Advection | #L41681-#L41683 |
| Mesh Motion | moving（sliding）mesh；无论是否相对相邻 solid 运动 | Mesh Motion 标签 | #L41685 |

## 公共设置步骤与约束

1. 在 Relative To Cell Zone 下拉中选择参照（§7.2.2.1.5 #L41689）。
2. 定义 Rotation-Axis Origin 与 Rotation-Axis Direction（#L41693）。
3. 平移运动给 Translational Velocity 的 X/Y/Z；转动给 Rotational Speed；速度可常数或 transient profile（文件格式 p.1523 或 UDF `DEFINE_TRANSIENT_PROFILE`），也可用 `DEFINE_ZONE_MOTION` 定义整个运动（#L41703）。
4. 切换运动模型：frame/solid motion → mesh motion 点 Copy To Mesh Motion；mesh motion → frame motion 点 Copy to Frame Motion；frame motion → solid motion 用 TUI `mesh → modify-zones → convert-all-solid-mrf-to-solid-motion`（作用于所有开了 frame motion 的 solid zones）（#L41709-#L41723）。

## 判据与限制

| 判据/限制 | 内容 | 出处 |
|:---|:---|:---|
| 同轴要求 | 同 zone 同时指定 mesh motion 与 frame motion 和/或 solid motion 且邻接旋转周期边界时，两轴须同轴，否则周期性假设不成立（warning，mesh check fail） | #L41697 |
| 可分离轴 | 唯一可有独立轴：solid motion 与 frame motion 组合（例：盘式制动器：转子用 solid motion 自转，总成绕竖轴 frame motion） | #L41699 |
| 同时平移+转动 | 仅当转轴与平移方向相同（原点固定）才可建模 | #L41705-#L41707 |
| 速度无散度 | frame motion 和/或 solid motion 的速度须无散度，即运动须与边界相切；有法向分量则求解器不能达到能量守恒 | #L41725 |
| 法向分量唯一例外 | 两个 solid zones 具有相同材料与相同运动的 coupled wall 或 mesh interface；其他边界类型首次遇到显著法向分量时在 transcript 打 warning | #L41725 |
| 运动效应范围 | 仅作用于能量方程与结构模型计算；UDS 不含运动效应 | #L41761 |
| 无固体进出口 | 不允许穿过与 solid zone 邻接的 boundary zone 运动；可定义指定温度的 wall，但不支持 solid inlet/outlet | #L41763 |
| Solid Motion 禁用区 | 不得在开启 dynamic smoothing 和/或 layering 的 cell zone 启用 Solid Motion | #L41765 |

## 未定项

- 图7.15–7.21 为固区运动的合法/非法配置示意整页图，本页未作为结论依据引用（#L41725-#L41757）。

## 相关

- [[Fluent单元区材料输入与求解方程范围]]
- [[Fluent流体区LaminarZone的作用与设置]]
- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Ansys Fluent User's Guide]]
