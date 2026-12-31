---
type: concept
title: Fluent多孔介质毛细压力模型公式
question: Fluent Eulerian 多相多孔介质可选哪几种毛细压力子模型，各自公式、参数与适用过程是什么，Capillary Pressure 定义与默认值如何？
description: 多孔介质毛细压力 Pc=Pnw−Pw（式7.45），为润湿相饱和度函数；Fluent 可选 Brooks-Corey（默认 Pe=440 Pa）、Van-Genuchten（默认 Pg=667 Pa、ng=2.68）、Leverett J、Skjaeveland（含渗吸与混合润湿）及表格法，前三者仅一次排驱。
aliases: [Fluent毛细压力模型, Fluent Brooks-Corey, Fluent Van-Genuchten, Fluent Leverett J, Fluent Skjaeveland]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.17–§7.2.3.8.17.4
    lines: "#L42664-#L42765"
related: ["[[Fluent多孔介质毛细压力模型选型与设置流程]]", "[[Fluent多孔介质相对渗透率Corey模型公式]]", "[[Fluent多孔介质用户输入设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质毛细压力模型公式

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.17–§7.2.3.8.17.4（#L42664-#L42765）。页型：P-01 单点断言页。

## 单点断言

Fluent 在 Eulerian 多相多孔介质中把毛细压力作为润湿相附加源项处理，可选 Brooks-Corey、Van-Genuchten、Leverett J-Function、Skjaeveland 或表格法；前三者限于一次排驱（primary drainage），描述渗吸（如水驱）及混合润湿系统须用同时含排驱/渗吸的 Skjaeveland 模型（《Ansys Fluent User's Guide》#L42666、#L42742-#L42744）。

## 定义（式7.45–7.46）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c}=P_{nw}-P_{w}$ | （7.45） |
| **文字式** | $\text{毛细压力}_{\text{【Pa】}}=\text{非润湿相压力}_{\text{【Pa】}}-\text{润湿相压力}_{\text{【Pa】}}$ |  |

$P_{nw}$、$P_w$ 为非润湿相、润湿相压力；低流动压力与高体积分数下毛细压力是显著驱动力（#L42668-#L42672）。孔隙尺度上取决于孔隙几何（尺寸/分布）、界面张力与润湿性（接触角）；宏观尺度一般假设为润湿流体饱和度函数（#L42674-#L42678）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c}=P_{c}\left(S_{wetting}\right)=P_{c}\left(\alpha_{wetting}\right)$ | （7.46） |
| **文字式** | $\text{毛细压力}_{\text{【Pa】}}=f\left(\text{润湿相饱和度}\right)=f\left(\text{润湿相体积分数}\right)$ |  |

其值常由测量或关联式得到（#L42678）。

### Brooks-Corey（式7.47–7.48）

一次排驱（多孔介质初始饱和水、油相侵入）下（#L42700-#L42710）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c,q}=P_{e}\left(S_{eq}\right)^{-1/n_{b}}$ | （7.47） |
| **文字式** | $\text{毛细压力}_{c,q,\text{【Pa】}}=\text{入口压力}_{e,\text{【Pa】}}\times\text{归一化饱和度}_{eq}^{-1/n_{b}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{eq}=\alpha_{eq}=\dfrac{\alpha-\alpha_{q}^{\min}}{\alpha_{q}^{\max}-\alpha_{q}^{\min}}$ | （7.48） |
| **文字式** | $\text{归一化饱和度}_{eq}=\text{归一化体积分数}_{eq}=\dfrac{\text{体积分数}-\text{最小体积分数}_{q}^{\min}}{\text{最大体积分数}_{q}^{\max}-\text{最小体积分数}_{q}^{\min}}$ |  |

$\alpha_q^{\min}$、$\alpha_q^{\max}$ 为相 q 最小、最大体积分数（饱和度）；默认 $\alpha_q^{\min}=\alpha_{qr}$（残余饱和度）、$\alpha_q^{\max}=1$；为避免毛细压力无穷大，$\alpha_{eq}$ 限制为大于 0.001（#L42706-#L42708）。需入口压力 $P_e$ 与孔尺寸参数 $n_b$（原文该参数符号 OCR 缺）；Fluent 默认 $P_e=440\ \mathrm{Pa}$（$n_b$ 数值原文缺失），适用于砂中空气–水流动 [29]（#L42710，OCR 待核）。

### Van-Genuchten（式7.49）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c,q}=P_{g}\left[\left(S_{eq}\right)^{-1/m_{g}}-1\right]^{1/n_{g}}$ | （7.49） |
| **文字式** | $\text{毛细压力}_{c,q,\text{【Pa】}}=\text{入口压力}_{g,\text{【Pa】}}\times\left[\text{归一化饱和度}_{eq}^{-1/m_{g}}-1\right]^{1/n_{g}}$ |  |

$P_g$ 入口压力，$n_g$ 孔尺寸分布参数，$m_g=1-1/n_g$（原文 OCR 印作 $1-\gamma_{ng}$，按标准式校，#L42718，OCR 待核）；Fluent 默认 $P_g=667\ \mathrm{Pa}$、$n_g=2.68$，适用于砂中空气–水流动 [29]（#L42718）。

### Leverett J-Function（式7.50–7.53）

Leverett 把 Washburn 孔隙尺度毛细压力式扩展为宏观模型，提出平均孔半径用孔隙率与渗透率表示（#L42722-#L42724）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{p}=\sqrt{\dfrac{8K_{e,q}}{\gamma}}$ | （7.50） |
| **文字式** | $\text{平均孔半径}_{p,\text{【m】}}=\sqrt{\dfrac{8\times\text{有效渗透率}_{e,q,\text{【m²】}}}{\text{孔隙率}}}$ |  |

由 Washburn 式类比提出无量纲 J 函数 [85]（#L42726-#L42730）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $J\left(S_{q}\right)=J\left(\alpha_{q}\right)=\dfrac{P_{c,q}}{\sigma\cos\theta_{q}}\sqrt{\dfrac{K_{e,q}}{\gamma}}$ | （7.51） |
| **文字式** | $J\left(\text{饱和度}_{q}\right)=J\left(\text{体积分数}_{q}\right)=\dfrac{\text{毛细压力}_{c,q,\text{【Pa】}}}{\text{表面张力}_{\text{【N/m】}}\times\cos\text{接触角}_{q}}\times\sqrt{\dfrac{\text{有效渗透率}_{e,q,\text{【m²】}}}{\text{孔隙率}}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $J\left(S_{q}\right)=a\left(S_{q}\right)^{b}$ | （7.52） |
| **文字式** | $J\left(\text{饱和度}_{q}\right)=\text{拟合参数}_{a}\times\left(\text{饱和度}_{q}\right)^{\text{拟合参数}_{b}}$ |  |

$\sigma$ 表面张力，$\theta_q$ 润湿角/接触角，$a$、$b$ 拟合参数（原文变量符号 OCR 缺，#L42734）。Fluent 采用 Fuel Cell Module 同式（#L42736-#L42738）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c,q}=\begin{cases}\sigma\cos\theta_{q}\sqrt{\dfrac{\gamma}{K_{e,q}}}\left[1.417\left(1-\alpha_{q}\right)-2.12\left(1-\alpha_{q}\right)^{2}+1.263\left(1-\alpha_{q}\right)^{3}\right], & \theta_{q}\le90^{\circ}\\[2mm] \sigma\cos\theta_{q}\sqrt{\dfrac{\gamma}{K_{e,q}}}\left[1.417\alpha_{q}-2.12\alpha_{q}^{2}+1.263\alpha_{q}^{3}\right], & \theta_{q}>90^{\circ}\end{cases}$ | （7.53） |
| **文字式** | $\text{毛细压力}_{c,q,\text{【Pa】}}=\begin{cases}\text{表面张力}_{\text{【N/m】}}\times\cos\text{接触角}_{q}\times\sqrt{\dfrac{\text{孔隙率}}{\text{有效渗透率}_{e,q,\text{【m²】}}}}\times\left[1.417\left(1-\text{体积分数}_{q}\right)-2.12\left(1-\text{体积分数}_{q}\right)^{2}+1.263\left(1-\text{体积分数}_{q}\right)^{3}\right], & \text{接触角}_{q}\le90^{\circ}\\ \text{表面张力}_{\text{【N/m】}}\times\cos\text{接触角}_{q}\times\sqrt{\dfrac{\text{孔隙率}}{\text{有效渗透率}_{e,q,\text{【m²】}}}}\times\left[1.417\text{体积分数}_{q}-2.12\text{体积分数}_{q}^{2}+1.263\text{体积分数}_{q}^{3}\right], & \text{接触角}_{q}>90^{\circ}\end{cases}$ |  |

### Skjaeveland（式7.54）

用两流体对润湿性对称的处理，同时含排驱与渗吸分支 [145]（#L42742-#L42744）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $P_{c,q}=\dfrac{c_{w}}{\left(\left(\alpha_{q}-\alpha_{qr}\right)/\left(1-\alpha_{qr}\right)\right)^{a_{w}}}-\dfrac{c_{nw}}{\left(\left(1-\alpha_{q}-\alpha_{pr}\right)/\left(1-\alpha_{pr}\right)\right)^{a_{nw}}}$ | （7.54） |
| **文字式** | $\text{毛细压力}_{c,q,\text{【Pa】}}=\dfrac{\text{润湿相系数}_{w}}{\left(\left(\text{体积分数}_{q}-\text{残余体积分数}_{q r}\right)/\left(1-\text{残余体积分数}_{q r}\right)\right)^{\text{拟合指数}_{w}}}-\dfrac{\text{非润湿相系数}_{nw}}{\left(\left(1-\text{体积分数}_{q}-\text{残余体积分数}_{p r}\right)/\left(1-\text{残余体积分数}_{p r}\right)\right)^{\text{拟合指数}_{nw}}}$ |  |

$P_{c,q}$ 为第 q 相毛细压力，$a_w$、$a_{nw}$ 拟合参数，$c_w$、$c_{nw}$ 常数，$\alpha_q$、$\alpha_p$ 为两相体积分数（下标 w/nw 分别润湿/非润湿相）；曲线正部由 $c_w,a_w$ 定义，负部由 $c_{nw},a_{nw}$ 定义；式7.54 原文 OCR 第二项印作 $c_w,a_w$，据正文“正部 c_w,a_w；负部 c_nw,a_nw”校正为 $c_{nw},a_{nw}$（#L42748-#L42750，OCR 待核）。默认值 [145] 为 $c_w=9.\mathrm{e}5$、$c_{nw}=9.\mathrm{e}5$、$a_w=0.05$、$a_{nw}=0.05$（原表参数名 OCR 丢失，按正文顺序排列，#L42760-#L42765，OCR 待核）。改变 $c_w,a_w$ 可移动交叉点（保持 $c_{nw},a_{nw}$ 不变）；估计残余油饱和度可进一步增加曲线灵活性（#L42758）。图7.27 为整页图不引。

## 适用范围与边界

- Eulerian 多相模型下可选毛细压力子模型；毛细压力效应作为润湿相附加源项建模（#L42666、#L42680）。
- 适用过程：Brooks-Corey、Van-Genuchten、Leverett J 仅一次排驱；水驱等需描述渗吸；混合润湿储层需兼具排驱/渗吸的 Skjaeveland（#L42742-#L42742）。
- 实际输入、表格与后处理见 [[Fluent多孔介质毛细压力模型选型与设置流程]]；相对渗透率配套见 [[Fluent多孔介质相对渗透率Corey模型公式]]。

## 相关

- [[Fluent多孔介质毛细压力模型选型与设置流程]]
- [[Fluent多孔介质相对渗透率Corey模型公式]]
- [[Fluent多孔介质用户输入设置流程]]
- [[Ansys Fluent User's Guide]]
