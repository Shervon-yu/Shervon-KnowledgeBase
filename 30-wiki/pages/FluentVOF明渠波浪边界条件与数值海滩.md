---
type: concept
title: FluentVOF明渠波浪边界条件与数值海滩
question: Fluent VOF 明渠波浪边界有哪些波型、波谱与风速输入，缓冲层与相位如何设置？
description: Open Channel Wave BC 的启用与速度输入（Averaged/Segregated、风速幂律、缓冲层）、波浪参数：波型（浅水波/波浪理论/波浪谱）及频率、方向、随机相位设置与 TUI 入口。
aliases: ["明渠波浪边界", "Open Channel Wave BC", "波浪谱参数"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.6
    lines: "#L87024-#L87372"
related: ["[[FluentVOF明渠波浪初始化与数值沙滩设置流程]]", "[[FluentVOF明渠流边界条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF明渠波浪边界条件与数值海滩

> 覆盖：《Ansys Fluent User's Guide》（#L87024-#L87372）。页型：P-04 查表页。

## 查询对象与口径
查询键为明渠波浪边界的波型、风速、波谱参数与 TUI 设置项。

## 键值表


### 定义

Open Channel Wave BC 是 VOF 的波浪入口子模型：多数变量与明渠流相同，波浪参数施加在 Velocity Inlet 的 Multiphase 标签（《Ansys Fluent User's Guide》§26.3.6 `#L87024`、`#L87040`）。数值海滩（Numerical Beach）用于在出口附近抑制波浪反射（§26.3.8 `#L87372`）。

### 启用与速度输入（`#L87026-#L87074`）

1. 开启 Gravity（`#L87028`）；2. 启用 VOF 并选 Implicit 或 Explicit（`#L87032-#L87036`）；3. 在 VOF Sub-Models 组选 **Open Channel Wave BC**（`#L87038`）；4. 在 Velocity Inlet 对话框启用 Open Channel Wave BC（`#L87040`）。

- **默认 Averaged Flow Specification Method**：把运动物体与水流合并为一个平均速度输入，空气速度假定等于平均速度，无专门处理（`#L87048`）。
- **Segregated Velocity Inputs**：可分别为运动物体、第二相（通常为水）、主相（通常为空气）给速度（`#L87052`）。
  - 运动物体与第二相：Magnitude and direction vector，或 Magnitude and normal to boundary（`#L87060-#L87064`）。
  - 主相（通常为空气）：上述两种，另加 Power law and direction vector、Power law and normal to boundary（`#L87066-#L87074`）。

**风速幂律**：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{V}{V_{ref}}=\left(\dfrac{Z}{Z_{ref}}\right)^{\alpha}$ | （26.13） |
| **文字式** | $\dfrac{\text{速度}}{\text{参考速度}}=\left(\dfrac{\text{距自由液面垂直距离}}{\text{参考速度所在处距自由液面垂直距离}}\right)^{\text{幂律系数}}$ |  |

$Z_{ref}$ 为给定参考速度 $V_{ref}$ 处距瞬时自由液面的垂直距离，$Z$ 为待估速度处距自由液面的垂直距离，$\alpha$ 为幂律系数，开阔海域通常取 **0.16**（`#L87080-#L87082`）。

**Buffer Layer Height**：缓冲层是假设不受空气影响、位于自由液面上方的层，即近液面空气以水与波浪的速度吹送；可 Automatic（取最大波高的一定比例）或 User-defined（`#L87086-#L87092`）。平均流输入在 Momentum 标签给（Magnitude and Direction、Magnitude and Normal to Boundary 或 Components）（`#L87096-#L87102`）。

### 波浪参数（Multiphase 标签）

- **Secondary Phase for Inlet**：波浪参数施加的相；三相流中选对应第二相（`#L87112`）。
- **Wave BC Options**：Shallow/Intermediate Waves、Short Gravity Waves、Shallow Waves、None（平静海面或纯明渠流）；短重力波表达式假定液体深度无穷（`#L87114`）。
- **Free Surface Level** 同明渠流定义（`#L87116`）；**Bottom Level** 仅对浅水/中等深度波有效，用于算液面高度（`#L87120`）。
- **Reference Wave Direction**（波向角为 0 时的传播方向）：Averaged Flow Direction、Direction Vector 或 Normal to Boundary（`#L87122-#L87128`）。
- **Wave Modeling Options**：Wave Theories（规则波）或 Wave Spectrum（随机波）（`#L87130`）。

**Shallow Waves 输入**（`#L87140-#L87178`）：Number of Waves（默认 1，可用于两个非干涉位置波的交互，如对行孤立波碰撞）；Wave Theory 为 Fifth Order Solitary（默认）或 Fifth Order Cnoidal；Wave Height 为波峰至相邻波谷高差（孤立波无波谷，取波峰至平均自由液面）；Wave Length 为相邻两次过零点距离（孤立波假定波长无穷，该输入只用于估计椭圆函数参数判定理论适用性）；Inlet Offset Distance 为沿参考波向距参考原点的平移距离，孤立波波峰总在 $x-x_0=0$ 处生成（式 26.14）；Wave Heading Angle 为波前与参考波向夹角（2D 只有 0° 或 180°）。

**Wave Theories（Wave Group）输入**（`#L87180-#L87208`）：Number of Waves（默认 1，叠加波数）；Wave Theory 可选 First Order Airy（默认）、Second/Third/Fourth/Fifth Order Stokes；Wave Height；Wave Length（相邻波峰/波谷/过零点）；Phase Difference（相位差）；Wave Heading Angle。

**Wave Spectrum 输入**（`#L87210-#L87264`）：
- Frequency Spectrum Method：Pierson-Moskowitz（充分发展海况）、Jonswap（有限风区）、TMA（有限风区、有限水深）。
- Peak Shape Parameter（Jonswap/TMA 峰形）；Significant Wave Height（最大 1/3 波的平均波高，对应 Theory Guide 式 14.100 的 $H_s$）；Peak Wave Frequency $\omega_p$（对应式 14.100/14.101，可用峰周期 $T_p$ 表示为 $\omega_p=2\pi/T_p$）。
- Minimum/Maximum Wave Frequency（谱频率范围，峰频须在两者之间）；Number of Frequency Components（频率分量数）。
- Direction Spreading Method：Unidirectional（长峰波）、Frequency Independent Cosine Function、Frequency Dependant Hyperbolic Function（短峰波）。
- Frequency Independent Cosine Exponent；Mean Wave Heading Angle；Angular Spread；Number of Angular Components。
- 总波分量数 = 频率分量数 × 角度分量数；随机波的各分量相位差在 0–2π 随机分布（`#L87260`）。**Note**：改动波分量数会改变各分量相位差，应先设好所有波浪谱输入、保存 case 再开始计算，且计算中不要改分量数（`#L87262-#L87264`）。

**其它**：TUI `define/boundary-conditions/open-channel-wave-settings` 打印波浪边界设置摘要（`#L87268`）；波浪输入支持 UDF 瞬态 profile（`#L87280`）；Stokes 理论默认用 Fenton 公式，可用 TUI 退回 Skjebreia–Hendrickson 旧公式（`#L87284`）。

### 适用范围与边界

- 明渠波浪边界本身的限制见 [[FluentVOF明渠流边界条件]]（重型相作第二相、轴对称不支持等）。
- 短重力波假定无限液高；孤立波假定无限波长（`#L87114`、`#L87166`）。
- Shallow Waves 不支持叠加原理，Number of Waves 只用于两个非干涉位置波的交互（`#L87148`）。

## 相关
- [[FluentVOF明渠波浪初始化与数值沙滩设置流程]]
- [[FluentVOF明渠流边界条件]]
- [[Ansys Fluent User's Guide]]
