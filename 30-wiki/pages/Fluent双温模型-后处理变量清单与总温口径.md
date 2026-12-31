---
type: concept
title: Fluent双温模型-后处理变量清单与总温口径
question: Fluent 双温模型后处理有哪些 Two Temperature Model 变量，各自定义是什么，Total Temperature 的计算口径有什么变化？
description: §17.5：Two Temperature Model 类别提供平动-转动温度与振动-电子温度、内能及其分量、温度比、振动-电子导热系数与比热、质量平均松弛时间、冻结声速、解离振动源项共 11 项；Total Temperature 定义已调整，采用局部热平衡并由总焓计算，包含振动-电子能量贡献。
aliases: [Two Temperature Model Variables, Vibrational-Electronic Temperature, Frozen Sound Speed, Dissociation Vibration Source, vib-ele-energy]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.5 Modeling Hypersonic Flows Using the Two-Temperature Model
  lines: "#L68139-#L68378"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent双温模型-启用流程与物性混合律设置]]", "[[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent双温模型-后处理变量清单与总温口径

## 计算后可用场变量

运行结束后，可在后处理的 **Two Temperature Model...** 类别下查看以下场变量（§17.5 第13步 #L68327-#L68373）：

| 变量 | 定义/口径 |
|---|---|
| Translational-Rotational Temperature | Theory Guide Eq.5.23 的 T_tr；与 Temperature... 类别的 Static Temperature 等价（#L68329-#L68331） |
| Vibrational-Electronic Temperature | Eq.5.23 的 T_ve（#L68333-#L68335） |
| Internal Energy | 平动-转动能量与振动-电子能量之和；与 Temperature... 类别的 Internal Energy 相同（#L68337-#L68339） |
| Translational-Rotational Energy | 平动与转动能量之和（e_t,s 与 e_r,s，Eq.5.38，#L68341-#L68343） |
| Vibrational-Electronic Energy | 振动与电子能量之和（e_v,s 与 e_e,s，Eq.5.38，#L68345-#L68349） |
| Translational-Rotational over Vibrational-Electronic Temperature | 平动-转动温度与振动-电子温度之比（#L68351-#L68353） |
| Vibrational-Electronic Conductivity | 混合物的振动-电子导热系数（#L68355-#L68357） |
| Vibrational-Electronic Specific Heat | 混合物的振动-电子比热（#L68359-#L68361） |
| Mass-Averaged Relaxation Time | 质量平均的平动-振动松弛时间（#L68363-#L68365） |
| Frozen Sound Speed | 冻结声速，按平动-转动热容比 γ_tr、R 与 T_tr 定义（#L68367-#L68369） |
| Dissociation Vibration Source | 化学反应引起的振动-电子能量变化（Eq.5.28 的 S^cv，#L68371-#L68373） |

## Total Temperature 口径变化

- **Temperature...** 类别中的 **Total Temperature** 定义已调整，以包含振动-电子能量的贡献（#L68375-#L68377）。
- 该总温假定**局部热平衡**，并由总焓计算（#L68377）。
- 因此不能用单温理想气体的总温表达式直接替代双温模型下含振动-电子激发的总温口径；双温输运方程与能量分量详见 Theory Guide。

## 边界

- 上表列出的是 Fluent User's Guide §17.5 明确列出的后处理变量；`vib-ele-energy` 是 Residual Monitors 中可监测的振动-电子能量方程残差标签（#L68319），不是另一个同名场变量。

## 相关

- [[Fluent双温模型-启用流程与物性混合律设置]]
- [[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]
- [[Ansys Fluent User's Guide]]
