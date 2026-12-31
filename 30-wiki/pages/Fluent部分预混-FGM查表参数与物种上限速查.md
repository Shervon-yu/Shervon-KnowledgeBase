---
type: concept
title: Fluent部分预混-FGM查表参数与物种上限速查
question: 部分预混/FGM 在 Table 页算 PDF 查表时要设哪些参数、默认上限与取值规则是什么，AGR 打开后参数如何变化，哪些表轴网格点可以编辑？
description: 查表：无 AGR 时设平均进度变量点数（由小火焰网格定）、进度变量方差点数、Maximum Number of Species（≤200，按最大摩尔分数自动选，仅影响后处理表大小）、非绝热还需平均焓点数与 Minimum Temperature（比系统最低温低10–20 K）；AGR 时设初始/最大网格点数、值/斜率变化比等，且不支持双混合物分数。
aliases: [FGM table parameters, Maximum Number of Species, AGR table, Number of Mean Progress Variable Points, Minimum Temperature]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.4
    lines: "#L74788-#L74869"
related: ["[[Fluent部分预混-预混FGM小火焰参数速查]]", "[[Fluent部分预混-FGM标量输运选择与后处理求解流程]]", "[[Fluent部分预混-FGM PDF表维度与查表后处理流程]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-FGM查表参数与物种上限速查

> 覆盖：§20.3.2.4 前半（#L74788-#L74869；图 20.41 无 AGR 表页、图 20.42 有 AGR 表页 #L74792-#L74796、#L74840）

## 查询对象与口径

Species Model → **Table** 页。部分预混/预混或扩散 FGM 的查表参数；分为 **Automated Grid Refinement（AGR）关闭** 与 **开启** 两组。点 **Calculate PDF Table** 生成查表（在本节末尾与 FGM 标量小节）#L74790、#L74896。

### A：AGR 未启用

| 参数 | 规则 / 默认 | 说明 | 依据 |
|:---|:---|:---|:---|
| Number of Mean Progress Variable Points | 由小火焰网格点数决定（不可随便改） | 计算查表的平均进度变量 c̄ 离散值个数 | #L74800-#L74802 |
| Number of Progress Variable Variance Points | 用户输入 | 进度变量方差 c'²̄ 离散值个数；沿该轴变化通常不如其他轴陡，较低分辨率可接受 | #L74806-#L74808 |
| **Maximum Number of Species** | **最大 200** | 纳入查表的最大物种数；Fluent 自动挑**摩尔分数最大**的物种。密度与比热的 PDF 表值已用全部物种预先算好，因此该输入**不影响收敛行为**；只影响后处理可查物种数。为减小表体积，建议只设到后处理关心的物种数 | #L74810-#L74812 |
| Number of Mean Enthalpy Points | 仅**非绝热**需要 | 平均焓离散点数；强放热体系（如氢/氧火焰）需更多点 | #L74814-#L74816 |
| **Minimum Temperature** | 用户输入；仅**非绝热**可用 | 生成查表的最低温度下限；应取域内预期最低温（如入口或壁温），并设在系统最低温**以下 10–20 K** | #L74818-#L74820 |

### B：可编辑的查表网格点（AGR 关闭时）

默认分布多数算例足够、不建议修改；仅极特殊可改 #L74822-#L74824、#L74838。可编辑的参数轴 #L74826-#L74836：
- Mean mixture fraction；可用 **Use Flamelet Distribution** 沿用 FGM 小火焰网格分布 #L74828-#L74832。
- Progress variable variance。
- Mean mixture fraction variance。
- **Mean progress variable 只能查看、不可编辑** #L74836。

### C：AGR 已启用

| 参数 | 作用 | 依据 |
|:---|:---|:---|
| Initial Number of Grid Points | 平均混合物分数、混合物分数方差、平均焓（非绝热）、平均进度变量与进度变量方差（FGM）的初始网格点数 | #L74844-#L74846 |
| Maximum Number of Grid Points | 表格网格点数上限；值/斜率变化都进入容差或达到最大点数时停止插点 | #L74848-#L74850 |
| Maximum Change in Value Ratio | 相邻点表变量值变化的最大允许比（式 8.28） | #L74852-#L74854 |
| Maximum Change in Slope Ratio | 相邻点表变量斜率变化的最大允许比（式 8.29） | #L74856-#L74858 |
| Maximum Number of Species | 查表中存储的最大物种数 | #L74862-#L74864 |

**硬限制：Automated Grid Refinement 不可用于双混合物分数（two mixture fractions）** #L74866-#L74868。

## 操作与检查

1. 在 Table 页先确认 AGR 开关；关闭时按 A 组填参数，必要时对可编辑轴改网格；开启时按 C 组填参数并接受 AGR 自动加密 #L74798-#L74869。
2. 非绝热/非绝热 FGM 务必设 Number of Mean Enthalpy Points 与 Minimum Temperature（后者 10–20 K 低于预期最低温）#L74814-#L74820。
3. 为控制表体积把 Maximum Number of Species 限到后处理关心的最大物种（≤200）；设定过小不影响流场/温度收敛，因为密度与比热已用全物种预计算 #L74810-#L74812。
4. 检查/生成：**Calculate PDF Table**；若结果异常查小火焰与表网格分辨率是否足够 #L74896。

## 边界与易错点

- 双混合物分数（次要流）问题无法用 AGR；须关闭 AGR 并手工设定表网格 #L74866-#L74868。
- Minimum Temperature 只在非绝热模型出现；绝热模型无此项，也无需焓点数 #L74814-#L74820。
- Maximum Number of Species 设太小会导致后处理缺物种，但不应期望它改善或恶化收敛（收敛用表含全物种预计算密度/比热）#L74812。
- 对 Mean progress variable 不能手改网格点，只能调小火焰进度变量网格（预混 FGM 参数页）#L74836、#L74640-#L74642。
- 表网格参数改动后必须重新 **Calculate PDF Table**；后续 FGM 标量选择须在算表之前完成（见流程页）#L74888-#L74896。

## 相关

- [[Fluent部分预混-预混FGM小火焰参数速查]]
- [[Fluent部分预混-FGM标量输运选择与后处理求解流程]]
- [[Fluent部分预混-FGM PDF表维度与查表后处理流程]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
