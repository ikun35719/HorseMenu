# 一键初始化并推送到 GitHub
# 用法（在解压出来的 people-menu 目录里）：
#   pwsh -File tools\init_github.ps1 -User 你的GitHub用户名
#   pwsh -File tools\init_github.ps1 -User xxx -Repo people-menu -Message "chore: 首次开源 V2.4"

param(
    [Parameter(Mandatory = $true)][string]$User,
    [string]$Repo = "people-menu",
    [string]$Branch = "main",
    [string]$Message = "chore: 首次开源 V2.4（安装器 + 脚本系统 + 文档）",
    [switch]$Gitee        # 同时推到 Gitee（需已配置 gitee 的 SSH key 或凭据）
)

$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path))

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "未安装 git" }

# 1. 替换 README / 模板里的占位用户名
Write-Host "[1/4] 替换占位用户名..." -ForegroundColor Cyan
Get-ChildItem -Recurse -Include *.md,*.yml,*.yaml | ForEach-Object {
    $t = Get-Content $_.FullName -Raw -Encoding UTF8
    if ($t -match "你的用户名") {
        $t = $t -replace "你的用户名", $User
        Set-Content $_.FullName -Value $t -Encoding UTF8 -NoNewline
        Write-Host "  更新 $($_.Name)"
    }
}

# 2. 初始化
if (-not (Test-Path ".git")) {
    Write-Host "[2/4] git init..." -ForegroundColor Cyan
    git init | Out-Null
    git branch -M $Branch
}

# 3. 检查大文件（>800 KB 就提示）
Write-Host "[3/4] 检查待提交的大文件..." -ForegroundColor Cyan
git add -A
$big = git diff --cached --name-only | Where-Object {
    (Test-Path $_) -and ((Get-Item $_).Length -gt 800KB)
}
if ($big) {
    Write-Host "  以下文件超过 800 KB，确认要提交吗：" -ForegroundColor Yellow
    $big | ForEach-Object { Write-Host "    $_  $([math]::Round((Get-Item $_).Length/1KB)) KB" }
    $ans = Read-Host "  继续？(y/N)"
    if ($ans -ne "y") { throw "已取消。请调整 .gitignore 后重试。" }
}

git commit -m $Message

# 4. 推送
Write-Host "[4/4] 推送..." -ForegroundColor Cyan
$url = "https://github.com/$User/$Repo.git"
git remote remove origin 2>$null
git remote add origin $url
git push -u origin $Branch

if ($Gitee) {
    git remote remove gitee 2>$null
    git remote add gitee "https://gitee.com/$User/$Repo.git"
    git push gitee $Branch --tags
}

Write-Host ""
Write-Host "完成：$url" -ForegroundColor Green
Write-Host "下一步："
Write-Host "  1. 网页建 Release，tag 填 v2.4，附件传安装包（别用 git 提交 exe）"
Write-Host "  2. Settings → Features 打开 Issues / Discussions"
Write-Host "  3. 官网加「源码」入口"
