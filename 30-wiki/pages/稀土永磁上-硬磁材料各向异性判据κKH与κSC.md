---
type: concept
title: 稀土永磁上-硬磁材料各向异性判据κKH与κSC
question: 判断一种单轴各向异性材料能否成为永磁体的κKH和κSC判据是什么？
description: 给出单轴各向异性场、κKH与κSC定义及两套判据阈值，并按理想矩形回线说明四种状态与临界点。
aliases:
  - κKH判据
  - κSC判据
  - 硬磁材料判据
domain: 稀土永磁材料
status: draft
confidence: medium
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第1章 1.3.1.1 新材料探索
    lines: "#L479-#L499"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-永磁材料的磁性特征与性能判据]]", "[[稀土永磁上-无稀土永磁候选材料评价]]"]
updated: 2026-12-30
---

# 稀土永磁上-硬磁材料各向异性判据κKH与κSC

## 为什么需要各向异性判据

对永磁材料，除居里温度足够高外，只有饱和磁化强度高才可能获得高 $(BH)_{\max}$；但足够大的各向异性是不可或缺的必要条件（#L479）。单轴各向异性能量密度可写为 $E_{\mathrm{a}}=K_1\sin^2\theta$（$K_1>0$ 为单轴各向异性常数，$\theta$ 为自发磁化强度与易磁化轴的夹角）；$\boldsymbol{M}_{\mathrm{S}}$ 沿易轴时能量最低，偏离时能量增加（#L479）。

- 单轴各向异性场（#L479）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{\mathrm{a}}=\dfrac{2K_1}{\mu_0M_{\mathrm{S}}}$ | （1.3.1.1-1） |
| **文字式** | $\text{单轴各向异性场}=\dfrac{2\times\text{单轴各向异性常数}}{\text{真空磁导率}\times\text{饱和磁化强度}}$ |  |

- 永磁体内禀矫顽力 $H_{\mathrm{cJ}}$ 的理论上限就是 $H_{\mathrm{a}}$；因此 $K_1$ 越大，材料越容易抵抗反磁化（#L479）。

## 两个无量纲判据

- Kneller 与 Hawig 在研究交换弹性磁体时提出 $\kappa_{\mathrm{KH}}$：各向异性常数 $K_1$ 与最大磁能积理论极限 $\mu_0M_{\mathrm{S}}^2/4$ 之比（#L479、#L481）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\kappa_{\mathrm{KH}}=\dfrac{4K_1}{\mu_0M_{\mathrm{S}}^2}$ | （1-2a） |
| **文字式** | $\text{Kneller-Hawig判据}=\dfrac{4\times\text{单轴各向异性常数}}{\text{真空磁导率}\times\text{饱和磁化强度}^2}$ |  |

- Skomski 与 Coey 提出 $\kappa_{\mathrm{SC}}$（#L479、#L483）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\kappa_{\mathrm{SC}}=\left(\dfrac{K_1}{\mu_0M_{\mathrm{S}}^2}\right)^{1/2}$ | （1-2b） |
| **文字式** | $\text{Skomski-Coey判据}=\left(\dfrac{\text{单轴各向异性常数}}{\text{真空磁导率}\times\text{饱和磁化强度}^2}\right)^{1/2}$ |  |

- 两者关系：$\kappa_{\mathrm{KH}}=4\kappa_{\mathrm{SC}}^2$，即 $\kappa_{\mathrm{SC}}=\kappa_{\mathrm{KH}}^{1/2}/2$（#L479）。
- 定性含义：$\kappa_{\mathrm{KH}}\gg1$ 时单轴各向异性主导磁特性，材料显示硬磁特性（k-材料），可成为实际永磁材料；$\kappa$ 很小时由静磁场能主导，显示软磁特性（m-材料）。原文此处 OCR 出现“κ1”字样，符号待核（#L479）。

## 理想矩形磁滞回线的四种状态

单轴各向异性磁体的理想磁滞回线为矩形：$B_{\mathrm{r}}=J_{\mathrm{r}}=\mu_0M_{\mathrm{r}}=\mu_0M_{\mathrm{S}}$，$H_{\mathrm{cJ}}=2K_1/(\mu_0M_{\mathrm{S}})$。按 $\mu_0H_{\mathrm{cJ}}$ 与 $B_{\mathrm{r}}$ 的数值比较分为四种状态（#L485、#L489）：

