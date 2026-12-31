---
type: concept
title: Fluent多孔介质相对渗透率Corey模型公式
question: Fluent 两相多孔流中 Corey 相对渗透率模型怎么算，归一化饱和度与油水两相关系式是什么，湿相/非湿相有哪些输入参数？
description: 相对渗透率描述相饱和度 <100% 时输运该相的能力；Corey 幂律 Kr,q=Kr,q0·S̃q^nq，S̃q=(αq−αqr)/(1−Σαqr)（Fluent 饱和度即相体积分数）；水湿油水：Kr,w=Kr,w0·α̃w^nw、Kr,o=Kr,o0·(1−α̃w)^no；Fluid 对话框选 Corey Model 并设湿相/非湿相参考渗透率、Corey 指数、残余饱和度，或读表。
aliases: [Corey相对渗透率, Fluent相对渗透率, relative permeability Corey, 多孔两相相对渗透率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.16
    lines: "#L42520-#L42662"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔介质毛细压力模型公式]]", "[[Fluent多孔介质毛细压力模型选型与设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质相对渗透率Corey模型公式

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.16（#L42520-#L42662）。页型：P-01 单点断言页。

## 单点断言

Fluent 两相多孔流用 Corey 幂律关联相对渗透率：$K_{r,q}=K_{r,q}^0\widetilde S_q^{n_q}$，归一化饱和度用式7.43 由相体积分数与残余体积分数求得；水湿系统油水两相分别取 $\widetilde\alpha_w$ 的 $n_w$ 次方与 $(1-\widetilde\alpha_w)$ 的 $n_o$ 次方乘各自参考相对渗透率（《Ansys Fluent User's Guide》#L42524-#L42556）。

## 依据与公式

相对渗透率指某相饱和度（体积分数）低于 100% 时输运该相材料的能力；储层工程常用经验模型或实测曲线定相对/有效渗透率；Fluent 为两相多孔流提供 Corey 幂律模型 [27]（#L42522-#L42524）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $K_{r,q}=K_{r,q}^{0}\widetilde{S}_{q}^{n_{q}}$ | （7.42） |
| **文字式** | $\text{相对渗透率}_{r,q}=K_{r,q}^{0}\times\text{归一化饱和度}_{q}^{n_{q}}$ |  |

$K_{r,q}^0$ 参考相相对渗透率，$\widetilde S_q$ 第 q 相归一化饱和度，$n_q$ 第 q 相 Corey 指数（原文符号 OCR 缺）。Fluent 中相饱和度即相体积分数（#L42528-#L42536）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\widetilde{S}_{q}=\widetilde{\alpha}_{q}=\dfrac{\alpha_{q}-\alpha_{qr}}{1-\sum_{q=0}^{n-1}\alpha_{qr}}$ | （7.43） |
| **文字式** | $\text{归一化饱和度}_{q}=\text{归一化体积分数}_{q}=\dfrac{\text{相体积分数}_{q}-\text{残余体积分数}_{q}}{1-\sum_{q=0}^{n-1}\text{残余体积分数}_{q}}$ |  |

$\alpha_q$、$\alpha_{qr}$ 为第 q 相体积分数与残余体积分数（#L42538-#L42540）。水湿系统油水两相（w 水、o 油）（#L42542-#L42554）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $K_{r,w}=K_{r,w}^{0}\widetilde{\alpha}_{w}^{n_{w}},\qquad K_{r,o}=K_{r,o}^{0}\left(1-\widetilde{\alpha}_{w}\right)^{n_{o}}$ | （7.44） |
| **文字式** | $\text{水相相对渗透率}_{r,w}=K_{r,w}^{0}\times\text{水相归一化体积分数}^{n_{w}},\qquad \text{油相相对渗透率}_{r,o}=K_{r,o}^{0}\times\left(1-\text{水相归一化体积分数}\right)^{n_{o}}$ |  |

$K_{r,w}^0$、$K_{r,o}^0$ 分别为湿相与非湿相参考相对渗透率；$n_w$、$n_o$ 两相 Corey 指数（原文变量名 OCR 缺，按式7.44 上下标确定）。

## 适用与输入口径

- Corey 关联常用于近似相对渗透率，尤其水驱型场景；油（非湿相）相对渗透率曲线通常呈 S 形，水（湿相）通常凹向上（#L42556）。
- 若有一相或两相相对渗透率的新表格数据（作为其他求解变量的函数），可用通用文本文件输入表格（Reading Files in Tabular Format p.969）；表格选项须先读含相相对渗透率数据的文本文件（#L42558、#L42616）。
- Fluent 设置：Phase 下拉在 Cell Zone Conditions 任务页或 Fluid 对话框；Fluid 对话框选 mixture→Porous Zone 标签 Relative Permeability 选 Corey Model→下拉选 Wetting/Non Wetting Phase→Apply；再分别选 wetting/non-wetting phase，在对应组设 Minimum Relative Permeability（下限，默认 1.e-8；低值增大相对渗透率阻力影响，助于避免长时模拟饱和度过冲/欠冲；欠冲持续可再调低）、Reference Relative Permeability（$K_{r,w}^0$ 或 $K_{r,o}^0$，仅非表格选项可用）、Corey Exponent、Residual Saturation（仅非表格可用）（#L42560-#L42654）。
- 表格法：选 tabular→Edit...→Table Input 选 Table List 与 Saturation (VOF)、Relative Permeability 列名（#L42610-#L42626）。
- 极少数饱和度仍低于残余饱和度时，可把该相固定于残余饱和度、让另一相正常通过（TUI 命令原文缺失，OCR 待核）；该命令不支持表格法相对渗透率（#L42658-#L42662）。
- 原文提示式7.42–7.44 对任意相成立，但湿相/非湿相定义须谨慎（#L42580-#L42582）。
- 图7.25、图7.26 为 GUI 截图，不引。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔介质毛细压力模型公式]]
- [[Fluent多孔介质毛细压力模型选型与设置流程]]
- [[Ansys Fluent User's Guide]]
