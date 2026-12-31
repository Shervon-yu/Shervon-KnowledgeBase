---
type: concept
title: FluentSOFC未解析电解质模型-电导率温度式与适用温度
question: Fluent SOFC 未解析电解质模型中电解质离子电阻率随温度变化的表达式是什么，适用温度范围多大？
description: 依据 §32.3.5.1 Eq 32.2：启用 Enable Electrolyte Conductivity Submodel 时，电解质电阻率按 (0.3685+0.002838·e^(10300/T))/100 随温度变化；该相关式仅对 1073 K 至 1373 K 有效；电阻率随温度变化时应启用。
aliases: [SOFC electrolyte resistivity, Eq 32.2, SOFC电导率子模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.5.1
    lines: "#L101222-#L101307"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]", "[[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-电导率温度式与适用温度

> 覆盖：《Ansys Fluent User's Guide》§32.3.5.1（#L101236-#L101246）

## 单点断言

启用 **Enable Electrolyte Conductivity Submodel** 后，电解质离子电导率（或电阻率）随温度按 Eq 32.2 的相关式计算，且原文 Important 明确该式**只在 1073 K 至 1373 K 范围内有效**；若电解质电阻率随温度变化，就应选择该子模型（`#L101238-#L101246`）。原文未标注该式电阻率的单位，本页不补。

## 公式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $resistivity=\dfrac{0.3685+0.002838\,e^{\frac{10300}{T}}}{100}$ | （32.3-1） |
| **文字式** | $\text{电解质电阻率}=\dfrac{0.3685+0.002838\times e^{\frac{10300}{\text{热力学温度}}}}{100}$ |  |

- 符号含义：$T$ 为热力学温度，单位 K（原文适用区间写作 1073 K–1373 K）。常数 0.3685、0.002838、10300、100 均按原文式照录。
- 原文称“ionic conductivity (or resistivity)”，但公式左端明确写作 `resistivity`，故本页按电阻率口径描述，不擅自改写为电导率倒式。
- 原文未注明 `resistivity` 的单位、参考压力/组分依赖与拟合来源；本页只照录相关式与温度适用区间，不补充资料。

## 启用与边界

- 复选框名称：**Enable Electrolyte Conductivity Submodel**；功能：允许电解质离子电导率（或电阻率）随温度变化（`#L101236-#L101238`）。
- 适用温度：**1073 K–1373 K**（`#L101244`）；超出该区间的外推没有任何本节的保证，不应把该式当作全温域物性。
- 原文建议：若电解质电阻率随温度变化，应选择该子模型（`#L101246`）。
- 常电阻率或其他用户定制由材料/ UDF 路径处理（`Resistivity(real T)` 可由用户在 `constit.c` 改写），不在本页展开。

## 相关

- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：Model Parameters 选项卡中各子模型与开关。
- [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]：模型运行前提与加载。
- [[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]：电解质相关 UDM 与后处理。
- [[Ansys Fluent User's Guide]]：原书 §32.3.5.1 Eq 32.2。
