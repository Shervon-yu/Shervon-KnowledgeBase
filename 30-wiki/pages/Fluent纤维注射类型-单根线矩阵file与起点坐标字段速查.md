---
type: concept
title: Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查
question: Fluent 纤维注射的 single、line、matrix 与 file 四种类型各适用于什么起点布置，分别要填哪些坐标、点数键或文件字段？
description: §34.6.2、§34.6.5–§34.6.7：single 给起点 x0/y0/z0；line 给首末点与 Point Density Edge1；matrix 仅 3D，给首行首末点 x0/x1 与末行起点 x2，每行纤维数 Edge1、行数 Edge2；file 每行依次 x、y、z、d_f、m、T_f、Y_s，2D 忽略 z 但必须占位，注释以 ; 开头。
aliases: [纤维注射类型, line Fiber Injection, matrix纤维注射, 纤维file注射格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.6.2 Fiber Injection Types
  lines: "#L102384-#L102416"
- book: Ansys Fluent User's Guide
  section: §34.6.5–§34.6.7 Point Properties
  lines: "#L102602-#L102634"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]", "[[Fluent纤维传递系数-可选关联式与常数单位速查]]", "[[Fluent纤维材料-单一fluid口径与物性字段速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查

## 查询对象与口径

定义纤维从哪里出发：Fiber Injection Type 决定起点几何布置及需输入的坐标/点数键（§34.6.2 #L102384-#L102416；§34.6.5–§34.6.7 #L102602-#L102634）。未特别说明时坐标按 Fluent 长度单位；2D 求解器只使用 x、y，z 字段仅在 3D 出现（点坐标）或在 file 文件中占位（#L102410、#L102604）。

## 键值表：四种注射类型

| 类型 | 起点布置 | 需填的坐标与点数键 | 2D/3D | 出处 |
|:---|:---|:---|:---|:---|
| **single** | 单根纤维一个起点 | Injection Point Properties 标签 Points 组：`x0`、`y0`、`z0`（z0 仅 3D 出现） | 2D/3D | #L102602-#L102604 |
| **line** | 起点位于一条直线上，等距排布 | 直线起点 `x0,y0,z0` 与终点 `x1,y1,z1`（z 仅 3D）；`Point Density Edge1` = 该线注射纤维数（例 5 → 图34.5） | 2D/3D | #L102606-#L102614 |
| **matrix** | 起点排成多行，每行与前行等距且等分（矩形或平行四边形） | 第一行起点 `x0,y0,z0`、第一行终点 `x1,y1,z1`（原文 end point of first row）、最后一行起点 `x2,y2,z2`；每行纤维数 `Point Density Edge1`；行数 `Edge2`；可用 Numbers of Fibers Computed 字段核对 | **仅 3D** | #L102616-#L102630 |
| **file** | ASCII 文件逐行给每根注射的坐标和材料物性 | 每行制表/空格分隔字段依次为：`x y z d_f m T_f Y_s` | 2D/3D | #L102386-#L102416 |

## file 类型字段与注释规则

| 字段 | 含义 | 单位/备注 | 出处 |
|:---|:---|:---|:---|
| x, y, z | 注射点 Cartesian 坐标 | z 在 2D/3D 求解器都必须写入以保持字段顺序，2D 不使用它 | #L102410 |
| d_f | 纤维直径 | — | #L102410 |
| m | 质量流率 | — | #L102410 |
| T_f | 温度 | — | #L102410 |
| Y_s | 溶剂液体质量分数 | 熔融纺丝忽略此字段（仍按行顺序占位） | #L102410 |
| 注释 | 任意位置可加注释行，注释行以分号 `;` 开头 | 字段之间以空格/制表分隔 | #L102416 |

## 未定项与注意

- 手册 §34.6.4 的文字步骤仅列出 single、line、matrix 三种类型选择（#L102556），但 §34.6.2 明列 `file` 类型；两者不矛盾：file 需通过外部文件给出逐根纤维数据（#L102410）。
- 图34.5（Line Injections）、图34.6（Matrix Injections）为结构示意，本页仅转述其几何口径（等距线、等距多行），未嵌入图片。
- matrix 起点排列为“矩形或平行四边形”，输入 x0/x1/x2 后由 Edge1/Edge2 自动生成各行起点（#L102620-#L102630）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查]]
- [[Fluent纤维传递系数-可选关联式与常数单位速查]]
- [[Fluent纤维材料-单一fluid口径与物性字段速查]]
- [[Ansys Fluent User's Guide]]
