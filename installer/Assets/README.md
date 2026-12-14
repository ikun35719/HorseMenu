# installer/Assets

这个目录在仓库里是**空的**（只保留本说明），因为里面原本要放的东西体积大或不便公开：

| 文件 | 用途 | 为什么不入库 |
| --- | --- | --- |
| `PeopleMenu.dll` | 菜单本体 | 体积 4–9 MB，且属于未开源的内核 |
| `themes/01..15.jpg` | 15 套主题背景 | 共约 3.6 MB，二进制资源，走 Release |
| `人民万岁.mp3` | 菜单 BGM | 24 MB，且涉及音乐授权 |
| `backdrop.png` | 安装器背景 | 体积大，可自己换一张 |

## 只想编译安装器外壳

不需要任何文件，直接：

```powershell
dotnet publish ..\ZunJieRDR2Setup.csproj -c Release -r win-x64 --self-contained false
```

`csproj` 里所有资源都加了 `Condition="Exists(...)"`，缺文件不会报错，只是打出来的 exe 不带内嵌资源。

## 想打出能用的完整安装器

按上表把文件放进来（文件名要一致），再执行上面的 publish。或者用 `tools/pack_release.ps1`。

## 放之前

- 确认你有权分发这些文件
- 不要把带账号信息、调试符号（`.pdb`）或临时文件放进来
- 这个目录已在 `.gitignore` 里排除二进制与素材，正常 `git add` 不会误提交
