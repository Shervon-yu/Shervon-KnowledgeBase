---
type: concept
title: 稀土永磁上-1比5型R-Co的温度补偿与稀土替代
question: 1:5型Sm-Co磁体如何用Gd、Er等重稀土实现近零剩磁温度系数，Pr、Ce、混合稀土和Cu替代又会怎样改变其永磁性能与工艺？
description: 说明重稀土亚铁磁补偿使αBr趋零的机制与EEC 1:5TC牌号指标，并归纳Pr、MM替代、液相烧结、Cu析出硬化与Ce-Co-Cu-Fe体系的影响。
aliases: [低温度系数SmCo5, 温度补偿磁体, 1:5TC, (Sm,Pr)Co5, 稀土替代]
domain: 稀土永磁材料
status: draft
confidence: medium
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第5章 5.2.2 低剩磁温度系数1:5型Sm-Co磁体
    lines: "#L7215-#L7236"
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第5章 5.2.3 Pr、Ce、MM替代的烧结1:5型R-Co磁体
    lines: "#L7237-#L7264"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-烧结1比5型Sm-Co磁体]]", "[[稀土永磁上-低温度系数烧结Nd-Fe-B]]", "[[稀土永磁上-常规烧结2比17型Sm-Co磁体]]"]
updated: 2026-12-30
---

# 稀土永磁上-1比5型R-Co的温度补偿与稀土替代

## 温度补偿的机理

- $\mathrm{RCo}_{5}$ 相图（图4-35）：除 Tb、Dy 外，其他稀土形成的 $\mathrm{RCo}_{5}$ 在室温及以上保持单轴易磁化；Co 次晶格强单轴各向异性（$\mathrm{YCo}_{5}$ 室温 $\mu_0H_{\mathrm{a}}=13\ \mathrm{T}$），这些化合物室温 $\mu_0H_{\mathrm{a}}$ 均在 10 T 以上（表4-24）；唯独 $\mathrm{NdCo}_{5}$ 临界，在略低于室温的 280 K 发生自旋重取向，易轴偏离 c 轴，室温 $\mu_0H_{\mathrm{a}}$ 仅 0.5 T（#L7217）。
- 因此除 Nd、Tb、Dy 外的 R 原则上均可部分替代 Sm，形成具有良好单轴各向异性的 $(\mathrm{Sm,R})\mathrm{Co}_{5}$ 合金并制成性能优良的永磁材料（#L7217）。
- $\mathrm{SmCo}_{5}$ 的 $\alpha_{\mathrm{Br}}(20\sim 100^{\circ}\mathrm{C})=-0.045\%/^{\circ}\mathrm{C}$，在行波管、重力传感器、陀螺仪等航空航天/精密仪器中仍偏高，需降到 0.02%/℃ 或更低、甚至近零（#L7217）。
- 途径：利用中重稀土（HR）原子磁矩与 Co 磁矩反平行排列的亚铁磁耦合，使室温附近 $M_{\mathrm{s}}(T)$ 随温度上升的 $\mathrm{HRCo}_{5}$（$\alpha_{\mathrm{Br}}>0$）补偿 $\mathrm{SmCo}_{5}$ 的 $M_{\mathrm{s}}(T)$ 下降（#L7217）。
- 图5-37：$\mathrm{GdCo}_{5}$ 和 $\mathrm{ErCo}_{5}$ 分别在 $-150\sim 450^{\circ}\mathrm{C}$ 与 $-270\sim 250^{\circ}\mathrm{C}$ 保持 $M_{\mathrm{s}}$ 随温度升高而上升；用适量 Gd 或 Er 替换 Sm 制成 $(\mathrm{Sm,HR})\mathrm{Co}_{5}$ 复合磁体，可在一定温区实现磁极化强度几乎不变（低剩磁温度系数或低开路磁通可逆温度系数）（#L7217）。

## EEC 低温度系数牌号

