---
type: concept
title: Fluent膜冷却孔-流量温度与总压边界选项
question: Fluent 叶片膜冷却虚拟孔的 Mass Flow、Temperature、Total Pressure 与 Loss Coefficient 各有哪些输入选项，径向温度分布如何定义？
description: §14.7.1/§14.7.4：孔流量支持 from-boundary-panel、profile、constant-per-hole、total-mass-flow；温度可选剖面或径向分布 T=kT_ref(A+Br²/R²)，k 由 Fluent 自动求；总压 inlet 还需 Loss Coefficient；from-boundary-panel 时 overlap 边界须手填流量。
aliases: [膜冷却孔流量, total-mass-flow, radial-distribution, Loss Coefficient, overlap boundary]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.7（整节）
    lines: "#L59988-#L60319"
  - book: Ansys Fluent User's Guide
    section: §14.7.1 Flow Variables
    lines: "#L60136-#L60204"
  - book: Ansys Fluent User's Guide
    section: §14.7.4 Specifying Overlap Boundary Conditions
    lines: "#L60280-#L60300"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则]]", "[[Fluent膜冷却BoundaryInterface-创建与运行限制]]", "[[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent膜冷却孔-流量温度与总压边界选项

## Flow Variables 的必填条件（§14.7.1 #L60136）

- 若启用 Energy，且 Geometry BC-type 为 inlet 或 wall，则必须指定 **Temperature**。
- 若 Geometry BC-type 为 inlet 或 outlet，则必须指定 **Mass Flow** 或 **Total Pressure**。
- `pressure-inlet` 需要 **Total Pressure** 与 **Loss Coefficient**（#L60180）。

## Mass Flow 选项（#L60138-#L60156）

| 选项 | 含义 |
|---|---|
| from-boundary-panel | 取 overlap 边界条件中的指定值；此时须在 overlap 边界手动给质量流量/质量通量 |
| profile | 逐孔不同流量：按 profile 变量或 profile Parameter 给每孔值 |
| constant-per-hole | 所有孔采用同一单孔质量流量 |
| total-mass-flow | 给定全部被定位孔的总质量流量，在各孔间平均分配 |

原文在 `total-mass-flow` 后另有整圈折算说明：对应假设整 360° 轮盘被建模时全部被定位孔的总质量流量，先按所建模扇区比例分配，再在各扇区内孔间等分（#L60156）。该段的选项标签在 OCR 中缺失，使用时不把整圈折算规则擅自归到未标注的名称上。

## Temperature 选项与径向分布（#L60158-#L60178）

- 可选 `from-boundary-panel`（取 overlap 边界）、`profile`（逐孔温度）或 **`radial-distribution`**（每个孔内部沿径向变化）。

径向温度分布：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $T=k\,T_{\text{ref}}\left(A+B\dfrac{r^{2}}{R^{2}}\right)$ | （14.7-1） |
| **文字式** | $\text{温度}=k\times\text{参考温度}\times\left(A+B\dfrac{\text{孔面中心径向位置}^{2}}{\text{输入孔半径}^{2}}\right)$ |  |

符号与规则：$A,B$ 为用户定义常数；$T_{\text{ref}}$ 为 Reference Temperature，可在 Reference Value 下设常数或用 profile 提供逐孔参考温度；$r$ 是孔面中心相对输入孔中心的径向位置，$R$ 是输入孔半径。温度沿径向呈二次变化；$k$ 由 Fluent 自动求值，使每个孔的焓通量近似等于以均匀温度 $T_{\text{ref}}$ 指定时的焓通量，以降低模型对孔网格分辨率的敏感性（#L60170-#L60178）。

## pressure-inlet：Total Pressure 与 Loss Coefficient（#L60180-#L60204）

- **Total Pressure**：`from-boundary-panel`（取 overlap BC）或 `profile`（逐孔总压；原文仅列这两项）。
- **Loss Coefficient** 复现孔钻孔造成的压头损失：`from-boundary-panel`（取 overlap BC）；`constant`（所有孔同一常数）；`factor-and-length-ratio`（需两个全孔常数：Darcy Friction Factor 与假定钻孔 Length-to-Diameter Ratio，由内部计算损失系数）。

## Overlap 边界条件如何被自动设置（§14.7.4 #L60280-#L60298）

- 新建 overlap 边界类型已按 Geometry 定义预设（Mass-Flow Inlet、Mass-Flow Outlet 或 Wall）；部分选项由 Fluent 按关联 Boundary Geometry 自动设。
- 若 Geometry 选 `profile` 或 `constant-per-hole`，Fluent 自动把相应 **internal profile** 赋给 overlap 边界的 Mass Flux；若 Geometry 选 `from-boundary-panel`，则须在 overlap 边界手动指定 mass flow（或 mass flux），该值对应全部被定位孔的总质量流，再按面积权重分配到各孔（#L60288）。
- 流向、坐标系与分量通常已按 Geometry 自动设；若手动给常数流向分量，则所有孔同一流向。温度等孔特异数据也可用 profile 选原始 profile 的额外列（#L60292-#L60294）。
- 手册建议通过修改相关 Geometry 间接更新 overlap 边界，不建议直接手改已自动生成的 BC，以免与 Geometry 规格不一致（#L60296-#L60298）。

## 适用范围与边界

- 本页只列边界变量选项与定义；孔位置、参考系、几何方向与形状见 [[Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则]]。
- 原文 Flow Variables 中部分选项名（total-mass-flow 后的整圈版本；Total Pressure 可能还有未列出的选项）在 OCR 中缺失，本页只记录可见名称与含义，不补造 API 标签。
- 孔间流动边界条件当前为每孔常数、不能在单个孔内部再变化（§14.7.5），见限制页。

## 相关

- [[Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则]]
- [[Fluent膜冷却BoundaryInterface-创建与运行限制]]
- [[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]
- [[Ansys Fluent User's Guide]]
