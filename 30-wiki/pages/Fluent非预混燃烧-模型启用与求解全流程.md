---
type: concept
title: Fluent非预混燃烧-模型启用与求解全流程
question: 在 Fluent 2024 R2 中启用非预混燃烧模型，从选择化学描述到计算、求解和后处理要经过哪些有先后依赖的步骤？
description: 依据 §20.1 全节：非预混燃烧从开启湍流与能量、在 Species Model 选化学描述和绝热选项，到建立边界物种与 PDF 查表、求解流场的完整流程。
aliases: [非预混燃烧流程, Non-Premixed Combustion workflow, 非预混建模步骤]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1
    lines: "#L72547-#L74247"
related: ["[[Fluent非预混燃烧设置步骤]]", "[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent扩散小火焰-生成与导入流程]]", "[[FluentPDF查表-表参数与完全制表流程]]", "[[Fluent非预混后处理-变量类别与名称速查]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混燃烧-模型启用与求解全流程

> 覆盖：《Ansys Fluent User's Guide》§20.1 Modeling Non-Premixed Combustion（#L72547-#L74247）

## 目标与前提

用混合分数方法完成一个湍流非预混（扩散）火焰的稳态或非稳态计算：先由化学模型生成/导入小火焰并建立 PDF 查表，再求解流场得到平均混合物分数与方差，最后由查表反演温度与组分浓度（#L72547-#L72582、#L73629-#L73643）。

前提（§20.1.1.1 #L72595-#L72607）：

- 先在 Viscous Model 中启用湍流模型；非预混模型只在湍流模型激活时可用（#L72595、#L74058-#L74062）。
- 仅**压力基求解器**可用，密度基求解器不支持（#L74058-#L74062）。
- 非绝热燃烧须开启 Energy 方程；存在辐射换热时同时启用 Radiation 模型（#72595-#L72607）。
- 非绝热问题若需计入压力变化对密度的影响，须在 Species Model 的 PDF Options 中勾选 Compressibility Effects（#L74058-#L74062、#L74120-#L74132）。

## 有序步骤

1. **设定问题类型**（Species Model → Chemistry 选项卡，Setup → Models → Species Edit；#L72609-#L72625）。选择 Non-Premixed 或 Partially Premixed；化学描述选 Chemical Equilibrium、Steady Diffusion Flamelet、Unsteady Diffusion Flamelet 或 Diesel Unsteady Flamelet；再选 Adiabatic 或 Non-Adiabatic；仅平衡模型另有 secondary stream 与 empirical fuel/secondary 选项。

![图20.6 Species Model 对话框 Chemistry 选项卡](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.6%20The%20Species%20Model%20Dialog%20Box%20·Chemistry%20Tab.jpg)

*图 20.6：Species Model 对话框的 Chemistry 选项卡，非预混问题类型（化学描述、绝热/非绝热、次要流与经验燃料）在此选择（#L72609-#L72625）。*

2. **选化学描述并准备小火焰**（#L72627-#L72649）。
   - Equilibrium：无需小火焰文件，直接用平衡化学。
   - Steady Diffusion Flamelet：导入已有小火焰文件，或导入 CHEMKIN 机制生成小火焰；需要生成时进入步骤 3。
   - Unsteady Diffusion Flamelet：须先有收敛的稳态扩散小火焰解，再启用非稳态（#L72873-#L72904）。
   - Diesel Unsteady Flamelet：仅内燃机瞬态惰性条件下使用（#L72905-#L72968）。

3. **（仅稳态扩散小火焰且自行生成时）计算小火焰**（Flamelet 选项卡 → Calculate Flamelets；#L73383-#L73460）。填写火焰面网格点数、最大小火焰数、初始标量耗散、标量耗散乘子与步长，或启用 Automated Grid Refinement；算完可保存小火焰（File → Write → Flamelet...，§20.1.6.3 #L73497-#L73501）。

![图20.16 Species Model 对话框 Flamelet 选项卡](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.16%20The%20Species%20Model%20Dialog%20Box%20·Flamelet%20Tab.jpg)

*图 20.16：Species Model 的 Flamelet 选项卡，稳态扩散小火焰的网格、标量耗散与自动加密参数在此输入（#L73397-#L73460）。*

4. **定义各股气流的化学边界组分**（Boundary 选项卡；§20.1.4 #L73003-#L73062）。非预混只输入燃料流、氧化剂流及（若有）次要流的物种组成，中间物种和产物由化学模型确定；默认边界物种为 ch4、h2、jet-a<g>、n2、o2。导入小火焰时此步由文件决定、不适用（#L72639-#L72647）。

5. **生成 PDF 查表**（Table 选项卡 → Calculate PDF Table；§20.1.7 #L73557-#L73643）。在平均混合物分数、方差（非绝热再加平均焓或热损失/增益；双混合分数另加次要流参数）上积分，得到平均密度、温度、组分质量分数等；绝热单混合分数平衡表计算最快，非绝热+多小火焰最慢（#L73629-#L73643）。

6. **设定非预混边界条件**（Setup → Boundary Conditions；§20.1.10 #L73970-#L74013）。在入口/出口设平均混合物分数与方差（有次要流时设次要流均值与方差）；一般燃料入口 f̄=1、氧化剂/次要入口 f̄=0，入口方差通常取 0。非绝热还在各入口/壁面设热边界，入口温度应与建表时输入一致。

7. **求解流场**（§20.1.12 #L74032-#L74138）。先初始化流场；f̄ 与 f'2̄ 默认初值为 0（推荐，一般不应设非零初值）；残差列出现 fmean、fvar（双混合分数另有 psec、pvar）。温度大变密度大变是难收敛主因，可对密度欠松弛（#L74114-#L74118）。收敛后由 PDF 查表得到平均温度与各物种质量分数（#L74152-#L74211）。

8. **求解与后处理**（§20.1.14 #L74152-#L74247）。输出平均混合物分数、方差、fvar 生成项、标量耗散、温度、密度、物种质量/摩尔分数与 RMS 等变量；必要时用 PDF Table 对话框检查温度与物种查表分辨率（§20.1.7.4 #L73673-#L73737）。

## 完成判据与注意

- 完成判据：PDF 表计算成功并在控制台报告；流场残差收敛且 fmean/fvar（及 psec/pvar）稳定；用 PDF 表后处理能显示合理的温度与组分分布（#L73629-#L73643、#L74152-#L74211）。
- 若从旧 case 启动，打开非预混时 Fluent 会警告并关闭不兼容模型，并使用所选 PDF 文件；同名 PDF 文件在 case 文件中只记录一次，读 case 时自动重读，TUI 下路径不全可能导致自动读取失败（#L74060-#L74086）。
- 双混合分数含运行时多维 PDF 积分，计算量显著高于单混合分数；可启用 Full Tabulation 预计算 4D/5D 表（§20.1.7.1 #L73647-#L73657）。
- 初始或读取已有数据后发现焓低于 PDF 表下限，可启用 PDF 表稳健数值处理（§20.1.13 #L74140-#L74150）。

## 相关

- [[Fluent非预混燃烧设置步骤]]：既有简版步骤页（覆盖前段要点）。
- [[Fluent非预混燃烧-化学模型选型对照]]：四种化学描述与绝热/非绝热的选型。
- [[Fluent非预混-次要流启用条件与开销]]、[[Fluent非预混-富燃可燃极限RFL规则]]。
- [[Fluent扩散小火焰-生成与导入流程]]、[[Fluent稳态扩散小火焰-计算与自动网格加密流程]]。
- [[FluentPDF查表-表参数与完全制表流程]]、[[Fluent非预混-求解欠松弛默认值与调整建议]]。
- [[Fluent非预混后处理-变量类别与名称速查]]。
