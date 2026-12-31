---
type: concept
title: Fluent纤维传递系数-可选关联式与常数单位速查
question: Fluent 纤维模型 Exchange 组中 Drag、Heat Transfer、Mass Transfer Coefficient 各有哪些下拉选项，选 const-* 时常数输入值的单位是什么？
description: §34.4.6：Drag 选 const-drag/kase-matsuo/gampert/user-defined；Heat 选 const-htc/kase-matsuo-1/-2/gampert/user-defined；Mass 选 const-mtc/kase-matsuo-1/-2/gampert/user-defined。常数单位依次无量纲、W/(m²·K)、kg/(m²·s)。
aliases: [Drag Coefficient纤维, kase-matsuo, const-htc, const-mtc单位]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.4.6 Drag, Heat and Mass Transfer Correlations
  lines: "#L102236-#L102246"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维材料-单一fluid口径与物性字段速查]]", "[[Fluent纤维模型-熔融纺干法纺及物理选项选型]]", "[[Fluent纤维UDF-模板定制编译与属性启用流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维传递系数-可选关联式与常数单位速查

## 查询对象与口径

连续纤维模型中，纤维与周围流体之间的**阻力系数（Drag Coefficient）**、**传热系数（Heat Transfer Coefficient）**、**传质系数（Mass Transfer Coefficient）**各有一组下拉关联式，位于 Fiber Model 对话框的 **Exchange** 相关组（§34.4.6 #L102236-#L102246）。本页按系数种类列可选关联式名，并给出选择 `const-*` 时常数输入值的口径与单位。

## 键值表：三类系数的可选关联式

| 系数（下拉框） | 可选值 | 选 `const-*` 时输入常数 | 常数口径/单位 | 出处 |
|:---|:---|:---|:---|:---|
| **Drag Coefficient** | `const-drag`、`kase-matsuo`、`gampert`、`userdefined` | `const-drag` → 常数阻力系数 | **无量纲** | #L102240 |
| **Heat Transfer Coefficient** | `const-htc`、`kase-matsuo-1`、`kase-matsuo-2`、`gampert`、`user-defined` | `const-htc` → 常数传热系数 | **W/(m²·K)** | #L102244 |
| **Mass Transfer Coefficient** | `const-mtc`、`kase-matsuo-1`、`kase-matsuo-2`、`gampert`、`user-defined` | `const-mtc` → 常数传质速率 | **kg/(m²·s)**；原文是 mass transfer rate，不是传质系数本身 | #L102246 |

## 边界与易错点

- **Drag 下拉中用户自定义项拼写**：原文 Drag 行为 `userdefined`（无连字符），Heat 与 Mass 行为 `user-defined`（有连字符）；选用户自定义项前须按 [[Fluent纤维UDF-模板定制编译与属性启用流程]] 编译并钩挂相应 UDF，编译成功后 Exchange 下才出现 `user-defined`（#L102240、#L102244、#L102246、#L102832）。
- **`const-mtc` 的量不是系数**：手册明确输入的是 mass transfer rate，单位 kg/(m²·s)，不能按常规传质系数单位代入（#L102246）。
- 各关联式对应的雷诺数/努塞尔数等理论式不在本节范围；手册指向 Continuous Fiber Model Theory 章节，需查对应式号（本节仅列控件可选值）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维材料-单一fluid口径与物性字段速查]]
- [[Fluent纤维模型-熔融纺干法纺及物理选项选型]]
- [[Fluent纤维UDF-模板定制编译与属性启用流程]]
- [[Ansys Fluent User's Guide]]
