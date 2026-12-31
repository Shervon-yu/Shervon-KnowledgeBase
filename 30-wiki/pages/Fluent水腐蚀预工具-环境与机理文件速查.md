---
type: concept
title: Fluent水腐蚀预工具-环境与机理文件速查
question: Fluent Water Corrosion Pre Tool 的两种环境各生成哪些机理文件与混合物材料，Fixed pH 与电化学机理如何选用？
description: 依据 §19.1.3，水腐蚀预工具支持 Strong Acid 与 CO2 Environment：两者均生成阳/阴/复合电化学机理，CO2 另生成体积机理与专属混合物，Fixed pH 仅用于 CO2，不同表面电偶与同面均匀分别选 anodic/cathodic 与 combined-echem。
aliases: [Water Corrosion Pre Tool, CO2 Environment, Strong Acid corrosion mechanism]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L71227-#L71325"
related: ["[[Fluent电化学模型-密度基求解器不可用]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水腐蚀预工具-环境与机理文件速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

Water Corrosion Pre Tool 在 Fluent 启动前生成电化学水腐蚀模拟所需的混合物材料与机理文件；以下项目按 §19.1.3 末尾工具说明（`#L71227-#L71325`）。

## 键值表

| 键/选项 | 值或行为 |
|:--|:--|
| **环境类型** | Strong Acid Environment 或 CO2 Environment（`#L71227-#L71243`） |
| **CO2 Environment 生成的混合物** | `mixture-co2-corrosion`（`#L71293-#L71305`） |
| **Strong Acid Environment 生成的混合物** | `mixture-strong-acid`（`#L71293-#L71305`） |
| **两种环境都生成的机理** | `mechanism-anodic`、`mechanism-cathodic`、`mechanism-combined-echem`（`#L71307-#L71315`） |
| **CO2 额外的体积机理** | `mechanism-volumetric`（`#L71307-#L71315`） |
| **Compute Equilibrium** | 将所得平衡结果传递给边界条件与初始化（`#L71317-#L71319`） |
| **Fixed pH Value** | 仅在 CO2 Environment 下使用（`#L71321-#L71323`） |
| **电化学机理用途** |  galvanic（不同表面构成电偶）用 anodic/cathodic；uniform（同一表面）用 combined-echem（`#L71325`） |

## 例外与未定项

- 预工具界面中的部分输入项与默认数值本页未逐项收录；需时按原文工具章节查证，不在此臆补。
- 腐蚀工具输出的是机制文件与材料名；电化学模型求解器兼容性见链接页。

## 相关

- [[Fluent电化学模型-密度基求解器不可用]]：电化学模型的求解器限制。
- [[Fluent模型兼容性限制]]：模型组合限制。
- [[Ansys Fluent User's Guide]]：原书来源。
