---
type: concept
title: FluentSOFC未解析电解质模型-电化学默认参数速查
question: Fluent SOFC with Unresolved Electrolyte 的 Electrochemistry 选项卡中，交换电流密度、参考摩尔分数、浓度指数与 Butler-Volmer 对称因子的默认值分别是多少？
description: 依据 §32.3.5.2：默认 Anode 交换电流密度 1e+10 Amps、Cathode 100 Amps；H2/O2/H2O 参考摩尔分数均为 1 moles/moles；H2、H2O、O2 浓度指数均为 0.5；阳极/阴极传递系数 α_a、α_c 默认 0.5；温度依赖 I_0 可给 A、B。
aliases: [SOFC Electrochemistry defaults, SOFC交换电流密度, SOFC Butler-Volmer symmetry factors]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.5.2
    lines: "#L101308-#L101334"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-电化学默认参数速查

> 覆盖：《Ansys Fluent User's Guide》§32.3.5.2（#L101308-#L101334）

## 默认值速查（Electrochemistry 选项卡）

| 参数组 | 默认值 | 说明 / 边界 | 出处 |
|:--|:--|:--|:--|
| Anode Exchange Current Density | **1e+10 Amps** | Constant Exchange Current Densities；为 Butler-Volmer 方程（Theory Guide Eq 20.118）中的 $i_0$ | `#L101320` |
| Cathode Exchange Current Density | **100 Amps** | 同上，原文单位写作 Amps | `#L101320` |
| Mole Fraction Reference Values | H2、O2、H2O Reference 均为 **1 moles/moles** | 交换电流密度取得时的组分浓度，用来调整已耗尽反应物的 $i_0$（Eq 20.119–20.121） | `#L101324` |
| Concentration Exponents | H2、H2O、O2 Exponent 默认均 **0.5** | 电化学反应式的化学计量因子，作为 $i_0$ 标度中的指数（Eq 20.120、20.121）；原文该项 H2O 排印为 H20 | `#L101326` |
| Butler-Volmer Symmetry Factors | 阳极传递系数 $\alpha_a$、阴极传递系数 $\alpha_c$ 默认均 **0.5** | 对应 Eq 20.118；源于正逆反应近乎对称的普遍假设，多数情况下默认足够 | `#L101330` |
| Temperature Dependent I_0 | 可选，未给默认 A、B | 勾选后可分别在阳极/阴极指定 A 与 B（Theory Guide Eq 20.122 的速率系数） | `#L101334` |

## 使用提示与边界

- 若修改 Butler-Volmer 对称因子，或存在其他限速反应，原文建议也可考虑改变反应物的浓度指数（`#L101332`）。
- 表中默认值是 §32.3 Unresolved Electrolyte SOFC 的初始值，不是推荐对所有电池固定不变的常数；原文未给出其他电极/温度条件下应取的数值，不补造。
- 交换电流密度、参考摩尔分数、浓度指数与传递系数的理论定义分别引用 Fluent Theory Guide 的 Eq 20.118–20.122，本页只记录对话框默认值与原文解释，不推导公式。
- 与 §32.1 PEMFC 的 Electrochemistry 页不同：本页不包含 Contact Resistance、泄漏电流或电解质参数，那些属其他选项卡。

## 相关

- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：Model Parameters 选项卡及约束。
- [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]：启用时自动切换的求解/材料设置。
- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：另一模块（§32.1）的选项与默认。
- [[Ansys Fluent User's Guide]]：原书 §32.3.5.2。
