---
type: concept
title: FluentDPM-RosinRammler分布公式与参数拟合
question: Fluent DPM 的 Rosin-Rammler 分布公式 Y_d=exp[−(d/d̄)^n] 各符号是什么含义，Mean Diameter 与 Spread Parameter 如何由离散粒径数据拟合，雾化器的随机 Rosin-Rammler 采样用什么反函数？
description: 依据 Fluent 2024 R2 用户指南 §24.3.15 与 §24.3.15.1，给出大于直径 d 的质量分数 Y_d=e^{−(d/d̄)^n}、d̄ 为 Mean Diameter、n 为 Spread Parameter；d̄ 对应 Y_d=e^{−1}≈0.368（示例 d≈131 μm），n=ln(−ln Y_d)/ln(d/d̄)（示例平均 4.52）；
aliases: [Rosin-Rammler, rosin-rammler, Mean Diameter, Spread Parameter, stochastic Rosin-Rammler, 罗辛-拉姆勒]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-Group注射的线性插值公式与单变量原则]]", "[[FluentDPM-Tabulated粒径分布-文件格式与分配规则]]", "[[FluentDPM-表面注射-流率按面积缩放与随机起点]]", "[[FluentDPM-体积注射-释放区域与包裹规格]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-RosinRammler分布公式与参数拟合

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义

对液体喷雾，Rosin-Rammler 表达式可方便表示液滴粒径分布：把全部尺寸范围划为适当数量的离散区间，每个区间以平均直径代表并做轨迹计算；若分布为 Rosin-Rammler 型，**直径大于 $d$ 的液滴质量分数**为（§24.3.15，`#L79829-#L79833`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y_{d}=e^{-\left(d/\overline{d}\right)^{n}}$ | （24.9） |
| **文字式** | $\text{直径大于}d\text{的质量分数}=e^{-\left(\text{粒径}_{\text{【m】}}/\text{平均直径}_{\text{【m】}}\right)^{\text{散布参数}}}$ |  |

式中 $\overline{d}$ 为 Mean Diameter（尺寸常数），$n$ 为 Spread Parameter（指数参数），在 Set Injection Properties 的 First Point 下输入（`#L79846-#L79850`、`#L79889-#L79911`）。

## 参数拟合（单点判据）

1. 把离散粒径数据改写成 Rosin-Rammler 格式：各代表直径 $d$ 对应的 $Y_d$ = 大于该直径的质量分数（由各区间质量分数从大到小累加；示例数据得 0.95、0.85、0.50、0.20、0.05、0.00）（`#L79835-#L79863`）。
2. **Mean Diameter $\overline{d}$**：取 $Y_d=e^{-1}\approx0.368$ 对应的直径；示例曲线上该值出现在 $d\approx131\,\mu\text{m}$（`#L79869`）。
3. **Spread Parameter $n$**：由下式逐点计算再取平均（`#L79871-#L79873`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $n=\dfrac{\ln\left(-\ln Y_{d}\right)}{\ln\left(d/\overline{d}\right)}$ | （24.10） |
| **文字式** | $\text{散布参数}=\dfrac{\ln\left(-\ln\text{大于}d\text{的质量分数}\right)}{\ln\left(\text{粒径}_{\text{【m】}}/\text{平均直径}_{\text{【m】}}\right)}$ |  |

示例数据代入得平均 $n=4.52$（`#L79873`）。该拟合也用于 Discrete Phase Summary 对话框报告 Rosin-Rammler 直径与散布参数（`#L79877-#L79879`）。

## 参数与变体

- **需输入参数**：Total Flow Rate（**轴对称问题按每弧度、2D 问题按每米深度**）、Min. Diameter、Max. Diameter、Mean Diameter、Spread Parameter（`#L79889-#L79911`）。
- **对数 Rosin-Rammler（rosin-rammler-logarithmic）**：基于粒径的自然对数 $n\ln d$ 等距分箱，使小粒径侧流率较大时获得更好分辨、质量流量在各 bin 间不至于过度偏斜（例如 1–200 μm 转为 ln d 约 0–5.3）（`#L79885-#L79887`）。
- **随机 Rosin-Rammler（雾化器，§24.3.15.1）**：为减少准确描述分布所需颗粒数，每次向域引入新颗粒时随机采样粒径分布函数。写成小于 $D$ 的质量分数 $1-Y=\exp\left[-(D/\overline{d})^{n}\right]$（式 24.11），反解得（`#L79913-#L79925`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $D=\overline{d}\left(-\ln(1-Y)\right)^{1/n}$ | （24.12） |
| **文字式** | $\text{粒径}_{\text{【m】}}=\text{平均直径}_{\text{【m】}}\times\left(-\ln\left(1-\text{小于该直径的质量分数}\right)\right)^{1/\text{散布参数}}$ |  |

给定质量分数 $Y$ 与 $\overline{d}$、$n$，式 24.12 直接给出直径；雾化器注射的粒径即对式 24.12 做均匀采样得到（`#L79925`）。

## 相关

- [[FluentDPM-Group注射的线性插值公式与单变量原则]]：group 粒径线性分布与总流率口径。
- [[FluentDPM-Tabulated粒径分布-文件格式与分配规则]]：表格离散分布。
- [[FluentDPM-雾化器注射-各模型的专有输入参数]]：雾化器随机采样所在注射类型。
