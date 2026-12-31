---
type: concept
title: Fluent非预混燃烧-化学模型选型对照
question: 在 Fluent 非预混燃烧中，平衡化学、稳态扩散小火焰、非稳态扩散小火焰与柴油非稳态小火焰四种化学描述应如何按精度、前提和成本权衡选择？
description: 按物理机制、输入前提、成本与适用场景，对照平衡化学、稳态扩散小火焰、非稳态扩散小火焰与柴油非稳态小火焰，并给出推荐分支。
aliases: [非预混化学模型选择, Non-Premixed chemistry models, 扩散小火焰选型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1
    lines: "#L72547-#L73002"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent扩散小火焰-生成与导入流程]]", "[[Fluent非稳态扩散小火焰-启用前提与初始化规则]]", "[[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]", "[[Fluent非预混-富燃可燃极限RFL规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混燃烧-化学模型选型对照

> 覆盖：§20.1.1–§20.1.3.6（#L72547-#L73002）中化学描述与绝热/非绝热选择的对照。

## 选择任务与约束

任务：在 Species Model → Chemistry 选项卡的 Chemistry 列表里，为湍流非预混燃烧选定化学模型（#L72584-#L72626）。硬前提：湍流模型已启用、仅压力基求解器；非绝热必须开启 Energy 方程并在需要时启用 Radiation（#L72595-#L72607、#L74058-#L74062）。化学模型一经生成 PDF 表即固定，切换化学描述需重算 PDF 表（#L72627-#L72649）。

## 候选与准则对照

| 候选（Chemistry） | 物理机制 | 必须满足的输入前提 | 相对成本 | 最适合的问题 |
|:---|:---|:---|:---|:---|
| Chemical Equilibrium | 由混合物分数直接求平衡物种浓度，含中间物种与离解，比 EDM 更真实 | 提供边界流组成即可，无需小火焰文件；可用次要流、经验燃料 | 最低：绝热单混合分数仅二维表，最快 | 反应足够快、接近化学平衡的扩散火焰；非绝热（含辐射/壁面传热/多股不同温流）亦可 |
| Steady Diffusion Flamelet | 层流扩散小火焰解 + 对混合物分数/标量耗散做 PDF 积分 | 自行生成需 CHEMKIN 机制（≤700 物种）且导入气相机制与热力学数据库；或导入已有标准/CFX-RIF 小火焰文件 | 中：须先算小火焰再建表；绝热或非绝热均支持 | 有限速率化学、需要熄火/非平衡效应且流动统计定常 |
| Unsteady Diffusion Flamelet | 以稳态小火焰解为初值演化解概率方程，捕捉熄火、再燃等瞬态 | 只能从有效稳态扩散小火焰解启用；必须用专用 Initialize Unsteady Flamelet Probability 初始化 | 高：瞬态推进且每步更新小火焰 | 非定常火焰响应、熄火-再燃、需要时间分辨化学 |
| Diesel Unsteady Flamelet | 内燃机压燃条件下逐时间步求瞬态小火焰与 PDF 表，可多小火焰 | 必须 Transient、启用 In-Cylinder 动网格、DPM Interaction with Continuous Phase；导入 CHEMKIN 机制 | 最高：每时间步计算小火焰和 PDF 表 | 柴油机/内燃机喷雾燃烧，含多循环残余气与 EGR |

依据：#L72627-#L72968、#L73629-#L73643、#L72721-#L72812。

## 推荐分支

- 仅关心近平衡扩散火焰、追求速度或需经验燃料/次要流组合 → **Chemical Equilibrium**。富燃侧化学非平衡突出时，启用 Rich Flammability Limit（经验燃料不可用）#L72797-#L72812。
- 需要有限速率但流动统计近似定常 → **Steady Diffusion Flamelet**：已有小火焰则直接 Import；否则 Import CHEMKIN 机制 → Calculate Flamelets → Table（#L72853-#L72872、#L73383-#L73460）。
- 焰面瞬态响应重要（熄火/再燃）→ 先求稳态小火焰，再切换 **Unsteady Diffusion Flamelet** #L72873-#L72904。
- 内燃机缸内柴油喷雾 → **Diesel Unsteady Flamelet**，推荐至少 2 个、多次喷射 ≥3 个小火焰，并设 Diesel Unsteady Flamelet Reset 事件 #L72905-#L73002。
- 绝热 vs 非绝热：系统不含辐射、壁面传热、多股不同温气流、液体燃料/煤颗粒传热 → 可选 Adiabatic；存在任一项 → Non-Adiabatic（#L72651-#L72698）。

## 验证与检查

- 选完模型后检查 Species Model 中 Operating Pressure、边界物种、小火焰文件类型与边界流温度；绝热时温度仅由混合物分数与入口温度确定，不求解能量方程（#L72673-#L72734）。
- 若用双混合分数，确认 Full Tabulation 或接受运行时多维 PDF 积分成本（#L72735-#L72776）。
- 非绝热 + Equilibrium/稳态小火焰需规划焓网格或热损失/增益参数（§20.1.7 #L73557-#L73643）。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent非稳态扩散小火焰-启用前提与初始化规则]]
- [[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]
- [[Fluent非预混-经验燃料流的适用限制与输入]]
- [[Fluent非预混-富燃可燃极限RFL规则]]
