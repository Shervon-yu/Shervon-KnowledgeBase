---
type: concept
title: FluentPBM UDF宏与异相反应速率宏速查
question: Fluent PBM 的 sg_pb.h 变量宏、DEFINE_PB_* 速率/PDF 宏与 DEFINE_HET_RXN_RATE 的签名、参数和挂钩位置是什么？
description: PBM UDF 宏速查：C_* 变量宏表、DEFINE_PB_BREAK_UP_RATE_FREQ/PDF、COALESCENCE_RATE、NUCLEATION_RATE、GROWTH_RATE 的参数与示例常数，及 DEFINE_HET_RXN_RATE 签名、参数与挂钩。
aliases: ["PBM UDF", "DEFINE_PB宏", "DEFINE_HET_RXN_RATE"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.6.4.1
    lines: "#L91807-#L92081"
related: ["[[Fluent群体平衡模型PBM-后处理与UDF]]", "[[Fluent群体平衡模型PBM-后处理与UDF]]", "[[Fluent群体平衡模型PBM-方法选择与现象核设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPBM UDF宏与异相反应速率宏速查

> 覆盖：《Ansys Fluent User's Guide》（#L91807-#L92081）。页型：P-04 查表页。

## 查询对象与口径
查询键为 PBM 宏名、参数列表、物理意义、示例常数与挂钩位置。

## 键值表


### PBM 变量宏（§26.6.4.1 `#L91807-#L91827`）

以下宏在 `sg_pb.h`（已由 `udf.h` 包含）中定义，压力基与密度基求解器均可用：

| 宏 | 参数 | 返回 |
|---|---|---|
| `C_PB_DISCI` | cell_t c, Thread *t, int i | 第 i 个体积分数箱的总体积分数 |
| `C_PB_SMMI` | 同上 | 第 i 阶矩 |
| `C_PB_QMOMI` | 同上 | 第 i 阶矩 |
| `C_PB_QMOMI_L` | 同上 | 第 i 个 abscissa |
| `C_PB_QMOMI_W` | 同上 | 第 i 个 weight |
| `C_PB_DISCI_PS` | 同上 | 第 i 箱的净源项 |
| `C_PB_SMMI_PS` | 同上 | 第 i 阶矩的净源项 |
| `C_PB_QMOMI_PS` | 同上 | 第 i 阶矩的净源项 |

### PBM DEFINE 宏（§26.6.4.2 `#L91829-#L91992`）

五个核 UDF 均**在每个时间步开始时执行**，返回值均为 **real**；编译或解释后其名字出现在 Population Balance Model 标签 Phenomena 对应下拉列表中供选择（§26.6.4.3 `#L91994-#L91996`）。

| 宏 | 参数（除 UDF 名 name 外） | 用途 |
|---|---|---|
| `DEFINE_PB_BREAK_UP_RATE_FREQ(name, cell, thread, d_1)` | cell_t cell；Thread *thread（d_1 对应次相线程）；real d_1（母粒直径/长度） | 破碎频率。示例为 Tavlarides 型式 26.33：$g(\nu)=C_1\dfrac{\varepsilon^{1/3}}{(1+\alpha)d^{2/3}}\exp\left(-C_2\dfrac{\sigma(1+\alpha)^2}{\rho_d\varepsilon^{2/3}d^{5/3}}\right)$，$C_1=0.00481$、$C_2=0.08$ |
| `DEFINE_PB_BREAK_UP_RATE_PDF(name, cell, thread, d_1, thread_2, d_2)` | 六参数；d_2 为破碎后一个子粒直径（另一子粒由体积守恒得出）；thread 与 thread_2 在 Discrete/QMOM/SMM 中相同，Inhomogeneous 可同可不同 | 破碎 PDF（示例为抛物线型，式 14.724） |
| `DEFINE_PB_COALESCENCE_RATE(name, cell, thread, d_1, thread_2, d_2)` | 同上六参数；返回聚合率 | 自定义聚合核（示例 Brown 核 $a(L,\lambda)=\beta_0\frac{(L+\lambda)^2}{L\lambda}$，$\beta_0=1\times10^{-17}\,\mathrm{m^3/s}$，原文式 26.34 附近未编号） |
| `DEFINE_PB_NUCLEATION_RATE(name, cell, thread)` | 三参数；返回成核速率 | 成核率（示例 KCl 冷却结晶幂律 $\dot n_0=K_n(S-1)^{N_n}$，$K_n=4\times10^{10}\,\mathrm{particles/m^3\text{-}s}$，$N_n=2.77$） |
| `DEFINE_PB_GROWTH_RATE(name, cell, thread, d_i)` | 四参数；名称须与宏内参数列表一致（原文 Usage 表 OCR 缺失）；返回生长速率 | 生长率（示例 $G=K_g(S-1)^{N_g}$，$K_g=2.8\times10^{-8}\,\mathrm{m/s}$，$N_g=1$） |

### DEFINE_HET_RXN_RATE（§26.6.5 `#L91998-#L92081`）

- **用途**：为异相反应（反应物/产物来自多个相）指定反应速率；与 DEFINE_VR_RATE 不同，可对每个异相反应分别指定。Fluent 在**每个流体单元**调用一次，用 UDF 给定速率计算各组分生成/消耗及相间传热、动量传递。无组分的相（流体材料而非混合材料）也可作为主体相参与；异相反应在 Phase Interaction > Heat, Mass, Reactions > Reactions 标签定义。
- **签名**：`DEFINE_HET_RXN_RATE(name, c, t, r, mw, yi, rr, rr_t)` → **void**。
  - `cell_t c`：单元索引；`Thread *t`：异相反应所在单元线程（mixture 层级）。
  - `Hetero Reaction *r`：当前异相反应数据结构指针（定义于 `sg_mphase.h`）。
  - `real mw[MAX_PHASES][MAX_SPE_EQNS]`：组分分子量矩阵，`mw[i][j]` 为相 i 中 ID j 组分分子量；无组分相（流体材料）用 `mw[i][0]` 访问。
  - `real yi[MAX_PHASES][MAX_SPE_EQNS]`：组分质量分数矩阵；流体材料相 `yi[i][0] = 1`。
  - `real *rr`：层流反应速率指针，UDF 须给其指向的值赋值。
  - `real *rr_t`：**当前未使用**，为将来预留。
- **示例**：编译型 UDF `arrh` 定义 Arrhenius 型反应速率，速率指数取等于化学计量系数。
- **挂钩**：解释/编译后，名字出现在 Multiphase Model 对话框 Phase Interaction > Heat, Mass, Reactions > Reactions 标签的 **Reaction Rate Function** 下拉；须先把 Total Number of Reactions 设大于 0。

## 相关
- [[Fluent群体平衡模型PBM-后处理与UDF]]]
- [[Fluent群体平衡模型PBM-后处理与UDF]]]
- [[Fluent群体平衡模型PBM-方法选择与现象核设置]]
- [[Ansys Fluent User's Guide]]
