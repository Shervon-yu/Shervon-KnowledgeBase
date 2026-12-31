---
type: concept
title: Fluent边Zone-方向合并与分离限制
question: 边 zone 的方向如何决定重划时新面生成在哪一侧？哪些边 zones 可以合并？分离时一次能选几个？
description: 依据 §7.6.6：边界边 zone 方向按相对待重划面平均法向的右手法则决定新面生成侧，内部边两侧都生成故方向不重要；只能合并同类型边 zones，分离一次选一个。
aliases: [edge zone direction, 边zone合并, 边线程方向]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.6
    lines: "#L23632-#L23695"
related: ["[[Fluent特征边提取的固定角判据]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边Zone-方向合并与分离限制

> 覆盖：《Ansys Fluent User's Guide》§7.6.6（`#L23632-#L23695`）

## 查询对象与口径

边 zone 的方向、合并与分离规则（`#L23632-#L23695`）。

| 项目 | 规则 |
|:--|:--|
| 边界边 zone 方向 | 相对待重划 face zone 的平均法向按右手法则确定；决定新面生成在边界的哪一侧（`#L23642-#L23644`） |
| 内部边 zone 方向 | 内部边两侧都会生成新面，方向不重要（`#L23642-#L23644`） |
| 合并 | 只能合并同类型的 edge zones（`#L23650-#L23652`） |
| 分离 | 分离 edge zone 时一次只能选一个（`#L23692-#L23694`） |

## 未定项与边界

- 源文未给“边界方向”自动翻转或修正按钮的具体名称，本页不补写。
- 方向规则只影响边界边，不应外推到 interior edge zones。
- [[Fluent网格模式FaceZones管理-改类型名称合并变换]]
- [[Fluent边界分离SeparateFaceZones-六种方法与热键]]
