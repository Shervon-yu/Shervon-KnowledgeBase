---
type: concept
title: Fluent纤维求解控制-方程开关收敛与更新频率参数速查
question: Fluent Fiber Solution Controls 中 Solve、Discretization、Underrelaxation、Convergence Criterion、Check Convergence、Relative Residuals、Iterations、Reporting Interval、Number of Fluent Iterations per Fiber Computation 与 Source Term Underrelaxation 各控制什么？
description: §34.8：可分别启停纤维动量、能量与组分方程并设离散格式、欠松弛；每条方程有独立收敛阈值，所有残差低于阈值才停；Check Convergence 关闭则跑满指定迭代；Reporting Interval=0 只输出最后一步；Flow-Fiber 耦合时设定每多少步 Fluent 迭代更新纤维；源项松弛不影响收敛解。
aliases: [Fiber Solution Controls, Fiber-Controls, fiber reporting interval, Number of Fluent Iterations per Fiber Computation]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.8 Fiber Model Solution Controls
  lines: "#L102844-#L102907"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]", "[[Fluent纤维UDF-模板定制编译与属性启用流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维求解控制-方程开关收敛与更新频率参数速查

## 查询对象与口径

Setup → Models → **Fiber-Controls Edit...** 打开的对话框控制纤维方程求解（§34.8 #L102844-#L102904）。本页按控件名查其作用、取值范围口径与相互影响。

## 键值表：Fiber Solution Controls

| 控件/参数 | 控制什么 | 取值/行为与注意 | 出处 |
|:---|:---|:---|:---|
| **Solve**（方程复选框） | 分别启停纤维 **Momentum**（式22.4）、**Energy**（式22.11）、**Species**（式22.1）方程 | 关闭某方程则该纤维方程不求解 | #L102856-#L102866 |
| **Discretization** | 为每个纤维方程选择离散格式 | 每种纤维方程三选一 | #L102868 |
| **Underrelaxation** | 各纤维方程的欠松弛因子 | 覆盖全部纤维方程 | #L102870 |
| **Convergence Criterion** | 每个方程各自的收敛停止阈值 | 所有残差都低于阈值才停止纤维迭代 | #L102872 |
| **Check Convergence** | 是否比较残差与阈值以判收敛 | **必须打开**才能进行该比较；关闭则一直算到给定的迭代次数 | #L102874 |
| **Relative Residuals** | 用式22.20 计算本次迭代残差相对上一次迭代残差的变化，再与阈值比较判收敛 | 提供相对残差停止口径 | #L102876 |
| **Iterations** | 每次更新纤维方程时执行的纤维迭代次数 | 与耦合更新频率区分 | #L102878 |
| **Reporting Interval** | 打印残差前经过的纤维迭代数 | 设 **0** 时只输出最后一步结果；与流场耦合求解时推荐设 0 | #L102880-#L102884 |
| **Number of Fluent Iterations per Fiber Computation** | 耦合求解时，更新纤维方程前先执行的 Fluent 迭代次数 | 频率越高，纤维-流场交替越频繁 | #L102886 |
| **Source Term Underrelaxation** | 松弛纤维向周围流体的源项交换 | 只影响迭代过程，**不影响收敛解** | #L102888 |

## 完成判据与注意

- 若要靠残差自动停止：Check Convergence 必须打开，且各方程 Convergence Criterion 已设置（#L102872-#L102874）。
- 若希望安静地只在结束时看残差：Reporting Interval 设 0；耦合流场求解时手册推荐此设置（#L102880-#L102884）。
- **Iterations 与 Number of Fluent Iterations per Fiber Computation 是两个不同量**：前者是纤维方程自己的迭代数，后者控制 Fluent 流场迭代与纤维更新的交替频率（#L102878、#L102886）。
- 源项欠松弛只改收敛路径，不会改变最终收敛解（#L102888）；纤维方程开启项与相互作用选项相呼应，见 [[Fluent纤维模型-熔融纺干法纺及物理选项选型]]。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维后处理-位置显示交换项与XY绘图变量速查]]
- [[Fluent纤维UDF-模板定制编译与属性启用流程]]
- [[Ansys Fluent User's Guide]]
