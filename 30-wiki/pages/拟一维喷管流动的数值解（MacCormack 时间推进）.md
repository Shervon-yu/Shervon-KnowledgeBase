---
type: concept
title: 拟一维喷管流动的数值解（MacCormack 时间推进）
question: 拉伐尔喷管的拟一维等熵流动怎么用麦考马克方法做时间推进求解，控制方程、无量纲化、CFL 步长、入出口边界条件和收敛判据各是什么，结果精度如何？
description: 从积分形式重新推导拟一维连续/动量/能量方程并无量纲化，给出 MacCormack 预估校正差分式、32 点网格上的首步算例数字、特征线定出的边界条件、CFL 步长与相容时间步长，以及 1400 步定常解与解析解的对比和误差来源。
aliases: [拟一维喷管流动, 喷管流动 CFD, 亚声速超声速等熵喷管]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: 计算流体力学基础及其应用
    section: §7.2–§7.3
    lines: "#L5973-#L6947"
related: ["[[Lax-Wendroff格式与MacCormack格式]]", "[[CFD的定位与应用]]", "[[守恒型控制方程的数值解与守恒性检验]]", "[[激波捕捉与正激波喷管流动]]"]
supersedes: []
updated: 2026-12-09
---

# 拟一维喷管流动的数值解（MacCormack 时间推进）

## 7.1 物理问题与解析解（§7.2）

- 拉伐尔喷管定常等熵流动（图 7-1）：驻室 $p_0$、$T_0$，出口 $p_e$、$T_e$、$V_e$、$Ma_e$；收缩段亚声速、喉道声速、扩张段超声速。星号表示声速状态：$V^*=a^*$，$p^*$、$T^*$、$A^*$。
- 拟一维假设：截面积 $A=A(x)$，同一截面上的流动参数均匀（真实流动是二维的，这是近似假设）。
- 三个代数方程 + 两个物性方程：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\rho_1V_1A_1=\rho_2V_2A_2$ | （7-1） |
| **文字式** | $\text{密度}_1\times\text{速度}_1\times\text{面积}_1=\text{密度}_2\times\text{速度}_2\times\text{面积}_2$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $p_1A_1+\rho_1V_1^{2}A_1+\int_{A_1}^{A_2}p\,\mathrm{d}A=p_2A_2+\rho_2V_2^{2}A_2$ | （7-2） |
| **文字式** | $\text{压强}_1\times\text{面积}_1+\text{密度}_1\times\text{速度}_1^{2}\times\text{面积}_1+\int_{A_1}^{A_2}\text{压强}\,\mathrm{d}\text{面积}=\text{压强}_2\times\text{面积}_2+\text{密度}_2\times\text{速度}_2^{2}\times\text{面积}_2$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $h_1+\dfrac{V_1^{2}}{2}=h_2+\dfrac{V_2^{2}}{2}$ | （7-3） |
| **文字式** | $\text{焓}_1+\dfrac{\text{速度}_1^{2}}{2}=\text{焓}_2+\dfrac{\text{速度}_2^{2}}{2}$ |  |

  （7-4）$p=\rho RT$，（7-5）$h=c_pT$。
- 解析解：面积比与马赫数一一对应

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left(\dfrac{A}{A^{*}}\right)^{2}=\dfrac{1}{Ma^{2}}\left[\dfrac{2}{\gamma+1}\left(1+\dfrac{\gamma-1}{2}Ma^{2}\right)\right]^{\frac{\gamma+1}{\gamma-1}}$ | （7-6） |
| **文字式** | $\left(\dfrac{\text{面积}}{\text{声速喉道面积}}\right)^{2}=\dfrac{1}{\text{马赫数}^{2}}\left[\dfrac{2}{\text{比热比}+1}\left(1+\dfrac{\text{比热比}-1}{2}\text{马赫数}^{2}\right)\right]^{\frac{\text{比热比}+1}{\text{比热比}-1}}$ |  |

  （7-7）$p/p_0=\left(1+\frac{\gamma-1}{2}Ma^2\right)^{-\frac{\gamma}{\gamma-1}}$、（7-8）$\rho/\rho_0$、（7-9）$T/T_0$。
- 边界条件：喷管流动需要由两端压力比 $p_0/p_e$ 驱动；$\gamma=1.4$ 时建立亚声速—超声速等熵流所需的临界压力比约为 0.528。

## 7.2 控制方程：为什么不能用现成的 Euler 方程（§7.3.1）

