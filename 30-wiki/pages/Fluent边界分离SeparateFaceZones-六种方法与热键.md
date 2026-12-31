---
type: concept
title: Fluent边界分离SeparateFaceZones-六种方法与热键
question: Boundary > Zone > Separate 有哪六种分离方式？热键 Ctrl+Shift+S / Ctrl+Shift+J 会按什么规则分离与标记面？
description: 依据 §7.6.10：Separate Face Zones 六法为角度、区域、面/单元形状、种子单元、以及标记面等；Ctrl+Shift+S 依当前选择自动选分离方式，Ctrl+Shift+J 进入面标记。
aliases: [Separate Face Zones, 分离边界六方法, Ctrl+Shift+S, region与angle分离]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.10
    lines: "#L23908-#L24025"
related: ["[[Fluent边界连接-重划开关与重复面处置]]", "[[Fluent网格模式FaceZones管理-改类型名称合并变换]]", "[[Fluent特征边创建-FaceZone与FaceSeed选型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界分离SeparateFaceZones-六种方法与热键

> 覆盖：《Ansys Fluent User's Guide》§7.6.10（`#L23908-#L24025`）

## 查询对象与口径

Boundary → Zone → Separate... 用于把单个 boundary face zone 拆成多个同类型 zones（`#L23908`）。

| 方法 | 判据/操作 |
|:--|:--|
| 1. Using Angle | 法向差 ≥ 指定显著角的面分到不同 zones；如立方体共用一个 wall zone 取 89°，相邻面法向差 90° 即各成一面（`#L23952`） |
| 2. Using Regions | 按连通区域分离；也会切开被另一 face zone 分隔的 zone（如 T 形交界处把 wall 分出多段）（`#L23960-#L23964`） |
| 3. Based on Face/Element Shape | 按面/单元形状分离（`#L23980`） |
| 4. Using a Seed Element | 以种子面为中心分离（`#L23984-#L24020`）：Angle 准则=Options 选 Seed、Flood Fill Options 选 Angle，填种子与角度，分离特征角变化大于角度者；Edge Loop 准则=Flood Fill Options 选 Edge Loop，仅填种子不设 Angle，按已有 edge zones 分，操作后须用 Surface Retriangulation 重建 edge threads |
| 5. Based on Marked Faces | 把已标记面放入新 zone；需先显式定义子区域（`#L24022`） |

> 源文同段称“六种方法”，但列举的粗体名称只有五类；第六类在源文未给出可核对的独立名称，本页不补造。

**热键 Ctrl+Shift+S（按当前选择决定方式，`#L23918-#L23932`）**

| 当前选择 | 分离方式 |
|:--|:--|
| 多区域 face zone | 按 region |
| 单区域 face zone | 按 angle（角度在 Separate Face Zones 对话框设） |
| 一个 face（或 edge） | 该 face zone（edge zone）按 seed |
| edge zone + face seed 选择 | face zone 按 edge zone |
| 无其他选择 | 按 marked faces |

**Ctrl+Shift+J 面标记（`#L23934-#L23946`）**：Ctrl+S 分别标记所选面；Ctrl+D 泛洪填充；Ctrl+R 加环；Ctrl+Q 按质量；Ctrl+G 按相对所选面的角度（整 zone）；Ctrl+L 标记未标记孤岛面；Ctrl+U 取消所选/全部；Ctrl+I 打开标记选项。

## 未定项与边界

- 无激活帮助文本时热键的具体分离描述不弹出；默认角度见对话框。
- 分离不改变几何，只重组 zone 归属；后续需要连接/合并时回到对应操作页。
- [[Fluent边Zone-方向合并与分离限制]]
