---
type: concept
title: Fluent自定义场函数-SI单位口径与面值限制
question: 为什么含边界或面值量的自定义场函数可能给出错误结果，它与 Fluent Expressions 在插值顺序和可用性上有何不同？
description: §42.5：CFF 全部以 SI 单位求值，节点值由相邻单元值平均；它先算单元值再插值到表面，不能直接算面值，故对称边界热流可能显示非零，fv 类量应改用 Expressions。CFF 先将单元值插到节点再计算，Expressions 先计算再插值到节点，陡梯度处有差异；模型相关函数仅在模型激活时计算。
aliases: [CFF vs Expressions, 自定义场函数面值限制, Custom Field Function interpolation, CFF fv]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §42.5 Custom Field Functions
  lines: "#L122220-#L122385"
- book: Ansys Fluent User's Guide
  section: §42.5.3 Sample Custom Field Functions
  lines: "#L122350-#L122380"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent自定义场函数-创建步骤与管理操作]]", "[[Fluent自定义场函数-常数SI单位与上下限]]", "[[Fluent后处理值类型-单元值节点值与面值计算口径速查]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent场变量定义-字母序条目与命名族速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自定义场函数-SI单位口径与面值限制

## 单点结论

**自定义场函数（CFF）不能直接计算面值/边界值**：它先按单元值口径求值，再把单元值插值回表面；因此对边界/面值量用 CFF 可能得到错误结果（手册示例：热流在对称边界上显示非零值）（§42.5 #L122234）。评价任何带 **fv** 标志的边界或面值量时，应改用 **Expressions（Fluent Expressions Language）**（§42.5 #L122234）。

## CFF 的求值规则与后果

| 规则 | 手册表述 | 后果/示例 | 出处 |
|---|---|---|---|
| **单位** | 所有 CFF 以 **SI 单位**求值并存储；求解器变量自动换算，常数须手工按 SI 输入 | 输入常数时不能沿用当前显示单位（如 bar、mm） | §42.5 #L122230-#L122232 |
| **节点值** | CFF **没有显式节点值**；所有节点值由周围单元值平均得到 | 与 §42.1.2 通用节点值规则不同，不享有 bnv 显式节点值 | §42.5 #L122232 |
| **面值** | CFF **不直接计算面值**，而是先算 cell values，再用 cell values 插值回表面 | 对边界/面值量可能不正确；例如对称边界上热流显示非零 | §42.5 #L122234 |
| **边界/面值量的正确工具** | 用 **Expressions** 求值任何边界或面值量（Field Variables 表中带 **fv** 标志者） | 涉及壁面热流、壁面剪切等 fv 量时优先 Expressions | §42.5 #L122234 |
| **模型相关性** | 含模型相关函数（如能量方程启用时的 temperature）的 CFF，仅在这些模型仍然激活时才被计算 | 读入其它模型设置的 case 后该 CFF 可能不被求值/不可用 | §42.5.3 #L122378-#L122380 |

## CFF 与 Expressions 的插值顺序差异（§42.5 #L122236）

| 方法 | 求值顺序 | 在陡梯度下的表现 |
|---|---|---|
| **Custom Field Function** | 先把**单元值插值到节点**，再按定义进行计算 | 先平均后运算：对非线性函数（如乘积、比值、幂）会在梯度陡的区域与 Expressions 出现可见差异 |
| **Expressions** | 先按表达式定义**计算单元值**，再把结果插值到节点 | 先运算后平均；手册指出两种顺序的差异在单元值梯度陡峭时可见 |

- 两者不是同一个数值实现；同一公式做成 CFF 或 Expression，在激波、边界层、相界等陡梯度区显示值可能不同，比较时须说明所用工具（§42.5 #L122236）。
- 若需引用已建的 report definition 作为 CFF 输入，注意该 CFF 定义无法导出到文件（§42.5.1.2 #L122320；详见 [[Fluent自定义场函数-创建步骤与管理操作]]）。

## 相关

- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent自定义场函数-常数SI单位与上下限]]
- [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]
- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]
