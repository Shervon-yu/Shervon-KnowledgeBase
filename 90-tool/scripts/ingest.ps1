#requires -Version 5.1
<#
  ingest.ps1  —  知识库入库主脚本 v2.1（规则见 ..\rules.md）

  输入约定：00-inbox 下每个【子文件夹】= 一本书 / 一份资料的入库单元。
            一次可放任意多本（书目数量不设上限）；每个文件夹名建议 书名_作者_版次_年份，
            把这本书的 PDF / 图片 / docx 全丢进去，然后执行本脚本。

  用法：
    powershell -NoProfile -ExecutionPolicy Bypass -File ingest.ps1 -Topic 压力容器 -Book "某书_作者_第1版_2024"
    powershell -NoProfile -ExecutionPolicy Bypass -File ingest.ps1 -Topic 压力容器 -Book "某书_作者_第1版_2024","另一书_作者_第1版_2023"
    powershell -NoProfile -ExecutionPolicy Bypass -File ingest.ps1 -Topic 压力容器 -Preview -Book "某书_作者_第1版_2024"
    powershell -NoProfile -ExecutionPolicy Bypass -File ingest.ps1 -Topic 压力容器   # 仅当 inbox 内全部待入库书同主题

  v3.0（主题分组）：-Topic <主题> 必填（只要 20-md 下已有主题目录）。新书落到
        10-source\<主题>\<入库夹>\、20-md\<主题>\<入库夹>.md、20-md\<主题>\<入库夹>---图片\；
        缺失/无效主题直接报错并列出可用主题，绝不静默平铺。旧参数名 -Layer 保留为 -Topic 的别名。
        仅当库中尚无任何主题目录（双侧同名）时才兼容旧的扁平放置。
  v3.2（多书批量）：-Book 可指定一个或多个入库夹（逗号分隔或多值），按主题分组顺序处理；
        不传 -Book 则顺序处理 00-inbox 全部非 _ 开头文件夹（数量不设上限）。
#>
[CmdletBinding()]
param(
    [switch]$Preview,
    [ValidateSet('flash','standard','basic','advanced')]
    [string]$Tier = 'standard',
    [Alias('Layer')]
    [string]$Topic = '',
    [string[]]$Book = @()
)

$ErrorActionPreference = 'Stop'

# ---------- 路径 ----------
$ToolDir  = Split-Path -Parent $PSScriptRoot
$Root     = Split-Path -Parent $ToolDir
$Inbox    = Join-Path $Root '00-inbox'
$LockFile = Join-Path $Root '40-scratch\.ingest.lock'
$SrcRoot  = Join-Path $Root '10-source'
$MdRoot   = Join-Path $Root '20-md'
$Idx      = Join-Path $Root '30-wiki'
$Quar     = Join-Path $MdRoot '_quarantine'
$NewRoot  = Join-Path $Root '40-scratch'
$Manifest = Join-Path $Idx 'manifest.csv'
$Issues   = Join-Path $Idx 'issues.log'
$Pending  = Join-Path $Idx 'pending.json'

# ---------- 主题校验：已有主题目录时必须显式 -Topic ----------
function Get-AvailableTopics {
    # 可用主题 = 20-md 与 10-source 下同时存在、且不是入库夹的顶层目录
    $names = @()
    if (-not (Test-Path -LiteralPath $MdRoot)) { return @() }
    foreach ($d in Get-ChildItem -LiteralPath $MdRoot -Directory -ErrorAction SilentlyContinue) {
        if ($d.Name -like '_*') { continue }
        if (Test-Path -LiteralPath (Join-Path $d.FullName ($d.Name + '.md'))) { continue }
        if (-not (Test-Path -LiteralPath (Join-Path $SrcRoot $d.Name) -PathType Container)) { continue }
        $names += $d.Name
    }
    return @($names | Sort-Object)
}

$script:TopicName = ''
$availTopics = @(Get-AvailableTopics)
$topicArg = if ($null -eq $Topic) { '' } else { $Topic.Trim() }
if ($availTopics.Count -gt 0) {
    if ($topicArg -eq '') {
        Write-Host "错误：未指定主题。当前书库已按主题分组，入库必须加 -Topic <主题>，不会静默放到 20-md 根。" -ForegroundColor Red
        Write-Host ("可用主题：" + ($availTopics -join '、')) -ForegroundColor Yellow
        exit 2
    }
    $hit = @($availTopics | Where-Object { $_ -ieq $topicArg })
    if ($hit.Count -eq 0) {
        Write-Host "错误：无效主题「$Topic」。入库只接受已存在的主题目录（20-md 与 10-source 同名且都存在），不会自动新建分组。" -ForegroundColor Red
        Write-Host ("可用主题：" + ($availTopics -join '、')) -ForegroundColor Yellow
        exit 2
    }
    $script:TopicName = $hit[0]
    $Topic = $hit[0]
} elseif ($topicArg -ne '') {
    Write-Host "错误：无效主题「$Topic」。当前 20-md/10-source 下没有双侧同名的已建主题目录，无可用主题。" -ForegroundColor Red
    Write-Host "可用主题：（无）" -ForegroundColor Yellow
    exit 2
}

