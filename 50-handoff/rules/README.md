# 50-handoff/rules：DSH 全局规则副本

> 这两份是作者本机 DSH 全局规则的交接副本，不是知识库写作规则（知识库规则在 `90-tool/`）。同步基线 2026-12-29。

## 文件与目标位置

| 副本 | 安装到（DSH 用户） | 作用 | 行数 / 字节 | SHA256 |
|:---|:---|:---|---:|:---|
| `dsh-AGENTS.md` | `%USERPROFILE%\.dsh\AGENTS.md` | 行为方式：输出极简、诚实、执行边界、权限、默认输出位置等（§0–§9） | 91 / 8,197 | `1FD74F748C72FE45F934420ACB6ED15051F3E325B13D02C4CA6E5297A85EAF3B` |
| `agents-AGENTS.md` | `%USERPROFILE%\.agents\AGENTS.md` | 科学技术文档规范：公式符号式+文字式成对、Markdown 版式、Word LaTeX、单位细节 | 73 / 5,333 | `E2B0C1C9C5A14FBDF7FB31FE63A5993E7A5E754E1C6815FD2D838F7F8536B2CF` |

两份全局规则同级、同时适用，DSH 启动时注入；项目级 `AGENTS.md` 等更具体指令优先。本包不提供第三份规则副本；仓库根 `AGENTS.md` 是作者本机 git 同步规则，仅作者本机使用、不入库，不随包、也不发送给接收者。

## 同步状态（2026-12-29）

- `agents-AGENTS.md` 与当前 `C:\Users\shervon\.agents\AGENTS.md` 字节一致，未做改写。
- `dsh-AGENTS.md` 取自当前 `C:\Users\shervon\.dsh\AGENTS.md`（91 行 / 8203 B），**仅**把 §0 两处作者 profile 路径 `C:\Users\shervon\.agents\AGENTS.md`、`C:\Users\shervon\.dsh\AGENTS.md` 换成 `%USERPROFILE%\...`，得到 91 行 / 8197 B；其余条款与全局一致。旧副本缺少的 §9“默认输出位置（强制）”已补入。
- 作者环境痕迹按原文保留：`dsh-AGENTS.md` §9 的默认输出目录 `D:\Agent Document\Documents`（2026-12-10 由 `D:\Documents` 迁移）与旧路径、`agents-AGENTS.md` §1.6 的 REA 项目样板都是作者本机环境；接收者按自身环境调整后再启用。本副本没有替接收者改写这些内容。
- 不含任何密钥、路径白名单或 MCP 配置；作者的 MCP（`rea`、`windows-mcp`）不随包，也不需要安装。不使用 DSH 的人可把两份文件视为系统提示词或项目规则。

## 安装

1. 先备份目标文件（若已存在）；不要直接覆盖已有规则。
2. 目标不存在：把对应副本复制到目标路径（`%USERPROFILE%\.dsh\AGENTS.md` 和/或 `%USERPROFILE%\.agents\AGENTS.md`）。
3. 目标已存在：**不要覆盖**。把副本内容追加到原文件末尾，副本的一级标题改为 `# 附：……`（如 `# 附：DSH 全局行为规则（交接包副本）`）；条款冲突时执行更严的一条。不要重复追加同一版本。
4. 新开或重启 DSH 会话使规则加载。这两份规则会作用于该用户的**所有项目**，不只本知识库；不想全局启用时，只作为项目级规则或提示词保存/使用。

非 DSH 用户的最低保留项：引用带书名 + 节号 + `#L`、不确定必须说、不编造、工程/物理计算式符号式与文字式成对写。完整条款以副本原文为准。

## 限制与注意

- 本目录只提供规则副本，不修改你的全局规则；是否安装由接收者决定，DSH 不是使用知识库的前置条件。
- `dsh-AGENTS.md` 直接安装后，§9 会把新交付文件默认指向作者路径；请按上文提示调整 §9 的本机目录，或在阅读时将其视为作者环境说明。
- 两份规则只约束行为与书写，不替代 `90-tool/rules.md`、`AGENTS.wiki.md` 等知识库专用规则。

## 副本更新（维护者）

全局规则变化后，以作者本机当前全局文件为唯一来源重新复制：`agents-AGENTS.md` 当前无需转换；`dsh-AGENTS.md` 只做上述 §0 两处 `%USERPROFILE%` 替换，其他条款（含 §9 原文）不增删。不要加入根 `AGENTS.md`、密钥或 MCP 配置。更新后同步本文件与 `../README.md` 的日期、行数、字节、SHA256，并按 `../README.md` 的校验命令确认逐字一致。
