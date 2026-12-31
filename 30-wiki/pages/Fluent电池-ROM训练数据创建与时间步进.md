---
type: concept
title: Fluent电池-ROM训练数据创建与时间步进
question: Battery ROM Tool Kit 的 ROM Data Creator 页如何选 LTI/SVD、定义 ROM 输入与输出参数、设置瞬态时间步进和停止条件并运行训练？
description: ROM Data Creator 选 ROM Type（LTI 或 SVD）；ROM Input Parameters 定义 Volume Heat（可选 Add as a Group 均分或 Add Individually，组可 Edit Group Value）、Face Heat Flux、Face Temperature。
aliases: [ROM Data Creator, ROM Input Parameters, ROM Output Parameters, Time Stepping Method, Run Training]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97601-#L97755"
related: ["[[Fluent电池-BatteryROMToolKit原理与入口]]", "[[Fluent电池-LTI-ROM矩阵生成与SVD-ROM后处理]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-ROM训练数据创建与时间步进

> 覆盖：§31.2.3.6.4.1 Create ROM Training Data (ROM Data Creator Tab)（#L97601-#L97755）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.30%20The%20Select%20Volumes%20Dialog%20Box.jpg)
图31.30：Select Volumes 对话框，输入热源值并从不选列表添加体积区（作为组参数或单独参数）。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.31%20The%20Value%20Distribution%20Dialog%20Box.jpg)
图31.31：Value Distribution 对话框，为组参数中各体积实体分别指定热源分配值。

## 步骤

1. **ROM Type**：选 `LTI` 或 `SVD` #L97605。
2. **ROM Input Parameters**（适用处）定义可能的热源 #L97607-#L97637：
   - 点 **Volume Heat…** → Select Volumes：填热源 Value；选体积区点 **Add as a Group**（组参数，热源值均分到组内各体积实体）或 **Add Individually**（各自独立参数，各得该值）；Remove 移除；组参数可 Edit Group Value… 在 Value Distribution 中逐区改分配 #L97609-#L97627。
   - 同理定义 **Face Heat Flux…**（经表面热流）、**Face Temperature…**（表面温度），其在 Select Faces 对话框选面 #L97633-#L97637。
3. 若 Model Options 启用 Enable Joule Heat in Passive Zones，可勾 **Input Tab Current for Joule Heat** 并输电流边界值，以求解电势方程 #L97639。
4. （仅 LTI-ROM）**LTI-ROM Output Parameters** 选择几何实体和/或 report definitions 以在训练后获得 #L97641-#L97667：
   - 平均温度（体积、表面、线）；点温度（点）；特定变量的温度响应（report definitions）；
   - Cell Zone Average…（体积区，选中组可 Show Group Entities… 查看所含单元区）、Face Zone Average…、User Surface Average…、User Point…、Report Definition…。
5. （仅 SVD-ROM）在 SVD-ROM Output Parameters 组点 **Exported Temperature Zone…**，在 Select Exported Temperature Zones 选择要导出温度信息的区域 #L97669。
6. **Transient Setup** 指定时间推进参数与停止条件 #L97671-#L97733：
   - Time Stepping Method 选 **parametric（默认）** 或 **file**；
   - parametric：Parameters 组填 Initial Time Step Size、Max Time Step Size、Time Step Increment Factor、Number of Time Steps（用相同步长的步数）、Max Iterations per Time-Step；Stop Condition 组填 Max Time，以及 Max dT_duration/T_range to Stop（在指定时间跨度内温变占温度范围之比，对所有监测温度检查；若均低于阈值，训练在 Max Time 前提前停止）；Reset to Default Settings 可复位；
   - file：指定含三列的文件——time step、number of time steps、maximum iterations per time step；每行为一次时间推进事件，用不同事件控制变步长。
7. **File Saving Frequency**（可选）：分别对 Volume Heat Run、Face Heat Run、Face Temperature Run、Joule Heat Run（若启用）设保存频率；例如 4 个体积热参数、频率 1 → 4 个 case 全保存；频率 2 → 只保存 2 个；默认不保存 #L97734-#L97744。
8. 点 **Run Training**：工具对每个已定义 ROM 输入参数依次运行瞬态 CFD 仿真；训练运行数=ROM 输入参数总数 #L97746-#L97748。

## 时间步进规则与输出位置

- 每个训练仿真从初始时间步长出发跑指定步数；随后时间步长乘以增量因子再跑指定步数；如此循环直到总时间达 Max Time 或满足停止条件 #L97750。
- 全部运行结束后结果保存在工作目录的 **LTI**（LTI-ROM）或 **SVD**（SVD-ROM）文件夹；可导入 Ansys Twin Builder 运行 ROM 仿真（教程联系技术支持）；LTI-ROM 可直接用 LTI-ROM Generation 工具生成的文件 #L97754。

## 相关

- [[Fluent电池-BatteryROMToolKit原理与入口]]
- [[Fluent电池-LTI-ROM矩阵生成与SVD-ROM后处理]]
- [[FluentMSMD电池模型-设置流程总览]]
