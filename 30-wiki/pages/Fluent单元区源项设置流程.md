---
type: concept
title: Fluent单元区源项设置流程
question: 在 Fluent 流体区或固体区添加体积源项（质量、动量、能量、湍流、组分等）要按什么步骤设置，单位体积源项值怎么定，符号约定与质量源配套要求是什么？
description: 源项为 fluid zone 体积质量（单/多组分）、动量、能量、湍流等源或 solid zone 能量源；目标 cell 须单独成 zone；启 Source Terms 后点 Edit... 逐个设 none/constant/New Input Parameter...；源项按单位体积、SI，正源负汇；Important 设质量源时其他方程须配相应二次源项。
aliases: [Fluent源项设置, Fluent体积源项, Defining Sources Fluent, Fluent Source Terms]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.7–§7.2.7.2
    lines: "#L43243-#L43406"
related: ["[[Fluent单元区源项类型与单位速查]]", "[[Fluent单元区质量源与能量源配套关系]]", "[[Fluent多孔介质用户输入设置流程]]", "[[Fluent三维风扇区设置流程与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元区源项设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.2.7–§7.2.7.2（#L43243-#L43406）。页型：P-02 操作流程页。

## 目标与前提

当质量（单组分或多组分）、动量、能量、湍流或其他标量源项为已知值时可直接输入；函数依赖复杂的源项用 UDF（Fluent Customization Manual）（《Ansys Fluent User's Guide》#L43245）。前提：要给一个或一组 cell 加源项，必须把这些 cell 放进独立的 zone，再对该 cell zone 施加源项（#L43245）。典型场景：小于一个 cell 的入口（该 cell 单独 fluid zone 设质量源 $\dot m/V=\rho_j A_j v_j/V$、动量源 $\dot m v/V=\dot m v_j/V$，$V$ 为 cell 体积）；火灾等模型未显式定义的热释放（单独 fluid zone 设能量源）；共轭传热的 solid zone 能量源；反应未显式包含的组分源（如烟生成）（#L43247-#L43255）。图7.32 为示意图不引。

## 有序步骤

| 步 | 操作 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | 把源项所在 cell(s) 放进单独 zone | 流体区或固体区均可按需 | #L43245 |
| 2 | Fluid 对话框（p.4995）或 Solid 对话框（p.5007）打开 Source Terms 选项 | 进 Source Terms 标签 | #L43273 |
| 3 | 在 Source Terms 标签点质量/动量/能量或其他源旁 Edit... | 打开 sources 对话框，先定义源项个数 | #L43279 |
| 4 | 每个源在下拉选 none、constant 或 New Input Parameter... | 不设则保持 none（默认）；constant 输常值；New Input Parameter... 输参数 Name 与 Current Value（常数） | #L43281-#L43285 |
| 5 | 确定源项数值 | 源项按单位体积定义：先用 Volume Integrals 对话框（p.5363）求该 zone 的 cell 体积，再换算成每单位体积值；全部 SI 单位 | #L43267、#L43289 |
| 6 | （多组分质量源）设总 Mass 与各组分源 | 最后一个定义组分的源不能显式设，Fluent 用总 Mass 源减其他组分源之和计算；若总源为 0，则 Mass 设 0、非零组分逐项设值 | #L43319-#L43323 |
| 7 | （有质量源时）按需为其他方程补相应源项 | Important：二次源项不自动添加，须按加入/移除流体的性质（速度、温度、混合物组成等）补；能量方程源项须注意焓值定义 | #L43257-#L43259 |
| 8 | 初始化并计算 | 各变量源项子项见 [[Fluent单元区源项类型与单位速查]] | #L43315-#L43407 |

## 完成判据与注意

- 符号约定：所有正源项表示 source（加入），所有负源项表示 sink（移除）；全部源项须 SI 单位（#L43267）。本指南用 source 作 source 与 sink 的通称；通常 source 加速流动、sink 减速流动，一般可用相反符号的 sink 替代 source 得到相反预期（#L43291）。
- 不建议只定义质量源而不定义其他源（#L43287）；质量源加入连续方程时会以参考温度自动在能量方程加对应能量源（无粘 0 K、粘性 298.15 K），见 [[Fluent单元区质量源与能量源配套关系]]（#L43329-#L43331）。
- 复杂函数依赖源项用 UDF（#L43245）。
- 功率/热源在多孔区不按孔隙率折算见 §7.2.3.8.18（#L42905）；源项在三维风扇区的分布源另见 [[Fluent三维风扇区动量源项公式]]。
- 原文第 7.2.7.2 节 TOC 与各子节标题编号一致（7.2.7.2.1–.10）；若干单位分子排版为 m³-s（OCR 连字符即乘点），本页按标准单位写。

## 相关

- [[Fluent单元区源项类型与单位速查]]
- [[Fluent单元区质量源与能量源配套关系]]
- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent三维风扇区设置流程与限制]]
- [[Ansys Fluent User's Guide]]
