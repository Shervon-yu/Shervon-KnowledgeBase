---
type: concept
title: Fluent引导工作流-创建外流边界的任务流程
question: Fluent 引导工作流的 Creating External Flow Boundaries 任务如何从零创建围绕几何的外流边界？
description: 用户指南 §4.5：几何缺少完整外流边界时，用 Create External Flow Boundaries 任务定义包围相关几何的包围盒。可选 Create new boundary 或 Use existing boundary；新建时按 Ratio 或坐标定义范围，并选择 surface mesh 或 wrap 提取。
aliases: [Creating External Flow Boundaries, External Flow Boundary, Tunnel, Create External Flow Boundaries, 外流边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.5
    lines: "#L15951-#L15998"
related: ["[[Fluent引导工作流-识别构造面的任务流程]]", "[[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-创建外流边界的任务流程

> 覆盖：《Ansys Fluent User's Guide》§4.5 Creating External Flow Boundaries（#L15951-#L15998）

## 目标与前提

模拟物体外部流动时，导入几何可能没有完整定义的外流边界（external flow boundary）。本任务用包围相关几何的 **bounding box** 手动创建外流边界，例如围绕一辆车建立外部流场计算域（《Ansys Fluent User's Guide》§4.5，`#L15953`）。

![图4.18 An Example of an External Flow Boundary](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.18%20An%20Example%20of%20an%20External%20Flow%20Boundary.jpg)

图 4.18 是外流边界的一个示例；工作流中该边界由下述 Create External Flow Boundaries 任务生成并显示在图形窗口。

## 有序步骤

1. **Name**：为 external boundary 指定名称，或采用默认名 `tunnel`（`#L15961`）。
2. **Method**：需要新建外流边界时选 `Create new boundary`；若导入几何已经包含外流边界，选 `Use existing boundary`（`#L15963`）。
3. **Coordinate Specification Method**（仅 `Create new boundary`）：在 `Use the Ratio relative to geometry size` 与 `Use the Directly specify coordinates` 中选一种（`#L15965-#L15969`）。
4. **Extraction Method**：决定把外流区提取为 surface mesh object（对物体做 direct surface remesh）还是 wrap object；该 object 设置会在后续生成表面网格时应用（`#L15971`）。
5. **新外流区的附加设置**（`#L15973-#L15989`）：
   - 选 **Ratio relative to geometry size**：先选择 `Select By` 的 object、label 或 zone name，并在列表中选中 object(s) 或 zone(s)；可用 Filter Text 或 Use Wildcard 过滤（`#L15975-#L15979`）。随后在 **Box Parameters** 中设置 X、Y、Z 三方向的最小与最大 extension ratios；默认把所选对象包围盒的各方向尺寸向外扩展一个等于该方向 total singular length 的因子。修改数值会即时更新图形显示（`#L15981`）。
   - 选 **Directly specify coordinates**：Box Parameters 改为 X、Y、Z 三方向的最小与最大 extension distance（长度）；其默认值与上述 extension ratios 对应的值一致，可按需要修改（`#L15985`）。
6. 完成选择后点击 **Create External Flow Boundaries**，进入工作流的下一任务（`#L15991`）。

![图4.19 An External Flow Bounding Box](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.19%20An%20External%20Flow%20Bounding%20Box.jpg)

图 4.19 展示由 Box Parameters 定义的外流包围盒（external flow bounding box）；它对应第 5 步的 Ratio 或 Directly specify coordinates 设置。

## 完成判据与注意

- 点击 **Create External Flow Boundaries** 后外流边界创建完成并进入下一任务；图形窗口会显示/更新包围盒，可用作图判断参数是否符合预期（`#L15981`、`#L15985`、`#L15991`）。
- 需调整本任务设置时，点击 **Revert and Edit**，修改后点 **Update**；点 **Cancel** 可放弃更改（`#L15997`）。
- 只有第 3 步选择 `Create new boundary` 才会进入 Coordinate Specification Method 与 Box Parameters 的新建分支；选择 `Use existing boundary` 表示复用导入几何已有的外流边界（`#L15963-#L15965`）。

![图4.20 An External Flow Boundary Around a Car](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.20%20An%20External%20Flow%20Boundary%20Around%20a%20Car.jpg)

图 4.20 展示围绕汽车几何创建的外流边界，可作为完成本任务后外部计算域包络形态的参照。

## 适用范围与边界

- 本页仅对应 Fluent Meshing 引导工作流中的 **Creating External Flow Boundaries** 任务（`#L15953`）。该节只说明外流边界的创建；外流入口/出口/壁面等边界条件与求解设置属于后续步骤，原文本节没有展开。
- Ratio 模式的默认扩展因子表述为“equivalent to the total singular length of the geometry”，未给出具体数值；Direct 模式的默认值只是“correspond to the extension ratios”，也没有固定数值（`#L15981`、`#L15985`）。本页不臆造数值。
- 原文未给出成功创建所需的最少对象数或包络尺寸校验规则；界面中 `整页图-p430_n`–`p431_n` 为对话框截图，未作为原书命名图引用（`#L15957`、`#L15987`、`#L15993`）。

## 相关

- [[Fluent引导工作流-识别构造面的任务流程]]：另一个用 Box / Ratio / Direct 参数在几何中定位面的前序工作流任务（§4.7）。
- [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]：外流包络建立前后检查大孔洞与泄漏的流程（§4.12）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：外部边界的名称与类型可在 Update Boundaries 任务中修改（§4.19）。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：Extraction Method 选择 wrap 或 surface mesh 后的尺寸场背景（§4.14）。
- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：外流区中处理间隙的任务依赖与位置限制（§4.17）。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
