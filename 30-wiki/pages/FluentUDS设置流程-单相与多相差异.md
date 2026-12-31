---
type: concept
title: FluentUDS设置流程-单相与多相差异
question: Fluent 中新建并求解用户自定义标量（UDS）需要哪些设置步骤，单相流与多相流的设置有何差异，收敛怎么判断与改善？
description: 依据 Fluent 2024 R2 §9.1.3，UDS 设置依次为方程数与索引、求解区域、通量/非稳态函数、源项、扩散系数、边界条件、求解与后处理；最多 50 个方程，多相流需选相（默认 mixture）；收敛判据可调、残差不可靠时用 UDS 监视器。
aliases: [UDS设置流程, UDS对话框, User-Defined Scalars设置, UDS边界条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §9.1
    lines: "#L53407-#L53658"
related: ["[[FluentUDS方程-单相通量与多相混合口径]]", "[[FluentUDS对流项选项-全局适用规则]]", "[[Fluent标准初始化-初值来源与重置口径]]", "[[Ansys Fluent User's Guide]]", "[[Fluent参数化与自定义任务页-右键分支入口速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentUDS设置流程-单相与多相差异

## 单点断言

创建 UDS 的入口是 **Parameters & Customization → User Defined Scalars New...**（§9.1.3.1），最多定义 **50** 个标量方程，Fluent 从 0 起编号并赋予默认名 User Scalar 0、User Scalar 1…（可用 UDF 改名）。对每个标量须依次确定：求解区域、通量函数、非稳态函数、源项、扩散系数和边界条件；多相流的差别是必须为标量选择所属相（primary/secondary/mixture），默认关联类型为 **mixture**（`#L53497-#L53657`）。

## 设置步骤（单相）

1. **方程数与索引**：在 User-Defined Scalars 对话框输入方程数；确保 UDS Index 从首个标量起逐项设置（`#L53529-#L53561`）。
2. **入口扩散**：勾选 **Inlet Diffusion** 则对所有流入/流出边界包含扩散项（`#L53549`）。
3. **UDS Index 参数**（`#L53551-#L53561`）：
   - Solution Zones：all fluid zones / all solid zones / all zones / selected zones（选 selected 后 Edit 选列表）。
   - Flux Function：none / mass flow rate / user-defined function（决定求解理论指南式 1.9/1.10/1.11，即本文式 9.2/9.3/9.4 的稳态形式）。
   - Unsteady Function：稳态选 none，瞬态选 default，或用 UDF；逐索引重复后 OK。
4. **源项**：在 Fluid 或 Solid 对话框启用 **Source Terms** 并进入 Source Terms 标签；对每个标量点 Edit... 打开 User Scalar Sources，增加 Number of User Scalar Sources，每项选 none / constant / UDF（`#L53565-#L53581`）。
5. **扩散系数**：Setup → Materials → Create/Edit，UDS Diffusivity 选 **defined-per-uds**（默认）或 **user-defined**（`#L53583-#L53593`）。
6. **边界条件**（Setup → Boundary Conditions，UDS 标签）：每个标量选 Specified Flux 或 Specified Value；两侧都求解的两面壁可选 **Coupled Boundary**，该选项只有在标量同时定义于流体与固体区时才出现（`#L53595-#L53599`）。
   - Specified Flux 输入的是边界通量（理论指南左端括号项的相反数点乘指向域内的法向 $n$）；Specified Value 输入标量本身在边界上的值（`#L53601`）。
7. **求解**：在 Solution Controls 设参数，像其他标量一样为每个 UDS 指定初值并计算（`#L53607`）。
8. **后处理**：变量列表含 User Defined Scalars... 类别，给出 User Scalar-n 及 Diffusion Coef. of Scalar-n（扩散系数，式 1.8–1.11 中的 $\Gamma_k$）（`#L53609-#L53613`）。

## 收敛控制

- 须保证标量输运问题有适当的 Dirichlet/Neumann 边界条件；按问题性质，UDS 方程可能需要比默认收敛准则 **0.1** 更严格的收敛（`#L53511`）。
- 残差有时不反映解的质量：应在 UDS 上建立监视器（monitors）判断收敛（`#L53513`）。
- 可改善收敛的控制：Advanced Solution Controls 中用 **F-Cycle 等定循环**代替 Flexible cycle；加 **Biconjugate gradient stabilization** 稳定器；用 **ILU smoother**；增大 pre-/post-sweeps；调整欠松弛因子（`#L53515-#L53523`）。这些调整可能增加计算时间。

## 多相流的差异（§9.1.3.2）

- 对话框新增 **Phase** 选择：primary phase、secondary phase 或 mixture；默认关联类型所有标量为 mixture；Inlet Diffusion 默认已启用并保持（`#L53637-#L53645`）。
- Flux Function 与 Unsteady Function 设置同单相；源项在 Fluid/Solid 对话框设置，边界条件在混合物上对所有壁面/流入/流出边界设置，方法同单相（`#L53653-#L53655`）。
- 为瞬时项、对流通量与源项提供的 UDF 会按标量关联设置直接从相域或混合域调用（`#L53509`）。
- 求解参数、给每个 UDS 初值并计算同单相（`#L53657`）。

## 相关

- 方程形式与混合量定义见 [[FluentUDS方程-单相通量与多相混合口径]]。
- 对话框选项见 [[FluentUDS对流项选项-全局适用规则]]。
- Parameters and Customization 任务页的右键分支集合（含 User-Defined Scalars 入口）见 [[Fluent参数化与自定义任务页-右键分支入口速查]]（§51.21 #L158357-#L158366）。
