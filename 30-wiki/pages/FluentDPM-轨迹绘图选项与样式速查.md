---
type: concept
title: FluentDPM-轨迹绘图选项与样式速查
question: Fluent 的 Particle Tracks 对话框里，稳态与非稳态各有哪些 Track Style、脉冲动画能用于哪些样式，粗化因子 Coarsen 与跳过 Skip、球体直径/细节等级、向量样式、导入粒子数据的选项各是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.1（P-04 查表页）：Results→Graphics→Particle Tracks；稳态轨迹样式 line/line-arrows/point/sphere/refined-sphere/ribbon/triangle/coarse|medium|fine-cylinder；
aliases: [Particle Tracks dialog, Track Style, Coarsen factor, Skip field, Sphere Style Attributes, Vector Style, Particle Filter]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82591-#L82833"
related: ["[[FluentDPM-离散相后处理功能总览]]", "[[FluentDPM-非稳态与单流束轨迹显示规则]]", "[[FluentDPM-逐步行轨迹报告设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-轨迹绘图选项与样式速查

> 覆盖：《Ansys Fluent User's Guide》§24.9.1（#L82591-#L82833）。页型：P-04 查表页。

## 查询对象与入口

- 入口：**Results → Graphics → Particle Tracks**（新建命名定义：Particle Tracks New...）；须先在 §24.3 定义注射（`#L82593-#L82605`）。
- 粒子轨迹定义可存入 scenes，但 **XY Plot 选项启用时不可**（`#L82597`）。绘图时用 Release from Injections 选要追踪的注射，先设 Tracking 页 Step Length Factor 与 Max. Number of Steps；随机追踪参数在 Set Injection Properties 设置（`#L82613-#L82621`）。

## 一、显示控制与动画

| 控件/选项 | 取值/规则 | 锚点 |
|:--|:--|:--|
| Track Single Particle Stream + Stream ID | 只显示单条颗粒流；Stream ID 可在 Injections 对话框 List 注射初始条件，控制台第一列给出 | `#L82629-#L82633` |
| Free Stream Particles / Wall Film Particles | 仅壁膜模型启用时可选（壁面边界条件 DPM 页） | `#L82637` |
| Display / Save/Display | 画轨迹 | `#L82641` |
| Pulse | 动画颗粒位置；动画中变 Stop !；**非稳态追踪不可用** | `#L82641-#L82655` |
| Save Pulse Animation | 保存动画视频/图片；可选 Write/Record Format；Continuous pulse 视频 5 秒，Single pulse 一个完整周期 | `#L82645-#L82649` |
| Display State + Use Active / Save/Display | 关联并保存显示状态（视角、缩放、特效、标尺等） | `#L82657-#L82667` |
| Hover-Over Probe Values | 若 line/vector 轨迹显示异常延迟，在 Preferences→Appearance→Selections 关闭该项 | `#L82671` |
| Draw Mesh | 设置**不随**命名 particle track 定义保存，关对话框即恢复禁用；需保持用非持久 Particle Tracks 对话框 | `#L82683` |
| Update Min/Max | 显示按离散相变量着色时的域内最小/最大值 | `#L82697` |

## 二、Track Style（按求解类型）

| 求解类型 | 可选 Track Style | 锚点 |
|:--|:--|:--|
| 稳态追踪 | line、line-arrows、point、sphere、refined-sphere、ribbon、triangle、coarse-cylinder、medium-cylinder、fine-cylinder | `#L82703` |
| 非稳态追踪 | 仅 point、sphere、refined-sphere | `#L82707` |

- sphere 与 refined-sphere 区别：refined-sphere 质量更高、帧率更好；球直径过大（如 10 以上）性能下降；refined-sphere 不显示反射与阴影（`#L82711-#L82713`）。
- **Pulse 只能用于 point、sphere、refined-sphere 或 line**（`#L82715`）。

## 三、各样式属性（Attributes...）

| 样式 | 可设属性与规则 | 锚点 |
|:--|:--|:--|
| line / line-arrows | Line Width；line-arrows 另设 Spacing Factor（轨迹间距）、Scale（箭头大小） | `#L82719` |
| point | Marker Size（即轨迹粗细） | `#L82725` |
| sphere | Diameter（Constant 时）、Scale、Detail；可选 Variable 按颗粒变量定球大小；建议起始直径约为平均单元尺寸或步长的 1/4，单位=网格长度单位；Detail 为 4–50 整数，6 或 8 性能/内存较省，越高越慢；Auto Range 关闭时只显示 Min–Max 内球体；照明 Gouraud 比 Flat 光滑、比 Phong 性能好 | `#L82727-#L82739` |
| refined-sphere | Diameter、Scale | `#L82745` |
| triangle / 各 cylinder | Width；triangle 值为底边一半宽，cylinder 值为半径 | `#L82747` |
| ribbon | Ribbon Attributes：Width；Twist By 选扭曲标量（如 helicity）、Twist Scale、Compute 更新 Min/Max；扭曲可能不平滑（标量仅存于单元中心） | `#L82749-#L82753` |

## 四、Vector Style（向量/圆柱）

- `vector`：向量起点在颗粒中心；`centered-vector`：向量中点位于颗粒中心；`centered-cylinder`：圆柱中点位于颗粒中心（`#L82757-#L82763`；图 24.62–24.64 已引用，示意三种锚点）。
- Attributes（Particle Vector Style Attributes）：Length、Scale、Length to Head Ratio；方向按 Vectors of 所选变量；Constant Length 或 Variable Length（按 Length by 变量）；Constant Color 启用时用 Color 下拉颜色，否则用 Particle Tracks 中颜色；圆柱时 Length to Head Ratio 影响长径比（`#L82781-#L82783`；图 24.65）。

## 五、Import Particle Data（非稳态后处理导入）

- 入口：**Results → Model Specific → Discrete Phase → Import Particle Data...**（`#L82793-#L82795`；图 24.66）。
- 步骤：① Read... 选文件与目录；② Options 选 Auto Range、Draw Mesh，或手设 Min/Max；③ Color by 选标量；选 *COLORBY* 时按导出文件时选的量着色；④ Style 选 pathline 样式并 Attributes；⑤ Steps 为颗粒最多前进步数，走完步数或离域即停；⑥ Skip 抽稀；⑦ Display 或 Pulse（`#L82801-#L82815`）。

## 六、Particle Filtering 与轴对称

- 过滤：Options 组启用 **Filter** → **Filter by...**（Particle Filter Attributes）选过滤变量，并选显示 Filter-Min~Filter-Max 范围 **Inside** 或 **Outside**；可用**全部颗粒变量及除 Custom Field Functions 外的任意场变量**作过滤变量（`#L82819-#L82823`；图 24.67）。
- 轴对称几何：颗粒有非零周向速度时轨迹为绕轴的螺旋；Fluent 只显示投影在轴对称平面内的分量（不显示周向分量）（`#L82831-#L82833`）。

## 相关

- [[FluentDPM-非稳态与单流束轨迹显示规则]]：非稳态与单流束的显示语义。
- [[FluentDPM-粒子追踪统计数字含义]]：绘图后控制台打印的统计。
- [[FluentDPM-逐步行轨迹报告设置流程]]：同一对话框的 Report Type。
