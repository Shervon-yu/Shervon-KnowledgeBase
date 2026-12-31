---
type: concept
title: Fluent单元区质量源与能量源配套关系
question: 在 Fluent 连续方程加质量源时能量方程会不会自动加对应能量源，参考温度是多少；多组分时最后一个组分的质量源怎么定，其他方程的二次源项是否自动添加？
description: 连续方程加质量源时，能量方程会以参考温度自动加对应能量源（无粘流动 0 K、粘性流动 298.15 K）；但其他方程的二次源项不会自动添加，须按加入/移除流体的速度、温度、组成等性质手动添加。多组分时只能显式指定除最后定义组分外的各组分源，最后组分源=Fluent 用总 Mass 源减其他组分源之和求得。
aliases: [质量源能量源配套, Fluent质量源参考温度, Fluent最后组分质量源, secondary sources Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.7.2.1
    lines: "#L43317-#L43331"
related: ["[[Fluent单元区源项设置流程]]", "[[Fluent单元区源项类型与单位速查]]", "[[Fluent多孔介质能量源项不按孔隙率折算]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元区质量源与能量源配套关系

> 覆盖：《Ansys Fluent User's Guide》§7.2.7–§7.2.7.2.1（#L43257-#L43259、#L43317-#L43331）。页型：P-01 单点断言页。

## 单点断言

用户在连续方程加质量源时，能量方程会自动加相应能量源，其参考温度无粘流取 0 K、粘性流取 298.15 K；**其他方程的二次源项不会自动添加**，必须由用户按加入或移除流体的性质（速度、温度、混合物组成等）手动补上；多组分情形只能显式设除最后定义组分外各组分的源，最后组分的源由 Fluent 用指定总 Mass 源减其他组分源之和算出（《Ansys Fluent User's Guide》#L43257-#L43259、#L43319-#L43331）。

## 依据

### 质量源配套（原文 Important，#L43257-#L43259）

由于输运方程采用守恒形式，连续性方程存在用户指定质量源时，其他方程应有对应源项；这些 secondary sources 不自动添加，须按加入/移除流体的 properties（velocity、temperature、mixture composition 等）添加；为能量方程指定此类源项时须考虑焓值的正确定义（参 Fluent Theory Guide 的 The Energy Equation）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dot Q_{auto}=\dot m_{src}\,h(T_{ref}),\qquad T_{ref}=\begin{cases}0\ \mathrm{K}, & \text{inviscid}\\ 298.15\ \mathrm{K}, & \text{viscous}\end{cases}$ | （原文未编号） |
| **文字式** | $\text{自动能量源}_{\text{【W】}}=\text{质量源}_{\text{【kg/s】}}\times\text{比焓}_{h}\left(\text{参考温度}_{ref}\right),\qquad \text{参考温度}_{ref}=\begin{cases}0\ \mathrm{K}, & \text{无粘流}\\ 298.15\ \mathrm{K}, & \text{粘性流}\end{cases}$ |  |

原文 Note 只给参考温度数值，未明写 $\dot Q=\dot m h(T)$ 的乘积形式；上式是“以参考温度加对应能量源”的符号化表达（推断项，依据 #L43331）。实际操作建议：不单设质量源而不设其他源（#L43287）。

### 多组分质量源与最后组分规则（#L43319-#L43327）

- 单组分：直接定义一个 Mass 源，单位 kg/m³·s，出现在连续方程 $S_m$ 项（#L43317）。
- 多组分：除最后定义的组分外，每个组分（例 h2、o2）都可显式输入源；总有 Mass 源项 + 各显式组分源项。因最后组分不可显式输入，Fluent 用指定总 Mass 源减去其他所有组分质量源之和得之（#L43319-#L43323）。
- 原文数值例：氢–空气混合中，h2 源 0.01、o2 源 0.02、氮（最后组分）源 0.015 → h2 输 0.01、o2 输 0.02、Mass 输 0.045（总源=各组分源之和，非 0 时用它反算最后组分）（#L43325）。
- 若总组分源（含最后组分）之和为 0：Mass 源输 0，并把非零的组分质量源分别输入（#L43319-#L43323）。
- 上述规则同样适用于用 UDF 定义组分质量源时每个 cell 内的计算（#L43325）。
- 组分质量源单位 kg/m³·s，出现在化学组分守恒方程 $S_i$ 项（原文引 Theory Guide 式7.1，OCR 编号疑误 #L43327）。

## 适用范围与边界

- 自动能量源的温度仅列两种：无粘 0 K、粘性 298.15 K；原文未给其他流体参考温度取值（#L43331）。
- “二次源项不自动添加”为原文 Important 明确规定（#L43259）；唯一点名自动配套的是能量方程（#L43331）。
- 多孔介质中的能量源项不按孔隙率折算（§7.2.3.8.18 #L42905）。
- 一个质量源可为给“小于 cell 的入口”用单 cell fluid zone 设质量源与动量源（§7.2.7 #L43247）；该情形动量源、能量源仍须按本页规则自行配套。

## 相关

- [[Fluent单元区源项设置流程]]
- [[Fluent单元区源项类型与单位速查]]
- [[Fluent多孔介质能量源项不按孔隙率折算]]
- [[Ansys Fluent User's Guide]]
