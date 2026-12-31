---
type: concept
title: Fluent案例检查CaseCheck-建议分类与实施分工
question: Fluent 的 Check Case / Case Check 对话框何时只弹信息框、何时打开对话框，五个标签的建议分 Automatic Implementation 与 Manual Implementation 两类时各由谁执行、放弃 Apply 的结果是什么？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.20：Check Case 无问题时仅弹信息框，有问题才打开对话框，按 Mesh、Models、Boundaries and Cell Zones、Materials、Solver 五标签给建议，分 Automatic（Apply 统一代改，不保存则退出丢失）与 Manual（按 ? 与路径自改）实施。
aliases: [Check Case, Case Check, 案例检查, Automatic Implementation, Manual Implementation, 算例检查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.20
    lines: "#L107412-#L107813"
related: ["[[FluentCaseCheck-五类最佳实践规则速查]]", "[[Fluent网格质量评价指标]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent劣质网格数值处理-默认启用与修正阶次选型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent案例检查CaseCheck-建议分类与实施分工

## 单点断言

Check Case 在算例设置**无问题**时只弹出信息对话框告知"目前无需提出建议"，**有问题**时才打开 Case Check 对话框；它在 **Mesh、Models、Boundaries and Cell Zones、Materials、Solver** 五标签下按最佳实践给出建议，并按实施方式分为 **Automatic Implementation**（勾 Apply，Fluent 代改，底部 Apply 一次应用全部启用项并打印实施结果，随后询问是否保存 case——选 No 则退出后更改全部丢失）与 **Manual Implementation**（Fluent 不能代改，用户按右侧 ? 帮助与底部给出的路径自行打开对应对话框/任务页修改）（§36.20，`#L107412-#L107468`）。

## 依据

- **入口**：Solution → Run Calculation → Check Case...（`#L107416-#L107418`）。
- **无问题**：出现信息对话框（Figure 36.59）提示无需建议；有问题则打开 Case Check 对话框（Figure 36.58）（`#L107420-#L107430`）。
- **检查范围**：mesh、models、boundary and cell zone conditions、material properties、solver 五类；只给已确立规则与推荐修改，接受与否由用户决定（`#L107414`、`#L107432`）。
- **Automatic Implementation**：每条建议左侧 Apply 复选框默认启用；不想自动实施的逐条取消；底部 Apply 一次性应用（`#L107450-#L107452`）。
- **保存提醒**：应用后询问是否保存 case；Yes 打开 Select File 以新设置保存；No 则退出 Fluent 后对 case 文件的更改丢失（`#L107454`）。
- **Manual Implementation**：只列建议；用户自行打开受影响对话框/任务页修改；右侧 ? 为帮助按钮；底部有修改路径（如 Mesh 标签 "check your mesh" 指向 General → Check）（`#L107456-#L107468`）。
- **配图**：Figure 36.58 Case Check 对话框、Figure 36.59 Information 对话框；各标签 Figure 36.60–36.64（`#L107422-#L107430`、`#L107484`、`#L107540`、`#L107602` 附近、`#L107696`、`#L107730` 附近）。

## 适用范围与边界

- Check Case 是**建议性**最佳实践检查，不是错误校验；可应用推荐或保留当前设置（`#L107414`）。
- 五个标签的逐条规则、触发条件与修改路径已单建速查页：[[FluentCaseCheck-五类最佳实践规则速查]]（P-04，§36.20.2.1–§36.20.2.5）。本页只负责分类与实施分工。
- 与网格质量的关系：Min. Orthogonal Quality < 0.01 仅为 Case Check 建议，指标定义见 [[Fluent网格质量评价指标]]，数值处理见 §36.21.5 [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]。

## 相关

- [[FluentCaseCheck-五类最佳实践规则速查]]
- [[Fluent网格质量评价指标]]
- [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]
- [[Fluent残差定义与收敛判据]]