if (-not $Preview) {
    if (Test-Path -LiteralPath $LockFile) {
        Write-Host "已有入库任务在跑（$LockFile），本次退出。" -ForegroundColor Red
        exit 1
    }
    New-Item -ItemType File -Path $LockFile -Force | Out-Null
}

foreach ($d in @($Inbox, $SrcRoot, $MdRoot, $Idx, $Quar, $NewRoot)) {
    if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Force -Path $d | Out-Null }
}

$verFile = Join-Path $ToolDir 'VERSION'
$RulesVer = if (Test-Path -LiteralPath $verFile) { (Get-Content -LiteralPath $verFile -Raw).Trim() } else { '?' }
$modeText = if ($Preview) { '预览模式（不会改动任何文件）' } else { '执行模式' }
Write-Host "规则版本 v$RulesVer  |  解析档位 $Tier  |  $modeText" -ForegroundColor Cyan

# ---------- 入库夹扫描（递归主题目录） ----------
function Get-IngestFolders {
    # 入库夹 = 直接含 <同名>.md 的文件夹
    $res = New-Object System.Collections.ArrayList
    if (-not (Test-Path -LiteralPath $MdRoot)) { return @() }
    foreach ($d in Get-ChildItem -LiteralPath $MdRoot -Directory -Recurse -ErrorAction SilentlyContinue) {
        if ($d.Name -eq '_quarantine') { continue }
        if (Test-Path -LiteralPath (Join-Path $d.FullName ($d.Name + '.md'))) { [void]$res.Add($d) }
    }
    return @($res)
}

# ---------- 小工具 ----------
function Clean-Part([string]$s) {
    if ([string]::IsNullOrWhiteSpace($s)) { return 'NA' }
    $s = $s.Trim()
    if ($s -eq 'NA') { return 'NA' }
    $s = $s -replace '[\\/:*?"<>|\r\n\t]', '-'
    $s = $s -replace '\s+', '-'
    $s = $s.Trim('-', '.')
    if ([string]::IsNullOrWhiteSpace($s)) { return 'NA' }
    return $s
}

# 文件名清理：保留中文与图号，去掉 Windows 非法字符与多余空白
function Clean-FileName([string]$s) {
    if ([string]::IsNullOrWhiteSpace($s)) { return '未命名' }
    $s = $s -replace '\s*[（(]\s*([a-zA-Z0-9]{1,2})\s*[)）]\s*$', '_$1'
    $s = $s -replace '[（）()]', ' '
    $s = $s -replace '[*?:"<>|\\/\r\n\t]', ' '
    $s = $s -replace '\s+', ' '
    $s = $s.Trim(' ', '.', '-')
    if ($s.Length -gt 60) { $s = $s.Substring(0, 60).Trim() }
    if ([string]::IsNullOrWhiteSpace($s)) { return '未命名' }
    return $s
}

function Esc-Yaml([string]$v) {
    if ($null -eq $v) { return '' }
    return (($v -replace '\\', '\\') -replace '"', '\"')
}

function Get-Hash([string]$p) { return (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLower() }

function Get-HashFromString([string]$s) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        $bytes = [Text.Encoding]::UTF8.GetBytes($s)
        $h = $sha.ComputeHash($bytes)
        return (($h | ForEach-Object { $_.ToString('x2') }) -join '')
    } finally { $sha.Dispose() }
}

function Add-Issue([string]$msg) {
    Write-Host "  ! $msg" -ForegroundColor Yellow
    if (-not $Preview) {
        $line = "[{0}] {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $msg
        Add-Content -LiteralPath $Issues -Value $line -Encoding UTF8
    }
}

function Get-FreePath([string]$dir, [string]$base, [string]$ext) {
    $p = Join-Path $dir ($base + $ext)
    if (-not (Test-Path -LiteralPath $p)) { return $p }
    for ($i = 2; $i -le 99; $i++) {
        $p = Join-Path $dir ("{0}_{1}{2}" -f $base, $i, $ext)
        if (-not (Test-Path -LiteralPath $p)) { return $p }
    }
    throw "同名冲突过多：$base"
}

function Count-Stat([hashtable]$s, [string]$key) { $s[$key] = 1 + [int]$s[$key] }

# ---------- 解析 ----------
function Find-Mineru {
    foreach ($n in @('mineru-kit', 'mineru')) {
        $c = Get-Command $n -ErrorAction SilentlyContinue
        if ($c) { return $c }
    }
    $cands = @(
        'C:\Users\shervon\.local\mineru\Scripts\mineru-kit.exe',
        (Join-Path $env:USERPROFILE '.local\mineru\Scripts\mineru-kit.exe')
    )
    foreach ($p in $cands) {
        if (Test-Path -LiteralPath $p) { return [pscustomobject]@{ Source = $p } }
    }
    return $null
}

