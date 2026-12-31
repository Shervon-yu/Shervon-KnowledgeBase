---
type: concept
title: FluentDPM-追踪参数-最大步数与步长因子默认值
question: Fluent DPM 的 Max. Number of Steps、Length Scale 与 Step Length Factor 各控制什么，默认值是多少，超步数时颗粒结局如何标记？
description: 依据 Fluent 2024 R2 用户指南 §24.2.3，给出最大步数稳态默认 50,000、非稳态默认 500，超步数放弃轨迹并标记 incomplete；Length Scale 按 Δt=L/(u_p+u_c) 定步长、越小越准；Step Length Factor 按 Δt=Δt*/λ 定步长、默认 5、越大步长越小；Accuracy Control 开启后二者只用于首步估计。
aliases: [Max. Number of Steps, Length Scale, Step Length Factor, Tracking Parameters, incomplete particle]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78034-#L78103"
related: ["[[FluentDPM-高分辨率追踪-子四面体与重心插值]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]", "[[FluentDPM-Parcel释放方法与粒子数公式]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-追踪参数-最大步数与步长因子默认值

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义

Tracking Parameters 在 Discrete Phase Model 对话框 Tracking 页设置（`Setup → Models → Discrete Phase → Edit...`），用两个量控制颗粒轨迹方程的时间积分：**最大时间步数**（防止颗粒永不出域导致无限跟踪）与**长度尺度/步长因子**（设定每个控制体内的积分时间步长）（§24.2.3，`#L78036-#L78050`）。

## Max. Number of Steps

- 含义：用 Theory Guide 式 12.1 积分单条颗粒轨迹时所允许的最大时间步数；超过则放弃该注射的轨迹计算，把轨迹结局报告为 **“incomplete”**（`#L78058-#L78060`）。
- **默认值：稳态颗粒追踪 50,000，非稳态颗粒追踪 500**（`#L78064`）。
- 若轨迹在域内被报告 incomplete 且颗粒并非无限循环，可增大该值（手册原文此处上限数字在抽取文本中缺失，`#L78064`）。
- 读入旧的非稳态 DPM 案例若告警部分离散相质量 "behind in time"，可用报告的百分比判断是否需增大 Max. Number of Steps（`#L78066-#L78068`）。

## Length Scale 与 Step Length Factor

| 参数 | 公式与含义 | 取值与影响 |
|:--|:--|:--|
| **Length Scale**（勾 Specify Length Scale 时出现） | $\Delta t=\dfrac{L}{u_{p}+u_{c}}$（式 24.2，`#L78072-#L78074`）；$L$ 为长度尺度，$u_p$、$u_c$ 为颗粒与连续相速度 | $L$ 越小，轨迹与传热传质计算越准；即使 L 很大，颗粒进出单元的位置总会被计算（单元一步穿过）；$L$ 与积分步长成正比，等于颗粒再次求解运动方程前走过的距离（`#L78076-#L78080`） |
| **Step Length Factor**（Specify Length Scale 关闭即默认时出现） | $\Delta t=\dfrac{\Delta t^{*}}{\lambda}$（式 24.3，`#L78086-#L78090`）；$\Delta t^{*}$ 为颗粒穿越当前控制体的估计时间，$\lambda$ 为步长因子 | **默认 5**；$\lambda$ 越大积分步长越小；约等于穿过当前控制体所需时间步数（`#L78092`） |

**稳态经验规则**：若想让颗粒推进穿过由 N 个网格单元组成的域，Step Length Factor 与单元数的乘积应约等于 Max. Number of Steps（原文该句数量词在抽取中缺字，`#L78094`）。

**Accuracy Control 开启时**：Step Length Factor 与 Length Scale 仅用于估计**第一次积分步**的步长，其后所有积分步的步长按 Numerics 页指定容差自适应调整（`#L78096`）。

## 相关

- [[FluentDPM-追踪数值格式与AccuracyControl]]：容差与步长细化控制。
- [[FluentDPM-高分辨率追踪-子四面体与重心插值]]：Tracking Option 组中的 High-Res Tracking。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：稳态/非稳态追踪的区别。
