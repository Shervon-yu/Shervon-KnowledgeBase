---
type: concept
title: Fluent部分预混-预混FGM小火焰参数速查
question: 生成预混 Flamelet Generated Manifold（FGM）时 Flamelet 页各参数（混合物分数/反应进度网格点数、化学计量标量耗散、自适应网格加密、CHEMKIN 物理空间默认值）分别是什么、默认值多少、何时可编辑？
description: 查表：预混 FGM 需设混合物分数空间与反应进度空间网格点数、化学计量混合物分数处标量耗散（默认 1000/s，仅进度变量空间可用）、UDF 与 AGR 参数（CHEMKIN 物理空间默认初值12、上限250、值比0.5、斜率比0.1），并可编辑网格分布。
aliases: [premixed FGM flamelet parameters, Scalar Dissipation at Stoichiometric Mixture Fraction, FGM AGR, Distribution of Points]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.3.1
    lines: "#L74626-#L74716"
related: ["[[Fluent部分预混-FGM启用与优势与进度变量定义]]", "[[Fluent部分预混-扩散FGM小火焰参数速查]]", "[[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]", "[[Fluent稳态扩散小火焰-计算与自动网格加密流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-预混FGM小火焰参数速查

> 覆盖：§20.3.2.3.1–§20.3.2.3.1.1（#L74626-#L74716）

## 查询对象与口径

Species Model → **Flamelet** 页，Flamelet Type = Premixed Flamelet 时的 Flamelet Parameters（图 20.37 整页图未列名、图 20.38 Distribution of Points）；若 Flamelet Solution Method = **CHEMKIN Physical Space**，部分参数默认值不同 #L74632、#L74680-#L74688。

| 参数 / 控件 | 默认值 | 含义与使用限制 | 依据 |
|:---|:---|:---|:---|
| Number of Grid Points in Mixture Fraction Space | 由 Flamelet 参数输入（无固定数） | 氧化剂（f=0）到燃料（f=1）之间的混合物分数网格点数；预混小火焰在每个混合物分数点都求解，**计算时间随该点数线性增长** | #L74636-#L74638 |
| Number of Grid Points in Reaction Progress Space | 由输入 | 未燃（c=0）到已燃（c=1）之间的进度变量点数；分辨率提高收益大；在 Progress Variable Space 生成小火焰时时间与内存随分辨率增大 | #L74640-#L74642 |
| Scalar Dissipation at Stoichiometric Mixture Fraction | **1000 /s** | 预混小火焰应变率；默认 1000/s 是自由传播（无应变）预混火焰在化学计量混合物分数（当量比1）处标量耗散的近似值；**仅当预混 FGM 在 Progress Variable Space 生成时可用** | #L74644-#L74646 |
| User Defined Flamelet Parameters | 不启用 | 允许挂 UDF 定义标量耗散与平均混合物分数（或进度变量）网格离散 | #L74648-#L74650 |
| Automated Grid Refinement（AGR） | 未启用 | 自适应加密：相邻网格点值变化与斜率变化低于用户容差时插点 | #L74654-#L74656 |
| AGR：Initial Number of Grid Points in Flamelet | 原文式 8.54 默认值（正文该处数值印刷缺失，见注） | 先在粗网格上算稳态解 | #L74658-#L74660 |
| AGR：Maximum Number of Grid Points in Flamelet | **64** | 加密点数上限 | #L74662-#L74664 |
| AGR：Maximum Change in Value Ratio | **0.5** | 值变化比容差 $\varepsilon_v$（式 8.28） | #L74666-#L74668 |
| AGR：Maximum Change in Slope Ratio | **0.5** | 斜率变化比容差 $\varepsilon_s$（式 8.29） | #L74670-#L74672 |
| AGR：Refine flamelet based on | Stoichiometric mixture fraction | 可选 Stoichiometric mixture fraction 或 Specified mixture fraction；选后者须再给加密时求解小火焰的 mixture fraction level | #L74674-#L74676 |
| **CHEMKIN Physical Space 默认值覆盖** | 初值 **12**；上限 **250**；值比 **0.5**；斜率比 **0.1** | 当 Flamelet Solution Method=CHEMKIN Physical Space 且 Premixed Flamelet 时自动改用这组默认值 | #L74680-#L74688 |
| 启动计算 | — | 点 **Calculate Flamelets** 开始预混小火焰计算 | #L74690 |

## 编辑火焰小火焰网格分布

1. 默认分布对多数算例足够、手册建议不要修改；仅极特殊情况需改（可改 mixture fraction，及无 AGR 时的 reaction progress variable）#L74692-#L74694。
2. 点对应参数旁的 **Edit...**，打开 **Distribution of Points** 对话框，显示 Stoichiometric f 与默认网格点分布（图 20.38）#L74700-#L74706。
3. 勾选 **Edit Distribution** 后编辑所选参数的网格点值 #L74710。
4. 导出：**Write Grid to File...** 存为 XY plot 文件格式的 ASCII 文件，网格点对为“点编号 值”以空格分隔 #L74712。
5. 读回：**Read Grid from File...** 导入先前保存的网格点文件 #L74714。
6. 点 **OK** 确认 #L74716。

## 注意与边界

- 初值格点数在原文该句印为“default of .”（数值缺失），只能从 Physics Space 覆盖值（12）推断正常进度变量空间下可能为另一缺省；本表不臆造，使用前应以 Fluent 界面实际显示为准 #L74658-#L74660、#L74680-#L74682。
- 化学计量标量耗散仅在 Progress Variable Space 出现；切到 CHEMKIN Physical Space 时该字段不可用（由物理空间小火焰计算决定）#L74646。
- AGR 默认值在常规与 CHEMKIN Physical Space 下不同（值比 0.5/0.5 vs 0.5/0.1；上限 64 vs 250；初值未知 vs 12），照抄时勿混用 #L74662-#L74688。
- 计算前确保已选对 Progress Variable 定义（§20.3.2.3）并导入合法 CHEMKIN 机制/热力学/输运数据；Calculate Flamelets 后按提示继续 Table 页 #L74604、#L74690、#L74788。

## 相关

- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
- [[Fluent部分预混-扩散FGM小火焰参数速查]]
- [[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]
- [[Fluent稳态扩散小火焰-计算与自动网格加密流程]]
