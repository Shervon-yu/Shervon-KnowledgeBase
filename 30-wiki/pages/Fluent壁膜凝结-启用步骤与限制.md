---
type: concept
title: Fluent壁膜凝结-启用步骤与限制
question: Fluent 的膜凝结（Film Condensation）模型在什么条件下被触发，当前有哪些限制，从已有/无液滴注射的算例出发启用它需要按什么顺序设置哪些模型与选项？
description: 依据 Fluent 2024 R2 用户指南 §24.6.3（P-02 操作流程页）：当气相主体中可凝蒸汽分压超过壁膜温度下（无膜时为壁温下）的蒸汽压时凝结并生成液膜；限制为膜颗粒静止、每壁面仅单种材料（液滴或多组分）可凝、气相至少一组分非凝。启用步骤：开能量方程、组分输运与非稳态颗粒追踪；无液滴/多组分注射时建 condensate 注射（仍需液滴或多组分注射定义气液材料对）；
aliases: [Film Condensation, film condensation model, condensate injection, Evaporating Species, wall condensation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81712-#L81766"
related: ["[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]", "[[Fluent壁膜-气侧边界层模型默认启用规则]]", "[[Fluent壁膜-初始化patch流程与膜质量公式]]", "[[FluentDPM-颗粒类型与激活的定律]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁膜凝结-启用步骤与限制

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-02 操作流程页。

## 目标与前提（触发条件与限制）

**膜凝结模型**：气相蒸汽在表面凝结为液相；当气相主体混合物中可凝蒸汽组分的**分压超过壁膜温度下的蒸汽压**，或（无膜存在时）超过**壁温下的蒸汽压**时触发，蒸汽组分凝结并在壁面生成液膜（§24.6.3，`#L81714`）。理论见 Theory Guide "Film Condensation"（`#L81766`）。

**当前限制**（`#L81716-#L81724`）：
- 膜颗粒是**静止的**（stagnant）；
- 某一壁面上只能有**单一材料**（液滴或多组分）的颗粒凝结；
- 气相混合物中**至少有一种组分是非凝结的**。

## 有序步骤

1. **启用以下模型**：Energy 方程、Species Transport 模型、Discrete Phase Model 中的 **Unsteady Particle Tracking**（`#L81728-#L81734`）。
2. **建凝结注射**：若算例中尚无 droplet 或 multicomponent 注射，可在 Set Injection Properties 的 Injection Type 下拉选 **condensate** 建凝结注射并按需定义其属性；但**必须有** droplet 或 multicomponent 注射来定义凝结过程的气-液材料对（`#L81736-#L81746`）。
3. **指定可凝组分**：对每条 droplet 与 multicomponent 注射，在 Evaporating Species 中选可凝组分（`#L81750`）。
4. **在壁面启用膜凝结**：Wall 对话框 DPM 页 Discrete Phase BC Type 选 **wall-film**，对可能发生凝结的每个壁面启用 **Film Condensation**；若 Gas-Side Boundary Layer Model 原先被禁用，Fluent 会自动启用它；**Film Condensation 仅在 wall-film DPM 边界条件下可用**（`#L81752-#L81756`）。
5. **启用线性化源项**：Discrete Phase Model 对话框 Numerics 页勾 **Linearized Source Terms**；有助于稳定凝结求解，**强烈建议**启用（`#L81760-#L81762`）。

## 完成判据与产出

当条件满足时，所选蒸发组分会在启用了 Film Condensation 的壁面上凝结，形成 droplet 或 multicomponent 膜颗粒，取决于 Set Injection Properties 中所选 Particle Type（`#L81764`）。

## 相关

- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：壁膜总流程。
- [[Fluent壁膜-气侧边界层模型默认启用规则]]：凝结时气侧边界层始终生效。
- [[Fluent壁膜-初始化patch流程与膜质量公式]]：初始化已有液膜。
- [[Fluent拉格朗日壁膜-不兼容模型与网格限制]]：壁膜限制。
