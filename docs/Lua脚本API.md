# 人民万岁【RDR2】菜单 · Lua 脚本 API

> 这个文件由菜单每次加载时自动生成到 `C:\PeopleMenu\scripts\人民万岁脚本API.md`（覆盖写入），
> 不要在里面改东西。你自己的脚本写在 `C:\PeopleMenu\scripts\` 下的独立 `.lua` 文件里，
> 改完在 菜单 → 脚本 → 重新加载脚本 里刷新即可。下划线开头的文件（`_lib.lua`）会被跳过，可以当公共库。

- 引擎：Lua 5.4
- 回调频率：约 **100 ms** 一次（≈10 次/秒），不是每帧，写重活请自己分帧
- 全局表：`PM`（Person's Menu），共 **48** 个函数

---

## 一、最快上手

```lua
local x, y, z = PM.pos()                        -- 拿自己脚下坐标
local veh = PM.spawnVehicle(0x5E56769C, x + 2, y + 2, z, 0.0)
if veh ~= 0 then
    PM.sync(veh)                                -- 同步给所有玩家
    PM.freeze(veh, true)
    PM.setHealth(veh, 5000)                     -- 车不会一碰就炸
    PM.notify("车生成好了")
    PM.log("载具句柄 = " .. veh)
end

PM.onTick(function()
    -- 约 10 次/秒，这里只放轻量逻辑
end)
```

脚本加载成功时，菜单的「脚本」页签会显示 `已加载`；报错会显示红字原因。

---

## 二、函数总表（48 个）

### 日志与回调

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.log(msg)` | 写一行日志 | 无 |
| `PM.notify(msg [, title])` | 右下角弹通知，默认标题「Lua 脚本」 | 无 |
| `PM.onTick(fn)` | 注册回调，可注册多个 | 无 |

### 自己 / 玩家

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.player()` | 自己 ped 的实体句柄 | 整数句柄，无效 `0` |
| `PM.pos()` | 自己 ped 的坐标 | `x, y, z` |
| `PM.myVehicle()` | 自己当前所在载具的句柄 | 句柄，不在载具上 `0` |
| `PM.stamina()` | 自己体力值 | 数值 |
| `PM.setStamina(v)` | 设置自己体力 | 无 |
| `PM.ragdoll(bool)` | 让自己/取消布娃娃状态 | 无 |
| `PM.accuracy()` | 自己命中精度（0-100） | 整数 |

### 生成

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.spawnObject(hash, x, y, z)` | 生成物体 | 句柄，失败 `0` |
| `PM.spawnPed(hash, x, y, z [, heading])` | 生成 NPC / 动物 | 句柄，失败 `0` |
| `PM.spawnVehicle(hash, x, y, z [, heading])` | 生成载具 | 句柄，失败 `0` |

### 实体信息

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.valid(handle)` | 实体是否还在 | `true` / `false` |
| `PM.type(handle)` | 类型 | `"ped"` / `"vehicle"` / `"object"` / `"entity"` / `"none"` |
| `PM.model(handle)` | 模型哈希 | 整数，无效 `0` |
| `PM.rot(handle)` | 当前旋转（欧拉角，顺序 2） | `rx, ry, rz` |
| `PM.vel(handle)` | 当前速度 | `vx, vy, vz` |
| `PM.health(handle)` | 血量 | 整数 |
| `PM.maxHealth(handle)` | 最大血量 | 整数 |
| `PM.dead(handle)` | 是否已死亡 | `true` / `false` |
| `PM.isVisible(handle)` | 是否可见 | `true` / `false` |
| `PM.alpha(handle)` | 透明度 | 0-255 |
| `PM.isInvincible(handle)` | 是否无敌 | `true` / `false` |
| `PM.pedVehicle(pedHandle)` | 指定 ped 所在载具 | 句柄，没有 `0` |

### 变换与状态

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.setPos(handle, x, y, z)` | 传送 / 改坐标 | 无 |
| `PM.setRot(handle, x, y, z)` | 改旋转 | 无 |
| `PM.setVel(handle, x, y, z)` | 直接给速度（飞行、弹射） | 无 |
| `PM.setHealth(handle, hp)` | 设置血量 | 无 |
| `PM.kill(handle)` | 击杀实体 | 无 |
| `PM.visible(handle, bool)` | 显示 / 隐藏 | 无 |
| `PM.alpha(handle, a)` | 设置透明度，传第二个参数就是写 | 无 |
| `PM.freeze(handle, bool)` | 冻结位置 | 无 |
| `PM.collision(handle, bool)` | 开 / 关碰撞 | 无 |
| `PM.invincible(handle, bool)` | 无敌开关 | 无 |

