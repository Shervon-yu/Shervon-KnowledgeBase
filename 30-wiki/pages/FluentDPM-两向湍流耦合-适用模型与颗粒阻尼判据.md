---
type: concept
title: FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据
question: Fluent DPM 的两向湍流耦合中颗粒何时阻尼湍流涡、何时产生湍动能，哪些湍流模型支持 Two-Way Turbulence Coupling？
description: 依据 Fluent 2024 R2 用户指南 §24.2.5.9，给出颗粒直径小于湍流长度尺度十分之一时阻尼湍流，较大粒径产生湍动能；Two-Way Turbulence Coupling 支持 k-ε、k-ω（除 WJ-BSL-EARSM）、Transition k-kl-omega、Transition SST、SAS、DES+Realizable k-ε、DES+SST 等。
aliases: [Two-Way Turbulence Coupling, turbulence modulation, 两向湍流耦合, 颗粒湍流调制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78448-#L78470"
related: ["[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[Fluent湍流模型选择要点]]", "[[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 单点判据

颗粒可阻尼或产生湍流涡；Fluent 用文献 [9] 的式 (C-4) 计算湍流调制：**当颗粒直径小于湍流长度尺度的十分之一时发生阻尼（damping）；对更大粒径则产生湍动能**（§24.2.5.9，`#L78448-#L78450`）。即

$$d_{p}<\tfrac{1}{10}\,\ell_{t}\ \Rightarrow\ \text{阻尼};\qquad d_{p}>\tfrac{1}{10}\,\ell_{t}\ \Rightarrow\ \text{产生湍动能}.$$

（$d_p$ 为颗粒直径，$\ell_t$ 为湍流长度尺度；$\varepsilon$ 方程型与 $\omega$ 方程型湍流模型的对应源项均被计入，`#L78450`。）

## 支持的湍流模型（Two-Way Turbulence Coupling 可用）

启用方式：Physical Models 页勾 Two-Way Turbulence Coupling；源项计入 $\varepsilon$ 方程（$k$-$\varepsilon$ 类）或 $\omega$ 方程（$k$-$\omega$ 类）（`#L78450-#L78452`）。可用模型为（`#L78454-#L78468`）：

1. $k$-$\varepsilon$ 模型（双方程）；
2. $k$-$\omega$ 模型（双方程），**但代数雷诺应力子模型 WJ-BSL-EARSM 除外**；
3. Transition $k$-$kl$-$\omega$ 模型（三方程）；
4. Transition SST 模型（四方程）；
5. Scale Adaptive Simulation（SAS）；
6. Detached Eddy 模型配 Realizable $k$-$\varepsilon$（DES）；
7. Detached Eddy 模型配 SST（DES）。

**自动禁用规则**：若使用上述列表之外的湍流模型，Fluent 求解器会自动禁用 Two-Way Turbulence Coupling 选项（`#L78470`）。

## 相关

- [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]：同一 Physical Models 页的其他选项。
- [[Fluent湍流模型选择要点]]：各湍流模型适用性。
- [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]：湍流对颗粒扩散的另一面。
