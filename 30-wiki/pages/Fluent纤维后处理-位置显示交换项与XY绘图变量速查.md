---
type: concept
title: Fluent纤维后处理-位置显示交换项与XY绘图变量速查
question: Fluent 连续纤维结果如何显示纤维位置与纤维网格、有哪些交换项自定义场函数，XY Plot 与 Fiber Display 可使用哪些纤维变量？
description: §34.9：Contours 有 fiber-location（0 到单元内纤维单元数），Fiber Mesh 显示 Nodes/Edges 与线宽；交换项含 fiber 质量、x/y/z 动量、能量与 DOM 吸收/发射源项，仅耦合计算时更新；TUI print-xy 导出变量；Fiber Display 可按 Fiber ID、Density、Tension 着色。
aliases: [fiber-location, fiber-mass-source, fiber-dom-absorption, print-xy, Fiber Mesh Display]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.9 Postprocessing for the Continuous Fibers
  lines: "#L102908-#L103123"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维并行-纤维迭代全在host进程执行]]", "[[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维后处理-位置显示交换项与XY绘图变量速查

## 查询对象与口径

连续纤维后处理可回答三类问题：纤维在哪里及其网格（§34.9.1）、纤维与周围流体的交换源项（§34.9.2）、沿纤维的变量分布（§34.9.3）。入口均在 **Results → Graphics** 的相关对话框或 TUI `continuous-fiber` 命令下（#L102932-#L103110）。

## 纤维位置与网格显示（§34.9.1）

| 键/操作 | 含义/行为 | 条件与注意 | 出处 |
|:---|:---|:---|:---|
| Contours → `Contours of` → **Custom Field Functions... → fiber-location** | 显示纤维位置；其值从 0 到 Fluent 网格单元内所含的纤维单元数 | 3D 中可用等值面把纤维显示出来 | #L102932-#L102952 |
| **Fiber Mesh Display**（Results → Graphics → Fiber Mesh） | 纤维网格/路径显示选项 | 打开后选注射；可显示全部纤维或用 Show Single Fiber 指定 Fiber ID | #L102956-#L102972 |
| **Nodes** | 显示纤维体积单元的端点 | — | #L102960 |
| **Edges** | 显示沿纤维路径的线 | — | #L102962 |
| **Draw Fluent mesh** | 同时显示 CFD 网格，并自动弹出 Mesh Display 对话框 | 用于检查纤维与背景网格关系 | #L102964 |
| **Line Width** | 设置纤维线宽；位于 **Fiber Style Attributes** | — | #L102968 |

## 交换项自定义场函数（§34.9.2）

以下名称位于 Custom Field Functions 列表；**仅当流场与纤维耦合求解时才计算/更新其显示值**（#L102974-#L102978）。

| 场函数名 | 对应物理量/式号 | 出处 |
|:---|:---|:---|
| `fiber-mass-source` | 纤维对连续相的质量源项（式22.22） | #L102982 |
| `fiber-x-momentum-source` | 纤维对流场的 x 动量源项（式22.21 分量） | #L102984 |
| `fiber-y-momentum-source` | y 动量源项分量 | #L102986 |
| `fiber-z-momentum-source` | z 动量源项分量 | #L102988 |
| `fiber-energy-source` | 纤维-流体能量源项（式22.23） | #L102990 |
| `fiber-dom-absorption` | 纤维对 DO 的辐射吸收项（式22.24） | #L102992 |
| `fiber-dom-emission` | 纤维对 DO 的辐射发射项（式22.25） | #L102994 |

## 沿纤维变量的 XY 绘图（§34.9.3.1）

**TUI 命令序列**：`continuous-fiber → print-xy → 输入 Fiber Injection name → 指定 x 列变量 → 指定 y 列变量 → 输入 XY plot file name`，随后用 Fluent 的 XY Plot 功能载入该文件绘图（#L103014-#L103024）。

| 可用变量（原文名） | 出处 |
|:---|:---|
| axial drag、conductivity、curvature、diameter、enthalpy、evaporated mass flux、heat transfer coefficient、lateral drag、length、mass flow、mass fraction、mass transfer coefficient、Nusselt number、Sherwood number、Reynolds number、specific heat、surface mass fraction、temperature、tensile force、user variable、velocity、velocity gradient、viscosity | #L103026-#L103078 |

- 一个注射含多根纤维时，所有纤维数据写入**同一个** XY 文件（#L103082）。
- `Print Fiber Injections` 另外保存每根纤维的 history 文件，可用于 XY Plot 或外部后处理（#L103086）。

## Fiber Display 着色（§34.9.3.2）

- 入口：**Results → Graphics → Fibers**；显示选项与 Fiber Mesh Display 相同，可选全部纤维或 Show Single Fiber + Fiber ID（#L103088-#L103094）。
- 着色变量可为 XY Plot 的任一纤维变量，另加三项：**Fiber ID**、**Fiber Density**、**Fiber Tension**（#L103096-#L103100）。
- **Levels** 控制颜色平滑分级（#L103106）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维并行-纤维迭代全在host进程执行]]
- [[Fluent纤维求解控制-方程开关收敛与更新频率参数速查]]
- [[Ansys Fluent User's Guide]]
