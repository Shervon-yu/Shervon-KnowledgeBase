---
type: concept
title: FluentFluxReports-报告项启用条件速查
question: Fluent 2024 R2 的 Flux Reports 可算哪些通量项，每一项分别要求哪些模型、求解器或格式条件？
description: 依据 §51.20.1，查表列出 Mass、Total Heat、Total Sensible Heat、Radiation、Pressure Work、Viscous Work、Film、Electric Current 等通量报告项的含义与启用条件。
aliases: [Flux Reports, Fluent通量报告项, Total Heat Transfer Rate, Pressure Work Rate, Viscous Work Rate, Film Mass Flow Rate, Electric Current Rate]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.20 Reports Task Page
    lines: "#L157295-#L158356"
  - book: Ansys Fluent User's Guide
    section: §51.20.1 Flux Reports Dialog Box
    lines: "#L157375-#L157447"
related:
  - "[[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]"
  - "[[Fluent通量报告-压力功与黏性功适用条件]]"
  - "[[Fluent移动固体壁面传热通量报告含对流项]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Fluent多相流模型设置流程与体积分数格式]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFluxReports-报告项启用条件速查

> 覆盖《Ansys Fluent User's Guide》§51.20.1 Flux Reports 对话框（`#L157375-#L157447`）。本页是 P-04 查表页，查询各报告项“什么时候出现/可用”；读入数据后 Viscous Work Rate 为零的重算规则单列在 [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]。

## 查询对象与口径

Flux Reports 对所选边界区域计算质量流量、传热率、辐射传热率（`#L157377`）。Results 列每个边界，下方方框显示各区域之和；点 Compute 计算并更新 Net Results（kg/s、W 等）及其他报告（如 Heat of Reaction Source）（`#L157431-#L157441`）。Boundaries 列表只列出对该通量报告有效的边界（`#L157433`）；Write... 打开文件选择对话框把报告值写入文件（`#L157443-#L157445`）。

## 键值表：报告项含义与启用条件

| 报告项 | 物理含义 / 口径 | 启用或可用条件 | 出处 |
|:---|:---|:---|:---|
| Mass Flow Rate | 所选区域的质量流量 | 通量报告通用项 | `#L157387-#L157389` |
| Total Heat Transfer Rate | 所选区域的总传热率 | 通量报告通用项 | `#L157391-#L157393` |
| Total Sensible Heat Transfer Rate | 总显热传热率；按 Theory Guide 式 5.5 的定义报告总能量通量 | 通量报告通用项 | `#L157395-#L157397` |
| Radiation Heat Transfer Rate | 所选区域的辐射传热率 | 通量报告通用项 | `#L157399-#L157401` |
| Pressure Work Rate | 流体区相对相邻固体区法向运动时由压力引起的能量传递（Theory Guide 式 25.1）；只作用在流体侧，不在固体侧 | **能量方程开启** + **absolute velocity formulation** + Fluid 对话框中启用 **Frame Motion 和/或 Mesh Motion** | `#L157403-#L157409` |
| Viscous Work Rate | 黏性应力与速度乘积在区域外边界的积分，边界法向指向域内（Theory Guide 式 25.2）；读取后需重算的要求见专页 | **能量方程开启** + **pressure-based 求解器** | `#L157411-#L157413` |
| Film Mass Flow Rate | 壁膜质量流量 | 启用 **Eulerian wall film** 模型 | `#L157415-#L157417` |
| Film Heat Transfer Rate | 壁膜传热率 | 启用 **Eulerian wall film** 模型 | `#L157419-#L157421` |
| Electric Current Rate | 电流率 | 启用 **potential equation**（电势方程） | `#L157423-#L157425` |

## 未定项与边界

- 通量报告只在 pressure-based 求解器下提供，density-based 求解器不提供；这一点与 Viscous Work Rate 的求解器条件并列写在同一段（`#L157413`）。
- Pressure Work Rate 的条件是三条同时满足：能量方程开、absolute velocity formulation、启用 Frame Motion 和/或 Mesh Motion（`#L157405-#L157409`）；不要给它添加原文未写的求解器限定，也不要删减速度形式或运动条件。
- 两项壁膜报告同绑 Eulerian wall film；电流率绑电势方程（`#L157415-#L157425`）。
- **读入已有 case 与 data 后 Viscous Work Rate 为 0，必须至少运行一次迭代或一个时间步才能得到其值**（`#L157413`）——这是重算副作用，单列在 [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]；原文没有对 Pressure Work Rate 写同样的“清零”说明，本页不推广。
- 通量报告是所选边界区域的求和/积分口径，与域体积分或壁面受力不同，后续小节不在此页展开。

## 相关

- [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]
- [[Fluent通量报告-压力功与黏性功适用条件]]
- [[Fluent移动固体壁面传热通量报告含对流项]]
- [[Fluent求解模式与分析能力范围]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
