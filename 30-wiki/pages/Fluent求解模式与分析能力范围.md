---
type: concept
title: Fluent求解模式与分析能力范围
question: Fluent 的 meshing/solution 两种模式各做什么，solution 模式按能力域查分别覆盖哪些维度、网格、物理模型与多物理耦合？
description: 依据用户指南 §1.2 的查表页：按模式、维度、网格、流动传热、组分燃烧、多相离散相、多孔集总、声学运动、优化扩展和附加模块逐项查 solution 模式能力；并行求解器支持同机或多机多处理器。
aliases: [Program Capabilities, Fluent capabilities, Fluent功能范围, solution mode capabilities]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.2
    lines: "#L7474-#L7615"
related: ["[[Fluent许可等级与功能边界]]", "[[Fluent网格与求解模式切换流程]]", "[[Fluent单精度与双精度求解器的选择]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]", "[[Fluent FMU联合仿真-限制与设置步骤]]", "[[FluentVBM启用条件-仅3D并行且不支持多相无黏]]", "[[Fluent动态负载平衡-默认权重与触发间隔]]", "[[Fluent反应通道模型-适用与网格限制]]", "[[Fluent旧case读入-UNS与RAMPANT的求解模式映射]]", "[[Fluent海绵层-推荐参数取值]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent求解模式与分析能力范围

## 查询对象与口径

本页按“模式或能力域 → 支持内容”查询 Fluent 的工作模式与 solution mode 能力范围。依据 2024 R2 用户指南 §1.2；这是求解器能力总表，不是许可承诺，具体许可见 [[Fluent许可等级与功能边界]]，模型组合合法性见 [[Fluent模型兼容性限制]]。

## 键值表

| 模式或能力域 | 支持内容 |
|:--|:--|
| meshing mode | 非结构体网格生成器；细节见 Meshing Mode Capabilities |
| solution mode | 设置并求解流动、传热与多物理场的主求解器 |
| 几何维度 | 2D 平面、2D 轴对称、2D 轴对称带旋流（旋转对称）、3D 流动 |
| 网格单元类型 | 四边形、三角形、六面体（brick）、四面体、楔形、金字塔、多面体及混合单元网格 |
| 流动 regime | 稳态或瞬态；不可压或可压，覆盖低速亚声速、跨声速、超声速与高超声速 |
| 流体与湍流 | 无黏、层流、湍流；牛顿或非牛顿流体；理想气体或真实气体 |
| 传热 | 强迫、自然、混合对流；固体-流体共轭传热；辐射 |
| 组分与燃烧 | 化学组分混合与反应，包括均相/非均相燃烧模型、表面沉积与表面反应模型 |
| 多相与离散相 | 自由面及气-液、气-固、液-固多相模型；分散相拉格朗日轨迹（颗粒/液滴/气泡），含连续相耦合与喷雾建模 |
| 空化与相变 | 空化模型；熔化/凝固相变模型 |
| 多孔介质 | 各向异性渗透率、惯性阻力、固体导热、多孔面压降 |
| 集总参数模型 | 风扇、泵、散热器、换热器 |
| 声学 | 预测流动诱导噪声的声学模型 |
| 运动参考系与动网格 | 惯性系与非惯性系（旋转/加速）；MRF 与滑移网格；混合平面模型用于转子-静子、液力变矩器等涡轮机械，含质量与旋流守恒选项；动网格 |
| 源项与物性 | 质量、动量、热、化学组分体积源项；材料物性数据库 |
| 设计优化与扩展 | adjoint 求解器或 mesh morpher/optimizer 做设计修改与优化；用户自定义函数（UDF）；与 GT-POWER、WAVE 的动态双向耦合 |
| 附加模块 | Battery、Continuous Fiber、Macroscopic Particle Model（MPM）、Fuel Cell、Magnetohydrodynamics（MHD）、Population Balance、Fluent Icing |
| 并行求解 | 同机或多机网络多处理器求解大网格算例 |

## 例外与未定项

- 界面只显示当前许可支持的功能；不表示任意模型组合都合法，版本级已知缺陷见 §1.3。
- 本页对应 2024 R2。

## 相关

- [[Fluent许可等级与功能边界]]：Pro/Premium/Enterprise 对各能力的开关。
- [[Fluent网格与求解模式切换流程]]：meshing 与 solution 模式之间的切换步骤。
- [[Fluent模型兼容性限制]]：模型组合的非法清单。
- [[Ansys Fluent User's Guide]]：全书章节地图。