function Invoke-Mineru([string]$filePath, [string]$tier) {
    $exe = Find-Mineru
    if (-not $exe) { return [pscustomobject]@{ Ok = $false; Error = '未找到 mineru-kit / mineru，MinerU 未安装'; Text = ''; WorkDir = '' } }
    $tmp = Join-Path $env:TEMP ('kb-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    $err = ''
    $errOut = ''
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $out = & $exe.Source parse $filePath -o $tmp --tier $tier --format zip 2>&1
        if ($LASTEXITCODE -ne 0) { $errOut = (($out | Out-String).Trim()) }
    } catch { $errOut = $_.Exception.Message }
    finally { $ErrorActionPreference = $prevEap }
    $text = ''
    $zip = Get-ChildItem -LiteralPath $tmp -Recurse -File -Filter *.zip -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($zip) {
        $x = Join-Path $tmp 'x'
        try {
            Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction SilentlyContinue
            [IO.Compression.ZipFile]::ExtractToDirectory($zip.FullName, $x)
        } catch { $err = '解压 MinerU 结果失败：' + $_.Exception.Message }
        if (-not $err) {
            $md = Join-Path $x 'markdown.md'
            if (Test-Path -LiteralPath $md) {
                $text = [IO.File]::ReadAllText($md, [Text.Encoding]::UTF8)
                return [pscustomobject]@{ Ok = $true; Error = ''; Text = $text; WorkDir = $tmp; Zip = $zip.FullName }
            }
            $err = '解析未产出 markdown.md'
        }
    } elseif ($errOut) { $err = $errOut } else { $err = '解析未产出 zip' }
    Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    if ($err.Length -gt 400) { $err = $err.Substring(0, 400) }
    return [pscustomobject]@{ Ok = $false; Error = $err; Text = ''; WorkDir = ''; Zip = '' }
}

function Get-ZipEntryText([string]$zipPath, [string]$entryName) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction SilentlyContinue
    $zip = [IO.Compression.ZipFile]::OpenRead($zipPath)
    try {
        $norm = $entryName -replace '\\', '/'
        $e = @($zip.Entries | Where-Object { ($_.FullName -replace '\\', '/') -eq $norm })
        if ($e.Count -eq 0) { return $null }
        $sr = New-Object IO.StreamReader($e[0].Open(), [Text.Encoding]::UTF8)
        try { return $sr.ReadToEnd() } finally { $sr.Dispose() }
    } finally { $zip.Dispose() }
}

function Convert-OfficeToText([string]$inPath) {
    $ext = [IO.Path]::GetExtension($inPath).ToLower()
    try {
        if ($ext -eq '.docx' -or $ext -eq '.docm') {
            $xml = Get-ZipEntryText $inPath 'word/document.xml'
            if (-not $xml) { return $null }
            $xml = $xml -replace '</w:p>', "`r`n"
            $xml = $xml -replace '<w:tab[^>]*/>', "`t"
            $xml = $xml -replace '<w:br[^>]*/>', "`r`n"
            $txt = [regex]::Replace($xml, '<[^>]+>', '')
            $txt = [Net.WebUtility]::HtmlDecode($txt)
            $txt = $txt -replace '(\r?\n){3,}', "`r`n`r`n"
            return $txt.Trim()
        }
        if ($ext -eq '.pptx' -or $ext -eq '.pptm') {
            Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction SilentlyContinue
            $zip = [IO.Compression.ZipFile]::OpenRead($inPath)
            $sb = New-Object System.Text.StringBuilder
            try {
                $entries = @($zip.Entries | Where-Object { ($_.FullName -replace '\\', '/') -match '^ppt/slides/slide[0-9]+\.xml$' })
                $entries = @($entries | Sort-Object { [int]([regex]::Match($_.FullName, 'slide([0-9]+)\.xml').Groups[1].Value) })
                $n = 0
                foreach ($e in $entries) {
                    $n = $n + 1
                    $sr = New-Object IO.StreamReader($e.Open(), [Text.Encoding]::UTF8)
                    $xml = $sr.ReadToEnd()
                    $sr.Dispose()
                    [void]$sb.AppendLine("## 第 $n 页")
                    foreach ($m in [regex]::Matches($xml, '<a:t>(.*?)</a:t>', 'Singleline')) {
                        [void]$sb.AppendLine([Net.WebUtility]::HtmlDecode($m.Groups[1].Value))
                    }
                    [void]$sb.AppendLine('')
                }
            } finally { $zip.Dispose() }
            return $sb.ToString().Trim()
        }
        if ($ext -eq '.xlsx' -or $ext -eq '.xlsm') {
            $xml = Get-ZipEntryText $inPath 'xl/sharedStrings.xml'
            if (-not $xml) { return $null }
            $sb = New-Object System.Text.StringBuilder
            foreach ($m in [regex]::Matches($xml, '<t[^>]*>(.*?)</t>', 'Singleline')) {
                [void]$sb.AppendLine([Net.WebUtility]::HtmlDecode($m.Groups[1].Value))
            }
            return $sb.ToString().Trim()
        }
    } catch { return $null }
    return $null
}

function Get-Quality([string]$text) {
    $len = ($text -replace '\s', '').Length
    $fffd = ([regex]::Matches($text, [string][char]0xFFFD)).Count
    $ratio = if ($text.Length -gt 0) { $fffd / [double]$text.Length } else { 1.0 }
    if ($len -lt 200) { return [pscustomobject]@{ Q = 'quarantine'; Reason = "有效字符数 $len < 200，疑似未解析出来" } }
    if ($ratio -gt 0.02) { return [pscustomobject]@{ Q = 'quarantine'; Reason = ("替换字符占 {0:P1} > 2%" -f $ratio) } }
    if ($len -lt 2000) { return [pscustomobject]@{ Q = 'warn'; Reason = "文本偏少（$len 字），请核对是否完整" } }
    return [pscustomobject]@{ Q = 'ok'; Reason = '' }
}