| 状态 | $\mu_0H_{\mathrm{cJ}}$ 条件（等价形式） | $H_{\mathrm{cB}}$ | $(BH)_{\max}$ | 退磁曲线与不可逆损失 |
|:---|:---|:---:|:---:|:---|
| （1） | $<B_{\mathrm{r}}/2$（$H_{\mathrm{cJ}}<M_{\mathrm{r}}/2$） | $H_{\mathrm{cJ}}$ | $<\mu_0M_{\mathrm{S}}^2/4$ | 第二象限 B–H 曲线在达到理论最大磁能积前弯折，静磁能输出不充分；工作点落入弯折区会产生较大不可逆损失 |
| （2） | $B_{\mathrm{r}}/2\leqslant\mu_0H_{\mathrm{cJ}}<B_{\mathrm{r}}$（$M_{\mathrm{r}}/2\leqslant H_{\mathrm{cJ}}<M_{\mathrm{r}}$） | $H_{\mathrm{cJ}}$ | $\mu_0M_{\mathrm{S}}^2/4$ | 弯折仍存在，但已能容纳对应最大磁能积的矩形；弯折仍可能导致不可逆损失 |
| （3） | $B_{\mathrm{r}}\leqslant\mu_0H_{\mathrm{cJ}}<2B_{\mathrm{r}}$（$M_{\mathrm{r}}\leqslant H_{\mathrm{cJ}}<2M_{\mathrm{r}}$） | $M_{\mathrm{r}}=M_{\mathrm{S}}$ | $\mu_0M_{\mathrm{S}}^2/4$ | 第二象限 B–H 为直线，弯折出现在第三象限；强反向磁场把动态工作点推入第三象限弯折区时产生不可逆损失 |
| （4） | $\mu_0H_{\mathrm{cJ}}\geqslant2B_{\mathrm{r}}$（$H_{\mathrm{cJ}}\geqslant2M_{\mathrm{r}}$） | $M_{\mathrm{r}}=M_{\mathrm{S}}$ | $\mu_0M_{\mathrm{S}}^2/4$ | 第二、第三象限均保持直线，直到 $H_{\mathrm{cJ}}$ 才发生跳转，不存在弯折 |

## 三个临界点与判据阈值

由 $H_{\mathrm{cJ}}=2K_1/(\mu_0M_{\mathrm{S}})$ 与式（1-2a）、（1-2b）可得（#L489）：

| 临界点 | 临界条件 | $\kappa_{\mathrm{KH}}$ | $\kappa_{\mathrm{SC}}$ | $K_1$ |
|:---|:---|:---:|:---:|:---|
| 图1-7（a） | $\mu_0H_{\mathrm{cJ}}=\mu_0M_{\mathrm{r}}/2=\mu_0M_{\mathrm{S}}/2$ | 1 | $1/2$ | $(BH)_{\max}$ |
| 图1-7（b） | $\mu_0H_{\mathrm{cJ}}=\mu_0H_{\mathrm{cB}}=\mu_0M_{\mathrm{S}}$ | 2 | $\sqrt{2}/2$ | $2(BH)_{\max}$ |
| 图1-7（c） | $\mu_0H_{\mathrm{cJ}}=2\mu_0M_{\mathrm{S}}$，$\mu_0H_{\mathrm{cB}}=\mu_0M_{\mathrm{S}}$ | 4 | 1 | $4(BH)_{\max}$ |

由此得到判据（#L489）：

- $\kappa_{\mathrm{KH}}>1$ 或 $\kappa_{\mathrm{SC}}>1/2$：单轴各向异性能满足提供最大磁能积的基本要求，是优良永磁材料的基本条件。
- $\kappa_{\mathrm{KH}}>2$ 或 $\kappa_{\mathrm{SC}}>\sqrt{2}/2$：永磁材料在第二象限稳定工作的必要条件（无外场源的磁路和大多数有源磁路属于此类）。
- $\kappa_{\mathrm{KH}}>4$ 或 $\kappa_{\mathrm{SC}}>1$：即便在第三象限也可稳定工作，足以抵抗很强的外磁场干扰，是优异永磁材料的理想状况。
- 原文对 $\kappa_{\mathrm{SC}}$ 的早期表述曾写“$\kappa_{\mathrm{SC}}>1$ 时可成为实际永磁材料”，与后文临界点推导的基本阈值 $1/2$ 有出入；引用时以后文完整阈值链为准，或回查纸书（#L479、#L489）。

## 说明与限制

- 以上判据基于理想矩形磁滞回线与单轴各向异性、均匀磁化的简化图像；实际材料还受晶粒取向、缺陷、显微结构和温度影响（#L479、#L489）。
- 图1-7 的子图与 OCR 文本对 $\kappa_{\mathrm{KH}}$、$\kappa_{\mathrm{SC}}$ 的部分下标有识别错误；式（1-2a）、（1-2b）、式（1-1a）及三个临界点数值可读（#L479-#L499）。其余公式/表 OCR 待核。

## 相关

- [[稀土永磁材料（上）-总览]]
- [[稀土永磁上-永磁材料的磁性特征与性能判据]]：Br、HcJ、(BH)max 的定义与磁能积上限。
- [[稀土永磁上-无稀土永磁候选材料评价]]：用 κ 判据评价 Alnico5、Fe16N2 等候选材料。
