---
type: concept
title: Fluent水密工作流-任务限制速查
question: Fluent 水密几何工作流的总体约束及各任务（导入、表面网格、周期、共享拓扑、边界层、体网格等）分别有哪些硬性限制？
description: 依据 Fluent 2024 R2 用户指南 §3.1，按任务键汇总水密几何工作流的总体限制与各任务专属限制：单网格对象、命名与 CAD 规则、周期与共享拓扑条件、边界层/体网格边界及挤出、阵列和细化限制。
aliases: [Watertight Geometry workflow limitations, 水密工作流限制, 水密几何工作流限制速查, WTM limitations]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.1
    lines: "#L12000-#L12159"
related: ["[[Fluent水密工作流-几何与局部尺寸导入流程]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-周期边界设置流程]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-边界层添加流程]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent体网格挤出-操作流程与限制]]", "[[Fluent水密工作流-自定义Journal任务流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-任务限制速查

> 覆盖：《Ansys Fluent User's Guide》§3.1 Watertight Geometry Workflow Limitations（#L12000-#L12159）

## 查询对象与口径

本页按“任务/功能键 → 限制或行为”查询 Fluent Watertight Geometry 工作流的已知限制；口径为 Fluent 2024 R2 用户指南正文，不代替具体任务的完整操作步骤（各任务流程见相关页）。

## 总体约束（跨任务键）

| 键 / 场景 | 行为或限制 |
|:---|:---|
| 提取流体体积 | 所有包围几何的固体必须共形；非共形或非共形细化体网格不受支持（#L12004、#L12022、#L12056） |
| SCDM 名称中的冒号 | 导入 SCDM 几何时，solid、命名选择等名称中的全部 `:` 自动转为连字符 `-`（#L12010） |
| body / component / named selection 命名 | 不应以数字、特殊字符、大写字母或符号开头；所有 body of influence 必须具有唯一名称（#L12012-#L12014） |
| 跨会话编辑已是最新的任务（如体网格生成） | 需同时具备 CAD `.pmdb` 文件、对应 `filename_workflow_files` 目录和正确 CAD 配置，任务会从工作流树中最后位置更新（#L12016） |
| 多周期系统 | 工作流不支持多个周期系统（#L12018） |
| labels 与 zones 的持久性 | capping、local sizing、update boundaries、modify mesh refinement 中用 labels 会跨设计变更持久；用 zones 只对同一设计持久（#L12020） |
| 网格对象数量 / 非共形 | 只支持单个 mesh object；不支持非共形网格设置（#L12022） |
| 拓扑、几何或网格变更 | 应通过工作流中的 custom journal task 实施，才会在 Fluent 工作流中持久保留（#L12024） |
| 多体同名 Named Selection | 工作流识别名称，但不把该组多体合并成单个 region；各体分成独立 cell zones 并同时分离 boundary zones，复杂模型 zone 数会显著增加（#L12156-#L12158） |

## 导入几何与 BOI 键

| 键 | 限制 |
|:---|:---|
| SpaceClaim `.scdoc` 导入前许可设置 | 须先在 SpaceClaim 启用 Set as the alternative license preference，以维持许可偏好（#L12030） |
| 含 faceted geometry 的 `.scdoc` | 应对 faceted geometry 的所有面使用 Named Selections，确保后续重划并保留这些面（#L12032） |
| 不支持的导入类型 | 不支持 2D 模型；不支持 `.stl`、`.tgf` 等 faceted geometry（#L12034-#L12036） |
| 追加 BOI bodies | 工作流仅通过 custom journal 完整支持追加用于 BOI 的 bodies（#L12040） |
| 导入 workflow 先前生成的网格 | 不能直接导入；须先用 Outline View 删除全部 geometry objects、faces 与 meshing objects（#L12042）；由本工作流 CAD 生成的表面网格应改用 File > Read > Mesh（#L12046） |
| 以 Mesh 选项导入面/体网格 | 总是按 region 分隔；不支持 `.stl`/`.h5`；仅支持全连通网格；不支持悬挂节点自适应、CutCell 网格、非连通 faceted geometry（`.stl`、`.tgf`、`.fmd`）（#L12048-#L12052） |
| 源自 faceted 几何的表面网格 | 非 100% 共形时不一定能重划成共形网格（#L12054） |
| 导入网格中的 voids | voids 无法检测，默认 region 分配可能与导入对应 CAD 时不同（#L12058） |

## 表面网格、周期与共享拓扑键

| 键 | 限制或行为 |
|:---|:---|
| 重读本 workflow 生成的表面网格 | 须先用 Outline View 移除全部 geometry objects、faces、meshing objects（#L12062） |
| Shared Topology + Generate Surface Mesh 高级项 | Automatic zone separation、Automatic remesh to remove clustering、Final surface mesh improvement 实际在 Shared Topology 任务末执行（#L12064-#L12070） |
| 同一 body 同时赋 face label 与 body label，或 body label 用于多体 | 表面网格后可能把某些 region 误标为 dead regions（#L12072） |
| Size Field File 选项 | size field 含 body of influence 或 face of influence 时不能用于生成表面网格，应提供对应 size control file（#L12074） |
| 复制实际模型生成 BOI | 命名选择可能被一起复制；BOI bodies 含带 named selections 的面可能在 Generate Surface Mesh 报错，应避免（#L12078） |
| 无 local sizing 时的曲率角 | CAD 导入且 Auto Remesh 为 Auto/No 时，即使选 Proximity，Generate Surface Mesh 仍有 18° 曲率角；可同时选 Curvature 并用更大角（如 60°）（#L12080） |
| 周期：导入对象只是 faces | 应使用手动周期方法（#L12090） |
| 周期：Capability Level = Pro | 该任务不可用（#L12092） |
| 周期：Automatic - pick both sides 无法推导 | 无平面面；或平面法向不与圆弧切向一致（#L12094-#L12098） |
| 旋转周期角很小（如 <~10°） | Automatic 可能推导不准，推荐 Manual - pick reference side；角度宜用几何 arc angle 与 arc radius 量取（#L12100） |
| 周期任务与 Share Topology 的先后 | Set Up Periodic Boundaries 必须在 Share Topology 之后执行（#L12102） |
| 共享拓扑：两体间隙 | 不应超过 gap 面局部网格尺寸的 1/2（#L12106） |
| 共享拓扑：曲面间隙成功率 | 跨间隙面互相平行成功率更高；曲面曲率角 ≤12° 时成功率更高（#L12108） |
| 边界层读 prism control file | 不支持 acute angles、invalid normals 等高级选项；文件读入控制与任务内新增控制的冲突系统不检查（#L12114） |
| 多区复杂几何边界单元变化过均匀 | proximity 区（孔间、边—孔间）采用 uniform-based 而非 pave-based 尺寸会过度细化；可轻调 sizing 使边界尺寸不那么均匀（#L12118） |
| 全局边界层设置位置 | 位于 Generate the Volume Mesh 任务；工作流不再支持 custom journal 读取外部 `.pzmcontrol`（#L12124-#L12126） |
| 无效法向过多（>10000） | 可能在 Add Boundary Layers 的 Modify Surface Mesh at Invalid Normals? 启用时导致体网格问题；宜设 No 以改善性能（#L12130） |
| 非流形边连接 | 不支持非流形边连接的体网格（内部 baffle 的非流形连接支持）；可改用 face connections 或在边连接处断开（#L12132） |
| 不同区域采用不同体网格类型 | 不允许（#L12134） |
| Persistent renaming | 只有使用唯一 body 名称时才保证持久（#L12136） |
| 最差质量单元显示 | 最差质量低于 Advanced Options 的 Quality Warning Limit 时自动显示最差体单元位置（#L12138、#L12142） |
| 挤出预览 | 仅对法向与笛卡尔坐标轴对齐的选中面提供预览框（#L12146）；圆柱面挤出过远可能生成无效网格，可降低总高度重试（#L12150） |
| Modify Mesh Refinement | 以现有网格而非几何作为细化基准；几何本身未捕捉好的特征无法借此改善（#L12154） |

## 未定项与边界

- 原文未给出“少量超过 10000”的精确分档；>10000 为文中给出的提示阈值（#L12130）。
- 限制汇总不替代各任务页的操作顺序；本页仅回答“有哪些限制/行为”，完整步骤见相关流程页。
- 原文页边页码（p.295–p.299 等）不纳入断言。
