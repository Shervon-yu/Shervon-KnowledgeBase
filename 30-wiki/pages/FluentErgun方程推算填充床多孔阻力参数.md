---
type: concept
title: FluentErgun方程推算填充床多孔阻力参数
question: 如何用 Ergun 方程或 Blake-Kozeny 方程从颗粒直径、床层孔隙率反推 Fluent 填充床多孔介质的渗透率 α 与惯性阻力系数 C2？
description: 湍流填充床用 Ergun 方程：|Δp|/L=150μ(1−ε)²v∞/(Dp²ε³)+1.75ρ(1−ε)v∞²/(Dpε³)；与 Fluent 多孔式7.2 对比得渗透率 α=Dp²ε³/[150(1−ε)²]、惯性阻力 C2=3.5(1−ε)/(Dpε³)；层流可删第二项得 Blake-Kozeny 方程。
aliases: [Ergun方程多孔, Blake-Kozeny方程, Fluent填充床阻力系数, packed bed porous parameters]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.8
    lines: "#L42321-#L42337"
related: ["[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent多孔介质压损反推阻力系数公式]]", "[[Fluent多孔介质用户输入设置流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent玻璃纤维垫层流渗透率表]]"]
supersedes: []
updated: 2026-12-31
---

# FluentErgun方程推算填充床多孔阻力参数

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.8（#L42321-#L42337）。页型：P-01 单点断言页。

## 单点断言

填充床在湍流下同时用渗透率与惯性损失系数建模时，把 Ergun 方程（半经验、适用宽雷诺数范围与多种填充）与 Fluent 的 Darcy 项、惯性项逐项对比，即得 $\alpha=\frac{D_p^2}{150}\frac{\varepsilon^3}{(1-\varepsilon)^2}$、$C_2=\frac{3.5}{D_p}\frac{(1-\varepsilon)}{\varepsilon^3}$；层流可删去二次项（Blake-Kozeny 方程）（《Ansys Fluent User's Guide》#L42323-#L42337）。

## 依据与推导

### Ergun 方程（式7.29）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\left|\Delta p\right|}{L}=\dfrac{150\mu}{D_{p}^{2}}\dfrac{(1-\varepsilon)^{2}}{\varepsilon^{3}}v_{\infty}+\dfrac{1.75\rho}{D_{p}}\dfrac{(1-\varepsilon)}{\varepsilon^{3}}v_{\infty}^{2}$ | （7.29） |
| **文字式** | $\dfrac{\left|\text{压降}_{\text{【Pa】}}\right|}{\text{床层深度}_{\text{【m】}}}=\dfrac{150\times\text{动力黏度}_{\text{【Pa·s】}}}{\text{平均颗粒直径}_{\text{【m】}}^{2}}\times\dfrac{(1-\text{孔隙率})^{2}}{\text{孔隙率}^{3}}\times\text{表观速度}_{\infty,\text{【m/s】}}+\dfrac{1.75\times\text{密度}_{\text{【kg/m³】}}}{\text{平均颗粒直径}_{\text{【m】}}}\times\dfrac{(1-\text{孔隙率})}{\text{孔隙率}^{3}}\times\text{表观速度}_{\infty,\text{【m/s】}}^{2}$ |  |

符号：$\mu$ 黏度，$D_p$ 平均颗粒直径，$L$ 床层深度，$\varepsilon$ 空隙率（孔隙体积/填充床区体积），$v_\infty$ 原文出现的速度量（变量说明句 OCR 缺符号，暂记作 $v_\infty$，#L42323-#L42331，OCR 待核）。原文明确指出该式用于湍流填充床建模，同时用渗透率与惯性损失系数（#L42323）。

### 层流退化：Blake-Kozeny 方程（式7.30）

层流穿填充床时第二项可删（#L42327）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\left|\Delta p\right|}{L}=\dfrac{150\mu}{D_{p}^{2}}\dfrac{(1-\varepsilon)^{2}}{\varepsilon^{3}}v_{\infty}$ | （7.30） |
| **文字式** | $\dfrac{\left|\text{压降}_{\text{【Pa】}}\right|}{\text{床层深度}_{\text{【m】}}}=\dfrac{150\times\text{动力黏度}_{\text{【Pa·s】}}}{\text{平均颗粒直径}_{\text{【m】}}^{2}}\times\dfrac{(1-\text{孔隙率})^{2}}{\text{孔隙率}^{3}}\times\text{表观速度}_{\infty,\text{【m/s】}}$ |  |

### 反推 Fluent 输入（式7.31–7.32）

对比式7.4、式7.6 与式7.29，每个坐标方向可识别为（#L42331-#L42337）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\alpha=\dfrac{D_{p}^{2}}{150}\dfrac{\varepsilon^{3}}{(1-\varepsilon)^{2}}$ | （7.31） |
| **文字式** | $\text{渗透率}_{\text{【m²】}}=\dfrac{\text{平均颗粒直径}_{\text{【m】}}^{2}}{150}\times\dfrac{\text{孔隙率}^{3}}{(1-\text{孔隙率})^{2}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $C_{2}=\dfrac{3.5}{D_{p}}\dfrac{(1-\varepsilon)}{\varepsilon^{3}}$ | （7.32） |
| **文字式** | $\text{惯性阻力系数}_{2,\text{【1/m】}}=\dfrac{3.5}{\text{平均颗粒直径}_{\text{【m】}}}\times\dfrac{(1-\text{孔隙率})}{\text{孔隙率}^{3}}$ |  |

对应关系：Ergun 第一项系数 $150\mu(1-\varepsilon)^2/(D_p^2\varepsilon^3)$ 与 Fluent 黏性项 $\mu/\alpha$ 相等得式7.31；第二项系数 $1.75\rho(1-\varepsilon)/(D_p\varepsilon^3)$ 与 Fluent 惯性项 $C_2\frac12\rho v_\infty^2$ 相等，得 $C_2=2\times1.75(1-\varepsilon)/(D_p\varepsilon^3)=3.5(1-\varepsilon)/(D_p\varepsilon^3)$（对比逻辑见 #L42331，系数 2 由式7.2/式7.6 的 $\frac12\rho C_2$ 结构推得）。

## 适用范围与边界

- Ergun 原文定性为半经验关联式，适用雷诺数范围广、多种填充类型；原文用于湍流填充床例（#L42323）。
- 层流删项对应 Blake-Kozeny 方程（#L42327）。
- Fluent 输入时 $1/\alpha$ 与 $C_2$ 按多孔 cell 100% 敞开与单位厚度处理（见 [[Fluent多孔介质压损反推阻力系数公式]]）；阻力系数一般基于表观速度（§7.2.3.8.6 #L42193）。
- 式7.31/7.32 给出单一等效值，原文对各向同性填充；各向异性时须每个方向分别给系数（§7.2.3.8.6 #L42319）。

## 相关

- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent多孔介质压损反推阻力系数公式]]
- [[Fluent多孔介质用户输入设置流程]]
- [[Ansys Fluent User's Guide]]
