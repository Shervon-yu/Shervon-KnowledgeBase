---
type: concept
title: FluentNOx模型参数与后处理变量速查
question: Fluent NOx 模型对话框各标签页有哪些选项和参数，入口边界与后处理输出变量有哪些？
description: NOx Model 对话框按 Formation、各路径参数、Reduction、Turbulence Interaction Mode 分区：列出 Thermal/Prompt/Fuel/N2O/Reburn/SNCR 的选项与参数（Conversion Fraction、Partition Fractions、BET 等）、入口 NO/HCN/NH3/N2O 边界及 NOx 后处理变量类别。
aliases: [NOx Model Dialog Box, NOx参数速查, NOx后处理变量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.1.1.2
    lines: "#L75532-#L75560"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.5
    lines: "#L75644-#L75662"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.6
    lines: "#L75664-#L75678"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.7
    lines: "#L75682-#L75784"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.8
    lines: "#L75786-#L75806"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.9
    lines: "#L75808-#L75820"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.10
    lines: "#L75828-#L75870"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.11
    lines: "#L75872-#L75938"
  - book: Ansys Fluent User's Guide
    section: §22.1.1.12
    lines: "#L75940-#L75946"
  - book: Ansys Fluent User's Guide
    section: §22.1.3
    lines: "#L75970-#L76034"
related: ["[[FluentNOx模型后处理流程]]", "[[FluentNOx湍流PDF模式-混合分数须与Soot一致]]", "[[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNOx模型参数与后处理变量速查

> 覆盖：《Ansys Fluent User's Guide》§22.1.1.2–§22.1.1.12、§22.1.3 的对话框参数与变量查值（#L75532-#L76034）

## 定义

NOx Model Dialog Box 入口：`Setup → Models → Species → NOx Edit...`。所有选项均在 Fluent 界面设置；下表为查表用（P-04）。

## Formation 标签页

| 控件/参数 | 取值与含义 | 出处 |
|:---|:---|:---|
| Pathways → Thermal NOx | 启热力型 NOx | §22.1.1.2 #L75546 |
| Pathways → Prompt NOx | 启快速型 NOx | #L75548 |
| Pathways → Fuel NOx | 启燃料型 NOx；非预混燃烧时需同时启用 DPM 模型才可用 | #L75550-#L75556 |
| Pathways → N2O Intermediate | 经 N2O 中间体的 NOx；须先启用上述其他 NO 模型之一才出现 | #L75558 |
| Number of Fuel Streams | 燃料流数，最多 3 个 | #L75566、#L75582-#L75586 |
| Fuel Stream ID | 选择要定义的燃料流 | #L75590 |
| Fuel tab → Fuel Type | 每流只能选一个：Solid / Liquid / Gas；Gas 仅 Species Transport 启用时可用 | #L75692-#L75700 |
| Fuel Sources | Solid：列出燃烧颗粒材料，决定 char burnout rate $S_c$ 与 volatile release rate $S_{vol}$；Liquid：列出液滴/多组分材料，决定 fuel release rate $S_{fuel}$ | #L75596-#L75602 |
| Fuel Species（Prompt 用） | 每流最多 5 个、所有流合计最多 10 个；各流可设相同或不同燃料 species、碳数、当量比 | #L75604 |
| Fuel Species（Gas） | 所选材料决定气态燃料的 mean limiting reaction rate $\mathfrak{R}_{cf}$，同时用于 prompt NOx | #L75606 |
| NOx Rate（User-Defined Functions 组） | 加载的 UDF 下拉选择 | #L75632 |
| UDF Rate | Add to Fluent Rate（默认，加到 Fluent 标准路径率上）或 Replace Fluent Rate（替换） | #L75634-#L75636 |

## 各路径参数标签页

| 标签页 | 参数/选项 | 取值说明 | 出处 |
|:---|:---|:---|:---|
| Thermal | [O] Model / [OH] Model | equilibrium（平衡）、partial-equilibrium（部分平衡）、instantaneous（用预测 O/OH 浓度）；尿素模型用 [OH] 模型 | #L75646-#L75658 |
| Prompt | Fuel Carbon Number | 每燃料分子的碳原子数 | #L75668 |
| Prompt | Equivalence Ratio | 式22.1：实际燃料-空气比 / 化学计量燃料-空气比 | #L75670-#L75672 |
| Fuel（Gas/Liquid） | N Intermediate | hcn、nh3、hcn/nh3/no | #L75706 |
| Fuel（Gas/Liquid） | Fuel N Mass Fraction | 燃料氮质量分数 kg N/kg fuel | #L75708 |
| Fuel（Gas/Liquid） | Conversion Fraction | 燃料 N 转化为中间体/NO 的质量份额；N Intermediate 默认 1，余下 N 不贡献 NOx | #L75710 |
| Fuel（Gas/Liquid） | Partition Fractions | 选 hcn/nh3/no 时转成 hcn 与 nh3 的份额，余量算 NO；hcn=0 且 nh3=0 等价全部→NO；hcn=0、nh3=1 等价选 nh3 | #L75712-#L75716 |
| Fuel（Solid/Coal） | N Intermediate、Volatile N Mass Fraction、Conversion Fraction、Partition Fractions | 挥发分氮的分布同上 | #L75728-#L75734 |
| Fuel（Solid/Coal） | Char N Conversion | no、hcn、nh3、hcn/nh3/no；选 hcn 或 nh3 要求 N Intermediate 已选同一 species | #L75736 |
| Fuel（Solid/Coal） | Char N Mass Fraction、Conversion Fraction、Partition Fractions | 焦炭氮质量分数、转化份额、分区份额（余量算 NO） | #L75738-#L75742 |
| Fuel（Solid/Coal） | BET Surface Area | 颗粒 BET 内孔表面积 | #L75744 |
| N2O Path | N2O Model | quasi-steady（N2O 残差恒 0，不求解 N2O 输运方程）或 transported-simple（N2O 以输运方程解质量分数） | #L75788-#L75796 |
| N2O Path | [O] Model | 若未选 Thermal NOx 路径，则需在此为 N2O 路径选择 [O] 模型，选项同 Thermal | #L75800 |
| Reduction → Reburn | Reburn Model | instantaneous [CH]（须在问题定义中包含 CH、CH2、CH3）或 partial-equilibrium（须选 Reburn Fuel Species ≤6 个，并给 Equivalent Fuel Type：ch4/ch3/ch2/ch；煤挥发分按 C/H 比选最接近的等效烃） | #L75812-#L75820 |
| Reduction → SNCR | Injection Method | gaseous（气相 NH3/尿素 pollutant species）或 liquid（DPM 液滴/燃烧颗粒/多组分颗粒） | #L75842-#L75850 |
| Reduction → SNCR | SNCR Reagent Species | nh3（氨）或 co<nh2>2（尿素） | #L75856 |
| Reduction → SNCR | Reagent Fraction in Stream | 仅非预混 + 液相注入：还原剂流中还原剂质量分数，其余按水；默认 secondary stream 为还原剂流，主气流作还原剂流用 TUI `define/models/nox-parameters/nox-chemistry` 并在 PDF Stream ID 输 0 | #L75858-#L75860 |
| Reduction → SNCR | Urea Decomposition | 默认 rate-limiting（两步分解，Theory Table 9.3）；或用户指定瞬时分解：只需给 NH3 Conversion（NH3 与 HNCO 混合物中 NH3 摩尔分数，其余为 HNCO，无尿素源） | #L75862-#L75870 |

## Turbulence Interaction Mode 标签页

| 控件 | 取值/规则 | 出处 |
|:---|:---|:---|
| PDF Mode | temperature（温度脉动）；temperature/species（温度 + Species 下拉所选 species 质量分数脉动）；mixture fraction（仅非预混/部分预混可用；瞬时温与浓度取自 PDF 查找表） | #L75880-#L75894 |
| PDF Mode 与 Soot 一致 | 任一 NOx/Soot 对话框选 mixture fraction，则所有相关对话框也必须选 mixture fraction | #L75890-#L75892 |
| mixture fraction 缓存 | 选之则 Fluent 在第一次 NOx 迭代时预先计算并列表 NOx rates，控制台打印 Performing Pollutant PDF integrations... | #L75898-#L75902 |
| PDF Type | beta（Theory 式9.108）或 gaussian（式9.111） | #L75908 |
| PDF Points | 默认 10 为最小值；先以此算到收敛再渐增至 20–25 至关注的污染物不再变化；增大会提高精度也增加计算时间 | #L75910-#L75912 |
| Temperature Variance | 默认 algebraic（式9.114 近似形式）；可选 transported（式9.113，更精确但更贵）；species 方差恒用 algebraic 式9.114 | #L75916-#L75918、#L75938 |
| Tmax Option | global-tmax（默认，流场最大温度）；local-tmax（局部 cell 平均温度 × Tmax Factor）；specified-tmax（各 cell 用输入 Tmax）；user-defined（仅 Formation 的 NOx Rate 选了 UDF 时可用） | #L75920-#L75930 |
| Species | 仅 PDF Mode=temperature/species 出现，选择计入 NOx 生成率的 species 质量分数 | #L75932-#L75934 |

## 入口边界与后处理变量

- 入口边界需指定 Pollutant NO Mass Fraction，必要时还有 Pollutant HCN Mass Fraction、Pollutant NH3 Mass Fraction、Pollutant N2O Mass Fraction；默认入口值为 0，可按燃烧系统给非零值（§22.1.1.12 #L75942-#L75946）。
- 后处理变量均位于变量下拉列表的 `NOx...` 类别（§22.1.3 #L76034）：

| 变量族 | 具体变量（括号内为启用条件） | 出处 |
|:---|:---|:---|
| Mass fraction of Pollutant | no；hcn、nh3（相应 fuel NOx 模型）；n2o（N2O 中间体模型）；urea、hnco、nco（SNCR 尿素注入） | #L75974-#L75986 |
| Mole fraction of Pollutant | 同上七项：no；hcn、nh3（fuel NOx）；n2o（N2O 中间体）；urea、hnco、nco（SNCR 尿素注入） | #L75988-#L76002 |
| 密度 | no Density；hcn Density、nh3 Density（fuel NOx）；n2o Density（N2O 中间体）；urea Density、hnco Density、nco Density（SNCR 尿素注入） | #L76004-#L76016 |
| 生成率 | Rate of no（按各路径：Thermal、Prompt、Fuel、N2O Path、SNCR 可分别绘图）；Rate of hcn、Rate of nh3（fuel NOx）；Rate of n2o（N2O 中间体）；Rate of urea、Rate of hnco、Rate of nco（SNCR 尿素注入） | #L76018-#L76030、#L76034 |
| 温度脉动 | RMS of Temperature：PDF Mode 选 temperature 或 temperature/species 时适用 | #L76032 |

## 适用范围与边界

- 以上为界面取值与可选项速查，不包含各路径的化学动力学方程推导；理论见 Theory Guide 的 NOx Formation 章节（#L75474）。
- UDF 替换/叠加与 Tmax 的 user-defined 见 [[FluentNOx模型后处理流程]] 及 Fluent Customization Manual（#L75642）。
- 煤燃料氮输入换算公式见 [[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]]。

## 相关

- [[FluentNOx模型后处理流程]]
- [[FluentNOx湍流PDF模式-混合分数须与Soot一致]]
- [[Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算]]
- [[Ansys Fluent User's Guide]]