function Get-KindName([string]$hay) {
    if ($hay -match '\.html?$|网页|抓取') { return 'web' }
    if ($hay -match '标准|规范|GB|JB|ISO|DIN|ASTM|NB|HG') { return 'standard' }
    if ($hay -match '论文|paper|DOI|学位|期刊') { return 'paper' }
    if ($hay -match '项目|计算书|图纸|报价|方案') { return 'project' }
    return 'book'
}

# ---------- 图示处理 ----------
# 在图片所在行前后 3 行内找 "图3.1 说明" / "图3-1 说明" 作文件名；找不到用 未命名图N
function Get-FigureCaption([string[]]$lines, [int]$imgLine) {
    $lo = [Math]::Max(0, $imgLine - 3)
    $hi = [Math]::Min($lines.Count - 1, $imgLine + 3)
    for ($i = $lo; $i -le $hi; $i++) {
        if ($i -eq $imgLine) { continue }
        $m = [regex]::Match($lines[$i], '图\s*\d+[\-\.．]\d+[^\r\n]{0,40}')
        if ($m.Success) { return $m.Value.Trim() }
    }
    $m2 = [regex]::Match($lines[$imgLine], '图\s*\d+[\-\.．]\d+[^\r\n]{0,40}')
    if ($m2.Success) { return $m2.Value.Trim() }
    return $null
}

# 把 md 里的图片复制到 destDir，按图号+说明重命名，并改写链接为相对名
function Import-Figures([string]$mdText, [string]$workDir, [string]$destDir) {
    $pattern = '!\[([^\]]*)\]\(([^)]+)\)'
    $ms = [regex]::Matches($mdText, $pattern)
    if ($ms.Count -eq 0) { return $mdText }
    $lines = $mdText -split "`r?`n"
    $figNo = 0
    $imgDir = $destDir
    if (-not $Preview) { New-Item -ItemType Directory -Force -Path $imgDir | Out-Null }
    foreach ($m in $ms) {
        $raw = $m.Groups[2].Value
        $cand = $null
        $p1 = Join-Path $workDir ($raw -replace '/', '\')
        if (Test-Path -LiteralPath $p1) { $cand = $p1 }
        if (-not $cand) {
            $leaf = Split-Path $raw -Leaf
            $found = Get-ChildItem -LiteralPath $workDir -Recurse -File -ErrorAction SilentlyContinue |
                     Where-Object { $_.Name -eq $leaf } | Select-Object -First 1
            if ($found) { $cand = $found.FullName }
        }
        if (-not $cand) { continue }
        $figNo = $figNo + 1
        $imgLine = 0
        for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i].Contains($m.Value)) { $imgLine = $i; break } }
        $cap = Get-FigureCaption $lines $imgLine
        if (-not $cap) { $cap = "未命名图$figNo" }
        $ext = [IO.Path]::GetExtension($cand)
        $base = Clean-FileName $cap
        $dest = Get-FreePath $imgDir $base $ext
        if (-not $Preview) { Copy-Item -LiteralPath $cand -Destination $dest }
        $newLink = "![$($m.Groups[1].Value)](" + $script:LinkPrefix + (Split-Path $dest -Leaf) + ")"
        $mdText = $mdText.Replace($m.Value, $newLink)
    }
    return $mdText
}

