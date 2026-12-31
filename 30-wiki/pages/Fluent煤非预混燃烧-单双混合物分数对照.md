---
type: concept
title: Fluent煤非预混燃烧-单双混合物分数对照
question: 煤的非预混燃烧可用单混合物分数或双混合物分数方案，两者在精度、收敛速度、输入方式与 Coal Calculator 支持上有何差别，应如何选择？
description: 对照煤单/双混合物分数：双分数分别表征焦炭与挥发分更准确但需运行时多维 PDF 积分；单分数收敛快但较不准。Coal Calculator 可据工业与元素分析自动配置。
aliases: [煤燃烧单混合分数, 煤双混合分数, Coal Calculator, 煤非预混方案选择]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.4.5
    lines: "#L73103-#L73318"
related: ["[[Fluent非预混-次要流启用条件与开销]]", "[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent非预混-液体燃料蒸发蒸气建模规则]]", "[[Fluent非预混-SpeciesModel边界流键值速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent煤非预混燃烧-单双混合物分数对照

> 覆盖：§20.1.4.5（#L73103-#L73318）

## 选择任务与约束

煤同时含焦炭（char，燃烧慢）与挥发分（volatiles，先析出燃烧）。非预混方法必须决定用几个混合物分数来区分二者（#L73103-#L73114）。硬约束：单/双方案受燃料组合影响——若煤与其他气/液燃料异种共燃，煤只能占一个混合物分数，第二种燃料需用另一个混合物分数；若仅有煤，可用双混合分数或单混合分数近似（#L73103-#L73120）。

## 候选与准则对照

| 准则 | 单混合物分数（Single Mixture Fraction） | 双混合物分数（Two-Mixture Fraction） |
|:---|:---|:---|
| 物理表征 | 燃料流同时含挥发分与焦炭（焦炭用 C(s)），视为一股燃料；不能区分焦炭/挥发分释放时序 | primary/fuel stream 表示焦炭（通常 100% C(s)），secondary stream 表示挥发分；可分别给两股流组成，化学更准确 |
| 精度 | 较低；手册明确“更不准确”（less accurate） | 较高（更准确） |
| 计算成本与收敛 | 收敛快很多，无运行时多维 PDF 积分 | 运行时对双混合分数做多维 PDF 积分，计算显著更贵；可启用 Full Tabulation 建 4D/5D 表提速但占内存/磁盘 |
| 输入方式 | Boundary 页直接列物种及质量/摩尔分数，如 C3H8、CO、C(s)；或选 Empirical Fuel 填元素 C/H/O/N/S 与热值/比热（煤经验法） | Species Model 勾选 Secondary Stream；焦炭流与挥发分流分别设组成（可物种级或经验原子分数）；经验燃料选项仅平衡化学可用 |
| 适用情形 | 估算、先跑通收敛、煤与其他燃料异种共燃、或无法给挥发分详细组成 | 仅煤作燃料且需较高精度、希望区分焦炭与挥发分的贡献（推荐精度优先时） |
| 后处理 | DPM Evaporation/Devolatilization（挥发分析出）与 DPM Burnout（焦炭燃尽）变量报告 | 同上；PDF 表额外含次要流维度，峰值内存更大 |

依据：#L73103-#L73120、#L73143-#L73236、#L73629-#L73657。

## 推荐分支

- **精度优先且仅煤燃烧** → 选双混合物分数：Boundary → 选 Secondary Stream，primary=fuel stream（焦炭 C(s) 一般 100% C），secondary=volatiles；或使用 **Coal Calculator** 自动配置经验燃料流与次要流 #L73103-#L73114、#L73271-#L73318。
- **收敛困难/初步估算/煤与气液燃料共燃** → 选单混合物分数：fuel stream 同时给挥发分物种与 C(s)，或采用经验燃料法给 C、H、N、S、O 原子分数与 LCV、比热 #L73121-#L73236、#L73271-#L73298。
- 富燃区经验燃料煤可能出现极低温度导致平衡计算失败：手册建议临时提高热值得到可接受结果，再把“期望热值−调整后热值”的差值作为潜热处理（固体燃料的 latent heat / 液体燃料的 heat of pyrolysis），以维持仿真目标热值 #L73659-#L73664。

## 输入与操作要点

1. **单分数常规法输入**：Species Model → Boundary，组分给如 C3H8、CH4、CO、CO2、C(s)；例：DAF 40% 挥发分（C3H8 与 CO 等摩尔）+60% 焦炭 → C3H8=0.2、CO=0.2、C(s)=0.60（摩尔/质量基按所选口径），换算示意见手册表 #L73143-#L73158。
2. **煤的焦炭物种写作 `C(s)`**，不是原子碳 `C`（原子碳只在经验法可选）；煤组成按无灰基（DAF）定义，灰的物性在材料中选 combusting-particle 类型 #L73143-#L73178、#L73057-#L73070。
3. **煤水分**：可把 H2O(l) 加入燃料组成，或设 H2O 蒸汽但须在 DPM 材料输入计入相应潜热；若用液态水作边界物种须将其从 Excluded Species 列表中移除；Important：煤中水分的释放**不按蒸发模拟**（不同于湿燃烧模型）#L73190-#L73208。
4. **Coal Calculator**（Species Model → Coal Calculator；也可从相关菜单打开）：输入 Coal Proximate Analysis（Volatile、Fixed Carbon、Ash、Moisture 质量分数）、Coal Ultimate Analysis（干无灰基 DAF 的 C、H、O、N 与可选 S 质量分数）、是否用 Secondary Stream、Coal Particle Material Name（默认 `coal-particle`）、Coal As-Received HCV（收到基高位热值）、High Temperature Volatile Yield（高温挥发分析出因子）、Fraction of N in Char (DAF)（供 Fuel NOx 分配） #L73271-#L73298。
5. 点 OK 后 Fluent 自动：写入 Boundary 页经验燃料原子组成并启用 Non-Adiabatic（DPM 所需）；按式 20.4/20.5 计算经验燃料 LCV（启用 Secondary Stream 时同时算挥发分 LCV）；创建 combusting particle 材料并开启 DPM；为 Fuel NOx 设定焦炭氮向 NO 转化与挥发分/焦炭质量分数（但不启用 Fuel NOx 模型）。下一步须点 Table → **Calculate PDF Table** 建表，并创建 DPM 注射；收敛后可再开 NOx 模型做后处理 #L73299-#L73318。
6. 煤燃烧后处理：挥发分析出速率用 `DPM Evaporation/Devolatilization`，焦炭燃尽速率用 `DPM Burnout` 变量 #L73267-#L73270。

## 验证与检查

- 检查 Boundary 页中 C(s) 浓度与经验原子组成之和是否合理；确认非绝热已自动启用，否则 DPM 与 PDF 表不匹配 #L73299-#L73313。
- 建表后在 Table/PDF Table 对话框检查温度与物种分布；若高维表建立失败或内存不足，可改单分数方案 #L73629-#L73657。
- 若采用 Coal Calculator，确认 PF 表建完后才初始化/求解，并已添加煤粒注射 #L73317。

## 相关

- [[Fluent非预混-次要流启用条件与开销]]
- [[Fluent非预混-液体燃料蒸发蒸气建模规则]]
- [[Fluent非预混-SpeciesModel边界流键值速查]]
- [[Fluent非预混燃烧-化学模型选型对照]]
