---
type: concept
title: FluentUDS对流项选项-全局适用规则
question: Fluent User-Defined Scalars 对话框的 Flux Function 选择 none、mass flow rate 或 user-defined flux function 时各有什么含义与作用范围？
description: 依据 §52.2.133：Flux Function 的 none 为默认，标量方程不含对流项（解 Poisson 而非对流/扩散方程）；mass flow rate 使对流项等于质量流率（密度、速度与面积向量的点积）；两者均作用于全部已求解 UDS；若各 UDS 需不同对流通量，必须提供 user-defined flux function。
aliases: [User-Defined Scalars, UDS, Flux Function, mass flow rate, Poisson equation, user-defined flux function]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.133（User-Defined Scalars Dialog Box，Flux Function）
    lines: "#L169266-#L169278"
related:
  - "[[FluentUDF与表达式已知限制]]"
  - "[[Fluent空间离散格式的选择]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentUDS对流项选项-全局适用规则

《Ansys Fluent User's Guide》§52.2.133（#L169266-#L169278）说明 User-Defined Scalars 对话框中 Flux Function 下拉列表各项的含义与作用范围。本页为 **P-04 查表页**：按 Flux Function 选项名（键）查方程中对流项含义、全局作用范围及何时必须提供用户自定义通量函数。

## 查询对象与口径

- 查询键（Flux Function 选项）：`none`（默认）、`mass flow rate`、`user-defined flux function`（§52.2.133 #L169266-#L169278）。
- 背景：**Flux Function** 是一个下拉列表，列出可用于用户自定义标量输运方程**对流项**的函数（#L169266-#L169268）。
- 口径：本表按“单个标量方程中对流项的含义”和“对全部已求解 UDS 的作用范围”两列读取；全局作用范围是本节的硬规则。

## 键值表

| Flux Function 选择（键） | 方程中对流项的含义 | 作用范围 / 何时使用 | 出处 |
|:---|:---|:---|:---|
| **`none`**（默认） | 标量输运方程**不包含对流项**；此时要解的是 **Poisson 方程**而不是 convection/diffusion 方程 | **作用于全部已求解的 UDS**；全部 UDS 都采用同一“无对流项”处理时可选 | §52.2.133 #L169270-#L169272、#L169278 |
| **`mass flow rate`** | 标量输运方程中的对流项**等于质量流率**（原文用密度、速度向量与面积向量的点积表示） | **作用于全部已求解的 UDS**；全部 UDS 都采用同一质量流率通量时可选 | §52.2.133 #L169274-#L169276、#L169278 |
| **`user-defined flux function`** | 用户自定义通量函数（手册此段未给接口签名、宏名或调用方式） | 如果希望每个 UDS 使用**不同的对流通量**，就必须提供用户自定义通量函数 | §52.2.133 #L169278 |

**判定**（由上表读出）：全部已求解 UDS 想要同一对流处理 → 可全局选 `none` 或 `mass flow rate`；各 UDS 需要不同对流通量 → 不能只靠这两个全局选项，必须提供 `user-defined flux function`（#L169278）。

## 未定项与边界

- `none` 不是“对流项为零常数”或“流量为零”，而是**方程中根本不含对流项**，手册明确说此时解的是 Poisson 方程而非 convection/diffusion 方程（#L169272）。
- `none` 与 `mass flow rate` 的全局适用性是本节重点：它们作用于**所有已求解的 UDS**，不能误以为每个 UDS 可各自独立选其中一个（#L169278）。
- 手册此段未给用户自定义通量函数的接口签名、宏名或调用方式，本页不推断；UDF 接口与限制参见 [[FluentUDF与表达式已知限制]] 与 Fluent UDF Manual。
- 同一对话框还有其他独立项（如 Inlet Diffusion、Solution Zones、Unsteady Function，§52.2.133 #L169252-#L169264），不改变 Flux Function 的上述含义；本页不将行内向量点积写成独立公式，保持原文的文字口径。

## 相关

- [[FluentUDF与表达式已知限制]]：UDF 接口、编译与已知限制。
- [[Fluent空间离散格式的选择]]：对流项数值离散与格式选择的背景。
- [[Ansys Fluent User's Guide]]
