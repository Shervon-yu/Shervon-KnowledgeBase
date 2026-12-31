---
type: concept
title: Fluent体积分-报告类型与2D轴对称Sum2Pi速查
question: Fluent 的 Volume Integrals 报告对话框提供哪些报告类型、各需要选什么输入，有哪些特殊限制与输出参数行为？
description: §41.8：Volume Integrals 有 Volume、Sum、Sum*2Pi（仅二维轴对称）、Maximum、Minimum、Volume Integral、Volume-Average、Mass、Mass Integral、Mass-Average；Volume 与 Mass 不选场变量；多相可选 Phase；支持输出参数、Compute、Write。
aliases: [Volume Integrals, Volume Integration, 体积分报告, Sum*2Pi, Volume-Average, Mass-Integral]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.8 Volume Integration; §41.8.1 Generating a Volume Integral Report
  lines: "#L118010-#L118055"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent二维与轴对称积分量-单位深度与弧度口径]]", "[[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]", "[[Fluent参考值-各参考量对应的后处理量速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体积分-报告类型与2D轴对称Sum2Pi速查

## 查询对象与口径

**Volume Integrals** 报告对所选 **cell zones**（单元区）上的指定场变量求体积、和、极值、体积分、体积加权/质量加权平均等量（§41.8 #L118012、#L118020）。入口：**Results → Reports → Volume Integrals → Edit...**（对话框 Figure 41.33，#L118022-#L118026）。各种积分类型的数学定义见 Theory Guide 的 Computing Volume Integrals（#L118012）。

## Report Type 查表（§41.8.1 #L118030）

| Report Type（键） | 是否需选 Field Variable | 特殊限制/口径 | 出处 |
|---|---|---|---|
| **Volume** | 否（跳过场变量选择） | 对所选 cell zones 报告体积；二维/轴对称下体积口径受单位深度/弧度影响，见 [[Fluent二维与轴对称积分量-单位深度与弧度口径]] | #L118030-#L118032 |
| **Mass** | 否（跳过场变量选择） | 报告所选区域质量 | #L118030-#L118032 |
| **Sum** | 是 | 对所选的变量/函数求单元求和 | #L118030-#L118032 |
| **Sum\*2Pi** | 是 | **仅 2D Axisymmetric 算例可用**；非 2D 轴对称时不出现/不可用 | #L118030 |
| **Maximum** | 是 | 所选区域内的最大值 | #L118030-#L118032 |
| **Minimum** | 是 | 所选区域内的最小值 | #L118030-#L118032 |
| **Volume Integral** | 是 | 体积积分 | #L118030-#L118032 |
| **Volume-Average** | 是 | 体积加权平均 | #L118030-#L118032 |
| **Mass Integral** | 是 | 质量加权积分 | #L118030-#L118032 |
| **Mass-Average** | 是 | 质量加权平均 | #L118030-#L118032 |

- 对除 **Volume、Mass** 以外的报告类型，须先在 Field Variable 的上拉列表选**类别**，再在下拉列表选具体**场变量**（#L118032）。

## 其它输入与输出行为

| 项目 | 口径 | 出处 |
|---|---|---|
| **多相流** | 可在 **Phase** 下拉选择感兴趣的**相（phase）或 mixture**；单相流无此步 | #L118034 |
| **Cell Zones 列表** | 选择要计算的单元区；列表中会显示已定义的 **expression volumes**，它们也是体积类计算的合法输入 | #L118036 |
| **Save Output Parameter...** | 打开 Save Output Parameter 对话框，为新输出参数输入名称，或覆盖已有的**同类型**输出参数；Fluent 为新参数自动生成默认通用名（如 parameter-1、parameter-2…） | #L118042-#L118044 |
| **输出参数数量** | 可为该报告类型创建任意多个输出参数；创建后列于 Parameters 对话框 | #L118044 |
| **保存 case 时的等价物** | 若由体积分报告创建输出参数并保存 case 和 data（write），读入该 case 文件时会自动创建一个**等价的 report definition** | #L118046-#L118048 |
| **Compute** | 计算结果同时打印在数值结果栏和 Fluent 控制台；控制台 **Net** 值是对所选 cell zones 列表执行指定计算的结果 | #L118050-#L118052 |
| **Write...** | 把计算结果写入文件；在随后 Select File 对话框指定文件名 | #L118054 |

## 相关

- [[Fluent二维与轴对称积分量-单位深度与弧度口径]]
- [[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]]
- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Fluent参考值-各参考量对应的后处理量速查]]
