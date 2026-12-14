<div align="center">

# 人民万岁【RDR2】菜单-People's Menu for (formerly HorseMenu)

**People's Menu for Red Dead Redemption 2 — 完全免费的中文辅助菜单**

[![License](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011-lightgrey.svg)](#)
[![.NET](https://img.shields.io/badge/.NET-9.0-purple.svg)](https://dotnet.microsoft.com/download/dotnet/9.0)
[![Version](https://img.shields.io/badge/Version-V2.4-orange.svg)](CHANGELOG.md)

[官网](https://xn--kiv066b.myweb999.cfd/) · [下载](https://1826713045.share.123pan.cn/123pan/r2uDjv-NSgAA?notoken=1) · [更新日志](CHANGELOG.md) · [问题反馈](https://qm.qq.com/q/TQmpQ8Sfei)

</div>

---

## 这是什么

给《荒野大镖客：救赎2》做的中文菜单，单文件安装器释放到 `C:\PeopleMenu`，进游戏到主界面点「加载菜单」，回游戏按 `INSERT` 呼出。

**完全免费**，没有付费版、没有激活码、没有授权校验。花钱买到的都是盗卖，请直接找卖家退款。

- 半透明毛玻璃 + 圆角卡片 + 动漫背景，9 大分类
- 165 套模组：马匹 29 / 载具 61 / 世界场景 75
- 宝箱生成器：金条、收藏品（可选具体收藏品）、草药（可选具体草药）、银元
- Lua 脚本系统：丢进 `C:\PeopleMenu\scripts` 自动加载，带绘制 API 与音乐广播
- 娱乐中心、鸟坐骑、御剑、15 套主题一键换色

> 安装器只做释放与注入校验，**不含游戏本体、不含 Rockstar 的任何资源文件**，不改动游戏安装目录。

## 界面

![游戏内菜单](docs/images/界面.jpg)

![官网](docs/images/官网.jpg)

## 本仓库开源了什么

先把范围说清楚，避免误会：

| 模块 | 是否开源 | 位置 |
| --- | --- | --- |
| 安装器（WPF / C#，释放与注入流程） | ✅ 开源 | [`installer/`](installer) |
| Lua 脚本系统文档与 API | ✅ 开源 | [`docs/`](docs) |
| 示例脚本（刷车、喷火、世界模组、定时播报） | ✅ 开源 | [`scripts/`](scripts) |
| 图标等小体积资源 | ✅ 开源 | [`assets/`](assets) |
| 菜单本体渲染与功能内核（C++ / DirectX 12） | ❌ 不在本仓库 | 见下文说明 |
| 预编译 DLL、安装器 exe、主题大图、音乐 | ❌ 不入库 | 走 [Releases](https://github.com/你的用户名/people-menu/releases) |

菜单内核不在本仓库，原因写在 [docs/素材与授权.md](docs/素材与授权.md)：内核涉及对游戏运行时的大量原生调用，公开完整实现会让盗卖者直接拿去做改名付费版；而安装器、脚本层、文档开源，已经足够让想改功能的人接入和扩展。

想只要二进制、不编译的玩家：直接看下面的[下载](#下载)。

## 下载

| 包 | 版本 | 直链 |
| --- | --- | --- |
| 官网 | v2.4 | https://xn--kiv066b.myweb999.cfd/ |
| 下载 | v2.4 | https://1826713045.share.123pan.cn/123pan/r2uDjv-NSgAA?notoken=1 |
| 官网（功能演示 / 交互预览） | — | https://xn--kiv066b.myweb999.cfd/preview/index.html|
| 问题反馈 | v2.0 | https://qm.qq.com/q/TQmpQ8Sfei |

版本 `V2.4`。校验值在 Releases 说明里；建好 Release 后上表会换成 GitHub 永久链接。

## 安装

1. 下载安装包，右键**以管理员身份运行**（杀软报毒先加信任，这是注入类程序的通病）。
2. 程序释放到 `C:\PeopleMenu`：菜单 DLL、`themes\01..15.jpg`、配置、`scripts`、`sounds`。
3. 启动 RDR2，进到主界面（线下或线上都行）。
4. 点安装器里的「加载菜单」，等约 10 秒，出现「加载成功」。
5. 回游戏按 `INSERT` 呼出。没反应就回主界面再点一次加载——不是 `F4`，不是 `ESC`。

**换新版必须先完全退出游戏**，只退到主菜单不算，否则旧 DLL 还在进程里，替换后仍是旧界面。

## 从源码构建（安装器）

需要 [.NET 9 SDK](https://dotnet.microsoft.com/download/dotnet/9.0) 与 Windows。

```powershell
git clone https://github.com/你的用户名/people-menu.git
cd people-menu
dotnet publish installer/ZunJieRDR2Setup.csproj -c Release -r win-x64 --self-contained false
```

产物在 `installer/bin/Release/net9.0-windows/win-x64/publish/`。

`installer/Assets/` 下的 DLL、主题图、音乐**不在仓库里**（体积与授权原因）。编译外壳不需要它们；要打出能用的完整安装器，把你自己的 `Assets` 放进去，或用 `tools/pack_release.ps1` 打 Release 包。

## 目录结构

```
.
├─ installer/            安装器源码（WPF，.NET 9）
│  ├─ MainWindow.xaml    主界面：环境检测、释放、加载
│  ├─ Injector.cs        注入流程
│  ├─ GameLocator.cs     定位 Steam / Rockstar / Epic 安装
│  └─ Assets/            放入 DLL、主题图、音乐（不入库，见其 README）
├─ docs/
│  ├─ 使用说明.md        图文安装与常见操作
│  ├─ 常见问题.md        菜单不显示 / 卡顿 / 杀软误报
│  ├─ Lua脚本API.md      Lua 接口全表
│  ├─ 脚本系统.md        脚本加载规则与目录约定
│  └─ 素材与授权.md      为什么内核不开源、素材来源与授权边界
├─ scripts/              示例 Lua（可直接放进 C:\PeopleMenu\scripts）
├─ assets/               图标
├─ tools/pack_release.ps1 打 Release 压缩包
├─ CHANGELOG.md
├─ CONTRIBUTING.md
└─ LICENSE               GPL-3.0
```

## 参与开发

见 [CONTRIBUTING.md](CONTRIBUTING.md)。提交前请确认不包含：付费解锁、授权校验、破解别的菜单、无授权的第三方素材。

发现了安全问题（比如凭据泄露、可被利用的注入缺陷）请走 [SECURITY.md](SECURITY.md) 的私下渠道，不要直接开公开 Issue。

## 防倒卖

本项目是 **GPL-3.0**：可以自由使用、修改、分发，但**衍生作品必须同样开源**，不允许改成闭源版本收费卖。

- 看到有人在卖：不用付钱，直接退款；把售卖链接发到 Issues 或群里。
- 菜单「关于」页与官网都带仓库地址，盗版改名也会带着来源。
- 官方持续更新，盗版永远落后一版。

## 免责声明

本项目仅供学习与单机 / 私人战局娱乐，免费提供。使用第三方工具存在账号风险，请自行判断；因使用本工具造成的封号、存档损坏等后果由使用者自负。

本项目与 Rockstar Games、Take-Two Interactive 无任何关联，不包含、不分发其任何版权资源。

## License

[GPL-3.0](LICENSE) © 2026 坤哥 / 人民万岁菜单 contributors
