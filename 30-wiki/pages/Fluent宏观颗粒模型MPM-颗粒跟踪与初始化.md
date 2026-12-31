---
type: concept
title: Fluent宏观颗粒模型MPM-颗粒跟踪与初始化
question: Fluent 宏观颗粒模型的 Initialize MPM 初始化流程是什么，会自动建立哪些函数与显示命令？
description: Initialize MPM 的前置注入、一键生成源项并挂接 UDF 的步骤、自动启用 PRESTO!、mpm1/mpm3 显示命令与颗粒进入时间步。
aliases: ["MPM初始化", "Initialize MPM"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.4.7
    lines: "#L84830-#L84887"
related: ["[[Fluent宏观颗粒模型MPM-颗粒跟踪参数速查]]", "[[Fluent宏观颗粒模型MPM-注入类型与属性]]", "[[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-颗粒跟踪与初始化

> 覆盖：《Ansys Fluent User's Guide》§25.4.7（#L84830-#L84887）。页型：P-02 操作流程页。

## 目标与前提
颗粒注入已建立且流场/颗粒场可初始化。

## 有序步骤
按 Initialize MPM 的按钮与命令顺序执行。

### 定义

MPM 对话框的 **Particle Tracking** 标签控制宏观颗粒轨迹方程的求解设置；**Initialize MPM** 标签用于把颗粒源项施加到连续相、初始化颗粒并显示轨迹（《Ansys Fluent User's Guide》§25.4.1 `#L84436`、§25.4.7 `#L84832`）。

### 初始化步骤与效果（§25.4.7）

1. 点击 **Initialize MPM Functions**：建立宏观颗粒相关源项并施加到连续相，同时把相应 UDF 函数挂到 Fluent 求解器（`#L84848-#L84850`）。
2. 该操作向求解器加入两个命令：**mpm1** 在每个迭代步显示颗粒位置；**mpm3** 在每个迭代步以 PNG 写出颗粒位置。可在 Execute Commands 对话框（Solution → Calculation Activities → Execute Commands）中禁用命令或修改报告频率（`#L84852-#L84858`）。
3. **耦合模拟（coupled simulations）**：点击 Initialize MPM Functions 后，压力离散格式自动切换为 **PRESTO!**，以增强求解稳健性（`#L84864`）。
4. 点击 **Initialize Particles** 初始化宏观颗粒，或按常规方式初始化流场；颗粒在下一个计算时间步进入流场（`#L84866-#L84868`）。
5. 计算完成后用 Display Injections... 显示轨迹；颗粒可按 diameter、mass、particle ID、velocity magnitude 着色，选 Particle Velocity Magnitude 时可指定其最小、最大值（`#L84872-#L84886`）。

Initialize MPM 标签还可选择把颗粒数据保存为 Field View 和/或 ASCII 文件、在控制台打印颗粒跟踪告警（`#L84842-#L84844`）。

### 适用范围与边界

- 双向耦合、热量求解和颗粒显示都以正确设置颗粒材料与注入为前提；未指定颗粒比热/初温时热量求解无据可依（`#L84458`）。
- 初始化后压力离散被改为 PRESTO! 是自动行为（`#L84864`）；若手动改回其它格式，手册未说明对 MPM 耦合稳定性的影响。
- 颗粒注入定义见 [[Fluent宏观颗粒模型MPM-注入类型与属性]]。

## 完成判据与注意
初始化后颗粒在下一时间步进入，注意每迭代显示/写图的性能影响。

## 相关
- [[Fluent宏观颗粒模型MPM-颗粒跟踪参数速查]]
- [[Fluent宏观颗粒模型MPM-注入类型与属性]]
- [[Fluent宏观颗粒模型MPM-碰撞沉积与吸引力]]
- [[Ansys Fluent User's Guide]]