- §2 导出的 Euler 方程 (2-82)~(2-86) 描述**二维**流动；拟一维假设要求截面参数均匀，直接套用会破坏质量/动量/能量守恒。正确做法：把**积分形式**控制方程用到图 7-3 的有限控制体（厚度 $\mathrm{d}x$）上，再令 $\mathrm{d}x\to0$。
- 连续性：由 (2-19) 得

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial(\rho A)}{\partial t}+\dfrac{\partial(\rho AV)}{\partial x}=0$ | （7-15） |
| **文字式** | $\dfrac{\partial(\text{密度}\times\text{面积})}{\partial\text{时间}}+\dfrac{\partial(\text{密度}\times\text{面积}\times\text{速度})}{\partial\text{轴向距离}}=0$ |  |

  与严格一维的 (7-16) $\partial\rho/\partial t+\partial(\rho u)/\partial x=0$ 不同：$A=A(x)$ 时 (7-16) 不守恒；$A$ 为常数时 (7-15) 退化为 (7-16)。
- 动量：由 (7-17) 得守恒形式 (7-23)，减去 $V\times$(7-15) 得非守恒形式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\rho\dfrac{\partial V}{\partial t}+\rho V\dfrac{\partial V}{\partial x}=-\dfrac{\partial p}{\partial x}$ | （7-27） |
| **文字式** | $\text{密度}\times\dfrac{\partial\text{速度}}{\partial\text{时间}}+\text{密度}\times\text{速度}\times\dfrac{\partial\text{速度}}{\partial\text{轴向距离}}=-\dfrac{\partial\text{压强}}{\partial\text{轴向距离}}$ |  |

  (7-27) 与一般一维流 (7-28) 完全相同，对应经典形式 $\mathrm{d}p=-\rho V\mathrm{d}V$。