### 网络

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.sync(handle)` | 强制同步成网络实体（所有人都能看到） | 无 |
| `PM.networked(handle)` | 是否已经是网络实体 | `true` / `false` |
| `PM.hasControl(handle)` | 自己是否持有控制权 | `true` / `false` |
| `PM.netId(handle)` | 网络对象 ID | 整数 |
| `PM.owner(handle)` | 控制者玩家索引 | 整数，无主 `-1` |
| `PM.preventMigration(handle)` | 阻止控制权迁移（东西不会被别人抢走） | 无 |

### 删除

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.delete(handle)` | 删除实体 | 无 |

### 绘制（脚本独立 UI）

坐标约定：`x / y / w / h` 都是 **屏幕比例 0 ~ 1**（`0.5` = 屏幕正中间），跟分辨率无关，
换显示器、开窗口模式都不会错位。

| 函数 | 说明 | 返回 |
| --- | --- | --- |
| `PM.drawText(x, y, text [, color [, alpha [, size]]])` | 画文字，`color` 是 `0xRRGGBB`，`alpha` 0-255，`size` 是字号 | 无 |
| `PM.drawRect(x, y, w, h [, color [, alpha [, rounding]]])` | 画实心矩形（面板底色、按钮） | 无 |
| `PM.drawRectLine(x, y, w, h [, color [, alpha [, rounding]]])` | 画矩形边框 | 无 |
| `PM.drawLine(x1, y1, x2, y2 [, color [, alpha [, thickness]]])` | 画直线 | 无 |
| `PM.drawCircle(x, y, r [, color [, alpha [, thickness]]])` | 画圆，`r` 也是比例 | 无 |
| `PM.screen()` | 屏幕尺寸 | `宽, 高`（像素） |
| `PM.mouse()` | 鼠标状态 | `x, y`（像素）、左键按下、右键按下 |

绘制每帧重画一次：脚本在 `onTick` 里连续调用就是持续显示；不调用就自动消失。
单帧最多 4096 条绘制指令，超出的会被丢弃（防止脚本刷爆帧率）。

---


句柄说明：脚本里拿到的都是整数句柄，`0` 表示无效；实体被删除或所在区域卸载后就失效，
用 `PM.valid(h)` 先判断再操作，所有函数对无效句柄都是安全空操作（不会崩）。

---

## 三、常用写法

### 1. 生成一堆东西并挂到车上（全员可见）

```lua
local x, y, z = PM.pos()
local veh = PM.spawnVehicle(0x5E56769C, x + 3, y + 3, z, 0)
if veh ~= 0 then
    PM.sync(veh)
    PM.preventMigration(veh)
    for i = 1, 3 do
        local obj = PM.spawnObject(0x7CD0DE94, x + 3 + i, y + 3, z)
        if obj ~= 0 then
            PM.collision(obj, false)
            PM.freeze(obj, true)
            PM.sync(obj)
        end
    end
end
```

### 2. 分帧批量生成（不卡帧）

```lua
local queue, done = {}, 0
for i = 1, 60 do
    queue[i] = i
end

PM.onTick(function()
    for _ = 1, 3 do                          -- 每次回调最多生成 3 个
        if #queue == 0 then return end
        local h = table.remove(queue)
        local x, y, z = PM.pos()
        local obj = PM.spawnObject(0x7CD0DE94, x, y + (h * 1.0), z)
        if obj ~= 0 then
            PM.sync(obj)
            done = done + 1
        end
    end
    if #queue == 0 and done > 0 then
        PM.notify("生成完成，共 " .. done .. " 个")
        done = 0
    end
end)
```

### 3. 记录并清理自己生成的东西

```lua
local mine = {}

local function track(h)
    if h ~= 0 then mine[#mine + 1] = h end
    return h
end

PM.onTick(function()
    for i = #mine, 1, -1 do
        if not PM.valid(mine[i]) then
            table.remove(mine, i)
        end
    end
end)
```

### 4. 车开坏了自动修（按血量判断）

```lua
PM.onTick(function()
    local v = PM.myVehicle()
    if v == 0 or not PM.valid(v) then return end
    if PM.health(v) < PM.maxHealth(v) * 0.3 then
        PM.setHealth(v, PM.maxHealth(v))
    end
end)
```

### 5. 周围实体巡检（只读，安全）

```lua
PM.onTick(function()
    local me = PM.player()
    if me == 0 then return end
    local myHealth = PM.health(me)
    if myHealth < 200 then
        PM.notify("血量偏低：" .. myHealth)
    end
end)
```

---


### 6. 写一个自己的小面板（独立 UI，带按钮）

