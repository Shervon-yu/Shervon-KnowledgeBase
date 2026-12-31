---
type: concept
title: FluentNOx模型后处理流程
question: Fluent 中启用 NOx 模型并把 NO 等污染物浓度算到收敛的后处理流程是什么？
description: 把 NOx 模型当主燃烧计算的后处理器：先算主燃烧（预混不兼容；用 SNCR 须先加 NH3/尿素 species）；Species→NOx 启用并设路径与燃料流；入口给 NO/HCN/NH3/N2O 质量分数；稳态只开 NO 等 species 方程、瞬态选 Postprocess Pollutants；收敛到残差 1e-6 后看质量分数。
aliases: [NOx postprocessing, NOx后处理, NOx求解步骤]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.1
    lines: "#L75472-#L76035"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.1
    lines: "#L75484-#L75530"
  - book: Ansys Fluent User's Guide
    section: §22.1.2
    lines: "#L75948-#L75968"
related: ["[[FluentNOx模型参数与后处理变量速查]]", "[[FluentNOx湍流PDF模式-混合分数须与Soot一致]]", "[[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]]", "[[Ansys Fluent User's Guide]]", "[[Fluent解耦详细化学污染物后处理流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNOx模型后处理流程

> 覆盖：《Ansys Fluent User's Guide》§22.1（#L75472-#L76035）中的 §22.1.1.1、§22.1.2（#L75484-#L75530、#L75948-#L75968）

## 定义

NOx 在燃烧系统中生成浓度通常很低，故 NOx 化学对预测流场、温度与主要燃烧产物浓度的影响可忽略；最有效的用法是把 NOx 模型当作主燃烧计算的**后处理器**（《Ansys Fluent User's Guide》§22.1.1.1 #L75486）。

## 流程（P-02）

1. **先算主燃烧问题**（常规设置）。两点前置限制：预混燃烧（premixed combustion）模型与 NOx 模型不兼容；若打算用 SNCR 还原 NOx，必须在主燃烧计算中就加入氨 NH3 或尿素 CO(NH2)2（视所用还原剂）作为流体 species，并定义相应 species 注入（#L75490-#L75502）。
2. **启用 NOx 模型并设参数**：`Setup → Models → Species → NOx Edit...`，在 Pathways 选 thermal/prompt/fuel 和/或 N2O intermediate（可带 reburn），为 prompt/fuel 定义燃料流（#L75504-#L75506）。
3. **给流入口边界**定义 NO（以及必要的 HCN、NH3、N2O）质量分数：`Setup → Boundary Conditions`（#L75508-#L75510）。
4. **稳态**：在 Equations 对话框只打开 species NO（以及所选模型需要的 HCN、NH3 或 N2O）的求解，关闭其余全部变量：`Solution → Controls → Equations...`（#L75512-#L75514）。
5. **瞬态**：在 Run Calculation 页选 Postprocess Pollutants，按需调 Max Post Iterations/Time Step（#L75516-#L75518）。
6. **算到收敛**：NO（以及 HCN、NH3、N2O，若求解）species 残差低于 $10^{-6}$（#L75520）。
7. **后处理**：按常规方式生成图形或文字报告查看 NO（及 HCN、NH3、N2O）质量分数；需要时另存新 case 与 data（#L75524-#L75526）。

求解时的补充（§22.1.2 #L75954-#L75966）：若 DPM 已开启（启用了 Interaction with Continuous Phase），把 **DPM Iteration Interval 设为 0**，求解 NOx 期间不做 DPM 迭代；NO 等方程的欠松弛建议先取 1.0，不收敛时再调低；在 Residual Monitors 中把 NO 等收敛准则降到 $10^{-6}$。

## 适用范围与边界

- 前提是 NOx 化学不反作用于主燃烧解；若 NOx 影响不可忽略，后处理法不成立（#L75486）。
- 预混燃烧与 NOx 模型不兼容（#L75492-#L75494）。
- N2O 的 quasi-steady 法不求解 N2O 输运方程，N2O 每迭代更新但 N2O 残差恒显示 0，不必误判为异常（#L75794）。
- 后处理变量类别为 `NOx...`，包括 NO/HCN/NH3/N2O/urea/hnco/nco 的质量分数、摩尔分数、密度、各路径生成率及 RMS of Temperature（#L75972-#L76034）；完整清单见 [[FluentNOx模型参数与后处理变量速查]]。

## 相关

- [[FluentNOx模型参数与后处理变量速查]]
- [[FluentNOx湍流PDF模式-混合分数须与Soot一致]]
- [[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]]
- [[Ansys Fluent User's Guide]]
