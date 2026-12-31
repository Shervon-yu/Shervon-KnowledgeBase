---
type: concept
title: Fluent界面定制-字体颜色与布局恢复规则
question: Fluent 2024 R2 的界面颜色、字体、面板布局和样式表如何修改，哪些设置不影响仿真报告？
description: 依据 Fluent 2024 R2 用户指南 §1.2（P-04 查表页），汇总 Dark 主题、Application Font Size 的作用对象与例外、Colormap 字体控制、cxdisplay.qss 样式表，以及隐藏组件的恢复入口。
aliases: [Fluent GUI customization, Dark theme, Application Font Size, cxdisplay.qss, Component Dock, Colormap Settings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.2
    lines: "#L31289-#L31324"
related: ["[[Fluent偏好设置-作用范围与存储位置]]", "[[Fluent图形界面-主要组件与操作入口速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent界面定制-字体颜色与布局恢复规则

> 覆盖：《Ansys Fluent User's Guide》§1.2（#L31289-#L31324）。页型：P-04 查表页。

## 查询对象与口径

查询键为界面外观与布局的定制项，值为入口、作用范围、例外与恢复方式；口径为 Fluent 2024 R2 §1.2。

## 键值表

| 键 | 取值/行为与限制 | 出处 |
|:---|:---|:---|
| 颜色主题 | Preferences → Appearance → Color Theme 下拉选 Dark，可切换深色主题；文字颜色、背景色、字号与字体等可全局经 Preferences 调整 | `#L31291` |
| 面板移动与缩放 | 可拖动 console、task page、toolbars 并放到新位置；拖边缘可放大/缩小；可将图形窗口等叠成 tabs；求解计算期间亦可调整大小 | `#L31297` |
| 隐藏/折叠组件 | 点组件右上角折叠图标可隐藏或折叠 Outline View、Task Pages、Console；Console 可经 arrange workspace 下拉的 `Console>In Message Window` 停靠为 Messages 对话框中的 tab | `#L31297-#L31301` |
| 恢复隐藏组件 | 从窗口左侧 Component Dock 选回；或点窗口右上角预设布局入口；或在 Outline View/Console 顶部右键恢复 | `#L31303-#L31305` |
| Application Font Size | Preferences → Appearance 中设置；影响 ribbon、对话框、console、outline view tree、task pages 的标签与文本字号；**不影响 Simulation Reports 外观** | `#L31313` |
| Colormap 字体 | Preferences → Graphics → Colormap Settings：Text Behavior 选固定大小或随 colormap 垂直尺寸自动缩放；后者对应 Automatic Font Size（比例），前者对应 Fixed Font Size（精确字号） | `#L31315-#L31319` |
| Qt 样式表 | GUI 基于 Qt；可将名为 `cxdisplay.qss` 的 Qt stylesheet 放到用户 home directory 修改图形属性 | `#L31321` |

## 未定项

原文未列出 `cxdisplay.qss` 的属性键清单；具体可写属性须查 Qt stylesheet 文档并按原书入口验证。

## 相关

- [[Fluent偏好设置-作用范围与存储位置]]：Preferences 各项的全局/会话本地作用范围与存储位置。
- [[Fluent图形界面-主要组件与操作入口速查]]：被定制组件的位置、入口与行为。
- [[Ansys Fluent User's Guide]]：§1.2 原文。
