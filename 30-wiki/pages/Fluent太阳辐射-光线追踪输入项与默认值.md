---
type: concept
title: Fluent太阳辐射-光线追踪输入项与默认值
question: Solar Ray Tracing 的输入项、scattering fraction、ground reflectivity、quad-tree refinement factor 的默认值、取值范围、TUI 路径与关键限制分别是什么？
description: 依据 §16.3.11.2，按键查 Solar Ray Tracing 输入：太阳方向向量、直接/漫射太阳辐照、spectral fraction、不透明壁与半透明壁/多孔跃层吸收率透射率、太阳透射因子；仅 TUI 的三个参数默认 scattering-fraction 1.0、ground-reflectivity 0.2、quad-tree-refinement 7（0–10）。
aliases: [Solar Ray Tracing inputs, scattering fraction 1.0, ground reflectivity 0.2, quad-tree refinement factor 7, solar-parameters TUI]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.2 Solar Ray Tracing
    lines: "#L65946-#L66052"
related:
  - "[[Fluent太阳辐射-光线追踪与太阳辐照选择]]"
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-光线追踪输入项与默认值

## 查询对象与口径

查询 §16.3.11.2 / §16.3.11.2.3 的 Solar Ray Tracing 输入项：键为输入项/参数名，值为填写位置、默认值、范围与含义（`#L65946-#L66052`）。大部分输入在 `Radiation Model` 对话框、`Wall → Radiation` 或 `Porous Jump` 边界条件中给定；`scattering-fraction`、`ground-reflectivity`、`quad-tree-refinement` 仅 TUI 可设，路径为 `define → models → radiation → solar-parameters → <参数>`（`#L66036-#L66046`）。

## 键值表

### 通用输入项（§16.3.11.2.3，`#L66008-#L66032`）

| 键（输入项） | 填写位置 / 取值写法 | 含义与口径 | 出处 |
|:---|:---|:---|:---|
| sun direction vector | Radiation Model 对话框或 solar calculator；**指向太阳**的方向向量 | 太阳位置方向 | `#L66010`、`#L66034` |
| direct solar irradiation | Radiation Model 对话框（与方向向量一起）；可由 solar calculator 导出或 UDF 指定 | 直接太阳辐照 | `#L66014`、`#L66034` |
| diffuse solar irradiation | 同上；取 solar calculator 时总漫射=垂直/非垂直面漫射+地面反射项 | 漫射太阳辐照 | `#L66016`、`#L66152` |
| spectral fraction | Radiation Model 对话框最后一个输入 | 可见光（短波）占直接辐照通量的份额，其余为红外（长波） | `#L66018`、`#L66034` |
| direct and IR absorptivity（opaque wall） | Wall → Radiation 标签，针对参与光线追踪的边界区 | 不透明壁直接与红外的吸收率 | `#L66020`、`#L66052` |
| direct and IR absorptivity and transmissivity（semi-transparent wall / porous jump） | 半透明壁在 Wall，多孔跃层在 Porous Jump 边界条件 | 半透明壁/多孔跃层的直接与红外吸收率、透射率 | `#L66022`、`#L66052` |
| diffuse hemispherical absorptivity and transmissivity（semi-transparent wall） | 半透明壁 Wall 边界条件 | 漫射半球吸收率与透射率 | `#L66024` |
| solar transmissivity factor | 流动边界（如 Velocity Inlet） | 对入射太阳通量的衰减；**1=全开入口，0=遮光百叶入口** | `#L66026`、`#L66052` |
| quad tree refinement factor | 仅 TUI；默认 **7**，可设 **0–10** | 控制遮挡算法细节层级 | `#L66028`、`#L66044` |
| scattering fraction | 仅 TUI；默认 **1.0** | 未被吸收的辐射均匀分布到所有参与表面的份额 | `#L66030`、`#L66036` |
| ground reflectivity | 仅 TUI；默认 **0.2** | solar calculator 计算地面反射贡献的背景漫射强度 | `#L66032`、`#L66040` |

### 仅 TUI 的三个参数

| 键（TUI 参数） | 默认值 | 取值 / 写法含义 | TUI 路径 | 出处 |
|:---|:---|:---|:---|:---|
| `scattering-fraction` | **1.0** | 0–1；未被吸收辐射均匀分布到所有参与表面的份额；太阳模型不追踪首次碰到不透明面之后的射线，因此高玻璃占比空间（易反射出去）宜取低值，以不透明壁为主、反射易被其他不透明面吸收的空间宜取高值 | `define → models → radiation → solar-parameters → scattering-fraction` | `#L66036-#L66038` |
| `ground-reflectivity` | **0.2** | 应按室外地面典型反射率取值 | `define → models → radiation → solar-parameters → ground-reflectivity` | `#L66040-#L66042` |
| `quad-tree-refinement` | **7** | 0–10；默认 7 对单单元至 500 万单元网格足够；网格超过 500 万单元时可增大以降低太阳负荷 CPU 时间 | `define → models → radiation → solar-parameters → quad-tree-refinement` | `#L66044-#L66046`、`#L65978` |

## 未定项与边界

- **未定项**：原文未给出 `spectral fraction` 的默认值、半透明壁/多孔跃层各吸收率与透射率的具体默认数值，以及 `solar transmissivity factor` 的默认数值；这些量在原文行段以输入项方式列出，不补猜。
- **光线追踪范围**：只把与流体区相邻的边界区纳入光线追踪；附着于固体区的边界区被视为透明、不参与（`#L65950`）。
- **热流归属顺序**：源加到边界面相邻单元，顺序为 **shell conduction cells → solid cells → fluid cells**，只加到其中一类；可用 TUI 覆盖以包含相邻流体单元（`#L65956`）。直接/漫射辐照可用 UDF（`DEFINE_SOLAR_INTENSITY`）挂到 Radiation Model（`#L65956`、`#L66184`）。
- **光谱模型**：直接辐照用两波段（可见/红外分开材料物性），漫射用单波段半球平均；不透明材料给两波段吸收率，半透明材料给吸收率与透射率（按法向入射定义，Fluent 按入射角重算/插值）（`#L65958`）。
- **内部散射**：直接辐照反射分量中被追踪的一部分按面积加权加到所有参与太阳负荷计算的表面（份额由 scattering fraction 决定）；透射的漫射分量也计入 internally scattered energy；总值打印到控制台，ambient flux = 总内部散射能量 ÷ 参与太阳负荷面总面积（`#L65960-#L65962`）。
- **模型性质**：Solar Ray Tracing 不是参与性辐射模型，不处理表面发射；反射分量均匀分布而非局部反射到某面；若表面发射重要，应与辐射模型（如 P-1）联用（`#L65964`）。
- **限制**：Non-conformal interfaces 不支持 Solar Ray Tracing；并行求解时 Fluent 只在 **host 进程**计算 Solar Ray Tracing（计算仍用多线程），host 必须有足够可用 RAM（`#L65968-#L65970`）。
- **遮挡与镀膜**：测试面形心向日方向射线，若与候选面相交且候选面在测试面前方，则不透明面完全遮挡测试面、半透明面衰减入射能；三角-射线用重心坐标求交，四边形用四边形求交法（`#L65974-#L65978`）。镀膜玻璃角度依赖用经验式 16.6–16.9（系数取自 Finlayson 与 Arasteh [45]），T(0,λ)、R(0,λ) 在 Wall 边界条件给（`#L65986-#L66004`）。

## 相关

- [[Fluent太阳辐射-光线追踪与太阳辐照选择]]
- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
