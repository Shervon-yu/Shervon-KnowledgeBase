---
type: concept
title: Fluent数值输入-小数点必须用句点
question: Fluent 数值输入框接受什么小数点分隔符，欧洲逗号 locale 下输入会怎样，Workbench 是否转换？
description: 依据用户指南 §4.1.2.2 的单点断言：Fluent 只接受句点作小数点；欧洲逗号 locale 下数值输入框可能接受逗号但忽略逗号后的全部内容；Workbench 接受逗号并在传给 Fluent 时转换为句点。
aliases: [Fluent decimal separator, comma locale, 小数点格式, 逗号输入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.1.2.2
    lines: "#L8771-#L8773"
related: ["[[Fluent单精度与双精度求解器的选择]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent首选项-全局设置与会话本地覆盖规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent数值输入-小数点必须用句点

## 单点结论

Fluent 数值输入框只接受**句点**作小数点；在欧洲逗号 locale 下，输入框可能接受逗号输入但会**忽略逗号后的全部内容**。

## 依据

- 小数点分隔符只接受句点。
- 欧洲逗号 locale 下数值输入框可能接受逗号但忽略逗号后全部内容。
- Workbench 接受逗号并在传给 Fluent 时转换为句点；Fluent 自身不转换。

## 后果与检查

- 在逗号 locale 的 Fluent 面板输入 `1,5` 可能被读成 `1`，造成数量级或物性值错误；应输入 `1.5`。
- 通过 Workbench 传入数值时逗号会被转换，但不要据此假设 Fluent 面板也支持逗号。

## 相关

- [[Fluent单精度与双精度求解器的选择]]：精度设置与启动选项。
- [[Fluent启动命令行关键选项与默认值]]：启动语义与默认值。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
