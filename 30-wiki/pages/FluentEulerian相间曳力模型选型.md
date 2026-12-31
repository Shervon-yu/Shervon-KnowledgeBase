---
type: concept
title: FluentEulerian相间曳力模型选型
question: Fluent Eulerian 相间曳力有哪些模型，各适用什么相组合与流态，默认选项是什么，曳力修正怎么选？
description: Eulerian 相间曳力选型：流-流（schiller-naumann 默认、grace、tomiyama、ishii-zuber 等）、流-固（wen-yu、gidaspow、syamlal-obrien、emms、filtered 等）、固-固与常数/UDF/none 的适用条件，以及 Drag Modification 选项。
aliases: ["Eulerian曳力模型", "相间曳力选型", "drag models Fluent", "Drag Modification"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.2.5.1
    lines: "#L89448-#L89568"
related: ["[[FluentEulerian模型相定义与相间作用力]]", "[[FluentEulerian相间非曳力作用力速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian相间曳力模型选型

> 覆盖：《Ansys Fluent User's Guide》§26.5.2.5.1–§26.5.2.5.1.1（#L89448-#L89568）。页型：P-05 选型对照页。

## 选择任务与约束
在 Eulerian 多相计算中为**每一相**在 `Phase Interaction` 的 `Drag Coefficient`（`Drag coefficient` 组）选择曳力系数函数（#L89450-#L89452）。可选项随相组合与已启用模型而变化：
- 流体-流体模型用于含连续相与分散相的液-气/液-液对；流体-固体模型用于含颗粒相的流化床/气固/液固对；固-固对称模型用于一对固体相；`constant`/`user-defined`/`none` 对任意相可临时处理。
- 颗粒物性、粒径与次相定义在 `Phases` 页完成（本页只讲曳力函数选择，相关页给定义流程）。
- 原书给出的曳力函数对应 Theory Guide 方程（Eq14.516、14.215、14.219、14.225、14.230、14.236、14.247、14.282、14.284、14.269、14.279、14.292、14.286、14.288、14.290、14.488），此处保留模型名与适用条件。

## 候选×准则对照

### 流体-流体曳力（fluid-fluid）
| 模型（GUI 选项） | 适用流态 / 关键条件 | 默认/备注 | 出处 |
|:---|:---|:---|:---|
| `ishii` | 流体-流体；**仅沸腾模型启用时可用**（Eq14.516） | 沸腾专用 | #L89454 |
| `schiller-naumann` | 通用流体-流体，适合一般多相计算（Eq14.215） | **默认方法**；均相 PBM 也可选 `schiller-naumann-pb`，界面面积由 PBM 变量直接算 | #L89458 |
| `morsi-alexander` | 流体-流体；在宽 Reynolds 数范围频繁调整函数，最完整（Eq14.219） | 稳定性可能不如其他模型 | #L89460 |
| `symmetric` | 分散相在域内某区域可转为连续相（如底部注空气、上部为连续空气） | **Multi-Fluid VOF 默认**（Eq14.225） | #L89462 |
| `grace` | 气-液；气泡可为球形/椭球/球帽（Eq14.230） | Grace Swarm Correction：`Cexp` 常数或 UDF；稀疏颗粒默认 0；密相小气泡取负（Ishii-Zuber 用 −1，也有 −0.5 成功），大气泡取正（Ishii-Zuber 用 2，也有 4） | #L89464-#L89478 |
| `tomiyama` | 气-液；气泡可为球形/椭球/球帽（Eq14.236） | 同 Grace 适用场景 | #L89480 |
| `ishii-zuber` | 气-液；气泡形状多样，自动计入高含气率下气泡群的群聚效应 | 适用于球形/椭球/球帽气泡 | #L89482-#L89486 |
| `anisotropic` | 自由表面建模（Multi-Fluid VOF） | 界面法向阻力高、切向阻力低 | #L89488 |
| `universal-drag` | 气泡-液体和/或液滴-气体；域特征长度远大于平均气泡/液滴尺寸、形状多样（Eq14.247） | 选中后须设 `Surface Tension Coefficient`，同时作用于主相与次相 | #L89490 |

### 流体-固体曳力（fluid-solid）
| 模型（GUI 选项） | 适用流态 / 关键条件 | 默认/备注 | 出处 |
|:---|:---|:---|:---|
| `wen-yu` | 稀相流：次相总体积分数显著低于主相（Eq14.282） | 均相 PBM 另有 `wen-yu-pb`（界面面积由 PBM 变量算） | #L89492 |
| `gidaspow` | 密相流化床（Eq14.284） | 推荐用于密相鼓泡/流化 | #L89494 |
| `syamlal-obrien` | 一般流-固（Eq14.269） | 推荐与 Syamlal-O'Brien 颗粒黏度模型联用 | #L89496 |
| `syamlal-obrien-para` | 参数化 Syamlal-O'Brien（Eq14.279）；针对原模型床层膨胀欠/过预测；**仅 Geldart B 类颗粒、仅单一次相** | 首次选弹出对话框，输 `Void Fraction`（临界流化时床层气相体积分数）与 `Minimum Fluidization Velocity`（气相名义最小流化速度），`Validate/Apply` 计算 Eq14.280 的 c1、d1；改材料物性/次相粒径后须先初始化或跑≥1 迭代再算，否则用错物性 | #L89498-#L89524 |
| `syamlal-obrien-symmetric` | 一对固体相的固-固曳力（Eq14.292） | 对称 Syamlal-O'Brien | #L89524 |
| `huilin-gidaspow` | 流-固（Eq14.286）；从密相堆积极限过渡到稀相极限时混合函数更好 | 改进型 Gidaspow | #L89526 |
| `gibilaro` | 循环流化床流-固（Eq14.288） | — | #L89528 |
| `emms` | 气-固；介尺度非均匀结构主导、粗网格无法解析的商业规模流化床（Eq14.290） | **仅单分散两相颗粒流、无轴对称旋流**；不适用于非颗粒流 | #L89530-#L89532 |
| `filtered` | 气-固粗网格过滤曳力（Eq14.290、14.488） | Apply 后自动把颗粒相 `Granular Viscosity`/`Solid Pressure`/`Radial Distribution` 设为 filtered，径向分布置 0，颗粒体积黏度与颗粒温度恒 0；**仅单分散气-颗粒两相、无轴对称旋流**；收敛困难可先用均匀曳力算再切 filtered | #L89534-#L89548 |
| `constant` | 直接输入常数曳力函数值 | 标量输入 | #L89550 |
| `user-defined` | 用 UDF 定义曳力函数 | 见 Customization Manual | #L89552 |
| `none` | 暂时忽略两相间相互作用 | 非物理脱耦，仅调试 | #L89554 |

### 曳力修正（Drag Modification，§26.5.2.5.1.1）
Eulerian 或 Mixture 多相模型可为选定曳力定律追加修正项，作为曳力系数的**乘子**，可按每一主-次相对分别设置；默认 `Modification = none`（#L89556-#L89568）。
| 选项 | 作用 / 适用 | 出处 |
|:---|:---|:---|
| `none` | 不修正（默认） | #L89558 |
| `constant` | 用户给定常数乘子 | #L89560 |
| `brucato` | Brucato et al. 关联式；适用于稀薄气-液流与固-液流 | #L89562 |
| `wall-drag-enhancement` | 近壁曳力增强；改进近壁滑移速度预测与沸腾模拟 | #L89564 |
| `user-defined` | 用 DEFINE_EXCHANGE_PROPERTY UDF 给乘子 | #L89566 |

## 推荐分支
1. **一般多相、无特殊流态**：默认 `schiller-naumann`（Eulerian 除 Multi-Fluid VOF 外）；若用 Multi-Fluid VOF 且分散相可变连续相，用 `symmetric`。PBM 均相计算优先 `*-pb`。
2. **气-液气泡形状跨球形/椭球/球帽**：`grace`（注意 Cexp 群聚修正）、`tomiyama` 或 `ishii-zuber`；自由表面用 `anisotropic`。
3. **稀相气固/液固**：`wen-yu`；**密相流化床**：`gidaspow`，或与 Syamlal-O'Brien 颗粒黏度配套的 `syamlal-obrien`；床层膨胀偏差可用参数化 `syamlal-obrien-para`（仅 Geldart B、单次相）。
4. **循环流化床**：`gibilaro`；**粗网格流化床有介尺度结构**：`emms`/`filtered`（二者仅单分散、无轴对称旋流；filtered 会联动颗粒物性）。
5. **宽 Re 最完整但可能较不稳定**：`morsi-alexander`。**沸腾模型**：`ishii` 可用。
6. **仅需修正曳力**：在 `Modification` 选 `brucato`（稀相气液/固液）或 `wall-drag-enhancement`（近壁/沸腾）；或用 `constant`/UDF 自定义乘子，不影响曳力模型本体选择。

## 适用范围与边界
- `ishii` 只在沸腾模型启用时出现；`emms`/`filtered` 不适用于非颗粒流，且仅单分散、无轴对称旋流；`syamlal-obrien-para` 仅 Geldart B 单次相（#L89454、#L89522、#L89532、#L89548）。
- `filtered` 勾选 Apply 自动改颗粒物性，改回其他模型需手动核对 `Granular Viscosity`、`Solid Pressure`、`Radial Distribution`、`Granular Bulk Viscosity`、`Granular Temperature`。
- `syamlal-obrien-para` 输物性/粒径后须先初始化或迭代≥1 次再点 `Validate/Apply`，否则 c1、d1 基于旧物性（#L89520）。
- 所有曳力函数表达式与式号见 Theory Guide；本页是设置选型，不替代公式推导。
- 原文表格为 OCR 文本，模型名与 Eq 号已核对；上表未列的派生 `*-pb` 变体仅在均相群体平衡模型下出现。

## 相关
- [[FluentEulerian模型相定义与相间作用力]]
- [[FluentEulerian相间非曳力作用力速查]]
- [[FluentEulerian模型湍流与传热设置]]
- [[Ansys Fluent User's Guide]]
