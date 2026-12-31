---
type: concept
title: Fluent电池-CHT与FMU-CHT耦合热源设置
question: 电池模型选 CHT Coupling 或 FMU-CHT Coupling 时，Model Parameters 页要填哪些热源参数，瞬态 profile 如何用？
description: CHT Coupling 为每个 active zone 指定总能量源并可选填极耳电流；数据可为常数或已导入的瞬态 profile（.ttab：首行名称/字段数/行数/周期标志，次行字段须含 time），可勾 Use Same Settings for All Zones 一套数据赋全部 active zone。
aliases: [CHT Coupling, FMU-CHT Coupling, CHT-Related Parameters, Energy Source Mapping, .ttab transient profile]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L96393-#L96442"
related: ["[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池-时间与事件排程Profile文件格式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-CHT与FMU-CHT耦合热源设置

> 覆盖：§31.2.3.4.1 Inputs for the CHT Coupling Method 与 §31.2.3.4.2 FMU-CHT Coupling Method（#L96393-#L96442）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.8%20Model%20Parameters%20Tab—CHT%20Coupling%20Method.jpg)
图31.8：CHT Coupling 方法的 Model Parameters 页，按电池 active zone 填 total Energy Source，并可在考虑被动区焦耳热时填 Tab Electric Current。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.9%20Model%20Parameters%20Tab—FMU-CHT%20Coupling%20Method.jpg)
图31.9：FMU-CHT Coupling 方法的 Model Parameters 页，含 Define Output Parameter-Tcell 与 Energy Source Mapping 输入。

## CHT Coupling 方法

需指定两项 CHT-Related Parameters #L96399-#L96403：

| 参数 | 是否必填 | 含义 | 出处 |
|:---|:---:|:---|:---:|
| total Energy Source | 每个 active zone 必填 | 各电池 active zone 的总能量源 | #L96401 |
| Tab Electric Current | 仅当考虑被动区焦耳热时 | 被动区焦耳热的极耳电流 | #L96403 |

- **数据类型**：两项均可为常数或任何已导入的瞬态 profile；选常数则在相邻字段直接填值 #L96405-#L96407。
- **瞬态 profile 用法**：先按 Reading Profile Files 读入，再在对应 active zone 与 Tab Electric Current 的下拉框选择；格式同内置瞬态 profile（Transient Cell Zone and Boundary Conditions），示例为表格型 `.ttab` #L96409。
- **`.ttab` 文件格式**：首行=profile 名称、字段数、行数、是否周期标志；第二行=字段名（**必须含 time** 才能被正确识别）；其余行=数据 #L96413-#L96417。
- 导入的 profile 保存在 case 文件中 #L96419。
- 电池包中若所有 active zone 用同一热源，勾 **Use Same Settings for All Zones** 只定义一套数据，Fluent 自动用相同单元信息更新全部区域 #L96421。

## FMU-CHT Coupling 方法

1. 在 FMU-Related Parameters 组点击 **Define Output Parameter- Tcell**，Fluent 为每个 active zone 生成一个输出参数（该区平均温度）#L96429-#L96431。
2. 点 **Open FMU Dialog Box…**，用上一步生成的单元平均温度定义 FMU 的输入参数（FMU 文件导入见 Coupled Simulations in Ansys Fluent with Functional Mock-up Unit (FMU) Files）#L96433。
3. FMU 文件导入完成后定义 #L96437-#L96441：
   - **Energy Source Mapping**：为每个电池 active zone 选择一个 FMU 输出参数作为能量源项；
   - **Tab Electric Current**：若计焦耳热则填；与 CHT Coupling 相同，可选常数或已导入的瞬态 profile。

## 边界

- CHT 是直接指定均匀热源，不求解电化学；因此无需 E-Chemistry Model 参数 #L96393-#L96405、#L95843-#L95890。
- `Tab Electric Current` 只在考虑被动区焦耳热时出现/需要；否则留空 #L96403、#L96441。
- `.ttab` 若缺少 time 字段就不会被正确识别为瞬态 profile #L96415。

## 相关

- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
- [[FluentMSMD电池模型-设置流程总览]]
- [[Fluent电池-时间与事件排程Profile文件格式]]
