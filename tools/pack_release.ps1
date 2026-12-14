# 打 Release 包
# 用法：
#   pwsh -File tools\pack_release.ps1 -Version 2.4 -AssetDir D:\rdr2\dist\发布_V2.4\人民万岁rdr2安装器_V2.4_娱乐版
# 产出：
#   dist\人民万岁菜单_V<版本>_<日期>.zip + .sha256

param(
    [Parameter(Mandatory = $true)][string]$Version,
    [Parameter(Mandatory = $true)][string]$AssetDir,
    [string]$OutDir = "dist"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $root

if (-not (Test-Path $AssetDir)) { throw "素材目录不存在: $AssetDir" }
if (-not (Test-Path "$OutDir")) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

# 1. 编译安装器
Write-Host "[1/3] 编译安装器..." -ForegroundColor Cyan
dotnet publish installer\ZunJieRDR2Setup.csproj -c Release -r win-x64 --self-contained false `
    -o "$OutDir\publish"
if ($LASTEXITCODE -ne 0) { throw "编译失败" }

# 2. 组包：安装器 + 素材 + 说明
Write-Host "[2/3] 组装目录..." -ForegroundColor Cyan
$stage = Join-Path $OutDir "_stage"
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Path $stage | Out-Null

Copy-Item "$OutDir\publish\*" $stage -Recurse
Copy-Item "$AssetDir\*" $stage -Recurse        # 覆盖同名文件（更新的 DLL 优先）
Copy-Item "docs\使用说明.md" $stage -ErrorAction SilentlyContinue
Copy-Item "CHANGELOG.md"     $stage -ErrorAction SilentlyContinue

# 3. 压缩 + 校验
Write-Host "[3/3] 压缩..." -ForegroundColor Cyan
$date = Get-Date -Format "yyyyMMdd"
$zip  = Join-Path $OutDir "人民万岁菜单_V$Version`_$date.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path "$stage\*" -DestinationPath $zip -CompressionLevel Optimal

$hash = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
$size = (Get-Item $zip).Length
"$hash  $zip" | Out-File "$zip.sha256" -Encoding ascii

Remove-Item $stage -Recurse -Force

Write-Host ""
Write-Host "完成" -ForegroundColor Green
Write-Host "  文件: $zip"
Write-Host "  大小: $size B"
Write-Host "  SHA256: $hash"
Write-Host ""
Write-Host "下一步：把这个 zip 传到 GitHub Release 附件，别提交进 git。"
