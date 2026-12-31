---
type: concept
title: Fluent引导工作流-零件替换的Volume与Surface策略选择
question: Fluent 容忍网格工作流 Part Replacement 的 Volume Mesh Based 与 Surface Mesh Based 两种方法各需什么前提、重划哪些体区域、速度与适用场景如何对照，何时默认选 Volume Mesh Based？
description: 用户指南 §4.30：Volume Mesh Based 先用构造面包围替换区、只重划该区域故比整体重生成快得多，工作流检测到已有构造面时默认选它；Surface Mesh Based 不需构造面，但即使只更新替换件表面网格也要重划全部体积区域，适合较小、细微的替换。
aliases: [Part Replacement, Volume Mesh Based, Surface Mesh Based, construction surfaces, 零件替换选型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.30
    lines: "#L17615-#L17732"
related: ["[[Fluent引导工作流-零件替换的边界层适用限制]]", "[[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]]", "[[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent引导工作流-自动检测区域的默认填充与边界层]]", "[[Fluent对象体网格-不支持的操作与限制]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-零件替换的Volume与Surface策略选择

> 覆盖：《Ansys Fluent User's Guide》§4.30 Choosing Part Replacement Options（#L17615-#L17732）

## 选择任务与约束

**选择任务**：在 Part Replacement 任务的 **Method** 中，于 **Volume Mesh Based** 与 **Surface Mesh Based** 之间选型（《Ansys Fluent User's Guide》§4.30.2，`#L17659`）。Part Replacement 在体网格完成后添加，用于替换/增删原始导入 CAD 几何中的零件；适合几何差异引起网格或流动变化（如后视镜、翼子板、扰流板）、组合平移/旋转、避免重新导入并另起工作流、快速更新体网格等场景（`#L17617-#L17619`）。

**选型的决定性约束**：

1. 工作流中**是否已有围绕替换区的 construction surfaces**；
2. 替换是**大范围/整区**还是**较小、细微**；
3. **速度**（只重划局部 vs 重划全部体积区）。

**共同前提**：Part Replacement 任务在 volume mesh 之后；Operation 可选 Replacement/Addition/Removal（`#L17655`）。若 Appending 部件，Section §4.30.1 的 Append CAD 任务在工作流任意 objects 含 solids 时不可用（`#L17647`）。边界层定义的额外限制见 [[Fluent引导工作流-零件替换的边界层适用限制]]（`#L17675`）。

## 候选×准则对照

| 候选（Method） | 前提：construction surfaces | 重划范围 | 速度 | 适用场景 | 默认/依据 |
|:--|:--|:--|:--|:--|:--|
| **Volume Mesh Based** | **必须先创建围绕替换区的 construction surfaces**（construction surfaces surrounding the replacement area） | 定义围绕替换区的单独区域，**仅重划该区域** | 比重新生成整个体网格**快得多** | 有/可造构造面包围的替换区，希望只更新局部体网格 | 若 Fluent 检测到工作流已有 construction surfaces，**默认选 Volume Mesh Based**（`#L17661`、`#L17665`） |
| **Surface Mesh Based** | **不需要 construction surfaces** | 即使只更新替换零件的表面网格，也**必须重划所有 volume regions** | 相对慢（重划全部体区） | **较小、细微的替换**（smaller, subtle part replacements），同时维持性能 | 无构造面或不想建构造面时可选；原文未称其为默认（`#L17667`） |

**读表要点**：Surface Mesh Based 的“只更新替换零件表面网格”不等于只重划局部体网格——原文明确要求 remeshing all of the volume regions（`#L17667`）。Volume 方法更快的关键是“只划构造面包围的那块区域”（`#L17661`）。

## 推荐分支

1. **工作流已有围绕替换区的 construction surfaces → 用默认的 Volume Mesh Based**：Fluent detects any existing construction surfaces in the workflow 时默认选它（`#L17665`）。前提是这些构造面确实包围替换区域（`#L17661`）。
2. **准备做大范围替换、且能先建构造面 → 选 Volume Mesh Based**：只需重划被构造面包围的区域，比全量重生成快得多（`#L17661`）。若尚未建构造面，需先补建。
3. **只是较小、细微的零件替换，或不想建构造面 → 选 Surface Mesh Based**：无需构造面，代价是重划全部体积区域，但原文将其定位为适合小改动并维持性能（`#L17667`）。
4. **没有构造面且替换范围大**：Volume Mesh Based 需要先建构造面；Surface Mesh Based 则要全量重划。原文未给性能保证，本页不替用户断言必然更快或更慢之外的比例数值。

## 验证要求

- **选择前**：检查是否已有包围替换区的 construction surfaces；若没有而要用 Volume，需先建（`#L17661`、`#L17665`）。
- **边界层支持性**：确认流体区边界层定义在 **all-zones** 或 **only-walls** 上，而不是 selected-zones/selected-labels；零件替换不支持后者（`#L17675`，P-01）。
- **新对象尺寸/位置**：Advanced 中 Scaling Factor for New Objects 决定包围所选替换对象的 bounding box 大小；位置可用 Numerical Inputs 或 Region Around Source Objects 定义（`#L17679-#L17693`）。属高级操作，不影响本页选型主判据。
- **继承边界层**：若已有流体区的边界层定义在 all-walls 或 all-zones 上，关联同一流体区的新零件也获得相同边界层设置（`#L17713`），前提仍是受支持的选择方式。
- **并行**：填充体网格阶段流体多面体/hexcore/poly-hexcore 可并行，两种边界层方法也可并行；零件替换的体网格先按并行分布生成、再聚合并迁移到单个活动节点，因此并行检查只显示一个活动节点不代表未用并行（`#L17719`、`#L17727`，详见 §4.30.5）。

## 相关

- [[Fluent引导工作流-零件替换的边界层适用限制]]：selected-zones/selected-labels 边界层不被支持（P-01）。
- [[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]]：Separate Contacts 生成的 Scheme 与加载时机（P-01）。
- [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]：Extrude Volume Mesh 的周期/阴影面区处理（P-01）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 两类成因（P-01）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：边界层后处理方法选型（P-05）。
- [[Fluent引导工作流-自动检测区域的默认填充与边界层]]：默认区域属性与边界层。
- [[Fluent对象体网格-不支持的操作与限制]]：体网格对象操作限制背景。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格文件读写与 Meshing 限制背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
