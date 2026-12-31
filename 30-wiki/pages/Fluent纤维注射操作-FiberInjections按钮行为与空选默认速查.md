---
type: concept
title: Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查
question: Fluent Fiber Injections 对话框各按钮分别做什么，Initialize、Compute、Print、Write Data 等在未选中注射时会怎样？
description: §34.6.3：Create 新建、Set 修改、Copy 复制、Delete 删除；Initialize 置起点边界值、Compute 解纤维方程、Print 输出纤维解文件、Read Data 读注射数据（同名询问覆盖）、Write Data 写注射数据（可二进制）、List 列起点与收卷点信息。未选注射时 Initialize/Compute/Print/Write/List 作用于全部。
aliases: [Fiber Injections对话框, Initialize纤维注射, Print Fiber Injections, Write Binary Data纤维]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.6.3 Working with Fiber Injections
  lines: "#L102420-#L102542"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维网格-四种GridType参数与加密方向速查]]", "[[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维注射操作-FiberInjections按钮行为与空选默认速查

## 查询对象与口径

**Fiber Injections** 对话框（启用纤维模型后由 Setup → Models → **Fiber-Injections Edit...** 打开）管理纤维注射定义及其纤维解数据（§34.6.3 #L102426-#L102428）。各按钮作用与“未选注射时的默认范围”如下（#L102430-#L102542）。

## 键值表：按钮行为与空选默认

| 按钮 | 行为 | 多选/空选默认 | 出处 |
|:---|:---|:---|:---|
| **Create** | 新建一个注射并自动打开 Set Fiber Injection Properties | — | #L102432 |
| **Set...** | 修改所选注射的属性 | 针对所选 | #L102436 |
| **Copy** | 复制所选注射属性到一个新注射 | — | #L102440 |
| **Delete** | 删除所选注射 | — | #L102448 |
| **Initialize** | 把所选注射的全部纤维解变量设为起点边界条件值 | 可多选；**不选则初始化全部注射** | #L102452-#L102458 |
| **Compute** | 求解所选注射的纤维方程，迭代次数由对话框指定 | 可多选；**不选则计算全部** | #L102462-#L102468 |
| **Print** | 将所选注射的纤维解变量写文件：文件名为“注射名+纤维号”自动生成，每根纤维单独一个文件 | 可多选；**不选则打印全部** | #L102472-#L102478 |
| **Read Data** | 读取文件中的注射数据（物性与解变量）；文件内所有注射名与已定义注射名比较，若已存在则询问是否覆盖 | — | #L102484 |
| **Write Data** | 将所选注射数据写到单独文件（模型中数值/设置存于 case，而纤维与注射数据必须另存文件） | 可多选；**不选则写全部** | #L102488-#L102494 |
| **Write Binary Data** | 同 Write Data，但写成二进制文件 | 可多选；**不选则写全部** | #L102498-#L102504 |
| **List** | 在控制台列出所选注射的起点边界条件 | 可多选；**不选则列出全部** | #L102508-#L102542 |

## List 输出字段

控制台每行先给 `NO 文件号`，随后依次为（#L102512-#L102542）：

| 字段 | 含义 | 单位/备注 | 出处 |
|:---|:---|:---|:---|
| X、Y、Z | 起点坐标 | SI | #L102520-#L102528 |
| U | 纤维速度 | SI | #L102530 |
| T | 纤维温度 | SI | #L102532 |
| SOLVENT | 溶剂质量分数 | dry spinning 相关 | #L102534 |
| DIAM | 纤维直径 | SI | #L102536 |
| MFLOW | 质量流率 | SI | #L102538 |
| FIBERS | 该组代表的纤维数 | 与 Number of Fibers in Group 对应 | #L102540 |
| CELLS | 该纤维的网格单元数 | — | #L102540 |
| IN DOMAIN? | 起点在计算域内/外 | — | #L102542 |
| 收卷点 X/Y/Z 与 BOUNDARY CONDITION | 收卷点及边界条件类型：`VELOCITY`=给定收卷速度；`FORCE`=给定纤维力 | 另列于 List 末尾 | #L102542 |

## 注意

- 只有 Initialize/Compute/Print/Write Data/Write Binary Data/List 等作用于已定义纤维的按钮有“空选=全部”的默认；Create/Copy/Read Data 不按空选默认处理（#L102432-#L102542）。
- `Print` 与 `Write Data` 不同：Print 写的是纤维解变量文件（每根一个），Write Data 写所选注射的完整数据供后续读回（#L102472-#L102494）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维网格-四种GridType参数与加密方向速查]]
- [[Fluent纤维注射类型-单根线矩阵file与起点坐标字段速查]]
- [[Ansys Fluent User's Guide]]
