---
type: concept
title: Fluent网格Morpher-变形参数单位口径
question: Fluent Mesh Morpher 的变形参数中，平移/径向位移与旋转角使用什么单位，是否随 case 单位变化？
description: 依据 §52.2.77（#L164830）：Mesh Morpher/Optimizer 的变形参数中，translations 与 radial motions 参数值以米（m）计，rotations 参数值以度（°）计；无论 case 使用何种单位制，这些参数都按米/度口径解释。
aliases: [Mesh Morpher, Mesh Optimizer, 网格变形, translations, rotations, Parameter Bounds]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.77（Mesh Morpher，变形参数与 Parameter Bounds）
    lines: "#L164816-#L164838"
related:
  - "[[Fluent网格Morpher-质量门控与中间保存默认值速查]]"
  - "[[Fluent网格质量评价指标]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent网格Morpher-变形参数单位口径

《Ansys Fluent User's Guide》§52.2.77（#L164816-#L164918）给出 Mesh Morpher/Optimizer 的变形参数及其单位口径。本页为 **P-01 断言页**，只收“变形参数用什么单位、是否随 case 单位变化”这一单点结论；质量门控阈值与中间结果自动保存的默认值见 [[Fluent网格Morpher-质量门控与中间保存默认值速查]]。

## 单点断言

**Mesh Morpher/Optimizer 的变形参数中，平移（translations）与径向运动（radial motions）参数值以米（m）计，旋转（rotations）参数值以度（°）计；无论 case 使用何种单位制，这些参数都按米/度口径解释。**

## 依据

| 变形参数（键） | 单位口径 | 出处 |
|:---|:---|:---|
| 平移（translations）参数值 | 输入值按长度计，单位为**米（m）** | §52.2.77 #L164830 |
| 径向运动（radial motions）参数值 | 输入值按长度计，单位为**米（m）** | §52.2.77 #L164830 |
| 旋转（rotations）参数值 | 输入值按角度计，单位为**度（°）** | §52.2.77 #L164830 |
| 上述单位是否受 case 单位制影响 | **不受影响**：无论 case 使用何种单位，这些变形参数都按上述米/度口径解释 | §52.2.77 #L164830 |

- **Mesh Morpher** 用一组变形参数描述网格变形；参数大小可手动给定、由 Workbench 设计探索给定，或由内置优化器在上下界内搜索（§52.2.77 #L164816-#L164822）。
- **Set Bounds... / Parameter Bounds** 可打开对话框为每个参数定义严格的最小值与最大值；当 Optimizer 选择 Workbench 时该按钮不可用（#L164836-#L164838）。

## 适用范围与边界

- **单位规则只针对本对话框的变形参数条目**：`translations` 与 `radial motions` 用米，`rotations` 用度，且不随 case 单位改变（#L164830）；不要把这一条外推到其他 Fluent 面板。
- 本页不涵盖 Minimum Orthogonal Quality、Save Every、Maximum Number Retained 等质量门控与中间保存控件（另见姐妹页）。
- `Parameter Bounds` 按钮在 Optimizer 选择 Workbench 时不可用（#L164836-#L164838）；本页不展开内置优化器的搜索算法或网格变形算法。

## 相关

- [[Fluent网格Morpher-质量门控与中间保存默认值速查]]：质量阈值、拒绝差质量候选网格及中间 case/data 保存的默认值。
- [[Fluent网格质量评价指标]]：正交质量等网格质量指标的定义与判读。
- [[Fluent求解模式与分析能力范围]]：求解前网格与模型适用性总览。
- [[Ansys Fluent User's Guide]]
