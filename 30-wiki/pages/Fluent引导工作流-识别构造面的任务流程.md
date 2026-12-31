---
type: concept
title: Fluent引导工作流-识别构造面的任务流程
question: Fluent 引导工作流的 Identify Construction Surface 任务如何识别已有或自定义的构造面？
description: 用户指南 §4.7：Identify Construction Surface 任务定位并标记已有 CAD 构造面，使工作流在网格划分时按构造面处理；支持 Existing、Box、Offset Surface 三种 Method，分别给出选择方式与 Box/偏置面参数。过薄的包覆区无法正确连接构造面。
aliases: [Identify Construction Surface, Identify Construction Surfaces, Construction Surface, Offset Surface, Defeaturing Size, 构造面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.7
    lines: "#L16115-#L16172"
related: ["[[Fluent引导工作流-创建外流边界的任务流程]]", "[[Fluent引导工作流-边缘特征提取方法与参数速查]]", "[[Fluent引导工作流-构造面关联的取值条件]]", "[[Fluent引导工作流-零件替换的Volume与Surface策略选择]]", "[[Fluent引导工作流-通配符语法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-识别构造面的任务流程

> 覆盖：《Ansys Fluent User's Guide》§4.7 Identifying Construction Surfaces（#L16115-#L16172）

## 目标与前提

当 CAD 几何中已经定义原始构造面（primitive construction surfaces，例如 capping surfaces，或用于 moving reference frames 的圆柱面）时，**Identify Construction Surface** 任务用于定位这些几何部分并标记为构造面，使 Fluent 在网格划分过程中相应处理（《Ansys Fluent User's Guide》§4.7，`#L16117`）。构造面用于把主流体进一步分解为多个 region，例如 MRF 模拟中旋转风扇周围的区域（`#L16117`）。

**前提**：几何已有可作为构造面的 CAD 面，或可由已有对象经 Box / Offset Surface 推导；工作流不能把构造面正确连接到 **too thin** 的 wrapped regions（`#L16125`）。

## 有序步骤

1. **Name**：指定构造面名称，或使用默认名 `construction-surface-1`（`#L16129`）。
2. **Method**：选择 `Existing`、`Box` 或 `Offset Surface`（`#L16135-#L16139`）。
3. **Method = Existing**：在列表中选择单个 label、object 或 zone（`#L16141`）。
4. **Method = Box**（`#L16143-#L16153`）：
   - 选 `Use the Ratio relative to geometry size`：先选择 Select By 的 object、label 或 zone name，再在列表选择对象；Box Parameters 为 X、Y、Z 的最小/最大 extension ratios。默认把所选对象包围盒各方向尺寸向外扩展一个等于该方向 total singular length 的因子；修改值会即时更新显示（`#L16145`、`#L16149-#L16151`）。
   - 选 `Use the Directly specify coordinates`：无需先选择 object/zone；Box Parameters 改为 X、Y、Z 的最小/最大 extension distance（长度），默认值对应上述扩展比例，可按需修改（`#L16147`、`#L16153`）。
5. **Method = Offset Surface**（`#L16155-#L16161`）：
   - 在 pre-existing objects 列表中选择一个或多个对象（`#L16157`）。
   - 指定 **Defeaturing Size**（或使用默认值）：先获得所选对象的粗略形状，并按此尺寸进行 wrap（`#L16159`）。
   - 指定 **Height**（或使用默认值）：偏置构造面相对所选对象粗略形状的偏移距离（`#L16161`）。
6. 完成设置后点击 **Identify Construction Surface**，进入下一任务（`#L16163`）。

## 完成判据与注意

- 点击 **Identify Construction Surface** 后任务完成并进入下一任务；若需调整，点 **Revert and Edit**，修改后点 **Update**，或点 **Cancel** 放弃（`#L16163`、`#L16167`）。
- 列表支持直接选择，也支持 Filter Text 文本/正则过滤（例如 `*`、`?`、`[]`）或 Use Wildcard 通配符过滤；含 `?` 或 `*` 时匹配项自动选中，`^`、`|`、`&` 分别表示 NOT、OR、AND（`#L16171`）。通配符语法见 [[Fluent引导工作流-通配符语法速查]]。
- 构造面是为了在后续网格过程中被 Fluent 相应处理并用于区域分解，不能把过薄的 wrapped region 期望为能正确连接构造面（`#L16117`、`#L16125`）。

## 适用范围与边界

- 本页仅对应 §4.7 的 **Identify Construction Surface** 任务；其如何影响区域识别与关联设置见 [[Fluent引导工作流-构造面关联的取值条件]]（§4.11）。
- 三种 Method 中，`Existing` 只选一个已有项；`Box` 的 Ratio 与 Direct 两种坐标口径分别对应扩展比例与长度距离，默认值原文均未给具体数值（`#L16141`、`#L16151`、`#L16153`）。`Offset Surface` 的 Defeaturing Size、Height 原文只给默认设置而未给数值，本页不补猜（`#L16159`、`#L16161`）。
- §4.7 仅有对话框/整页截图（`整页图-p437_n` 等），没有命名的 Figure 图号，故本页不引图（`#L16121`、`#L16127`）。
- 本节未说明构造面数量上限或 Offset Surface 偏置方向正负取值规则。

## 相关

- [[Fluent引导工作流-创建外流边界的任务流程]]：同样使用 Box 与 Ratio/Direct 坐标口径的外流边界任务（§4.5）。
- [[Fluent引导工作流-边缘特征提取方法与参数速查]]：后续从几何提取特征边的任务（§4.8）。
- [[Fluent引导工作流-构造面关联的取值条件]]：识别到的构造面如何关联附加流体区（§4.11）。
- [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]：构造面同样用于定义零件替换的 Volume Mesh Based 区域（§4.30）。
- [[Fluent引导工作流-通配符语法速查]]：列表过滤中 `*`、`?`、`[]`、`^`、`|`、`&` 的写法。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
