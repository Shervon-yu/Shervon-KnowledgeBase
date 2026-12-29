# 50-handoff/installer：Obsidian 安装器

本目录只在本机交接时附带 Obsidian 安装器；exe 不入库。本次审计只核对现有文件，未运行安装器。

## 安装包信息（2026-12-29 本机核对）

| 项 | 值 |
|:---|:---|
| 文件 | `Obsidian-1.15.1.exe` |
| 平台 | Windows x64（作者原交付说明；本次未执行验证） |
| 大小 | 339,406,872 字节（约 324 MiB） |
| SHA256 | `218C7D30ACC065355CE94719DD996D5E2A2347CDE3811EA5DC29380583F02B58` |
| 来源 | 官方下载页 <https://obsidian.md/download> |
| Git 状态 | 未跟踪；被 `50-handoff/.gitignore` 的 `installer/*.exe` 排除，不入库 |

- 为什么不在 GitHub：单个 exe 339 MB，超过 GitHub 单文件 100 MB 限制；因此 `50-handoff/.gitignore` 排除本目录的 `*.exe`、`*.msi`。
- 作者本机：可直接使用 `50-handoff\installer\Obsidian-1.15.1.exe`。
- 接收者从 GitHub 下载仓库时，本目录只有本说明，需要从官网下载 Obsidian **≥1.5** 的 Windows 版（基线本机为 1.15.1）。Obsidian 是可选工具，只用于图形化阅读 wiki；不装也能用 Markdown、`kb-search.ps1`（BM25）和 `20-md`。

## 安装步骤（作者原说明；本次审计未实测）

1. 双击 exe，按默认选项安装（作者原说明为当前用户级安装，不需要管理员权限）。
2. 首次启动选 `Open folder as vault`（打开文件夹作为仓库），指向 `D:\Shervon_KnowledgeBase`；不要把单个子目录建成新库。
3. 其余阅读配置与建议排除的大目录见根 `AGENT-SETUP.md` §6。仓库不带 `.obsidian` 配置，无需社区插件；不要开启 Sync/Publish 上传。

## 校验

```powershell
$exe = "D:\Shervon_KnowledgeBase\50-handoff\installer\Obsidian-1.15.1.exe"
(Get-Item $exe).Length
(Get-FileHash $exe -Algorithm SHA256).Hash
```

预期：长度 `339406872`，SHA256 `218C7D30ACC065355CE94719DD996D5E2A2347CDE3811EA5DC29380583F02B58`（2026-11-20 15:48:56 +08:00 的本机文件）。若从官网重新下载的是其他版本，文件名、大小、哈希会不同，以官网来源与版本为准，不要拿此哈希强行匹配新版。