- EEC 1:5TC-9 烧结 $(\mathrm{Sm,HR})\mathrm{Co}_{5}$ 磁体（图5-38、5-39）：$-100^{\circ}\mathrm{C}$ 到 $+300^{\circ}\mathrm{C}$ 宽温区内 $B_{\mathrm{r}}$ 保持 $(6.05\pm 0.05)\ \mathrm{kGs}$，基本为常数（#L7223）。
- 温度系数：25℃→-100℃ 的 $\alpha_{\mathrm{Br}}=+0.0026\%/^{\circ}\mathrm{C}$；25℃→+300℃ 为 $-0.0037\%/^{\circ}\mathrm{C}$；25~150℃ 的 $\alpha_{\mathrm{Br}}=0$（#L7223）。
- $H_{\mathrm{cJ}}$ 从 $>28\ \mathrm{kOe}$（2200 kA/m）单调降到 300℃ 的 11.6 kOe（928 kA/m），数值上仍高于 $B_{\mathrm{r}}$，保障 B-H 直线性与 $H_{\mathrm{cB}}$ 温度稳定性（#L7223、#L7235）。
- $-100\sim 200^{\circ}\mathrm{C}$ 间 $H_{\mathrm{cB}}$ 维持 $(6.00\pm 0.08)\ \mathrm{kOe}$，变化仅 1.3%；$(BH)_{\max}$ 从 $-100^{\circ}\mathrm{C}$ 到 $+150^{\circ}\mathrm{C}$ 为 $(9.24\pm 0.04)\ \mathrm{MGOe}$，200℃ 只比该水平低 0.3 MGOe；该牌号在 $-100\sim +200^{\circ}\mathrm{C}$ 内磁性能非常稳定（#L7235）。
- EEC 另有 1:5TC-13、1:5TC-15、1:5TC-18 三个温度补偿牌号，$(BH)_{\max}$ 分别 13、15、18 MGOe；$-100\sim +300^{\circ}\mathrm{C}$ 间 $\alpha_{\mathrm{Br}}=-0.02\%\sim -0.04\%/^{\circ}\mathrm{C}$（#L7235）。

## Pr、混合稀土替代与液相烧结

- $\mathrm{PrCo}_{5}$ 具有最高饱和磁极化强度 $\mu_0M_{\mathrm{s}}=1.25\ \mathrm{T}$（$4\pi M_{\mathrm{s}}=12.5\ \mathrm{kGs}$）、较高 $\mu_0H_{\mathrm{a}}=14.5\sim 18\ \mathrm{T}$（145~180 kOe）、与 $\mathrm{SmCo}_{5}$ 相近的 $T_{\mathrm{c}}$；$(Sm,Pr)Co_{5}$ 有望比 $\mathrm{SmCo}_{5}$ 更高剩磁和磁能积（#L7239）。
- 实验：$(Sm,Pr)Co_{5}$ 确实具有更高 $B_{\mathrm{r}}$ 和 $(BH)_{\max}$，稳定性也较好，在工业中获广泛应用（#L7243）。
- 图5-40（Pr 取代比例）：因 $\mathrm{PrCo}_{5}$ 的 $\mu_0M_{\mathrm{s}}$ 更高，$B_{\mathrm{s}}$、$B_{\mathrm{r}}$ 随 Pr 含量单调上升；但 $\mu_0H_{\mathrm{a}}$ 偏低，使 $(BH)_{\max}$ 与 $H_{\mathrm{cJ}}$ 在 $\mathrm{Sm}_{0.5}\mathrm{Pr}_{0.5}\mathrm{Co}_{5}$ 附近达到峰值（#L7243）。
- 高稀土含量液相（60%Sm+40%Co，质量分数）添加量改变名义 Co 含量；图5-41：$B_{\mathrm{r}}$ 变化不大，$(BH)_{\max}$、$H_{\mathrm{cJ}}$ 在名义成分 37%(Sm+Pr)+63%Co（质量分数）处达峰（#L7243、#L7255）。
- 液相烧结大幅提升性能：同成分固相烧结 $B_{\mathrm{r}}=8.9\ \mathrm{kGs}$（0.89 T）、$H_{\mathrm{cJ}}=1.55\ \mathrm{kOe}$（123.4 kA/m）、$(BH)_{\max}=5.4\ \mathrm{MGOe}$（42.9 kJ/m³）；液相烧结 $B_{\mathrm{r}}$ 仍 8.9 kGs，但 $H_{\mathrm{cJ}}$ 提高到 14.5 kOe（1154 kA/m）、$H_{\mathrm{cB}}=8.8\ \mathrm{kOe}$（700.5 kA/m），接近高斯制 $B_{\mathrm{r}}$，$(BH)_{\max}$ 提升近三倍至 20.0 MGOe（159.2 kJ/m³）；等静压+液相烧结可达 25.0 MGOe（199.0 kJ/m³）（#L7255）。
- 混合稀土 MM 替代：$(\mathrm{MM}_{1-x}\mathrm{Sm}_{x})\mathrm{Co}_{5}$ 中，$H_{\mathrm{cJ}}$ 随 Sm 比例 $x$ 线性增加，$B_{\mathrm{r}}$ 与 $(BH)_{\max}$ 几乎不变（#L7255）。

