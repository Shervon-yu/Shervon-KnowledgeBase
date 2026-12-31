---
type: concept
title: FluentCaseCheck-五类最佳实践规则速查
question: Fluent Case Check 的 Mesh、Models、Boundary and Cell Zone Conditions、Materials、Solver 五个标签各会给出哪些最佳实践建议，命中时该改什么、去哪里改？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.20.2.1–§36.20.2.5，Case Check 五类规则逐条速查：Mesh（未检查网格、最小正交质量<0.01、动态网格先预览 zone motion 再 preview mesh motion、轴对称有 x 轴下节点须平移）、Models（standard k-ε→realizable、DO/Energ…
aliases: [Checking the Mesh, Checking Model Selections, Checking Boundary and Cell Zone Conditions, Checking Material Properties, Checking Solver Settings, Case Check rules, 案例检查规则]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.20.2.1
    lines: "#L107482-#L107537"
  - book: Ansys Fluent User's Guide
    section: §36.20.2.2
    lines: "#L107538-#L107599"
  - book: Ansys Fluent User's Guide
    section: §36.20.2.3
    lines: "#L107600-#L107693"
  - book: Ansys Fluent User's Guide
    section: §36.20.2.4
    lines: "#L107694-#L107727"
  - book: Ansys Fluent User's Guide
    section: §36.20.2.5
    lines: "#L107728-#L107813"