# ---------- 图示（按 middle_json 的图块 + 图题命名）----------
function Get-FigureList([string]$baseDir) {
    $list = New-Object System.Collections.ArrayList
    $mj = Join-Path $baseDir 'middle_json.json'
    if (-not (Test-Path -LiteralPath $mj)) { return $list }
    try { $doc = Get-Content -LiteralPath $mj -Raw -Encoding UTF8 | ConvertFrom-Json } catch { return $list }
    foreach ($pg in @($doc.pages)) {
        foreach ($blk in @($pg.blocks)) {
            if ($blk.type -ne 'image') { continue }
            $imgPath = $null
            $caps = New-Object System.Collections.ArrayList
            foreach ($ch in @($blk.content)) {
                if ($ch.type -eq 'image_body' -and $ch.image_path) { $imgPath = [string]$ch.image_path }
                if ($ch.type -eq 'image_caption') {
                    foreach ($t in @($ch.content)) {
                        if ($t.content) { [void]$caps.Add(([string]$t.content).Trim()) }
                    }
                }
            }
            if ($imgPath) {
                [void]$list.Add([pscustomobject]@{ Path = ($imgPath -replace '/', '\'); Caption = (($caps -join ' ').Trim()) })
            }
        }
    }
    return $list
}

# 文件名 = "图1.1 问题描述"
function Format-FigureName([string]$caption, [int]$index, [string]$ext) {
    $name = [string]$caption
    if ([string]::IsNullOrWhiteSpace($name)) { return ("未命名图{0}{1}" -f $index, $ext) }
    $name = [regex]::Replace($name, '图\s*(\d+)\s*[\-\.．]\s*(\d+)', '图$1.$2')
    $name = $name -replace '\s*[:：]\s*', ' '
    $name = Clean-FileName $name
    if ([string]::IsNullOrWhiteSpace($name)) { return ("未命名图{0}{1}" -f $index, $ext) }
    if ($name.Length -gt 60) { $name = $name.Substring(0, 60).Trim() }
    return ($name + $ext)
}

$script:FigHash = @{}
function Import-FiguresFromJson([string]$mdText, [string]$workDir, [string]$destDir) {
    $base = Join-Path $workDir 'x'
    $figs = Get-FigureList $base
    if ($figs.Count -eq 0) { return (Import-Figures $mdText $workDir $destDir) }
    $imgDir = $destDir
    if (-not $Preview) { New-Item -ItemType Directory -Force -Path $imgDir | Out-Null }
    $i = 0
    foreach ($fg in $figs) {
        $i = $i + 1
        $src = Join-Path $base $fg.Path
        if (-not (Test-Path -LiteralPath $src)) { continue }
        $ext = [IO.Path]::GetExtension($src).ToLower()
        $fh = Get-Hash $src
        if ($script:FigHash.ContainsKey($fh)) {
            # 同字节重复图：不复制，引用直接指向已有文件
            $final = $script:FigHash[$fh]
            $rel0 = $fg.Path -replace '\\', '/'
            $mdText = $mdText.Replace('(' + $rel0 + ')', '(' + $script:LinkPrefix + $final + ')')
            $mdText = $mdText.Replace('(' + [IO.Path]::GetFileName($rel0) + ')', '(' + $script:LinkPrefix + $final + ')')
            continue
        }
        $name = Format-FigureName $fg.Caption $i $ext
        $dest = Get-FreePath $imgDir ([IO.Path]::GetFileNameWithoutExtension($name)) $ext
        $final = Split-Path $dest -Leaf
        if (-not $Preview) { Copy-Item -LiteralPath $src -Destination $dest }
        $script:FigHash[$fh] = $final
        $rel = $fg.Path -replace '\\', '/'
        $mdText = $mdText.Replace('(' + $rel + ')', '(' + $script:LinkPrefix + $final + ')')
        $mdText = $mdText.Replace('(' + [IO.Path]::GetFileName($rel) + ')', '(' + $script:LinkPrefix + $final + ')')
    }
    return $mdText
}

# ---------- 判重 ----------
$hashSeen = @{}
if (Test-Path -LiteralPath $Manifest) {
    try {
        Import-Csv -LiteralPath $Manifest -Encoding UTF8 | ForEach-Object {
            if ($_.sha256) { $hashSeen[$_.sha256.ToLower()] = $_.id }
        }
    } catch { Write-Host "清单读取失败，按空清单处理: $($_.Exception.Message)" -ForegroundColor Yellow }
}

# ---------- 主循环：一个子文件夹 = 一本书 ----------
$books = @(Get-ChildItem -LiteralPath $Inbox -Directory -ErrorAction SilentlyContinue |
           Where-Object { $_.Name -notlike '.*' -and $_.Name -notlike '_*' -and $_.Name -ne '_quarantine' })
$loose = @(Get-ChildItem -LiteralPath $Inbox -File -ErrorAction SilentlyContinue |
           Where-Object { $_.Name -notlike '.*' -and $_.Name -notlike '~$*' })

foreach ($lf in $loose) {
    Add-Issue ("散文件「{0}」未处理：一本教材请新建一个文件夹，把该书所有文件放进去" -f $lf.Name)
}

function Clear-IngestLock {
    if (-not $Preview -and (Test-Path -LiteralPath $LockFile)) {
        Remove-Item -LiteralPath $LockFile -Force -ErrorAction SilentlyContinue
    }
}

# -Book 过滤：支持逗号分隔的多个入库夹名；不指定则处理全部非 _ 文件夹（书目数量不设上限）
$bookNames = New-Object System.Collections.ArrayList
foreach ($bItem in @($Book)) {
    if ($null -eq $bItem) { continue }
    foreach ($part in ([string]$bItem -split ',')) {
        $bookPart = $part.Trim()
        if ($bookPart -ne '') { [void]$bookNames.Add($bookPart) }
    }
}
$bookNames = @($bookNames | Select-Object -Unique)

if ($bookNames.Count -gt 0) {
    $missingBooks = @($bookNames | Where-Object {
        $want = $_
        -not ($books | Where-Object { $_.Name -ieq $want })
    })
    if ($missingBooks.Count -gt 0) {
        Write-Host ("错误：-Book 指定的入库夹不存在于 00-inbox：" + ($missingBooks -join '、')) -ForegroundColor Red
        $presentBooks = @($books | ForEach-Object { $_.Name })
        $presentText = if ($presentBooks.Count -gt 0) { $presentBooks -join '、' } else { '（无）' }
        Write-Host ("当前待处理入库夹：" + $presentText) -ForegroundColor Yellow
        Clear-IngestLock
        exit 2
    }
    $books = @($books | Where-Object {
        $have = $_.Name
        @($bookNames | Where-Object { $_ -ieq $have }).Count -gt 0
    })
    Write-Host ("-Book 限定：" + ($bookNames -join '、')) -ForegroundColor Cyan
}

Write-Host "`n00-inbox 中待处理：$($books.Count) 个文件夹`n" -ForegroundColor Cyan
if ($books.Count -eq 0) { Write-Host "没有待处理文件夹。" -ForegroundColor Green; Clear-IngestLock; return }

$stat = @{ ok = 0; quarantine = 0; duplicate = 0; pending = 0; failed = 0 }
$pendList = New-Object System.Collections.ArrayList
$plan = New-Object System.Collections.ArrayList

foreach ($book in $books) {
    $bookName = $book.Name
    $script:Stashed = $null
    Write-Host ("→ {0}" -f $bookName) -ForegroundColor White

    $files = @(Get-ChildItem -LiteralPath $book.FullName -Recurse -File -ErrorAction SilentlyContinue |
               Where-Object { $_.Name -notlike '.*' -and $_.Name -notlike '~$*' } |
               Sort-Object Name)
    if ($files.Count -eq 0) { Add-Issue "$bookName ：文件夹是空的"; continue }

    # 书级指纹 = 各文件 hash 拼接后的 hash
    $hashes = @($files | ForEach-Object { Get-Hash $_.FullName })
    $bookHash = (Get-HashFromString (($hashes | Sort-Object) -join '|'))
    if ($hashSeen.ContainsKey($bookHash)) {
        Write-Host "  跳过：与已入库文档内容相同（id=$($hashSeen[$bookHash])）" -ForegroundColor DarkGray
        Count-Stat $stat 'duplicate'
        continue
    }

    $parts = $bookName -split '_'
    $title   = Clean-Part $parts[0]
    $author  = if ($parts.Count -ge 2) { Clean-Part $parts[1] } else { 'NA' }
    $edition = if ($parts.Count -ge 3) { Clean-Part $parts[2] } else { 'NA' }
    $year    = if ($parts.Count -ge 4) { Clean-Part $parts[3] } else { 'NA' }
    $missing = @()
    if ($author -eq 'NA')  { $missing += 'authors' }
    if ($edition -eq 'NA') { $missing += 'edition' }
    if ($year -eq 'NA')    { $missing += 'year' }

    $N = (Get-IngestFolders).Count
    $layerRel = $script:TopicName
    if ($N -gt 40 -and -not $layerRel) {
        Add-Issue "$bookName ：20-md 已有 $N 个入库夹（>40），按规则必须分组，请先建立主题目录并用 -Topic 指定主题"
    }
    $mdBookDir = if ($layerRel) { Join-Path $MdRoot $layerRel } else { $MdRoot }
    $srcDir = if ($layerRel) { Join-Path (Join-Path $SrcRoot $layerRel) $bookName } else { Join-Path $SrcRoot $bookName }
    # md 与同名图夹同在最内层目录（20-md\<主题>\<入库夹>.md 与 <入库夹>---图片\），相对链接前缀不再带主题
    $imgSub = "$bookName---图片"; $linkPre = $imgSub; $mdDir = Join-Path $mdBookDir $imgSub
    $topicVal = if ($layerRel) { $layerRel } else { 'NA' }
    $id = $bookHash.Substring(0, [Math]::Min(12, $bookHash.Length))

    # ---- 逐文件取文本 ----
    $textParts = New-Object System.Collections.ArrayList
    $pendingFiles = New-Object System.Collections.ArrayList
    $okFiles = 0

    foreach ($f in $files) {
        $ext = $f.Extension.ToLower()
        Write-Host ("   · {0}" -f $f.Name) -ForegroundColor Gray
        $t = $null

        if ($ext -eq '.md' -or $ext -eq '.txt') {
            $t = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
        }
        elseif ($ext -eq '.html' -or $ext -eq '.htm') {
            $raw = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
            $raw = [regex]::Replace($raw, '(?is)<(script|style)[^>]*>.*?</\1>', ' ')
            $raw = [regex]::Replace($raw, '(?s)<[^>]+>', ' ')
            $t = [Net.WebUtility]::HtmlDecode($raw)
            Add-Issue "$($f.Name)：HTML 为粗提取，可能丢表格结构"
        }
        elseif ($ext -in @('.docx', '.docm', '.pptx', '.pptm', '.xlsx', '.xlsm')) {
            $t = Convert-OfficeToText $f.FullName
            if ([string]::IsNullOrWhiteSpace($t)) {
                Add-Issue "$($f.Name)：Office 文件读不出文本"
                [void]$pendingFiles.Add([pscustomobject]@{ file = $f.FullName; reason = 'Office 读不出文本' })
                continue
            }
        }
        elseif ($ext -in @('.doc', '.ppt', '.xls')) {
            Add-Issue "$($f.Name)：老 Office 格式，请另存为 docx/pptx/xlsx 后重试"
            [void]$pendingFiles.Add([pscustomobject]@{ file = $f.FullName; reason = '老 Office 格式' })
            continue
        }
        elseif ($ext -in @('.pdf', '.png', '.jpg', '.jpeg', '.webp', '.bmp', '.tif', '.tiff')) {
            $r = Invoke-Mineru $f.FullName $Tier
            if (-not $r.Ok) {
                Add-Issue "$($f.Name)：解析失败 —— $($r.Error)"
                [void]$pendingFiles.Add([pscustomobject]@{ file = $f.FullName; reason = $r.Error })
                continue
            }
            $t = $r.Text
            if (-not $Preview -and $r.WorkDir) {
                New-Item -ItemType Directory -Force -Path $mdDir | Out-Null
                $script:LinkPrefix = $linkPre
                # 暂存 MinerU 产物，供图名归一工序 figures.py 使用
                $stash = Join-Path $NewRoot ('mineru-' + (Clean-FileName $bookName))
                if (Test-Path -LiteralPath (Join-Path $r.WorkDir 'x')) {
                    Copy-Item -LiteralPath (Join-Path $r.WorkDir 'x') -Destination $stash -Recurse -Force
                    # 同时留一份 zip 给 ingest-build.ps1 的 md-build（它按 zip 内的 middle_json.json 重建正文）
                    if ($r.Zip -and (Test-Path -LiteralPath $r.Zip)) {
                        Copy-Item -LiteralPath $r.Zip -Destination $stash -Force
                    }
                    $script:Stashed = $stash
                }
            }
            # v3.23：MinerU 产物不再留存（原先复制到 40-scratch\parse\ 永久保留的做法取消）。
            # 需要溯源时从 10-source\<书>.pdf 重跑一次 mineru-kit parse，只耗本机算力。
            if ($r.WorkDir) { Remove-Item -LiteralPath $r.WorkDir -Recurse -Force -ErrorAction SilentlyContinue }
        }
        else {
            Add-Issue "$($f.Name)：不支持的类型 $ext"
            continue
        }

        if ([string]::IsNullOrWhiteSpace($t)) { continue }
        if ($files.Count -gt 1) {
            [void]$textParts.Add("# " + [IO.Path]::GetFileNameWithoutExtension($f.Name))
        }
        [void]$textParts.Add($t.Trim())
        $okFiles = $okFiles + 1
    }

    if ($pendingFiles.Count -gt 0) {
        foreach ($p in $pendingFiles) { [void]$pendList.Add($p) }
    }
    if ($okFiles -eq 0) {
        Add-Issue "$bookName ：没解析出可用文本，整本跳过"
        Count-Stat $stat 'pending'
        continue
    }

    $text = ($textParts -join "`r`n`r`n")
    $q = Get-Quality $text
    if ($q.Q -eq 'quarantine') { Add-Issue "$bookName ：质检不合格（$($q.Reason)），已隔离" }
    elseif ($q.Q -eq 'warn')   { Add-Issue "$bookName ：$($q.Reason)" }
    $isQuar = ($q.Q -eq 'quarantine')

    if ($isQuar) {
        $mdPath = Get-FreePath $Quar ('Q-' + (Clean-FileName $bookName)) '.md'
    } else {
        $mdPath = Get-FreePath $mdBookDir (Clean-FileName $bookName) '.md'
    }
    $srcRel = ($srcDir.Substring($Root.Length + 1)) -replace '\\', '/'

    if ($Preview) {
        [void]$plan.Add([pscustomobject]@{
            Book = $bookName; Layer = $layerRel; N = $N; Files = $files.Count
            Q = $q.Q; Md = ($mdPath.Substring($Root.Length + 1))
        })
        Count-Stat $stat $(if ($isQuar) { 'quarantine' } else { 'ok' })
        # ---- 图链自检（缺图/坏字符，幂等修复）----
    if (-not $isQuar) {
        $lkScript = Join-Path $PSScriptRoot 'check-links.ps1'
        if (Test-Path -LiteralPath $lkScript) {
            Write-Host '   图链自检（check-links.ps1）...' -ForegroundColor DarkCyan
            & powershell -NoProfile -ExecutionPolicy Bypass -File $lkScript -Md $mdPath -Fix
            if ($LASTEXITCODE -ne 0) { Add-Issue "$bookName ：图链自检仍有未解决项" }
        } else {
            Add-Issue "$bookName ：缺 check-links.ps1，未做图链自检"
        }
    }

$anchor
        continue
    }

    # ---- 写 md ----
    New-Item -ItemType Directory -Force -Path $srcDir | Out-Null
    if ($isQuar) { New-Item -ItemType Directory -Force -Path $Quar | Out-Null }
    else { New-Item -ItemType Directory -Force -Path $mdDir | Out-Null }

    $fm = @(
        '---'
        "id: `"$id`""
        "title: `"$(Esc-Yaml $title)`""
        "authors: `"$(Esc-Yaml $author)`""
        "edition: `"$(Esc-Yaml $edition)`""
        "year: `"$(Esc-Yaml $year)`""
        "kind: `"$(Get-KindName ($bookName + ' ' + (($files | ForEach-Object { $_.Name }) -join ' ')))`""
        "topic: `"$topicVal`""
        'pages: ""'
        'ocr: "auto"'
        "quality: `"$($q.Q)`""
        "sha256: `"$bookHash`""
        "src: `"$srcRel`""
        "files: `"$($files.Count)`""
        "added: `"$(Get-Date -Format 'yyyy-MM-dd')`""
        "missing: `"$($missing -join ',')`""
        '---'
        ''
    ) -join "`r`n"
    [IO.File]::WriteAllText($mdPath, $fm + $text + "`r`n", (New-Object Text.UTF8Encoding $false))

    # ---- 移动原件（整个文件夹的内容平铺进 srcDir，保持文件名）----
    foreach ($f in $files) {
        $dest = Get-FreePath $srcDir ([IO.Path]::GetFileNameWithoutExtension($f.Name)) $f.Extension.ToLower()
        Move-Item -LiteralPath $f.FullName -Destination $dest
    }
    if (-not (Get-ChildItem -LiteralPath $book.FullName -Recurse -File -ErrorAction SilentlyContinue)) {
        Remove-Item -LiteralPath $book.FullName -Recurse -Force -ErrorAction SilentlyContinue
    }

    # ---- 图名归一（DSH 工序，幂等）----
    if (-not $isQuar -and $script:Stashed -and (Test-Path -LiteralPath $script:Stashed)) {
        $fgScript = Join-Path $PSScriptRoot 'figures.py'
        $pyExe = (Get-Command python -ErrorAction SilentlyContinue).Source
        if ($pyExe -and (Test-Path -LiteralPath $fgScript)) {
            Write-Host '   图名归一（figures.py）...' -ForegroundColor DarkCyan
            & $pyExe -X utf8 $fgScript --mineru $script:Stashed --book $mdDir --dedupe --apply
            if ($LASTEXITCODE -ne 0) { Add-Issue "$bookName ：figures.py 退出码 $LASTEXITCODE，图名可能未归一" }
        } else {
            Add-Issue "$bookName ：缺 python 或 figures.py，图名未归一（MinerU 产物留在 $script:Stashed）"
        }
        # 暂存留给下方 ingest-build.ps1 重建用，构建结束后再删
    }

    # ---- 图链自检（缺图/坏字符，幂等修复）----
    if (-not $isQuar) {
        $lkScript = Join-Path $PSScriptRoot 'check-links.ps1'
        if (Test-Path -LiteralPath $lkScript) {
            Write-Host '   图链自检（check-links.ps1）...' -ForegroundColor DarkCyan
            & powershell -NoProfile -ExecutionPolicy Bypass -File $lkScript -Md $mdPath -Fix
            if ($LASTEXITCODE -ne 0) { Add-Issue "$bookName ：图链自检仍有未解决项" }
        } else {
            Add-Issue "$bookName ：缺 check-links.ps1，未做图链自检"
        }
    }

            # ---- v3.3: 自动重建带页码锚点的正文（ingest-build.ps1）----
            $bkScript = Join-Path $PSScriptRoot 'ingest-build.ps1'
            $buildOk = $true
            if ((Test-Path -LiteralPath $bkScript) -and (Test-Path -LiteralPath $mdPath) -and -not $isQuar) {
                $anchorCount = ([regex]::Matches([IO.File]::ReadAllText($mdPath, [Text.Encoding]::UTF8), '<!-- page: \d+ -->')).Count
                if ($anchorCount -lt 10) {
                    Write-Host '   重建带页码锚点正文（ingest-build.ps1）...' -ForegroundColor DarkCyan
                    if ($script:Stashed -and (Test-Path -LiteralPath $script:Stashed)) {
                        & powershell -NoProfile -ExecutionPolicy Bypass -File $bkScript -Book $bookName -ZipDir $script:Stashed
                    } else {
                        & powershell -NoProfile -ExecutionPolicy Bypass -File $bkScript -Book $bookName
                    }
                    if ($LASTEXITCODE -ne 0) {
                        Add-Issue "$bookName ：ingest-build 验收未通过（见其上验收表）"
                        $buildOk = $false
                    }
                }
            }
            # 暂存用完即删；ingest-build 失败则保留（含 zip），便于按 rules §16 重跑
            if ($script:Stashed -and (Test-Path -LiteralPath $script:Stashed) -and $buildOk) {
                Remove-Item -LiteralPath $script:Stashed -Recurse -Force -ErrorAction SilentlyContinue
                $script:Stashed = $null
            }
$anchor
    if ($isQuar) { Count-Stat $stat 'quarantine' } else { Count-Stat $stat 'ok' }
    Write-Host ("   完成 [{0}] {1} 个文件 → {2}" -f $q.Q, $files.Count, $mdPath) -ForegroundColor Green
}

# ---------- 重建索引 ----------
if (-not $Preview) {
    $cat = Join-Path $PSScriptRoot 'catalog.ps1'
    if (Test-Path -LiteralPath $cat) {
        Write-Host "`n重建索引..." -ForegroundColor Cyan
        & powershell -NoProfile -ExecutionPolicy Bypass -File $cat
    }
}

if (-not $Preview -and (Test-Path -LiteralPath $LockFile)) { Remove-Item -LiteralPath $LockFile -Force -ErrorAction SilentlyContinue }
Write-Host ("`n汇总：入库 {0}，隔离 {1}，重复跳过 {2}，待处理 {3}，失败 {4}" -f $stat.ok, $stat.quarantine, $stat.duplicate, $stat.pending, $stat.failed) -ForegroundColor Cyan
