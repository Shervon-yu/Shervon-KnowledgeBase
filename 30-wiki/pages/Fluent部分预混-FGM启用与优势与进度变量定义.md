---
type: concept
title: Fluent部分预混-FGM启用与优势与进度变量定义
question: Fluent 部分预混的 Flamelet Generated Manifold（FGM）相比薄火焰面平衡/稳态扩散小火焰有何优势，小火焰类型与求解空间有哪些，默认进度变量怎么改？
description: FGM 优势是能模拟稀释导致的火焰熄火，可用预混小火焰（在进度变量空间或 CHEMKIN 物理空间求解）或扩散小火焰构造流形；Fluent 默认求解反应进度变量方程（式8.113），可在 Boundary 页 Set Progress Variable 中关闭默认定义、改权重或增删物种。
aliases: [FGM, Flamelet Generated Manifold, 进度变量定义, Progress Variable Definition, premixed FGM]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.3
    lines: "#L74598-#L74624"
related: ["[[Fluent部分预混-预混FGM小火焰参数速查]]", "[[Fluent部分预混-扩散FGM小火焰参数速查]]", "[[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]", "[[Fluent部分预混-状态关系模型选型对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-FGM启用与优势与进度变量定义

> 覆盖：§20.3.2.3（#L74598-#L74624，含图 20.36 #L74606-#L74612）

## 结论（单点断言）

Flamelet Generated Manifold（FGM）相对薄火焰面（平衡/稳态扩散小火焰）的优势是能模拟**稀释导致的火焰熄火**；流形可由 **Premixed Flamelet** 或 **Diffusion Flamelet** 构造；选 FGM 后 Fluent 求解反应进度变量方程（Theory Guide 式 8.113），默认进度变量定义对广泛烃类火焰已推荐，只有在需要时才通过 Progress Variable Definition 对话框关闭默认定义并改物种权重/增删物种 #L74600-#L74622。

## 小火焰类型与求解空间

| 选项 | 可选值 | 说明 | 依据 |
|:---|:---|:---|:---|
| Flamelet Type | **Premixed Flamelet** 或 **Diffusion Flamelet** | 流形可基于预混或扩散小火焰构造；选 Diffusion Flamelet 时参数见扩散 FGM 页 #L74600、#L74602、#L74718-#L74726 | #L74600-#L74602 |
| Flamelet Solution Method（仅 Premixed Flamelet） | **Progress Variable Space** 或 **CHEMKIN Physical Space** | 预混小火焰可在反应进度变量空间或 CHEMKIN 物理空间求解；不同空间的参数默认值/可用项不同（见参数速查页） #L74602、#L74646、#L74680-#L74688 | #L74602 |
| 进度变量方程 | 式 8.113 | 选 FGM 后 Fluent 自动求解该方程；默认按 Premixed FGMs in Reaction Progress Variable Space 的定义 #L74604 | #L74604 |

## 修改进度变量定义（仅当默认不合适）

![图20.36 进度变量定义对话框](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.36%20The%20Progress%20Variable%20Definition%20Dialog%20Box.jpg)

*图 20.36：Progress Variable Definition 对话框列出参与进度变量定义的物种名（Species Name）与权重（Species Weight），可逐项编辑或增删 #L74606-#L74622。*

1. 在 Species Model 对话框中点 **Boundary** 选项卡里的 **Set Progress Variable...** 按钮打开 Progress Variable Definition 对话框（图 20.36）#L74606。
2. 对话框在 Species Name 与 Species Weight 列下显示当前用于进度变量定义的物种及权重 #L74614。
3. 取消勾选/禁用 **Use Default Progress Variable** #L74616。
4. 按需要编辑各物种的 **weight**（权重）#L74618。
5. 想加入某物种：在 **Edit Progress Variable Definition** 下输入其化学式（如 `h2o`）后点 **Add**，物种加入 Species Name 列表 #L74620。
6. 想移除某物种：在 Edit Progress Variable Definition 下输入化学式后点 **Remove** #L74622。
7. 点击 OK 保存；后续 Flamelet 页按新定义生成小火焰。

## 边界与注意事项

- 默认进度变量对多数烃类火焰是**好且推荐**的，不要为“调参”随意修改定义；自定义后小火焰与 PDF 表必须按新定义重算 #L74604-#L74624。
- 进度变量定义的更改影响 FGM 小火焰与查表，因此须在生成小火焰/计算 PDF 表之前设置；改定义后旧 PDF 表失效（结合 §20.3.2.4 第 74888-#74892 条） #L74604、#L74888-#74892。
- FGM 仅支持 c-Equation 部分预混（§20.3.1 #L74482）；G Equation 部分预混不能选 FGM（非绝热 FGM 还要求 CHEMKIN Physical Space，见专门页）。
- 选 Premixed Flamelet 还须决定 Flamelet Solution Method（Progress Variable Space 或 CHEMKIN Physical Space）；该选择直接影响后续可选参数（如 Scalar Dissipation at Stoichiometric Mixture Fraction 仅在 Progress Variable Space 可用；非绝热 flamelet 仅 CHEMKIN Physical Space 可用）#L74602、#L74646、#L74758-#L74768。

## 相关

- [[Fluent部分预混-预混FGM小火焰参数速查]]
- [[Fluent部分预混-扩散FGM小火焰参数速查]]
- [[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]
- [[Fluent部分预混-状态关系模型选型对照]]
