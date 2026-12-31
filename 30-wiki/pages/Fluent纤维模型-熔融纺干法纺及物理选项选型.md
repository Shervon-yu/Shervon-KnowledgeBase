---
type: concept
title: Fluent纤维模型-熔融纺干法纺及物理选项选型
question: Fluent 连续纤维模型何时选熔融纺（Melt Spun）或干法纺（Dry Spun），何时启用与周围流场交互、横向阻力、纤维辐射交互和纤维黏性加热？
description: §34.4.1–§34.4.5 选型：聚合物可熔融而不热破坏选 Melt Spun，可溶剂液化或工艺含溶剂选 Dry Spun；流动受纤维强影响选交互；错流冷却/干燥重要选 Include Lateral Drag；P-1/DO 下可考虑纤维辐射交互；高拉伸速率且大黏度时可考虑黏性加热。
aliases: [Melt Spun Fibers, Dry Spun Fibers, Interaction with Fluent, Include Lateral Drag, Fiber Viscous Heating]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.4 Fiber Models and Options
  lines: "#L102182-#L102247"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维传递系数-可选关联式与常数单位速查]]", "[[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]", "[[Fluent纤维材料-单一fluid口径与物性字段速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维模型-熔融纺干法纺及物理选项选型

## 选择任务与约束

在 Setup → Models → **Continuous Fiber Spinning Edit...** 打开的 Fiber Model 对话框中，先按纺丝工艺选 **Melt Spun Fibers** 或 **Dry Spun Fibers**，再按物理重要性决定是否启用周围流场交互、横向阻力、纤维辐射交互与黏性加热（§34.4 #L102184-#L102234）。所有选择最终影响纤维方程保留哪些项、与流场如何耦合，不能只按默认值一路确定。

## 候选 × 准则对照

| 选项 | 适用条件（选它的判据） | 作用/建模后果 | 失效/边界 | 出处 |
|:---|:---|:---|:---|:---|
| **Melt Spun Fibers** | 聚合物可熔融而不发生热破坏 | 熔融态挤出、冷却固化的纺丝；使用熔纺粘度模型 | 不适合受热先破坏的聚合物 | #L102212-#L102218 |
| **Dry Spun Fibers** | 聚合物可用合适溶剂液化，或工艺本身含溶剂/聚合物混合物 | 溶剂挥发干燥；使用溶剂连续性、气液平衡与潜热等干纺模型 | 需 solvent 与溶剂蒸气组分 | #L102212-#L102218 |
| **Interaction with Fluent**（与周围流场交互） | 纤维对周围流场有强烈影响 | Fluent 迭代时纤维方程与流场方程交替求解；源项只在 Fluent 计算中计算 | 不启用则不考虑流场被纤维改变（仅单向） | #L102222 |
| **Include Lateral Drag**（横向阻力） | 横向/错流阻力重要，主要出现在错流中冷却或干燥 | 对周围流场计入横向阻力，按圆柱错流估计（引用式22.30） | 纤维方程不考虑 lateral drag，因此**不建模纤维横向弯曲** | #L102226 |
| **Fiber Radiation Interaction**（纤维辐射交互） | 使用 P-1 或 DO 辐射模型并需考虑辐射对纤维加热/冷却；DO 下还可计入纤维对 DO 的影响 | 启用 DO 后还可能需在 Properties 组输入纤维发射率 Emissivity | 未使用 P-1/DO 时不可选；DO 情形见 UDM 流程中的初始化注意 | #L102230 |
| **Fiber Viscous Heating**（黏性加热） | 高拉伸速率且纤维黏度大，粘性加热重要 | 在纤维能量方程（式22.12）中计入黏性加热 | 拉伸速率低或黏度小时可忽略 | #L102234 |

## 推荐分支

1. 先判材料/工艺：**能熔融而不热破坏 → Melt Spun；靠溶剂液化或工艺含溶剂 → Dry Spun**（#L102212-#L102218）。
2. 纤维显著改变周围气相流动 → 勾 **Interaction with Fluent**，让流场与纤维双向耦合；不勾时纤维方程不与流场迭代耦合（#L102222）。
3. 错流冷却/干燥中横向阻力不可忽略 → 勾 **Include Lateral Drag**；同时记住该模型不追踪纤维横向弯曲（#L102226）。
4. 有辐射传热且使用 P-1/DO → 可启用 **Fiber Radiation Interaction**；用 DO 时还涉及 `fm_src_dom` 与发射率（#L102230）。
5. 高拉伸速率 + 大黏度 → 启用 **Fiber Viscous Heating**（#L102234）。

## 验证与检查

- 选择类型后，材料对象须对应：熔纺/干纺的聚合物、溶剂与相关物性见 [[Fluent纤维材料-单一fluid口径与物性字段速查]]。
- 若启用辐射交互并使用 DO，须按 [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] 先为 DO 分配内存；相互作用与传热/传质关联式见 [[Fluent纤维传递系数-可选关联式与常数单位速查]]。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维传递系数-可选关联式与常数单位速查]]
- [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]
- [[Fluent纤维材料-单一fluid口径与物性字段速查]]
- [[Ansys Fluent User's Guide]]
