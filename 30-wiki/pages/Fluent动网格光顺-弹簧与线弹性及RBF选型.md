---
type: concept
title: Fluent动网格光顺-弹簧与线弹性及RBF选型
question: 弹簧光顺、线弹性实体光顺与径向基函数（RBF）光顺的方程与参数是什么，各自适用于什么网格与运动，什么时候该选哪一种？
description: 依据 Fluent 2024 R2 §13.6.2.1.2–§13.6.2.1.4，弹簧光顺以胡克定律边弹簧迭代，弹簧常数因子 0–1 默认 1，非四面体区要求单向近平移法向运动；线弹性实体需泊松比 −1~0.5 且不支持多面体/悬挂节点；RBF 最擅长旋转且唯一支持变形共形周期与运动固壁，局部光顺仅 RBF 可用。
aliases: [弹簧光顺, Spring-Based Smoothing, 线弹性实体光顺, Linearly Elastic Solid, RBF光顺, Radial Basis Function Smoothing, 局部光顺]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.2
    lines: "#L55479-#L55558"
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.3
    lines: "#L55559-#L55602"
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.4
    lines: "#L55603-#L55652"
related: ["[[Fluent动网格光顺-扩散光顺与适用限制]]", "[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-参考位置光顺]]", "[[Fluent动网格光顺-拉普拉斯光顺]]", "[[Fluent动网格光顺-边界层光顺]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格光顺-弹簧与线弹性及RBF选型

## 单点断言

三种光顺各有硬边界：**弹簧光顺**适合以平动为主、运动主要沿边界法向的网格；**线弹性实体**要求有限元支持单元且不支持多面体与悬挂节点；**RBF 光顺**对旋转最鲁棒、支持多面体与悬挂节点、是唯一支持变形共形周期边界与带运动壁固体的方法；**局部光顺（Local Smoothing）只有 RBF 可用**（§13.6.2.1.2–§13.6.2.1.4，`#L55479-#L55652`）。

## 弹簧光顺（§13.6.2.1.2，`#L55479-#L55558`）

- 节点间边视为互联弹簧，初始间距为平衡态；位移产生胡克力 $\vec F_i=\sum_j^{n_i}k_{ij}(\Delta\vec x_j-\Delta\vec x_i)$（式 13.6），$k_{ij}=k_{fac}/\sqrt{|\vec x_i-\vec x_j|}$（式 13.7），$k_{fac}$ 即用户输入的 **Spring Constant Factor**。
- 平衡条件导出迭代 $\Delta\vec x_i^{m+1}=\dfrac{\sum_j k_{ij}\Delta\vec x_j^m}{\sum_j k_{ij}}$（式 13.8），对内部节点做 Jacobi 扫描；收敛后 $\vec x_i^{n+1}=\vec x_i^n+\Delta\vec x_i^{converged}$（式 13.9）。
- **Spring Constant Factor 取 0–1**：0 表示内部节点位移无阻尼，边界位移对内部影响更大；1 为默认阻尼水平。示例（NACA-0012 尾缘旋转 2.3°、限 20 次迭代）：默认 1 时内部节点越出边界形成退化单元，取 0 时恢复原网格分布（`#L55515-#L55527`）。
- 收敛判据：迭代次数用尽或 $(\Delta\vec x_{rms}^m/\Delta\vec x_{rms}^1)<$ convergence tolerance（式 13.10）；由 Convergence Tolerance 与 Maximum Number of Iterations 控制。
- **适用性**（`#L55541-#L55557`）：适用于任何运动/变形的 cell 或 face zone；对非四面体（2D 非三角）cell zone 要求：边界运动主要沿单一方向（无过度各向异性拉伸/压缩）且主要垂直于边界；否则易高偏斜；**多面体尤其易高偏斜，推荐改用 RBF**。默认对所有 cell zone 启用（Elements=All），可选 Tet in Tet Zones（2D: Tri in Tri Zones）、Tet in Mixed Zones（Tri in Mixed Zones）；局部可在 Deforming Motion 覆盖全局选择（如分层 zone 禁用、其它 zone 启用）。不支持含变形共形周期边界的光顺区或带运动壁的固体。

## 线弹性实体光顺（§13.6.2.1.3，`#L55559-#L55602`）

- 方程 $\nabla\cdot\sigma(\vec y)=0$、$\sigma=\lambda\,tr(\varepsilon)I+2\mu\varepsilon$、$\varepsilon=\frac12(\nabla\vec y+(\nabla\vec y)^T)$（式 13.11），只依赖 $\mu/\lambda$ 之比，用**泊松比** $\nu=\frac{1}{2(1+\mu/\lambda)}$（式 13.12）参数化；Mesh Smoothing Parameters 中输入 Poisson's Ratio，仅支持常材料属性，允许范围 **−1.0 至 0.5**。
- 变形边界可给滑动几何（法向变形为零、切向应力为零）或留空（可法向变形、牵引为零）；留空几何只在此法与 RBF 中可用。有限元离散直接得节点位移；默认 CG，回退 GMRES，负体积时可把迭代上限 50 提到 200–500；Verbosity=1 打印残差；支持参考位置。
- **适用性**（`#L55589-#L55601`）：性质与限制大体同扩散光顺，旋转运动质量退化同样存在；比扩散贵，但部分网格/运动下质量更好；常物性（无空间变化）是其相对扩散可变系数的局限。支持 2D 三角/四边形与 3D 四面体/六面体/楔形/金字塔，**不能用于含多面体或悬挂节点的变形 zone**（此时用 RBF）；不兼容边界层光顺与面区域重网格；不支持共形周期/运动固壁（非 RBF 都不支持）。

## RBF 光顺与局部光顺（§13.6.2.1.4–13.6.2.1.4.1，`#L55603-#L55652`）

- 原理：解一个满足边界给定位移的位移场，再插值到内部与变形边界全部节点；变形边界节点可切向滑动；可指定几何（平面、圆柱等）或留空；非共形界面的两侧均为未指定几何的变形区时，Fluent 通过把一侧投影到另一侧保持连接，仅 RBF 且仅当界面两侧为同一 cell zone 时支持（`#L55623`）。
- **优势**：最适合旋转（平均可吸收更多旋转再退化）；对含悬挂节点或多面体的自适应网格可用（线弹性不可）；对多面体鲁棒（扩散不如）；唯一支持光顺区含变形共形周期边界，或光顺区是带运动壁的固体（烧蚀/侵蚀-堆积，设置在耦合壁的流体侧）（`#L55607-#L55621`）。
- 参数：Relative Convergence Tolerance 控精度（出现负体积可减小；跑得好可增大提速）；Verbosity=1 控制台打印由相对容差算出的绝对容差；**Local Smoothing** 仅光顺运动边界附近网格、远离区不受扰动并省时，若运动幅度大可能需同时开重网格；局部光顺区之外的边界层先独立光顺以保形（识别棱柱单元层），局部区从边界层边缘起算（`#L55639-#L55651`）；全网格光顺时也可开管状命令 `define → dynamic → controls → smoothing-parameters → smooth-boundarylayers-with-adjacent-zone?` 让边界层一并保形（`#L55627-#L55629`）；支持参考位置。
- **限制**：分布式内存集群并行扩展性不如其他光顺；不兼容边界层光顺（`#L55631-#L55635`）。

相关：[[Fluent动网格光顺-扩散光顺与适用限制]]、[[Fluent动网格光顺-参考位置光顺]]、[[Fluent动网格光顺-拉普拉斯光顺]]、[[Fluent动网格光顺-边界层光顺]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
