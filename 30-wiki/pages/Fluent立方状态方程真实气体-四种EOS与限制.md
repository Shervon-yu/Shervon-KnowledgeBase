---
type: concept
title: Fluent立方状态方程真实气体-四种EOS与限制
question: Fluent 立方状态方程有哪四种，各自需要哪些临界参数、公式差异是什么，在边界、燃烧与多相上有什么限制？
description: 依据 §8.16.3.1–§8.16.3.2，对比 Redlich-Kwong、Soave-RK、Peng-Robinson、Aungier-RK 的参数需求与 α(T) 公式（eq8.75–8.87），并列出边界/燃烧/多相限制。
aliases: [立方状态方程, Redlich-Kwong, Soave-Redlich-Kwong, Peng-Robinson, Aungier-Redlich-Kwong]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.3.1
    lines: "#L51860-#L51917"
  - book: Ansys Fluent User's Guide
    section: §8.16.3.2
    lines: "#L51918-#L51981"
related: ["[[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]", "[[Fluent立方EOS偏离函数与混合物伪临界混合规则]]", "[[Fluent立方EOS真实气体-输入步骤与亚临界相态]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent立方状态方程真实气体-四种EOS与限制

## 限制（§8.16.3.1，`#L51860-#L51917`）

- 进出流边界仅 **pressure-inlet、mass-flow-inlet、pressure-outlet**；密度基不兼容 NRBC（需压力基）。
- 与 **Eulerian 多相模型兼容**；与 DPM 兼容（液滴/多组分颗粒未计近临界现象，液滴温度宜低于 T_lim=0.9Tc，见 [[Fluent真实气体与DPM液滴-适用温度与沸点切换]]）。
- 不可用燃烧模型：premixed、inert、composition PDF transport；可用 species transport（finite rate/eddy dissipation；**Dimension Reduction 不可用**）。
- 可用 non-premixed 与 partially-premixed（须在 Species Model 启用 Compressibility Effects）；用 non-premixed 时：经验流（empirical streams）不可用（经验物种无法定义临界性质）；凝聚相物种如 h2o\<l\>、c\<s\> 不支持，须在生成 PDF 表前放入 excluded species 列表；partially-premixed 的层流火焰速度按理想气体处理。
- 亚临界接近/低于相穹顶时**不模化两相流**，须选用汽或液其中之一；亚临界与超临界状态可在同一模拟共存。

## 一般压力式（§8.16.3.2，`#L51918-#L51981`）

$P=\dfrac{RT}{V-b+c}-\dfrac{\alpha(T)}{V^2+\delta V+\varepsilon}$（8.76）；P 绝对压力 Pa、V 摩尔体积、T K、R 通用气体常数。系数 α、b、c、δ、ε 由 Tc、Pc、ω（及 Vc）确定，α 随温度变化。

| 模型（原文名） | 参数需求 | 关键公式 |
|---|---|---|
| Redlich-Kwong（RK） | **2 参数**：Tc、Pc | 原始式 $P=\frac{RT}{V-b}-\frac{\alpha_0}{V(V+b)T_r^{0.5}}$（8.75）；α(T)=α₀/(T/Tc)^0.5（8.77）；α₀=0.42747R²Tc²/Pc（8.78）；b=0.08664RTc/Pc（8.79）；δ=b，ε=0 |
| Soave-Redlich-Kwong（SRK） | **3 参数**：Tc、Pc、ω（偏心因子） | α(T)=α₀[1+n(1−(T/Tc)^0.5)]²（8.80）；n=0.48+1.574ω−0.176ω²（8.81）；α₀、b 同 8.78/8.79；δ=b，ε=0；用于汽、超临界、液；石油天然气业常用 |
| Peng-Robinson（PR） | **3 参数**：Tc、Pc、ω | α₀=0.457247R²Tc²/Pc（8.82）；b=0.07780RTc/Pc（8.83）；α(T) 同 8.80 形式，n=0.37464+1.54226ω−0.26992ω²（8.84）；δ=2b、ε=−b²、c=0；液体密度预测有优势 |
| Aungier-Redlich-Kwong（ARK） | **4 参数**：Tc、Pc、Vc、ω | α(T)=α₀(T/Tc)^−n（8.85）；n=0.4986+1.1735ω+0.4754ω²（8.86）；α₀、b 同 8.78/8.79；δ=b、ε=0；c=RTc/[Pc+α₀/(Vc(Vc+b))]+b−Vc（8.87）；对近临界汽/超临界及负偏心因子材料有改进 |

## 边界提示

- Density 下拉值：`real-gas-redlich-kwong`、`real-gas-soave-redlich-kwong`、`real-gas-peng-robinson`、`real-gas-aungier-redlich-kwong`（`#L52174-#L52176`）。
- 出处：[[Ansys Fluent User's Guide]] §8.16.3.1–§8.16.3.2。