```lua
-- 左下角一个 0.22 x 0.12 的面板，里面一个按钮，点一下就生成一辆车
local PANEL = {x = 0.02, y = 0.76, w = 0.22, h = 0.12}
local BTN   = {x = 0.03, y = 0.83, w = 0.20, h = 0.04}
local lastClick = false

local function hover(mx, my, b, sw, sh)
    local nx, ny = mx / sw, my / sh
    return nx >= b.x and nx <= b.x + b.w and ny >= b.y and ny <= b.y + b.h
end

PM.onTick(function()
    local sw, sh = PM.screen()
    local mx, my, lmb = PM.mouse()
    local over = hover(mx, my, BTN, sw, sh)

    PM.drawRect(PANEL.x, PANEL.y, PANEL.w, PANEL.h, 0x0A0C11, 210, 10)
    PM.drawRectLine(PANEL.x, PANEL.y, PANEL.w, PANEL.h, 0xF7B05E, 160, 10)
    PM.drawText(PANEL.x + 0.01, PANEL.y + 0.015, "我的脚本面板", 0xF7B05E, 255, 18)

    PM.drawRect(BTN.x, BTN.y, BTN.w, BTN.h, over and 0xF7B05E or 0x1B1F27, over and 255 or 220, 8)
    PM.drawText(BTN.x + 0.02, BTN.y + 0.012, "生成一辆船", 0x1A1207, 255, 17)

    if lmb and not lastClick and over then        -- 只在按下的那一刻触发一次
        local x, y, z = PM.pos()
        local veh = PM.spawnVehicle(0x5E56769C, x + 3, y + 3, z, 0)
        if veh ~= 0 then
            PM.sync(veh)
            PM.notify("船生成好了")
        end
    end
    lastClick = lmb
end)
```

---

## 四、模型哈希从哪来

- 载具 / 物件 / 动物的模型哈希都是 32 位无符号整数，菜单里看到的模型名（如 `Rc Boat`）对应一个哈希（例如 `0x5E56769C`）。
- `C:\PeopleMenu\mods\` 里的模组 JSON（`vehicles` / `horses` / `world`）能直接查到大量可用哈希：`base.model`、`items[].model`、`base.horseModel`。
- 拿到 `0x` 开头的十六进制字符串时，直接在 Lua 里写 `0x...` 就是合法数字。
- 哈希不对不会崩，`spawn*` 会返回 `0` 并且什么都不生成。

---

## 五、性能与安全（重要）

1. **回调是 100 ms 一次**，不是每帧。别在里面写几百次的循环，也别每次回调都 `spawn`；批量就用上面的分帧写法。
2. **单次实体数量**：菜单自身限制单次最多 400 个实体；脚本自己也要克制，一次几十个以内最稳。
3. **生成后立刻 `PM.sync`**：不然你自己看得到，联机队友看不到。
4. **沙箱**：脚本里没有 `io` / `os` / `package` / `dofile` / `loadfile`，读写不了文件、也连不了网；可用库只有 base / table / string / math / utf8，外加 `PM.*`。
5. **别删别人的实体**：只能操作自己拿到的句柄；对无效句柄的所有操作都是空操作。
6. **出错不会崩游戏**：单个脚本报错只把它自己的状态标红并跳过这一轮回调，其余脚本和菜单照常跑。

---

## 六、排错

| 现象 | 原因 |
| --- | --- |
| 脚本列表显示 `加载失败: ...` | Lua 语法错误，看提示的行号 |
| 显示 `运行错误: ...` | `onTick` 回调里报错，改完点「重新加载脚本」 |
| `spawn*` 一直返回 `0` | 模型哈希不对，或模型没能加载（换一个已知能用的哈希） |
| 生成出来了但别人看不见 | 少调了 `PM.sync(handle)` |
| 改动没生效 | 忘了点「重新加载脚本」 |
| `PM.health(v)` 一直是 `0` | 句柄已经失效（区域卸载 / 被删），先用 `PM.valid` 判断 |

---

## 七、完整示例（可直接用）

```lua
-- 脚下生成一艘船，挂两个装饰物，全部同步给所有人，并在 30 秒后自动清场
local x, y, z = PM.pos()
local base = PM.spawnVehicle(0x5E56769C, x + 4, y + 4, z, 0.0)
if base == 0 then
    PM.notify("基座生成失败，换个位置再试", "我的脚本")
    return
end

PM.sync(base)
PM.invincible(base, true)
PM.preventMigration(base)

local parts = {}
for i = -1, 1, 2 do
    local obj = PM.spawnObject(0x7CD0DE94, x + 4 + i, y + 4, z)
    if obj ~= 0 then
        PM.collision(obj, false)
        PM.freeze(obj, true)
        PM.sync(obj)
        parts[#parts + 1] = obj
    end
end

local ticks = 0
PM.onTick(function()
    ticks = ticks + 1
    if ticks >= 300 then                      -- 约 30 秒
        for i = 1, #parts do PM.delete(parts[i]) end
        PM.delete(base)
        PM.notify("已清场", "我的脚本")
        ticks = -1                            -- 只清一次
    end
end)

PM.notify("生成完成，载具 " .. base .. "，挂件 " .. #parts .. " 个")
```
