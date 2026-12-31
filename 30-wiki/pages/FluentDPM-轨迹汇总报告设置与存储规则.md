---
type: concept
title: FluentDPM-轨迹汇总报告设置与存储规则
question: 如何在 Fluent 的 Particle Tracks 对话框生成 DPM Summary 轨迹汇总报告（屏幕或写文件），稳态与非稳态的汇总数据是否存入 .dat，多注射时如何报告，非稳态在域内的包裹如何报告？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3（P-02 操作流程页，sources 覆盖 §24.9.3 #L82847-#L83243 整节范围）：先按 §24.9.1 选注射与 Tracking 参数，Report Type 选 Summary 后点 Display 或 Track；Report to 选 File 再 Write... 可写文件。
aliases: [DPM summary report, Summary report type, Report to File, Write summary report, unsteady summary display]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82847-#L83243"
related: ["[[FluentDPM-轨迹归宿类型速查]]", "[[FluentDPM-热量能量与质量传递汇总字段]]", "[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]", "[[FluentDPM-蒸发质量扩展汇总报告启用流程]]", "[[FluentDPM-粒子追踪统计数字含义]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-轨迹汇总报告设置与存储规则

> 覆盖：《Ansys Fluent User's Guide》§24.9.3（#L82847-#L83243）。页型：P-02 操作流程页。

## 目标与前提

获取颗粒退出域时的归宿细节：通过各边界面的质量流量、蒸发液滴的质量流量以及颗粒组成等（`#L82849`）。前提：已完成 §24.9.1 的轨迹显示前两步（在 Release from Injections 选注射；设置 Step Length Factor、Max. Number of Steps 等 Tracking 参数，必要时设随机追踪参数）（`#L82851`）。

## 操作步骤

1. 打开 Particle Tracks 对话框（Results → Graphics → Particle Tracks），按 §24.9.1 选注射并设跟踪参数（`#L82851`）。
2. **Report Type 选 Summary**（`#L82853`、`#L82615` 同类入口）。
3. 报告去向：
   - 屏幕/控制台：**Report to 选 Console**，点 **Display** 或 **Track**，控制台打印（近似下文的详细报告）（`#L82853-#L82859`）。
   - 文件：**Report to 选 File**，按钮由 Display 变 **Write...**，点 Write... 并在 Select File 对话框指定汇总报告文件名（`#L82859`）。
4. （非稳态）若需在域内仍被追踪的颗粒包裹信息：必须用 **Display** 而不是 Track；如不想图形显示，可点 Display 但把 **Skip** 设为很大并使 **Draw Mesh** 清除（`#L82908`）。

## 存储与多注射规则

| 情形 | 规则 | 锚点 |
|:--|:--|:--|
| 稳态 | DPM 汇总数据**不存入 .dat**（因为可在单条或注射组合上追踪颗粒） | `#L82857` |
| 非稳态 | 汇总数据**存入**（从初始化起随时间累积） | `#L82857` |
| 只选一条注射 | 仅报告该注射可用信息；除非追踪前发 `/report/dpm-zone-summaries-per-injection?`，否则可能没有各流动边界的单独信息 | `#L82904` |
| 选中多条注射 | Fluent 生成**所有注射**的 DPM 汇总报告，即使 Release from Injections 只选了子集 | `#L82906` |
| 非稳态在域内包裹 | 仅用 Display（非 Track）报告；免显示时 Skip 设很大并清 Draw Mesh | `#L82908` |

## 报告结构（提示）

控制台示例含 `number tracked / escaped / trapped / aborted / evaporated` 行，以及各归宿的 Zone Name、Zone Id、Elapsed Time（Min/Max/Avg/Std Dev）、Injection/index；随后是 Mass Transfer Summary、Energy Transfer Summary、 combusting particles、multicomponent droplet 段（`#L82863-#L82898`；原文示例表 OCR 有串行，仅作结构提示，不作为数值依据）。报告把各可能归宿的颗粒分组，报告颗粒数、轨迹耗时以及质量与能量传递（`#L82898`）。各字段定义见 [[FluentDPM-轨迹归宿类型速查]]、[[FluentDPM-热量能量与质量传递汇总字段]]、[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]、[[FluentDPM-蒸发质量扩展汇总报告启用流程]]。

## 相关

- [[FluentDPM-轨迹绘图选项与样式速查]]：Particle Tracks 对话框其余选项。
- [[FluentDPM-逐步行轨迹报告设置流程]]：Step by Step 报告类型。
- [[FluentDPM-粒子追踪统计数字含义]]：控制台统计数字。
