---
type: concept
title: Fluent引导工作流-Component-Mesh创建参数速查
question: Fluent 引导工作流的 Create Component Mesh 任务何时出现，Creation Method、Max Cell Size、Fill With 与 Offset/Box 参数各是什么含义？
description: 用户指南 §4.20.2：Component Mesh 局部包覆某个几何部件，选择 Yes 后加入 Create Component Mesh 任务。速查默认名 component-mesh-1、三种 Creation Method、Max Cell Size、Fill With、Total Thickness 及 Background Box 的 Ratio 与 Direct 坐标参数。
aliases: [Create Component Mesh, Component Mesh, component-mesh-1, Overset Offset Surface, Background Box, Fill With, Component Mesh Total Thickness]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.20
    lines: "#L16991-#L17114"
related: ["[[Fluent引导工作流-Collar-Mesh的定位规则]]", "[[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]", "[[Fluent引导工作流-体网格变换任务流程]]", "[[Fluent引导工作流-创建Overset网格界面的流程]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Overset-供体优先级与检查参数速查]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Component-Mesh创建参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.20 Describing Overset Features（#L16991-#L17114），重点是 §4.20.2 Component Mesh（#L17075-#L17113）

## 查询对象与口径

本页查 Fluent Meshing 重叠网格工作流 **Component Mesh** 的启用入口与 **Create Component Mesh** 任务字段键。Describe Overset Features 会加入 overset 专用任务；其中常见 mesh 类型有 collar mesh 与 component mesh 两类（《Ansys Fluent User's Guide》§4.20，`#L16993`）。Component Mesh 是在工作流中加入的局部网格，用于局部加密包围所关心的部分几何（`#L17075`）。当 “Do you want to add a component mesh?” 选 `Yes` 时，工作流加入 **Create Component Mesh** 任务（`#L17005`）。Collar Mesh 另见相关页，不在本页重述。

![图4.35 A Component Mesh for a Propeller and Hub Geometry](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.35%20A%20Component%20Mesh%20for%20a%20Propeller%20and%20Hub%20Geometry.jpg)

图 4.35 展示螺旋桨与轮毂几何的 component mesh（`#L17069`）；它对应本节 Create Component Mesh 任务生成的局部网格对象，可与同节的 collar mesh 对照理解两类重叠网格专用网格的分工。

## 键值表

| 键 / 控件 | 可选值 / 默认 | 含义、行为或依据 |
|:--|:--|:--|
| **Do you want to add a component mesh?** | `Yes` / `No` | 选 Yes 会在工作流中加入 Create Component Mesh 任务（`#L17005`）；原文该入口位于 Describe Overset Features 的提问步骤。 |
| **Name** | 默认 `component-mesh-1` | Create Component Mesh 任务的名称（`#L17081`）。 |
| **Creation Method** | `Overset Offset Surface` | 通过从一个或多个所选 bodies/zones 表面 offset 建立 component mesh（`#L17085`）。 |
| **Creation Method** | `Background Box` | 用背景盒（background box）创建 component mesh，原文举例为包围 fan blade assembly 的背景盒，代表 fan 几何周围的区域（`#L17087`）。 |
| **Creation Method** | `Existing` | 用导入几何中已存在的对象作为 component mesh（`#L17089`）。 |
| **Max Cell Size** | 数值输入；默认值原文未给 | component mesh 的最大单元尺寸（`#L17091`）。 |
| **Fill With** | `tetrahedral` / `hexcore` / `poly` / `poly-hexcore` | 选择 component mesh 的体填充类型（`#L17093`）。 |
| **Select By** | `object` / `label` / `zone name` | 选择方式；列表支持 Filter Text 或 Use Wildcard（`?`/`*` 自动选中，`^`/`\|`/`&` 为 NOT/OR/AND）（`#L17095-#L17097`；语法见 [[Fluent引导工作流-通配符语法速查]]）。 |
| **Total Thickness**（Offset Properties） | 数值输入；仅 Creation Method=`Overset Offset Surface` 时可设；默认值本节未给 | 指定 component mesh 的总厚度（`#L17099`）。 |
| **Box Parameters → Ratio**（Background Box） | `min/max extension ratios` 的 X、Y、Z | 相对几何尺寸的比例方式；默认把所选 object(s)/zone(s) 的包围盒沿 X/Y/Z 外扩相当于总特征长度（total singular length）的倍数（`#L17101-#L17105`）。 |
| **Box Parameters → Directly specify coordinates** | `min/max extension distances` 的 X、Y、Z | 直接给出 X/Y/Z 外扩距离；原文说默认值 corresponds to the extension ratios（`#L17107-#L17109`）。 |
| **Create Component Mesh** 按钮 | 点击执行 | 创建网格后会在图形窗口显示；随后进入工作流下一步（`#L17111`）。 |
| **Revert and Edit / Update / Cancel** | 修改或放弃 | 点 Revert and Edit 修改后点 Update，或点 Cancel 取消本任务更改（`#L17113`）。 |

## 未定项

- **默认数值缺失**：`Max Cell Size`、`Total Thickness`、`Box Parameters` 的默认数值/默认倍率，原文只说输入或解释默认的“相当于总特征长度/对应 extension ratios”，没有给出具体数值（`#L17091`、`#L17099`、`#L17101-#L17109`）。
- **Total Thickness 默认值**：§4.20.2 未说明 Offset Surface 下 Total Thickness 的默认值；不要套用 §4.20.1 Collar Mesh 的 “4×Max Cell Size”（那是 collar mesh 字段，见 [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]）（`#L17053`、`#L17099`）。
- **显式答案覆盖关系**：用 `Directly specify coordinates` 填距离后与 `Ratio` 之间如何互相切换/是否自动同步，原文未说明，只称默认值对应 extension ratios（`#L17107-#L17109`）。
- **默认名以外的命名/冲突规则**：只给默认 `component-mesh-1`，未说明重名处理（`#L17081`）。
- **图形/截图**：本节除命名的图 4.33–4.35 外还有界面 `整页图` 截图；本页只引用直接对应 Component Mesh 的图 4.35（`#L17069`）。

## 适用范围与边界

- 本页只适用于 §4.20（尤其 §4.20.2）**Component Mesh / Create Component Mesh** 任务；Collar Mesh 的定位与总厚度规则见另外两页（`#L16993`、`#L17075`）。
- 只有在工作流提问处选择添加 component mesh，才会出现该任务（`#L17005`）；本节没有给出 component mesh 的尺寸阈值、与背景网格的重叠量要求或质量判据，本页不补猜（`#L17075-#L17113`）。
- §4.20.2 的原文标题在 md 中写作 `4.20.2. Creating a Component Mesh`；原文没有说明其与 `Append Replacement Parts`、`Transform Volume Mesh` 等其它体网格阶段任务的执行顺序约束（`#L17005`）。

## 相关

- [[Fluent引导工作流-Collar-Mesh的定位规则]]：Collar Mesh 的 Automatic 预览与 Numerical Inputs 定位规则（§4.20.1）。
- [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]：Collar Mesh 的 Total Thickness 默认 4×Max Cell Size（§4.20.1）。
- [[Fluent引导工作流-体网格变换任务流程]]：体网格变换任务流程（§4.26）。
- [[Fluent引导工作流-创建Overset网格界面的流程]]：重叠网格对象间的 interface 创建流程（§4.24）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 的两类成因（§4.25）。
- [[Fluent引导工作流-Overset-供体优先级与检查参数速查]]：供体优先级、网格优先级与接口检查键值（§4.25）。
- [[Fluent重叠网格-拓扑约束与域连通性]]：重叠网格拓扑/域连通性背景。
- [[Fluent重叠网格-最佳实践与限制兼容性]]：重叠网格最佳实践与限制。
- [[Fluent引导工作流-通配符语法速查]]：列表过滤通配符语法。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
