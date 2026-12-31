---
type: concept
title: Fluent网格变换-缩放平移旋转操作速查
question: Fluent 缩放（Convert Units/Specify Scaling Factors/Unscale）、Translate、Rotate 的菜单位置、输入字段与 TUI 命令是什么，单位选择与 Scale 示例如何对应？
description: 依据 §6.12.14–§6.12.16：整网 Scale 用 Convert Units 或 Specify Scaling Factors 并 Scale/Unscale；Translate 填偏移；Rotate 填角度、原点、轴；单 cell zone 用 translate-zone、rotate-zone（缩放命令原文 OCR 缺）；缩放后 Refresh Display。
aliases: [Scale Mesh dialog, Convert Units mesh, Specify Scaling Factors, Translate dialog, Rotate dialog, translate-zone, rotate-zone]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.14–§6.12.16
    lines: "#L40629-#L40791"
related: ["[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Fluent单位制强制口径]]", "[[Fluent网格修改-分离融合周期与开缝的判据与容差]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变换-缩放平移旋转操作速查

## 查询对象与口径

- 对象：整网与单 zone 的缩放/平移/旋转入口、字段、命令。整网用图形界面；单区只用 TUI（`#L40697`、`#L40737`、`#L40783`）。长度/角度按当前单位输入；缩放因子无量纲。

## 操作/命令表

| 操作 | 入口 | 字段/步骤 | 注意 | 出处 |
|:---|:---|:---|:---|:---|
| 整网缩放（按已知生成单位） | Setup → General → Mesh → Scale... | 选 `Convert Units`；`Mesh Was Created In` 选 m/cm/mm/in/ft；Fluent 自动填 Scaling Factors（例 in→m 为 0.0254） | 设 Scale 后 Domain Extents 更新为正确米范围；不改单位系统 | `#L40665-#L40679` |
| 整网缩放（自定义因子） | 同上 | 选 `Specify Scaling Factors`；手输 X、Y、Z 因子（如每码多少米、或 2 倍放大）；点 Scale | 各向异性改变纵横比；改物理尺寸示例：5 ft×8 ft 的 2D 网格因子 2→10 ft×16 ft | `#L40675-#L40693` |
| Unscale | Scale 对话框 | 点 `Unscale`，按指定因子除节点坐标 | 选回 m 再 Scale 不是反缩放 | `#L40687` |
| 缩放显示刷新 | 图形窗口右键 | `Refresh Display` | 刷新的是全局 Mesh Display 当前选中 surfaces，显示可能变化 | `#L40645-#L40655` |
| 单/多 cell zone 缩放 | TUI（原文命令名缺失） | 按提示指定一个或多个 cell zones 与 X/Y/Z 因子 | 不能只变换与未变换区共形相连的 zone | `#L40697-#L40703` |
| 整网平移 | Domain → Mesh → Transform → Translate... | `Translation Offsets` 的 X、Y、Z 填各轴 delta（正负实数，当前长度单位）；点 Translate；重显网格 | Domain Extents 更新、纯信息不可手改 | `#L40721-#L40733` |
| 单 cell zone 平移 | TUI `mesh → modify-zones → translate-zone` | 按提示选 zone、各方向偏移 | 共形连通限制同上 | `#L40737-#L40745` |
| 整网旋转 | Domain → Mesh → Transform → Rotate... | 输 Rotation Angle（正负实数，当前角度单位）、Rotation Origin 的 X/Y/Z、Rotation Axis 的 X/Y/Z 分量；点 Rotate；重显 | 2D/3D 按界面所需分量 | `#L40761-#L40777` |
| 单 cell zone 旋转 | TUI `mesh → modify-zones → rotate-zone` | 按提示选 zone、角、原点、轴分量 | 共形连通限制同上 | `#L40783-#L40791` |

## 未定项

- 单/多 cell zone 缩放的 TUI 命令名原文 OCR 缺失，需在软件 `mesh/modify-zones` 菜单查（原文 `#L40697-#L40699`）；不在此编造拼写。
- 原文未给完整各向异性缩放准则，仅提示谨慎、会改纵横比（`#L40693`）。

## 相关

- [[Fluent网格变换-缩放平移旋转的生效时机与限制]]
- [[Fluent单位制强制口径]]
- [[Ansys Fluent User's Guide]]
