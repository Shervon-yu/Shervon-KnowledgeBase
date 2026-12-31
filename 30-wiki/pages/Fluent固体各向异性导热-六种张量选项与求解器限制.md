---
type: concept
title: Fluent固体各向异性导热-六种张量选项与求解器限制
question: 固体各向异性导热的六个选项各适合什么情形，张量如何由主方向与主值构造，后处理与求解器有何限制？
description: 依据 §8.5.6，速查 anisotropic、biaxial（仅壳）、orthotropic、cyl-orthotropic、principal-axes-values、user-defined 六选项，张量公式 eq8.52–8.58 与压力基限制及后处理变量。
aliases: [各向异性导热, orthotropic, biaxial, principal-axes-values, 导热张量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.5.6
    lines: "#L50882-#L51051"
related: ["[[Fluent导热系数模型选型-流体与固体各向异性]]", "[[Fluent壳体导热-启用与层物理处理]]", "[[Fluent曲线坐标系各向异性导热-设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent固体各向异性导热-六种张量选项与求解器限制

各向异性导热在 solid zone 与 shell 中把热导率写成矩阵：$q_i=-k_{ij}\partial T/\partial x_j$（8.52）（`#L50882-#L50894`）。**仅压力基求解器可用，密度基不可用**；后处理 Thermal Conductivity 显示 0，但可用 Thermal Conductivity XX|XY|XZ|YX|YY|YZ|ZX|ZY|ZZ 显示矩阵分量；orthotropic 对称，YX|ZX|ZY 不提供（`#L50888-#L50895`）。

| 选项 | 适用与输入 | 公式/要点 |
|---|---|---|
| anisotropic（§8.5.6.1，`#L50912-#L50941`） | 主轴与全局坐标对齐且矩阵分量为常数；不对齐需自行转换 $k_{ij}$ | $k_{ij}=k\,\hat e_{ij}$（8.53），$\hat e_{ij}$ 可非对称（2×2/3×3）；Anisotropic Conductivity 对话框输矩阵分量，Conductivity 选常数/温变/UDF |
| biaxial（§8.5.6.2，`#L50942-#L50951`） | **仅壳导热壁面模型**的固体材料 | 横向（法向）Transverse Conductivity 与平行壳面的 Planar Conductivity（各向同性）均可为常数/多项式/分段线性/分段多项式 |
| orthotropic（§8.5.6.3，`#L50952-#L50979`） | 主方向相互正交、但不必对齐全局系 | $k_{ij}=k_\xi e_{\xi i}e_{\xi j}+k_\eta e_{\eta i}e_{\eta j}+k_\zeta e_{\zeta i}e_{\zeta j}$（8.54）；3D 只需给 Direction 0/1 两正交方向；导率 0/1/2 可常数/温变/UDF/expression/输入参数（TUI 需先 define/parameters/enable-in-TUI? yes）；2D 只需 $\hat e_\xi$ 与 $k_\xi,k_\eta$ |
| cyl-orthotropic（§8.5.6.4，`#L50980-#L51003`） | 柱坐标径向/切向/轴向 | 3D 给原点、轴向与径向/切向/轴向导率；2D 给原点与径向/切向（轴向恒 +Z）；Fluent 按单元在柱坐标中的位置自动逐单元计算矩阵；近壁导率用壁面相邻单元而非壁面本身 |
| principal-axes-values（§8.5.6.5，`#L51004-#L51045`） | 主轴不全局对齐、不正交 | 输 3 个线性无关主轴 $\vec n^1,\vec n^2,\vec n^3$ 与主值 K₁,K₂,K₃；$[\mathbf k]=[\mathbf N][\mathbf D][\mathbf N]^{-1}$（8.56），[N] 列为主轴分量，[D]=diag(kK₁,kK₂,kK₃)（8.57–8.58）；Conductivity 选常数/温变/UDF |
| user-defined-anisotropic-k（§8.5.6.6，`#L51046-#L51051`） | 矩阵分量非恒定且独立变化（空间函数、复合材料拼接） | 用 DEFINE_ANISOTROPIC_CONDUCTIVITY UDF 定义矩阵，编译/解释后在下拉中选 user-defined-anisotropic-k 挂接 |

## 边界提示

- 各向异性固体区可调热流计算方法（稳定性与收敛速率）、温度梯度方法（速度）与热流系数松弛（收敛），见手册 Settings for Anisotropic Solid Zones（`#L50897-#L50899`）。
- 曲线坐标系各向异性设置另见 [[Fluent曲线坐标系各向异性导热-设置流程]]；壳体导热见 [[Fluent壳体导热-启用与层物理处理]]。
- 出处：[[Ansys Fluent User's Guide]] §8.5.6。
