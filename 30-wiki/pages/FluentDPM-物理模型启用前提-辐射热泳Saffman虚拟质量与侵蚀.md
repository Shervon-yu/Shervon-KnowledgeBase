---
type: concept
title: FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀
question: Fluent DPM 中 Particle Radiation Interaction、Thermophoretic Force、Saffman Lift、Virtual Mass/Pressure Gradient、Erosion/Accretion 与 Temperature Dependent Latent Heat 各在什么条件下启用并需补什么材料属性？
description: 依据 Fluent 2024 R2 用户指南 §24.2.5，给出辐射颗粒相互作用仅 P-1 或离散坐标辐射模型可用且需发射率与散射因子；热泳力需热泳系数；Saffman 举力用于亚微米颗粒；Virtual Mass 与 Pressure Gradient 用于流体密度接近或超过颗粒（液流气泡）；侵蚀/增积在壁面更新轨迹时算且基于真实壁位；温度相关潜热需液滴与蒸发组分准确温度相关比热。
aliases: [Particle Radiation Interaction, Thermophoretic Force, Saffman Lift Force, Virtual Mass Force, Pressure Gradient Force, Erosion Accretion, Temperature Dependent Latent Heat]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78314-#L78492"
related: ["[[FluentDPM-汽化压力选项与压力相关沸腾]]", "[[FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据]]", "[[FluentDPM-碰撞聚并与破碎选项的联动]]", "[[FluentDPM-DEM碰撞模型-设置与限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 各物理模型的启用条件（Physical Models 页）

| 选项 | 启用条件 / 附加要求 | 出处 |
|:--|:--|:--|
| **Particle Radiation Interaction** | 仅当使用 **P-1 或 discrete ordinates（DO）辐射模型**时可用；还需为颗粒材料定义发射率与散射因子（式 5.73） | `#L78362-#L78364` |
| **Thermophoretic Force** | 需为颗粒材料定义热泳系数（式 12.11） | `#L78366-#L78368` |
| **Saffman Lift Force** | 用于**亚微米颗粒**，计入剪切引起的举力 | `#L78370-#L78372` |
| **Virtual Mass Force + Pressure Gradient Force** | 当流体密度接近或超过颗粒密度时（如液流中的气泡）建议计入 | `#L78374-#L78376` |
| **Erosion/Accretion** | 启用后颗粒轨迹更新时在壁面边界计算侵蚀与增积速率；还须为每个壁面 zone 选侵蚀模型并设参数；**侵蚀速率按真实壁面位置计算，DPM 粗糙壁模型中壁面朝向变化不计入** | `#L78378-#L78394` |
| **Temperature Dependent Latent Heat** | 需同时提供液滴与蒸发组分材料准确的温度相关比热数据（式 12.92） | `#L78444-#L78446` |
| **Breakup** | 启用后默认打开 Consider Children in the Same Tracking Step 并对所有合适注射启用破碎；各注射可单独设/关 | `#L78486-#L78490` |

- 曳力律：可为每个注射选择 **8 种曳力律**，在 Set Injection Properties 的 Physical Models 页指定（§24.2.4，`#L78314-#L78316`）。
- 上述选项均在 Discrete Phase Model 对话框 Physical Models 页开启（`#L78318-#L78322`）。

## 相关

- [[FluentDPM-汽化压力选项与压力相关沸腾]]：压力与沸腾物理选项。
- [[FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据]]：粒子对湍流的调制。
- [[FluentDPM-碰撞聚并与破碎选项的联动]]：碰撞/聚并/破碎的选项关系。
