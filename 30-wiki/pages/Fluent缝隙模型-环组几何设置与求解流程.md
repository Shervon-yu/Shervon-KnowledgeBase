---
type: concept
title: Fluent缝隙模型-环组几何设置与求解流程
question: 在 Fluent 中怎样启用活塞环组缝隙（crevice）模型、快速设置多环几何、在何处调整缝隙源项欠松弛，以及如何用后处理检查缸内质量与压力随曲轴转角的变化？
description: TUI define/models 启用 crevice 并输环组几何；多环快捷：先设1环输其几何，再进 crevice-model-controls 改环数，首环几何自动复制；Solution Controls 可调 Crevice Model Sources 欠松弛（motored engine 用0.8）；crevice-summary 查摘要；后处理画缸质量/缸压vs曲轴转角。
aliases: [crevice model setup, crevice-model-controls, ring pack geometry, crevice-summary, Crevice Model Sources]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §21.3
    lines: "#L75368-#L75459"
related: ["[[Fluent缝隙模型-crev.out数据文件格式与后处理速查]]", "[[Fluent火花模型-启用与火花设置流程]]", "[[Fluent稳态反应流-冷流到点火两步求解]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent缝隙模型-环组几何设置与求解流程

> 覆盖：§21.3 Using the Crevice Model（#L75368-#L75430；图 21.6 活塞环组几何、图 21.7 网格、图 21.8 缸质量、图 21.9 缸压）

## 前提与模型含义

- 缝隙模型用于模拟活塞环组/环岸间隙内的未燃混合气流动与质量交换；该模型给出缸内质量随曲轴转角损失的近似（质量损失率正比于缸压与曲轴箱压力之差，曲轴箱压力在 TUI 中指定）#L75372-#L75382。
- 模型通过 TUI 设置：`define/models` 下启用 crevice model，随后输入 ring pack geometry #L75372、#L75378。

## 操作步骤

1. **启用缝隙模型**：在 TUI `define/models` 菜单打开 crevice model，进入 **crevice-model-controls** 输入环组几何（ring pack geometry）#L75372-#L75378。
2. **快速设置多环（快捷法）**：
   - 先指定**一个环**并按提示输入该环几何 #L75382。
   - 再次进入 `crevice-model-controls`，指定环数（number of rings）#L75382。
   - 系统会把**首环几何自动复制**到其余所有环；之后可按需分别修改各环几何 #L75382。
   - 其余模型参数保留默认值即可 #L75382。
3. **查看/核对几何**：执行 `(crevice-summary)` 打印当前缝隙模型设置与状态，可用它核对所有环岸中间压力 #L75386、#L75394。
4. **欠松弛**：在 **Solution Controls** 中设置 **Crevice Model Sources** 欠松弛因子；对倒拖工况（motored engine）手册推荐默认值 **0.8**（原句默认值即 0.8 适合 motored engine）#L75390。
5. **初始化与求解**：与常规瞬态内燃机算例相同——完成正常初始化后 Run Calculation；配合动网格与曲轴转角时间步（见 §21.3 上游/动网格设置）#L75392。
6. **后处理检查**：
   - 绘制缸内质量与缸内压力随曲轴转角（crank angle）的变化曲线（图 21.8、图 21.9）#L75396-#L75402。
   - 观察缝隙质量损失的影响：若有缝隙质量损失，缸内峰值压力会降低（如图 21.9 所示）#L75402。
   - 顶环岸（top ring land）压力**等于缸压**；中间环岸压力可随时用 `(crevice-summary)` 查询 #L75394、#L75404。
   - 若启用了压力输出数据文件功能，可按 §21.3 数据文件格式读取环岸压力曲线（图 21.10 为环岸压力随曲轴转角变化，见数据文件页）#L75404-#L75430。

## 输出文件（可选）

- 在 `crevice-model-controls` 中可选择把中间压力写入数据文件 **crev.out**，每个新时间步开始时写入；文件列格式、绘制与导入 Fluent 的方法见 [[Fluent缝隙模型-crev.out数据文件格式与后处理速查]] #L75408-#L75430。

## 边界与提示

- 缝隙模型只在瞬态内燃机计算中有意义；须先设好动网格、曲轴转角时间步与内燃机模型（§13/§16）再启用 #L75368、#L75392。
- 曲轴箱压力是外部输入参数（TUI），不是自动求得的缝隙内压力；它决定质量损失率方向与大小 #L75376-#L75382。
- 多环自动复制只在“先设 1 环→再改环数”的顺序下生效；直接首次就填多环需逐环输入 #L75382。
- 欠松弛 0.8 仅是手册对 motored engine 的推荐默认；燃烧工况若出现缝隙源项振荡可再调低，不能保证 0.8 对所有工况最优 #L75390。
- `crevice-summary` 只打印摘要与压力，不会把数据存入结果文件；要曲线化数据需启用 crev.out 或后处理场 #L75386、#L75408。
- 图 21.7 为实验发动机计算网格（论文对比用例），只示意网格布置，不提供可直接套用的几何尺寸 #L75398。

## 相关

- [[Fluent缝隙模型-crev.out数据文件格式与后处理速查]]
- [[Fluent火花模型-启用与火花设置流程]]
- [[Fluent稳态反应流-冷流到点火两步求解]]
