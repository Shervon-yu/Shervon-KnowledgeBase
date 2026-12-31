---
type: concept
title: Fluent水密工作流-几何与局部尺寸导入流程
question: Fluent 水密几何工作流中，Import Geometry、Import Body of Influence Geometry 与 Add Local Sizing 依次如何设置并完成？
description: 依据 Fluent 2024 R2 用户指南 §3.2–§3.4，给出水密工作流从选择 CAD/Mesh 格式、单位与 Body Labels/分区方式，到导入 BOI、配置局部尺寸控制的顺序、关键默认值与完成判据。
aliases: [Watertight workflow import geometry, Import Body of Influence Geometry, Add Local Sizing, 水密工作流导入几何, 局部尺寸控制添加]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.2–§3.4
    lines: "#L12160-#L12439"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-几何与局部尺寸导入流程

> 覆盖：《Ansys Fluent User's Guide》§3.2 Importing Geometries、§3.3 Importing Body of Influence Geometries、§3.4 Adding Local Sizing（#L12160-#L12439）

## 目标与前提

目标：把 CAD 几何或表面/体积网格导入 Watertight Geometry 工作流，按需追加 BOI 几何，并在生成表面网格前建立局部尺寸控制（#L12162、#L12276、#L12314-#L12318）。

前提：Add Local Sizing 必须在 Generate Surface Mesh 之前添加；Import Body of Influence Geometry 必须在 Import Geometry 完成后添加（#L12280、#L12318）。

## 有序步骤

| 步骤 | 操作 | 输入 / 关键选项 | 产出或注意 |
|:---:|:---|:---|:---|
| 1 | Import Geometry：选 File Format | CAD，或 surface/volume Mesh（#L12164） | 本工作流生成的表面网格勿直接由本任务导入，应 File > Read > Mesh；若必须用，先读网格、用 Outline View 删对应 geometry object、存网格后再导入（#L12168-#L12170） |
| 2 | CAD 时选 Import Type | Single File（默认）或 Multiple Files（同目录、同 CAD 格式）（#L12172） | 多文件一次导入 |
| 3 | Mesh 时指定 File Unit 与 Units | File Unit 为创建网格的单位；建议 Units 使最小网格尺寸量级为 1（#L12174-#L12178） | 图形标尺与 Distance 工具显示所选单位；传求解器时自动缩放为米（#L12176-#L12178） |
| 4 | CAD 时设置 Use Body Labels | 含所需 body labels 时设 Yes（无 labels 时自动 No）；并确认 Model includes shrink-wrapped bodies?（#L12182-#L12200） | Yes 支持跨多 body 的 composite body labels；shrink-wrapped faceted body 名须以 `*wrap` 或默认 `shrinkwrap` 结尾，每个占独立 component（#L12186-#L12200） |
| 5 | Mesh 导入时设自动对象/标签与分区方式 | Automatic Object and Label Creation?（默认 yes）；Separate Zone By：region / region & angle / face / none（默认 none）（#L12216-#L12230） | 含 `boi` 的 zones 不建对象；默认夹角 40°；按 angle 适用局部 face sizing，按 face 保留边面拓扑供多区，但不允许按角分、忽略 CAD 边 NS、体积网格前不可用 Manage Zones（#L12224-#L12244） |
| 6 | 浏览/输入 CAD 文件名并导入 | 支持 `.scdoc`、`.dsco`、`.agdb`、`.pmdb`（#L12256） | 输入文件名后点 Import Geometry；浏览选择会自动执行；可 Edit 后 Update/Cancel（#L12268-#L12270） |
| 7 | （可选）Import Body of Influence Geometry | File Type：CAD/mesh；可多文件；长度单位沿用 Import Geometry（#L12282-#L12286） | 不允许导入含 connected bodies/regions（如 share topology）的几何；完成后自动启用 Add Local Sizing（#L12280、#L12290、#L12308） |
| 8 | Add Local Sizing：Would you like to add local sizing? | yes 开始配置；no（默认）直接跳过（#L12320） | 可按需多次添加，每次生成一个子任务（#L12428） |
| 9 | 配置单个尺寸控制 | Name、Growth Rate、Size Control Type 及类型专属字段（#L12322-#L12404） | 类型及要点见下表 |
| 10 | 选择作用对象并确认 | Select By zone/label；可 Draw Size Box 预览；点 Add Local Sizing（#L12416-#L12426） | 多选可用 Filter Text 通配符；编辑已有子任务用 Revert and Edit 后 Update（#L12422、#L12430） |

## 局部尺寸控制类型选择

| Size Control Type | 关键输入 | 适用 / 约束 |
|:---|:---|:---|
| Edge Size | Growth Rate 等 | 仅当导入几何含命名边（如 SCDM/DM 边命名选择）（#L12328） |
| Face Size / Body Size | Target Mesh Size | Body Size 可用 body labels，标签在列表中可选但图形窗不可选（#L12330-#L12340） |
| Body of Influence | Target Mesh Size | 对 BOI 边界内全部区域赋最大尺寸；BOI 不与 CAD 共享拓扑、名唯一、所有导入 BOI 必须配局部尺寸控制（#L12342-#L12354） |
| Face of Influence | Target Mesh Size | 给未封闭、非连接面界内赋最大尺寸（如运动物体尾迹面）；表面网格阶段删除该面，体网格阶段才看到细化（#L12358-#L12362） |
| Curvature | Local Min Size、Max Size、Curvature Normal Angle、Scope to | 按底层曲线/面曲率细化，适合大小尺度共存模型（#L12366、#L12384-#L12392） |
| Proximity | Local Min Size、Max Size、Cells Per Gap、Scope to | 按每个 gap 指定单元层数细化；Cells Per Gap 可为实数、最小 0.01（#L12368、#L12394-#L12402） |

补充：Face/Body/BOI/FOI 的 Target Mesh Size 输入框点击后显示红立方预览，可用 Clear Preview 隐藏（#L12376）。Curvature/Proximity 的 Scope to 可选 faces、edges、faces and edges 或 edge labels（#L12392、#L12402）。

## 完成判据与注意

- 局部尺寸控制添加成功后作为 Add Local Sizing 的子任务出现；满意后进入下一任务（#L12428、#L12438）。
- BOI 的 Target Mesh Size 必须小于 BOI 本身，且不要与 CAD 模型或其他 BOI 完全对齐，避免误触发 shared topology 与薄区/软尺寸警告；即使 BOI 不参与 share topology，若 SCDM 中父体 Share Topology 开启，重叠 BOI 仍然受影响（#L12380-#L12382）。
- BOI 初始不封闭时可启用 Repair Body of Influence（#L12356）。
- Proximity 作用于 faces 或 faces and edges 时，Refine Thin Regions (Ignore Orientation)? 可在薄区（板间）额外细化而不过度细化；它忽略 voids 内的 face proximity（不细化薄 void），但可细化间隙，适用于以流体为主、无薄固体的区域（#L12404）。
- 已生成表面网格后又想添加局部尺寸控制：必须 revert/edit 至少一个已有 local size control，才能正确显示可用几何对象与列表；或重新导入几何并更新 Add Local Sizing（#L12434）。

## 相关

- [[Fluent水密工作流-任务限制速查]]：导入与局部尺寸相关的全部限制索引。
- [[Fluent水密工作流-表面网格生成流程]]：局部尺寸如何进入表面网格尺寸场，以及表面网格生成步骤。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：Describe Geometry 与 Shared Topology 的后续选择。
