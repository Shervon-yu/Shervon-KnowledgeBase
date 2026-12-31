---
type: concept
title: Fluent宏观颗粒模型MPM-碰撞沉积与吸引力
question: Fluent 宏观颗粒模型（MPM）的颗粒碰撞、壁面沉积与颗粒间/颗粒-壁面吸引力分别在界面中设置哪些参数？
description: 列 Collision 标签（颗粒-颗粒与颗粒-壁面碰撞开关、法向/切向恢复系数、碰撞子步、滑动与滚动摩擦系数）、Deposition 标签（沉积壁面、脱离最小曳力、法向/切向沉积速度阈值、沉积文件、颗粒-颗粒沉积）与 Attraction Forces 标签（n1–n5、Gp、Gw）的设置含义与对应 Theory Guide 公式编号。
aliases: [MPM Collision, MPM Deposition, MPM Attraction Forces, 宏观颗粒碰撞, 宏观颗粒沉积]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.4.3
    lines: "#L84530-#L84569"
  - book: Ansys Fluent User's Guide
    section: §25.4.4
    lines: "#L84570-#L84597"
  - book: Ansys Fluent User's Guide
    section: §25.4.6
    lines: "#L84808-#L84829"
related: ["[[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]", "[[Fluent宏观颗粒模型MPM-注入类型与属性]]", "[[Fluent宏观颗粒模型MPM-曳力模型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-碰撞沉积与吸引力

> 覆盖：《Ansys Fluent User's Guide》§25.4.3（#L84530-#L84829）。页型：P-04 查表页。

## 定义

MPM 对话框用 **Collision**、**Deposition**、**Attraction Forces** 三个标签分别控制颗粒碰撞、颗粒在壁面的沉积/团聚（buildup），以及颗粒-颗粒和颗粒-壁面吸引力（《Ansys Fluent User's Guide》§25.4.3 `#L84532`、§25.4.4 `#L84572`、§25.4.6 `#L84810`）。手册只给出输入项及对应 Theory Guide 式号，**未在本节列出这些系数的数值默认值**（`#L84542`、`#L84568`、`#L84820-#L84828`）。

## 碰撞参数（§25.4.3，`#L84538-#L84568`）

| 作用对象 | 设置项 | 含义 / 对应公式 |
|:--|:--|:--|
| 颗粒-颗粒 | Enable Particle-Particle Collision | 启用颗粒间碰撞（`#L84540`） |
| 颗粒-颗粒 | Coefficient of Restitution (Normal Dir) | 法向恢复系数 $e_n$，见 Theory Guide 式 13.6（`#L84542`） |
| 颗粒-颗粒 | Coefficient of Restitution (Tangential Dir) | 切向恢复系数 $e_t$，见 Theory Guide 式 13.7（`#L84542`） |
| 颗粒-颗粒 | Substeps For Collision | 每个颗粒跟踪时间步内用于检测颗粒碰撞的子时间步数（`#L84546-#L84548`） |
| 颗粒-颗粒 | Coefficient of Friction | 颗粒间摩擦系数 $\mu_f$，见式 13.8（`#L84550-#L84552`） |
| 颗粒-壁面 | Enable Particle-Wall Collision | 启用颗粒与壁面碰撞（`#L84556`） |
| 颗粒-壁面 | Participating Zones For Collision | 参与碰撞的壁面区域列表（`#L84558`） |
| 颗粒-壁面 | Coefficient of Restitution (Normal Dir / Tangential Dir) | 所选壁面的法向/切向恢复系数（`#L84560`） |
| 颗粒-壁面 | Coefficient of Friction (Sliding) | 滑动摩擦系数 $\mu_f$，见式 13.8（`#L84562-#L84564`） |
| 颗粒-壁面 | Coefficient of Friction (Rolling) | 滚动摩擦系数，其值计入摩擦系数 $\mu_f$（`#L84566-#L84568`） |

## 沉积参数（§25.4.4，`#L84580-#L84596`）

| 设置项 | 含义 |
|:--|:--|
| Enable Particle-Wall Deposition | 启用颗粒-壁面沉积（`#L84580`） |
| Zones for Deposition | 颗粒碰撞后黏附于其上的壁面区域（`#L84582`） |
| Minimum Drag Force for Particle Detachment | 颗粒脱离面区的曳力阈值：曳力达到或超过该值时已沉积颗粒脱离（`#L84586-#L84588`） |
| Max Normal Velocity for Particle Deposition | 法向沉积速度阈值：撞击壁面的接近速度法向分量达到或低于该值时颗粒沉积（`#L84590-#L84592`） |
| Max Tangential Velocity for Particle Deposition | 切向沉积速度阈值：接近速度切向分量达到或低于该值时颗粒沉积（`#L84590-#L84592`） |
| Write Particle Deposition File | 以 ASCII 格式保存颗粒沉积历史数据（`#L84594`） |
| Enable Particle-Particle Deposition | 颗粒-颗粒沉积（团聚）：与任一已沉积颗粒碰撞的颗粒会黏附到该颗粒表面；所用沉积参数与颗粒-壁面沉积相同（`#L84596`） |

## 吸引力参数（§25.4.6，`#L84816-#L84828`）

| 作用对象 | 设置项 | 模型常数 |
|:--|:--|:--|
| 颗粒-颗粒 | Enable Particle-Particle Forces | $n_1$、$n_2$、$n_3$、$G_p$，用于 Theory Guide 式 13.9（`#L84818-#L84820`） |
| 颗粒-壁面 | Enable Particle-Wall Forces | 先在 Participating Zones 选壁面区（`#L84824-#L84826`），再给 $n_4$、$n_5$、$G_w$，用于式 13.10（`#L84828`） |

## 适用范围与边界

- 各恢复系数、摩擦系数与吸引力常数的定义与公式在 Theory Guide 式 13.6–13.10，本节只给输入位置、含义与对应式号（`#L84542`、`#L84620`、`#L84820`、`#L84828`）。
- 碰撞子步与颗粒跟踪子步不同：前者用于碰撞检测，后者用于轨迹积分（`#L84548`、§25.4.1 `#L84448`）。
- 密堆积颗粒不在 MPM 能力内（每个颗粒时间步只处理一次碰撞事件），见 [[Fluent宏观颗粒模型MPM-适用条件与限制]]。

## 相关

- [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]]：子时间步与初始化命令。
- [[Fluent宏观颗粒模型MPM-注入类型与属性]]：注入颗粒直径、密度。
- [[Fluent宏观颗粒模型MPM-曳力模型选择]]：流-粒曳力模型。
- [[Ansys Fluent User's Guide]]：原书来源页。