- 能量：由 (7-29) 得总能量守恒 (7-33)；内能守恒 (7-35)（推导有译者注"原著有误"）；内能非守恒 (7-38)；取 $e=c_vT$ 得温度形式 (7-39)。
- 用状态方程 (7-40)(7-41) 消去压力，得到以 $\rho$、$V$、$T$ 为未知量的有量纲方程组 (7-42)(7-43)(7-44)。
- 无量纲化：$T'=T/T_0$、$\rho'=\rho/\rho_0$、$x'=x/L$、$V'=V/a_0$、$t'=t/(L/a_0)$、$A'=A/A^*$，得

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial\rho'}{\partial t'}=-V'\dfrac{\partial\rho'}{\partial x'}-\rho'\dfrac{\partial V'}{\partial x'}-\rho'V'\dfrac{\partial(\ln A')}{\partial x'}$ | （7-46） |
| **文字式** | $\dfrac{\partial\text{密度}'}{\partial\text{时间}'}=-\text{速度}'\dfrac{\partial\text{密度}'}{\partial\text{轴向距离}'}-\text{密度}'\dfrac{\partial\text{速度}'}{\partial\text{轴向距离}'}-\text{密度}'\times\text{速度}'\dfrac{\partial(\ln\text{面积}')}{\partial\text{轴向距离}'}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial V'}{\partial t'}=-V'\dfrac{\partial V'}{\partial x'}-\dfrac{1}{\gamma}\left(\dfrac{\partial T'}{\partial x'}+\dfrac{T'}{\rho'}\dfrac{\partial\rho'}{\partial x'}\right)$ | （7-48） |
| **文字式** | $\dfrac{\partial\text{速度}'}{\partial\text{时间}'}=-\text{速度}'\dfrac{\partial\text{速度}'}{\partial\text{轴向距离}'}-\dfrac{1}{\text{比热比}}\left(\dfrac{\partial\text{温度}'}{\partial\text{轴向距离}'}+\dfrac{\text{温度}'}{\text{密度}'}\dfrac{\partial\text{密度}'}{\partial\text{轴向距离}'}\right)$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial T'}{\partial t'}=-V'\dfrac{\partial T'}{\partial x'}-(\gamma-1)T'\left[\dfrac{\partial V'}{\partial x'}+V'\dfrac{\partial(\ln A')}{\partial x'}\right]$ | （7-50） |
| **文字式** | $\dfrac{\partial\text{温度}'}{\partial\text{时间}'}=-\text{速度}'\dfrac{\partial\text{温度}'}{\partial\text{轴向距离}'}-(\text{比热比}-1)\text{温度}'\left[\dfrac{\partial\text{速度}'}{\partial\text{轴向距离}'}+\text{速度}'\dfrac{\partial(\ln\text{面积}')}{\partial\text{轴向距离}'}\right]$ |  |

- 这三个式子的形式对时间推进最方便，是无量纲拟一维方程组的标准形式。

## 7.3 MacCormack 预估校正（§7.3.1）

网格图 7-5：沿轴均匀分布 $N=31$ 个点，$\Delta x$ 无量纲；点 1 在驻室内、点 $N$ 在出口。

**预估步**（向前差分，省略撇号）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left(\dfrac{\partial\rho}{\partial t}\right)_i^{t}=-V_i^{t}\dfrac{\rho_{i+1}^{t}-\rho_i^{t}}{\Delta x}-\rho_i^{t}\dfrac{V_{i+1}^{t}-V_i^{t}}{\Delta x}-\rho_i^{t}V_i^{t}\dfrac{\ln A_{i+1}-\ln A_i}{\Delta x}$ | （7-51） |
| **文字式** | $\left(\dfrac{\partial\text{密度}}{\partial\text{时间}}\right)_i^{t}=-\text{速度}_i^{t}\dfrac{\text{密度}_{i+1}^{t}-\text{密度}_i^{t}}{\Delta\text{轴向距离}}-\text{密度}_i^{t}\dfrac{\text{速度}_{i+1}^{t}-\text{速度}_i^{t}}{\Delta\text{轴向距离}}-\text{密度}_i^{t}\times\text{速度}_i^{t}\dfrac{\ln\text{面积}_{i+1}-\ln\text{面积}_i}{\Delta\text{轴向距离}}$ |  |

（7-52）、（7-53）同理给出 $(\partial V/\partial t)_i^t$、$(\partial T/\partial t)_i^t$。预估值由 (7-54)~(7-56) 得到：

$$ \overline{\rho}_i^{t+\Delta t}=\rho_i^{t}+\left(\frac{\partial\rho}{\partial t}\right)_i^{t}\Delta t \tag{7-54} $$

**校正步**（向后差分，用带横杠的预估值）：由 (7-57)~(7-59) 得 $(\overline{\partial\rho}/\partial t)_i^{t+\Delta t}$ 等，再取时间导数的算术平均 (7-60)~(7-62)，最后

$$ \rho_i^{t+\Delta t}=\rho_i^{t}+\left(\frac{\partial\rho}{\partial t}\right)_{\mathrm{av}}\Delta t \tag{7-63} $$

（7-64）、（7-65）同型给出 $V$、$T$。无量纲压力 $p'=\rho'T'$，马赫数 $Ma=V'/\sqrt{T'}$。

## 7.4 时间步长与稳定性（§7.3.1）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta t=C\dfrac{\Delta x}{V+a}$ | （7-66） |
| **文字式** | $\Delta\text{时间}=\text{柯朗数}\times\dfrac{\Delta\text{轴向距离}}{\text{速度}+\text{当地声速}}$ |  |

- 每个点有各自的 $(\Delta t)_i^t=C\Delta x/(V_i^t+a_i^t)$（(7-67)），两种用法：
  1. **当地时间步长**：逐点用各自的 $\Delta t$。收敛到定常更快，但同一时刻各点对应的物理时刻不同，$t+\Delta t$ 的流场是人为"扭曲"的，不能用于非定常精确解。
  2. **相容时间步长**：取全场最小 $\Delta t=\min_i(\Delta t)_i^t$（(7-69)），与真实非定常过程相容；代价是收敛慢一些。
- 本书用第 2 种。$C\le1$ 是线性双曲型方程的稳定条件；对非线性方程只是指导性参考（本例中 $C=1.1$ 仍稳定、$C=1.2$ 发散，见表 7-6）。
- 无量纲声速 $a=\sqrt{T}$（(7-75)）。

## 7.5 边界条件：特征线定个数（§7.3.1）

- 一维非定常无粘流动是双曲型，每点有左行、右行两条特征线（§3.4.1）。**规则**：一条特征线（或流线）进入计算域，就要在边界给定一个流动参数；离开计算域，就允许该参数由内点计算。
- 亚声速入流（点 1）：左行特征线向上游离开计算域，右行特征线进入；流线也进入 → 必须给定 2 个参数，第 3 个可变。取 $\rho_1=1$、$T_1=1$（驻室值，固定），$V_1$ 由内点 2、3 线性外插：

$$ V_1=2V_2-V_3 \tag{7-70} $$

  初值阶段可用 (7-71)。物理上允许 $V_1$ 变化，是因为流场要靠它把质量流量调整到定常值。
- 超声速出流（点 $N$）：左、右行特征线与流线都离开计算域 → 不需给定任何参数，全部线性外插：

$$ V_N=2V_{N-1}-V_{N-2},\quad \rho_N=2\rho_{N-1}-\rho_{N-2},\quad T_N=2T_{N-1}-T_{N-2} \tag{7-72a~c} $$

## 7.6 几何、初值与首步算例（§7.3.1–§7.3.2）

- 喷管形状（图 7-8）：$A/A^*=1+2.2(x/L-1.5)^2$，$0\le x/L\le3$（(7-73)），喉道在 $x/L=1.5$。
- 初值（(7-74a~c)）：$\rho=1-0.314x$，$T=1-0.2314x$，$V=(0.1+1.09x)\sqrt{T}$。初值应尽量接近定常解：一是收敛快，二是初值离得太远时初始时间梯度太大、可能直接发散（"拉紧的橡胶条"类比：开始拉得紧、潜能大，收敛后越来越松）。
- 首步（$i=16$ 喉道，$C=0.5$）：
  - 初始：$\rho_{16}=0.528$、$V_{16}=1.402$、$T_{16}=0.653$、$A_{16}=1.0$；$\rho_{17}=0.497$、$V_{17}=1.463$、$T_{17}=0.630$、$A_{17}=1.022$、$\ln A_{17}=0.02176$。
  - 预估：$(\partial\rho/\partial t)_{16}=-0.0445$、$(\partial V/\partial t)_{16}=-0.418$、$(\partial T/\partial t)_{16}=0.0843$。
  - 步长：$(\Delta t)_{16}=0.0226$，全场最小 $\Delta t=0.0201$。
  - 预估值：$\bar\rho_{16}=0.527$、$\bar V_{16}=1.39$、$\bar T_{16}=0.655$。
  - 校正：$(\overline{\partial\rho}/\partial t)_{16}=0.328$、$(\overline{\partial V}/\partial t)_{16}=-0.400$、$(\overline{\partial T}/\partial t)_{16}=0.267$；平均 $0.142$、$-0.409$、$0.176$。
  - 结果：$\rho_{16}=0.531$、$V_{16}=1.394$、$T_{16}=0.656$、$p_{16}=0.349$。
  - 边界：$V_1=0.111$；$V_{31}=1.895$、$\rho_{31}=0.066$、$T_{31}=0.309$。
  - 表 7-2 给出 31 点全场；方框数字是作者在苹果机上的结果（保留三位有效数字）。

## 7.7 收敛、精度与误差来源（§7.3.3）

- 收敛判据（作者习惯）：先指定若干时间步，若流场变量不再显著变化就停；也可用"时间导数/残差小于给定值"。
- 残差 = 时间导数绝对值（(7-46)、(7-48) 右端）。可用于比较算法优劣：残差衰减更快、更小者更受欢迎。
- 图 7-9：喉道处 $\rho$、$T$、$p$、$Ma$ 随时间步的变化（前 100 步），初期变化大，后期趋近精确解（虚线）。
- 图 7-10：残差衰减——1000 步降六个量级；约 1200 步后残差不再变化（MacCormack 特点），但已足够小。
- 实用定常：约 500 步；1400 步时三位有效数字已无差别。
- 质量流量 $\rho VA$ 应为常数；定常时可写成 (7-77) $\rho VA=\rho^*\sqrt{T^*}=0.579$（$\rho^*=0.634$、$T^*=0.833$）。图 7-11：$0/50/100/200/700\Delta t$ 六条曲线，700 步后为水平线。
- 物理时间：$L/a_0=2.94\times10^{-3}$ s（$L=1$ m、$T_0=288$ K）；1400 步对应 $t'=28.952$，即 $0.0851$ s；500 步约 $30$ ms。
- 精度（图 7-12、表 7-4）：密度误差 0.3%~3.29%，马赫数误差 0.08%~2.10%。误差来源三条：
  1. 入流边界"建模"误差：点 1 取 $\rho_0$、$T_0$，只有 $Ma=0$ 时才严格成立，而该处 $A/A^*=5.95$ 有限，必有有限质量流；
  2. 截断误差（$\Delta x$ 有限）——引出**网格无关性**：31 vs 61 点（表 7-5）结果几乎相同，可认为与网格无关；
  3. 柯朗数小于 1 的精度损失（§4.5 指出精度上 $C$ 应尽量接近 1）。
- 网格无关性的态度：需要高精度就严格检验，能容忍 1%~2% 误差就可放松，以省计算时间。
- C 的影响（表 7-6）：$C=0.5\sim1.1$ 喉道定常值几乎不变；$C=1.2$ 计算发散。对非线性方程，线性 CFL 准则不完全适用，但仍是估计 $\Delta t$ 最可靠的方法。比较不同 $C$ 时要用相同无量纲时间（如 $C=0.7$ 取 1000 步对应 $t'=28.961$）。

## 判断

- 这一节的真正价值不在"喷管"，而在于把第 2 章（控制方程）、第 4 章（差分、稳定性）、第 6 章（MacCormack）串成一条完整流水线：先由积分形式推出拟一维 PDE，再无量纲化，再预估校正，再用特征线定边界条件个数，再用 CFL 定步长，最后与解析解对拍。
- 拟一维假设本身是"用一维方程近似二维流动"，误差主要来自截面不均匀性；本节给出的数值误差（约 1%~3%）与解析解本身已经包含了这一假设。
- 首步数字（方框值）是给读者自编程序的对拍点；与"最终结果"无关，但能定位编程错误。
