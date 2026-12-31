---
type: concept
title: Fluent电池-LTI-ROM矩阵生成与SVD-ROM后处理
question: LTI-ROM Generation 页怎样由训练响应文件生成状态空间矩阵、各控制参数含义与输出文件是什么？SVD-ROM Post-Processing 页如何重建温度场？
description: LTI-ROM Generation：在 Response/Input File Location 指定含 Input_PortNames.txt、Input_StepInputValues.txt 及各响应文件的目录。
aliases: [LTI-ROM Generation, State Space Model Min Order, Tolerance for 0-th Order, NonZero StepRes Slop, Thermal_ROM_Matlab.m, SVD-ROM Post-Processing]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97756-#L97817"
related: ["[[Fluent电池-ROM训练数据创建与时间步进]]", "[[Fluent电池-BatteryROMToolKit原理与入口]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-LTI-ROM矩阵生成与SVD-ROM后处理

> 覆盖：§31.2.3.6.4.2 LTI-ROM Generation 与 §31.2.3.6.4.3 SVD-ROM Post-Processing（#L97756-#L97817）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.32%20The%20Battery%20ROM%20Tool%20Kit%20Dialog%20Box%20-%20LTI-ROM%20Generat.jpg)
图31.32：Battery ROM Tool Kit 对话框 LTI-ROM Generation 页，含 Response/Input File Location 与 Control Parameters 控件。

## LTI-ROM Generation（生成状态空间系数矩阵）

系统仿真中 LTI-ROM 通常用状态空间方程求解，本页计算其系数矩阵 #L97758。

1. **Response/Input File Location**：指定响应文件所在目录（手输或 Browse…）#L97766。
2. **Control Parameters** #L97768-#L97798：

| 参数 | 含义与影响 | 出处 |
|:---|:---|:---:|
| State Space Model Min Order | 每个元的最小状态空间阶数；阶数越高越准但计算更久；若填 0，是否忽略其他体积的交叉加热贡献仍取决于 Tolerance for 0th Order | #L97772-#L97774 |
| State Space Model Max Order | 每个元的最大阶数 | #L97776-#L97778 |
| Target Relative Error | 相对误差，决定拟合的状态空间阶数；一般越小阶数越高 | #L97780-#L97782 |
| Tolerance for 0-th Order | 某输入贡献小于该容差×最大贡献时可忽略（如可忽略的交叉加热），显著减小整体模型规模 | #L97784-#L97786 |
| NonZero StepRes Slop | 响应曲线末端斜率如何处理：No / Calculate / Provided；如全绝热边界下阶跃响应永不到稳态而带斜率，可由求解器 Calculate 或 Provided 给指定值 | #L97788-#L97798 |

3. 点 **Generate LTI-ROM**：工具使用指定目录中所有必要文件（含 Input_PortNames.txt、Input_StepInputValues.txt 及全部响应文件）拟合生成状态空间方程矩阵，结果保存为同目录的 **`Thermal_ROM_Matlab.m`**，可用于任何解状态空间模型的系统仿真软件；GUI 设置自动存为 **`Input_ROMconfig.txt`**，以后可用 Load Config… 读回 #L97800-#L97802。
- 更多教程联系技术支持 #L97804。

## SVD-ROM Post-Processing（后处理 SVD-ROM 数据）

用于在 Ansys Twin Builder 中 SVD-ROM 仿真后可视化三维温度场 #L97808-#L97816：

1. 在 SVD-ROM Post-Processing 页，于 **One of Basis File** 输基文件名称或 Browse 选择 #L97812。
2. 在 **Transient Coefficient File** 输瞬态系数文件名或 Browse 选择 #L97814。
3. 可显示各快照时刻重建的温度场，并由 ROM 结果制作动画；详见技术支持教程 #L97816。

## 相关

- [[Fluent电池-ROM训练数据创建与时间步进]]
- [[Fluent电池-BatteryROMToolKit原理与入口]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
