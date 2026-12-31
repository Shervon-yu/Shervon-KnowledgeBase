---
type: concept
title: FluentDPM-高分辨率追踪子命令默认值速查
question: Fluent DPM 高分辨率追踪下 subtet 交点容差、壁膜展平参数、滑移界面越界分数、重叠网格重定位鲁棒级别等子命令的默认值各是多少，各自何时启用？
description: 依据 Fluent 2024 R2 用户指南 §24.2.3，汇总高分辨率追踪子命令的默认值与适用条件：交点容差默认 1e-5 并按驻留时间自动缩放；壁膜展平参数默认 0（范围 0–1）；滑移界面 crossover 推荐 0–0.5；overset 重定位鲁棒级别默认 1；壁膜重定位容差比例默认 1.0；
aliases: [set-subtet-intersection-tolerance, set-film-spreading-parameter, sliding-interface-crossoverfraction, overset-relocation-robustness-level, high-resolution tracking commands]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78184-#L78313"
related: ["[[FluentDPM-高分辨率追踪-子四面体与重心插值]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]", "[[FluentDPM-与其他模型及并行方法的兼容性限制]]", "[[FluentDPM-追踪参数-最大步数与步长因子默认值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-高分辨率追踪子命令默认值速查

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 交点容差与步长/边界层类命令

| 子命令（均在 `define/models/dpm/numerics/high-resolution-tracking/` 下） | 默认与作用 |
|:--|:--|
| `enable-automatic-intersection-tolerance?` | 默认启用自动交点容差：容差按颗粒在单元内的驻留时间缩放以提高稳健性（`#L78184-#L78186`） |
| `set-subtet-intersection-tolerance` | 指定交点计算容差；自动开关启用时该容差再按颗粒穿越单元的特征时间缩放，关闭时不缩放；**默认交点容差 $10^{-5}$**（`#L78190-#L78192`） |
| `boundary-layer-tracking?` | 启用/禁用同时考虑单元长宽比与颗粒轨迹的步长计算，提高边界层单元（梯度大）中预测精度（`#L78194-#L78196`） |
| `enable-barycentric-intersections?` | 用重心交点（线性计算，更快）替代默认交点算法；默认算法对静止网格为二阶，故可能牺牲精度；**仅 3D 静止网格 + 双精度求解器**可用（`#L78198-#L78200`） |
| `use-barycentric-sampling?` | 提高平面采样精度与并行一致性；**仅 3D 求解器**，建议双精度 + bounded planes（`#L78202-#L78204`） |
| `use-particle-timestep-for-intersection-tolerance?` | 轴对称网格用颗粒时间步算 subtet 交点容差；**默认启用**；关闭后按非轴对称方式（容差的缩放值）计算（`#L78206-#L78208`） |
| `use-velocity-based-errorcontrol?` | 基于速度变化的自适应步长替代方案，更快；默认是半步法步长自适应；需自行确认精度可比（`#L78210-#L78212`） |
| `set-film-spreading-parameter` | 给拉格朗日壁膜颗粒加速度加随机分量以减少多面几何上的条纹；**取值 0–1.0，默认 0（不做人工平滑）**（`#L78214-#L78220`） |
| `always-use-face-centroid-with-periodics?` | 周期边界算例创建 subtet 时用 quad 面心；周期算例自动启用（见高分辨追踪页）（`#L78222-#L78228`） |
| `sliding-interface-crossoverfraction` | 非一致界面两侧重心插值节点不同，颗粒向界面偏移以避免不完整颗粒；**推荐值 0–0.5**（`#L78230-#L78234`） |

## 重心插值选项（`.../barycentric-interpolation/`）

- `zero-nodal-velocity-on-walls?`：启用则壁面节点速度置零（默认节点速度由单元/面值重建并修正使无法向壁速度）；可用于研究颗粒碰壁，但更易产生停在壁上的不完整颗粒（`#L78240-#L78242`）。
- `interpolate-flow-density?`、`interpolate-flow-viscosity?`、`interpolate-flow-cp?`：密度/黏度/比热随位置变化时建议启用，常量物性无需（`#L78244-#L78256`）。
- `interpolate-flow-solution-gradients?`：把流场解梯度插值到颗粒位置；用于依赖梯度的物理模型（热泳力、压力梯度力、虚拟质量力）；**使用梯形格式（默认）时强烈推荐**（`#L78258-#L78260`）。
- `interpolate-temperature?`：默认用单元温度；启用后按重心插值温度（`#L78262-#L78264`）。
- `interpolate-wallfilm-properties?`：把膜高、膜质量、壁面剪切插值到颗粒位置（`#L78266-#L78268`）。
- `precompute-pdf-species?`：预混/非预混燃烧中在跟踪前预计算各单元组分；**默认 no**，两种方法解结果相同（`#L78270-#L78272`）。
- `user-interpolation-function`：为 `DEFINE_DPM_INTERPOLATION` UDF 提供钩子，插值单元 UDM 到颗粒位置（`#L78274-#L78276`）。

## 颗粒重定位选项（`.../particle-relocation/`）

| 子命令 | 默认与适用 |
|:--|:--|
| `enhanced-cell-relocation-method?` | 更严格的颗粒所在单元定位，计算更贵；适用于 MDM、动态自适应或重分区改网格后报告丢颗粒（`#L78284-#L78286`） |
| `enhanced-wallfilm-location-method?` | 网格重构后更稳健的壁膜颗粒定位，有性能代价；适用于重定位中丢壁膜颗粒（`#L78288-#L78290`） |
| `overset-relocation-robustness-level` | 重叠网格重定位的性能/稳健性折衷；**默认 1（更稳健）**，0 更快但可能丢颗粒（`#L78292-#L78294`） |
| `uselegacy-particle-location-method?` | 高分辨追踪下用旧定位法提性能；对多面体网格中频繁注入的瞬态蒸发颗粒（如燃气轮机燃烧室）有用，只改善注入定位、不改善跟踪速度（`#L78296-#L78300`） |
| `wallfilm-relocation-tolerance-scale-factor` | 修改定位 LWF 颗粒的容差比例；**默认 1.0**，定位失败时可增大（`#L78302-#L78304`） |
| `load-legacy-particles?` | 读旧数据时把不在关联单元的颗粒移入该单元；首次跟踪前不可改网格/分区，做自适应前须禁用（`#L78308-#L78312`） |

## 相关

- [[FluentDPM-高分辨率追踪-子四面体与重心插值]]：机理与退化 subtet。
- [[FluentDPM-追踪数值格式与AccuracyControl]]：步长/误差控制。
- [[Ansys Fluent User's Guide]]：本书 sources 页。
