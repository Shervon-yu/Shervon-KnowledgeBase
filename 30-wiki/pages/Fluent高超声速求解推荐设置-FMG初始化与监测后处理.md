---
type: concept
title: Fluent高超声速求解推荐设置-FMG初始化与监测后处理
question: Fluent 高超声速流在求解器设置、FMG 初始化与收敛监测/后处理上有哪些推荐值、回退参数与检查项？
description: §17.10.2–17.10.4：高超声速推荐密度基隐式并启 High-Speed Numerics，反应流用 None-Direct Source，畸变/非结构用 Green-Gauss Node-Based；FMG 默认 5 层，小案例可 3–4 层；CFL 默认 0.75，难收敛降至 0.25。
aliases: [Hypersonic Solver Settings, FMG Initialization, 高超声速最佳实践, Hypersonic Monitoring]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.10 Best Practices
  lines: "#L68613-#L68720"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent高速数值HSN-启用流程与自适应专家模式]]", "[[Fluent伪时间方法-局部与全局时间步及松弛]]", "[[Fluent高超声速物性选型-按最高温度三档]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高超声速求解推荐设置-FMG初始化与监测后处理

## 求解器推荐设置（§17.10.2，#L68637-#L68651）

| 项目 | 推荐 |
|---|---|
| 求解器/形式 | 密度基求解器，**Implicit** 形式 |
| 高速数值 | 启用 **High-Speed Numerics**（HSN） |
| 梯度（非结构、畸变或偏斜网格） | 选 **Green-Gauss Node-Based** |
| 拉伸边界层网格 | 使用增强型 **Convergence Acceleration for Stretched Meshes（e-CASM）** |
| Solution Limits | 复核最大温度等限制；默认最大温度对高超声速极端加热可能过低，导致解被截断、残差停滞 |
| 反应流化学求解器 | 选 **None – Direct Source** |

### 收敛困难时的稳定化手段（#L68653-#L68661）

- 将 **CFL 从 5 降到 1**；
- 将 **Positivity Rate Limit 从 0.2 降到 0.1 或 0.05**；
- 启用 **High Order Term Relaxation（HOTR）**；
- 先用一阶格式启动，流场发展后再切二阶离散。

## FMG 初始化（§17.10.3，#L68665-#L68681）

初始解对高超声速快速收敛与稳健性很重要。**Full Multi Grid（FMG）初始化**在 Standard Initialization 之后执行，可生成改进初值，使 Fluent 可直接从二阶格式启动求解（#L68665）。

| FMG 参数/选项 | 默认或建议 |
|---|---|
| 粗网格层数 | 默认 **5**；单元数 **<100,000** 的小案例建议降到 **3 或 4**（#L68667） |
| CFL | 默认 **0.75**；高超声速可降到 **0.5 或 0.25** 以增强初始化稳健性（#L68669） |
| 每层迭代数 | 降低 CFL 后可将迭代数加倍或乘四补偿（#L68671） |
| viscous FMG | 用于发展边界层并计入等温壁传热效应（#L68673） |
| species-reaction FMG | 计入空气解离或高速燃烧模型的有限速率反应（#L68677） |
| verbosity | 监测 FMG 迭代收敛（#L68679） |

**初值检查**：FMG 后应目视检查初始解；间断虽被重度抹平但应位于预期位置，压力与温度场应有真实量级。若 FMG 发散，检查 Standard Initialization 初值是否合适并采用上述推荐设置（#L68681）。

## 监测与后处理（§17.10.4，#L68685-#L68715）

### 除残差外应监测的量（#L68687-#L68699）

- 气动力载荷（如升力、阻力）；
- 域入口/出口质量通量平衡；
- 等温壁总热流；
- 域内压力、温度、Mach 数最大值；
- 双温模型的振动-电子温度最大值；
- 湍流流场的最大湍流粘性比（turbulent viscosity ratio）；
- 反应流的反应物与产物组分体积平均值。

监测应趋于渐近稳态值；若持续振荡应继续迭代（#L68701）。

### 后处理检查清单（#L68703-#L68715）

1. **激波**：用压力场检查全部激波，尤其壁面与对称边界，必要时增建可视化平面；检查激波后温度升高、振动-电子模式激发与新生组分。
2. **表面量**：等温壁看总热流；催化壁看组分混合；湍流计算检查壁面法向分辨率 y+。
3. **纹影**：用 gray-black 色标看 Schlieren 等值图，必要时调整范围以看清激波。
4. **质量判据**：所有激波阵面应平滑、规则，无跨间断的明显欠/过冲；边界总热流等值线不应出现显著振荡。
5. **网格**：据后处理结果在强梯度处加密、在关注区加 refinement zones；可用 Mesh Adaption（尤其 Aerodynamic Adaption）自动完成。

## 相关

- [[Fluent高速数值HSN-启用流程与自适应专家模式]]
- [[Fluent伪时间方法-局部与全局时间步及松弛]]
- [[Fluent高超声速物性选型-按最高温度三档]]
- [[Ansys Fluent User's Guide]]
