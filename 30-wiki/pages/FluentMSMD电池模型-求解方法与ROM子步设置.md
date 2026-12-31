---
type: concept
title: FluentMSMD电池模型-求解方法与ROM子步设置
question: Fluent MSMD 电池模型的四种求解方法（CHT coupling、FMU-CHT、Circuit Network、MSMD）与 Reduced Order Method、Number of Sub-Steps 各如何设置？
description: Solution Method 可选 CHT coupling（每 active zone 直接给均匀热源，按 Joule 热开关解0或1个电势方程）、FMU-CHT（FMU 算热源）、Circuit Network（电路网络算热源）或 MSMD（每迭代解两电势方程）；勾 Reduced Order Method 可加速但须先无 ROM 跑至少3个时间步。
aliases: [Solution Method, CHT coupling, FMU-CHT, Circuit Network, Reduced Order Method, Number of Sub-Steps]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L95843-#L95958"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[FluentMSMD电池模型-BatteryModel对话框结构]]", "[[Fluent电池寿命模型-CalendarLife与AgingTable]]", "[[Fluent电池-CHT与FMU-CHT耦合热源设置]]", "[[Fluent电池-熵热项与dUdT设置]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMSMD电池模型-求解方法与ROM子步设置

> 覆盖：§31.2.3.1 Specifying Battery Model Options（Model Options 页）的主要分组（#L95843-#L95958）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.2%20The%20Battery%20Model%20Dialog%20Box%20·Model%20Options%20Tab.jpg)
图31.2：Battery Model 对话框的 Model Options 页，包含 Solution Method、E-Chemistry Models、Energy Source Options 等分组。

## Solution Method 对照

| 方法 | 热源如何得到 | 电势方程数与适用 | 出处 |
|:---|:---|:---|:---:|
| CHT coupling | 在每个 battery active zone 内指定均匀热源 | 直接输入热源；按是否计被动区 Joule heat 解 0 或 1 个电势方程 | #L95843-#L95890 |
| FMU-CHT Coupling | 均匀热源由 FMU 计算 | 配合 FMU 输入输出参数映射 | #L95843-#L95890 |
| Circuit Network | 由 Fluent 内部电路网络计算均匀热源 | 按 Joule heat 开关解电势方程 | #L95843-#L95890 |
| MSMD | 每迭代解阳极/阴极两个电势方程 | 支持内部短路与两电势；勾 ROM 后加快 | #L95843-#L95958 |

## ROM 与子步

- **Reduced Order Method（ROM）**：勾选后求解加快，但首次使用必须先**不勾 ROM 运行至少 3 个时间步**，生成参考电势场，然后再用 ROM 重算 #L95860-#L95900。
- **Number of Sub-Steps / Time Step**：Circuit Network 或 ROM 方法须设置热与电化学的**时间步长比**（如 10 表示电化学子步长为 CFD 热步长的 1/10）；其他方法不显示此输入 #L95900-#L95940。
- **内部短路**：需要两个电势方程，故只支持 MSMD，不支持 ROM #L95920-#L95958。

## E-Chemistry Models 选型（页面内下拉）

| 模型 | 适用与限制（§31.2.3.1 原文） | 出处 |
|:---|:---|:---:|
| NTGK/DCIR | 经验模型，输入最少；与单电势经验法同基但连续解两电势；动态（惯性）响应不准 | #L95890-#L95958 |
| ECM | 半经验，动态预测能力有限 | #L95890-#L95958 |
| Newman P2D | 最全面物理模型，计算量大、输入多 | #L95890-#L95958 |
| User-defined E-Model | 须在 cae_user.c 提供 user_defined_echem_model() | #L95890-#L95958 |

## 边界

- 用 CHT/FMU-CHT 时热源是均匀热源，不需两电势；若选 MSMD 则两个电势方程会出现在 Equations 列表 #L95843-#L95958、#L98428-#L98436。
- 不用 ROM 也要预留至少 3 个时间步的参考场计算成本；不能用 ROM 计算内部短路 #L95860-#L95958。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[FluentMSMD电池模型-BatteryModel对话框结构]]
- [[Fluent电池寿命模型-CalendarLife与AgingTable]]