related: ["[[Fluent案例检查CaseCheck-建议分类与实施分工]]", "[[Fluent网格质量评价指标]]", "[[Fluent劣质网格数值处理-默认启用与修正阶次选型]]", "[[Fluent求解限制-绝对压力温度与正性速率限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCaseCheck-五类最佳实践规则速查

## 查询对象与口径

Case Check 对话框五个标签的逐条建议（均为**建议性最佳实践**，不是报错；可应用或保留当前设置，自动/手动实施分工见 [[Fluent案例检查CaseCheck-建议分类与实施分工]]）。命中建议时按"建议 → 修改路径"逐条处理。

## 键值表

| 标签 | 建议（触发条件） | 处理 / 修改路径 | 出处 |
|---|---|---|---|
| Mesh | 未检查过网格 | 读入或任何网格修改后立即 Setup → General → Check | `#L107486-#L107492` |
| Mesh | Minimum Orthogonal Quality < 0.01 | 先改善网格质量：Setup → General → Report Quality | `#L107494-#L107498` |
| Mesh | 使用 Dynamic Mesh 模型 | 先预览 Zone Motion（Setup → Dynamic Mesh → Dynamic Mesh → Display Zone Motion...，快且不改网格，易发现方向/中心错），再预览 Mesh Motion（Preview Mesh Motion...；有 prescribed motion 的动态网格必须做；仅显示模拟中网格有效性） | `#L107500-#L107508` |
| Mesh | 轴对称或轴对称旋转且节点落在 x 轴下方 | 平移网格：Domain → Mesh → Transform → Translate...（x 轴下节点会生成负体积） | `#L107510-#L107516` |
| Models | 使用 standard k-ε | 考虑改用 realizable k-ε（Setup → Models → Viscous → Edit...） | `#L107540-#L107546` |
| Models | 启用了 DO/Energy coupling | 仅当光学厚度 > 10 才用 DO/Energy 耦合；否则禁用（Setup → Models → Radiation → Edit...） | `#L107548-#L107550` |
| Models | 使用 S2S 辐射但未参与视角因子计算的边界温度不合适 | 将其设为合适值（通常为环境温度，默认 300 K） | `#L107552-#L107554` |
| Models | 存在 mixing plane | 把 Mixing Plane 对话框 Under-Relaxation 设为 1.0 | `#L107556-#L107558` |
| Models | 动态网格启用 remeshing | 同时启用 smoothing（Setup → Dynamic Mesh → Dynamic Mesh） | `#L107560-#L107562` |
| Models | 热力型 NOx 且湍流流动 | 设置 NOx Turbulence Interaction Mode（Setup → Models → NOx → Edit...） | `#L107564-#L107568` |
| Models | 混合物多相启用 Singhal 空化模型 | 考虑改用 Schnerr-Sauer 或 Zwart-Gerber-Belamri 空化模型（Setup → Models → Phases → Interaction...） | `#L107570-#L107574` |
| Boundaries and Cell Zones | 轴对称/轴对称旋转的几何 | 中心线（x 轴）边界类型设为 axis | `#L107602-#L107606` |
| Boundaries and Cell Zones | 同时存在压力入口与 outflow | 不兼容；改出口或把压力入口改为 velocity/mass-flow 入口 | `#L107608-#L107614` |
| Boundaries and Cell Zones | outflow + 理想气体密度律 | 不兼容（即使不可压、密度随时间变化也不可用 outflow）；改出口边界 | `#L107616-#L107620` |
| Boundaries and Cell Zones | 理想气体密度律且 Operating Pressure > 0 | 工作压力会加到表压得到绝对压力；确认设置（Setup → Boundary Conditions → Operating Conditions...） | `#L107622-#L107626` |
| Boundaries and Cell Zones | 理想气体密度律且压力边界条件为 0 | 改用正值非零压力边界（可压缩等熵关系要求） | `#L107628-#L107632` |
| Boundaries and Cell Zones | 湍流模型下进出口湍流参数为默认值 | 检查 K/Epsilon 或 K/Omega 默认值（默认 1）；调整值或换湍流指定方法 | `#L107634-#L107640` |
| Boundaries and Cell Zones | Wall 启用 Shell Conduction | 每层 Thickness 须为非零 | `#L107642-#L107646` |
| Boundaries and Cell Zones | VOF 模型的进出口体积分数 | 各相应设为 0 或 1，不允许中间值 | `#L107648-#L107654` |
| Boundaries and Cell Zones | mixture/Eulerian 多相 + outflow | 不兼容（仅 VOF 明渠流可用 outflow）；改出口边界 | `#L107656-#L107660` |
| Boundaries and Cell Zones | 流体区为 Moving Mesh/Moving Reference Frame 而壁面为静止 | 壁面动量标签改为 Moving Wall，相对相邻 cell zone 定义；绝对系静止者例外 | `#L107662-#L107668` |
| Boundaries and Cell Zones | 流体区选了 Moving Mesh 或 Moving Reference Frame | 旋转/平移速度须设非零值（Setup → Cell Zone Conditions） | `#L107670-#L107674` |
| Boundaries and Cell Zones | 入口为默认值（mass-flow-inlet/velocity-inlet） | 复核并修正默认设置 | `#L107676-#L107680` |
| Boundaries and Cell Zones | 使用热交换器模型 | 需定义多孔区：宏模型需主侧，双单元模型需主侧与辅侧（Setup → Cell Zone Conditions） | `#L107682-#L107684` |
| Materials | 组分输运 + 体积反应 | 各组分 $C_p$ 用温度多项式（Setup → Materials） | `#L107696-#L107700` |
| Materials | 密度选 boussinesq | 须给非零 Density 常量与有效热膨胀系数 | `#L107702-#L107706`、`#L107710-#L107712` |
| Materials | 启用任意辐射模型且吸收系数为默认 | 输入材料的吸收系数（Setup → Materials） | `#L107708-#L107708` |
| Solver | 流体边界动网格（Moving Mesh） | General 任务页设为 Transient | `#L107730-#L107734` |
| Solver | 梯度格式非 LSQ cell-based | 建议 least squares cell-based（对不规则非结构网格精度近 node-based 且更省） | `#L107736-#L107738` |
| Solver | Energy 方程欠松弛 < 0.90 | 设 0.90–1.0；自动实施会设为 0.90，更大须手动改 | `#L107740-#L107744` |
| Solver | NOx 模型欠松弛 < 0.90 | 至少 0.90（初算可低，得初解后升高） | `#L107746-#L107748` |
| Solver | DO 辐射欠松弛 < 0.90 | 至少 0.90（同上） | `#L107750-#L107752` |
| Solver | P1 辐射 | 辐射欠松弛设为 1.0 | `#L107754-#L107756` |
| Solver | 组分输运 + Energy | species 与 energy 欠松弛均至少 0.90 | `#L107758-#L107760` |
| Solver | 非稳态 DPM 且每时间步 1 次 DPM 更新 | DPM 欠松弛设为 1 | `#L107762-#L107764` |
| Solver | 非预混/部分预混燃烧 | mean mixture fraction 欠松弛至少 0.90 | `#L107766-#L107768` |
| Solver | 一阶离散 | 最终解建议二阶离散（初解可用一阶） | `#L107770-#L107772` |
| Solver | MRF 模型 | 初始化用绝对参考系（Relative to Cell Zone 为默认，会致初场不连续/前几次迭代收敛问题） | `#L107774-#L107776` |
| Solver | VOF 模型 | 压力离散建议 PRESTO!（强旋、高 Rayleigh 数自然对流、高速旋转、多孔介质、强曲率区域也推荐） | `#L107778-#L107780` |

## 未定项与例外

- 个别行原文默认值符号在 OCR 中缺失（如 mass-flow-inlet/velocity-inlet 默认值、K/Epsilon 默认 1 的符号），本页只记原文可辨文字，不补数值。
- 原文标签图号：Mesh 图 36.60、Models 图 36.61、Boundaries and Cell Zones 图 36.62、Materials 图 36.63、Solver 图 36.64。
- 各条的具体对话框路径原文以排版符号给出，本页按文字转述；"自动实施"仅对带 Apply 复选框的条目可用，见主页面。

## 相关

- [[Fluent案例检查CaseCheck-建议分类与实施分工]]
- [[Fluent网格质量评价指标]]
- [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]
- [[Fluent求解限制-绝对压力温度与正性速率限制]]
- [[Fluent单参考系MRF设置]]
