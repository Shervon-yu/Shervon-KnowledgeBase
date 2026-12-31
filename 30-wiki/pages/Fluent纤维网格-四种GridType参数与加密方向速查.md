---
type: concept
title: Fluent纤维网格-四种GridType参数与加密方向速查
question: Fluent 纤维网格的 equidistant、one-sided、two-sided、three-sided 四种类型分别需要哪些参数，精化点位置与 growth factor 如何影响加密方向？
description: §34.6.8：每根纤维是起点到收卷点的直线有限体积网格。equidistant 只给 Number of Cells；one-sided 在注射点按 growth factor 渐变；two-sided 两端各自渐变；three-sided 还在 0–1 相对位置精化点两侧渐变。growth factor >1 加密、<1 粗化。
aliases: [纤维网格, Grid Type纤维, one-sided fiber grid, three-sided fiber grid, Grid Growth Factor at Injection Point]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.6.8 Define Fiber Grids
  lines: "#L102636-#L102682"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维UDF-模板定制编译与属性启用流程]]", "[[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维网格-四种GridType参数与加密方向速查

## 查询对象与口径

每根纤维是连接注射点到收卷点的一条直线，离散为若干有限体积单元；**每根纤维有自己的网格**，在 Set Fiber Injection Properties 的 **Grid Properties** 标签按 `Grid Type` 设置（§34.6.8 #L102636-#L102640）。所有类型先填 **Number of Cells**（每根纤维的单元数），其余参数随网格类型而定（#L102642）。

## 键值表：四种 Grid Type 的参数与加密方向

| Grid Type | 需填参数 | 加密方向/几何含义 | 出处 |
|:---|:---|:---|:---|
| **equidistant** | Number of Cells | 沿纤维等距划分，无渐变 | #L102642 |
| **one-sided** | Number of Cells；**Grid Growth Factor at Injection Point** | 在注射点附近加密：相邻后续纤维单元长度按该因子变化；因子 >1 加密、<1 粗化 | #L102650 |
| **two-sided** | Number of Cells；**Grid Growth Factor at Injection Point**；**Grid Growth Factor at Takeup Point** | 注射点与收卷点两端都按各自 growth factor 加密；>1 加密、<1 粗化 | #L102658 |
| **three-sided** | Number of Cells until Grid Refinement Point；Grid Growth Factor at Injection Point；Grid Growth Factor at Local Grid Refinement Point；**Location of Local Grid Refinement Point** | 第一侧靠注射点；另两侧围绕网格内精化点、按同一比例变化；精化点位置为 **0–1 的无量纲相对纤维长度**；点 Compute 可估算精化点后的网格单元数；growth factor >1 加密、<1 粗化 | #L102668-#L102674 |

## 使用要點

- **Growth factor 方向**：各类型一致，`>1` 表示加密（denser），`<1` 表示变粗（coarser）（#L102650、#L102658、#L102678）。
- **three-sided 的单元数口径**：只填“到网格精化点为止”的单元数；精化点之后由增长因子与相对位置决定，可用 **Compute** 估算之后还会生成多少单元（#L102672-#L102674）。
- **Local Grid Refinement Point 的位置**：是无量纲值，0 到 1 之间表示沿纤维长度（从注射点起）的相对位置（#L102668-#L102674）。
- 手册以图34.7（equidistant）、图34.8（one-sided）、图34.9（two-sided）、图34.10（three-sided）示意四类网格的单元疏密分布；本页转述其几何口径，不嵌图。界面截图（如显示 Compute 按钮的图34.11）不引用（#L102636-#L102682）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维UDF-模板定制编译与属性启用流程]]
- [[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]
- [[Ansys Fluent User's Guide]]