## Cu 析出硬化与 Ce-Co-Cu-Fe

- 1965 年 Nesbitt 等指出：在 $\mathrm{SmCo}_{5}$ 型磁体中以 Cu 部分替代 Co 可通过析出硬化提高 $H_{\mathrm{cJ}}$（#L7257）。
- Sm-Co-Cu 相图：$\mathrm{SmCo}_{5}$ 与 $\mathrm{SmCu}_{5}$ 在 800℃ 以上完全互溶；800℃ 以下 $\mathrm{Sm(Co_{1-x}Cu_{x})}$ 共析分解，Cu 在 Co 中溶解度逐渐下降，共析分解温度随 Cu 含量增加而降低；700℃ 以下在富 $\mathrm{SmCo}_{5}$ 一侧可能有弥散 $\mathrm{SmCu}_{5}$ 相析出，产生析出磁硬化（沉淀硬化）（#L7257）。
- 在 Ce-Co-Cu 合金系中以 Fe 部分替代 Co 并适当降低 Cu 含量，可保持高 $H_{\mathrm{cJ}}$ 同时提高 $M_{\mathrm{s}}$（#L7257）。
- 图5-42（$\mathrm{CeCo}_{4.5-x}\mathrm{Cu}_{x}\mathrm{Fe}_{0.5}$）：$H_{\mathrm{cJ}}$ 随 Cu 含量增加单调增长，先快后缓；$B_{\mathrm{r}}$ 随 Cu 增加先增后降，在 $x=0.7$ 处最大后缓降；$(BH)_{\max}$ 在 $x=0.9$ 处最大（#L7257）。
- Nesbitt 等据此开发 $\mathrm{Sm(Co,Cu,Fe)}_{5}$、$\mathrm{Ce(Co,Cu,Fe)}_{5}$、$(\mathrm{Ce,Sm)(Co,Cu,Fe)}_{5}$ 系列；性能与温度稳定性都不太好，但 Cu 析出磁硬化的发现为第二代 2:17 型 $\mathrm{Sm}_{2}(\mathrm{Co,Cu,Fe,Zr})_{17}$ 奠定基础（#L7257）。

## 说明与限制

- Pr/Ce/MM 替代、温度系数与成分数值均来自 OCR 文本，未与纸书表4-24、图5-37~5-42 核对；具体成分和磁性能数值标“OCR 待核”（#L7217、#L7243、#L7255）。
- EEC 1:5TC 系列的 $\alpha_{\mathrm{Br}}$、$H_{\mathrm{cB}}$ 区间写法来自 OCR，部分正负号与区间需核（#L7223、#L7235）。
- 5.2.2 与 5.2.3 合为一页，因两者都以“1:5型R-Co成分替代”为主题，共用同一机理与工艺脉络；温度补偿牌号仅列EEC代表性数据，未列全部厂家。

## 相关

- [[稀土永磁材料（上）-总览]]：章节地图与卷册边界。
- [[稀土永磁上-烧结1比5型Sm-Co磁体]]：5.2.1 基础性能与老化。
- [[稀土永磁上-低温度系数烧结Nd-Fe-B]]：Nd-Fe-B中Dy/Ho/Co温度补偿对照。
- [[稀土永磁上-常规烧结2比17型Sm-Co磁体]]：Cu沉淀硬化引出的第二代磁体。
