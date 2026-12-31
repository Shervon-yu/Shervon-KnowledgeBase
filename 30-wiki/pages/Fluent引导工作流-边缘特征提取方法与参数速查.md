---
type: concept
title: Fluent引导工作流-边缘特征提取方法与参数速查
question: Fluent 引导工作流 Extract Edge Features 的三种 Extraction Method 各依据什么，需要设置哪些参数，Sharp Angle 默认是多少？
description: 用户指南 §4.8：Extract Edge Features 用于提取重要几何特征并保留到最终表面网格，可对特征施加尺寸控制。支持 Feature Angle、Intersection Loops、Sharp Angle 三种方法；Sharp Angle 默认 110°，Intersection Loops 可选 individually 或 collectively。
aliases: [Extract Edge Features, Feature Angle, Sharp Angle, Intersection Loops, Intersected By, edge-group-1]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.8
    lines: "#L16173-#L16240"
related: ["[[Fluent引导工作流-识别构造面的任务流程]]", "[[Fluent引导工作流-Add-Local-Sizing参数速查]]", "[[Fluent引导工作流-偏差面识别流程]]", "[[Fluent引导工作流-几何准备参数速查]]", "[[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]", "[[Fluent尺寸函数-曲率与法向角]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-边缘特征提取方法与参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.8 Extracting Edge Features（#L16173-#L16240）

## 查询对象与口径

本页查 **Extract Edge Features** 任务的三个离散查询键组：`Extraction Method Using` 的三种方法、各方法专属参数（`Feature Angle`、`Intersected By`、`Sharp Angle`）以及任务入口/输出。该任务识别重要几何特征以保留其保真度并提高最终表面网格的完整性；识别后会把特征 imprint 到最终表面网格，并可对特征施加 size controls 进行加密（`#L16175`）。本节没有给出 Feature Angle 的默认值或数值单位换算，只有 Sharp Angle 明确给出默认值 110 degrees（`#L16213`）。

## 键值表

| 键 | 可选值 / 输入 | 含义、行为或依据 |
|:--|:--|:--|
| **Extraction Method Using** | `Feature Angle` | 把 `Feature Angle` 作为特征提取阈值：若两相邻几何面片法向（facet normals）的夹角大于该值，则在共享边（sharing edge）提取特征（`#L16197`）。**默认值原文未给出**。 |
| **Extraction Method Using** | `Intersection Loops` | 提取两几何面片相交处的特征；需配合 `Intersected By`；选择对象时可按 object、label 或 zone name 选择（`#L16185`、`#L16201`）。 |
| **Extraction Method Using** | `Sharp Angle` | 把 `Sharp Angle` 作为特征提取阈值：若两相邻几何面片法向的夹角大于该值，则在共享边提取特征；**默认 110 degrees**，原文称这表示两表面之间夹角很尖（very sharp angle）（`#L16213`）。 |
| **Intersected By**（仅 Intersection Loops，选择对象时） | `individually` | 所有 facets 都参与考虑（`#L16201`）。原文图示旁注又称 individually 仅在单个 object 内的 zones 之间具有指示意义；该旁注与 L16201 的关系原文未展开，见「未定项」。 |
| **Intersected By**（同上） | `collectively` | 只考虑跨不同 objects 的 facets（`#L16201`）。 |
| **Name** | 用户输入 / 默认 `edge-group-1` | 所创建 edge feature object 的名称（`#L16179`）。 |
| **Extract Edge Features** 按钮 | 点击执行 | 完成选择后点击，进入工作流下一任务（`#L16227`）；之后可用 **Revert and Edit → Update** 或 **Cancel** 调整/放弃（`#L16237`）。 |
| 可视化图标 | 点击 | Fluent Meshing 显示 edge zones，并对所有可见 zones 应用 transparency（`#L16239`）。 |
| 锐角处强制共享节点 | 需分离 geometry face zones | 原文指出要在 sharp angle 边处强制共享节点，需在该边分离 geometry face zones，并按 part 为该 object 选择 face zones（`#L16233`）。 |

### Sharp Angle 相关原书图

![图4.25 An Example of Addressing Sharp Angles - Final Mesh](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.25%20An%20Example%20of%20Addressing%20Sharp%20Angles%20-%20Final%20Mesh.jpg)

图 4.25 是处理锐角后的最终网格示例，对应 Sharp Angle 方法下提取特征并施加尺寸控制/共享节点处理后的结果。

![图4.26 Sharp Angles With and Without the Zones Separated By F](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.26%20Sharp%20Angles%20With%20and%20Without%20the%20Zones%20Separated%20By%20F.jpg)

图 4.26 对比了锐角处分离与未分离面区（zones separated by face）的情形；结合 L16233，若要强制共享节点，需要在锐角边处按 part 分离 geometry face zones。

## 未定项

- **Feature Angle 默认值**：§4.8 只说明它是可指定的提取阈值，未给出默认值；不要与 §4.2 CAD 导入的 Feature Extraction Angle 默认 40° 混为同一个键（`#L16197`；对照 [[Fluent引导工作流-几何准备参数速查]]）。
- **Intersection Loops 的默认 Intersected By 取值**：原文列出 individually 与 collectively 的差异，未明确默认选哪一个（`#L16201`）。
- **L16209 旁注的适用范围**：原文说 individually 在单个 object 内的 zones 之间“is indicative only”；它与 L16201 “individually, all facets are considered” 的精确关系未在该节解释，本页只照录两处，不作推断（`#L16201`、`#L16209`）。
- **面片夹角等于阈值时**：原文条件写的是“more than”该值才提取；等于阈值时的行为未说明（`#L16197`、`#L16213`）。
- **数值单位**：Feature Angle / Sharp Angle 的输入框单位未在抽取文本中显示；Sharp Angle 默认只以 degrees 表述（`#L16213`）。

## 适用范围与边界

- 本页只适用于 §4.8 的 **Extract Edge Features** 任务及其行内列出字段（`#L16175-#L16239`）；不把 Feature Angle 阈值规则推广到 §4.2 的 CAD Import 全局特征提取角，也不把 Sharp Angle 110° 外推到其它任务。
- 提取特征后可以施加更多 size controls 并执行特殊操作以强制最终表面网格共享几何节点（`#L16213`）；强制共享节点的面区分离操作见上表（`#L16233`）。
- 原文本节 `整页图-p439_n`–`p443_n` 为界面截图或未编号示意图，未作为命名 Figure 引用；仅图 4.25、图 4.26 有图号并已引用（`#L16217`、`#L16229`）。

## 相关

- [[Fluent引导工作流-识别构造面的任务流程]]：同一工作流中识别 CAD 构造面的前序任务（§4.7）。
- [[Fluent引导工作流-Add-Local-Sizing参数速查]]：提取出的 edge features 可施加局部尺寸控制（§4.15）。
- [[Fluent引导工作流-偏差面识别流程]]：网格生成后检查包面相对原几何偏差的流程（§4.22）。
- [[Fluent引导工作流-几何准备参数速查]]：CAD 导入阶段的 Extract Edges auto 与 Feature Extraction Angle 默认 40°（§4.2）。
- [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]：Extract Edges 自动模式的 10,000 对象阈值（§4.2）。
- [[Fluent尺寸函数-曲率与法向角]]：curvature 尺寸函数中使用法向角的规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
