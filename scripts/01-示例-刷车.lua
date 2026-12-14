-- 示例 1：按指令刷一台车。写法就是「返回一个表」。
local pm = PM.api

return {
    name = "示例·刷车",
    -- 在菜单「脚本」页里会显示这条说明
    desc = "输入指令 /刷车 生成一辆警用马车",

    commands = {
        ["刷车"] = function()
            local x, y, z = pm.playerPos()
            local v = pm.spawnVehicle(0xB64B56A0, x + 3.0, y + 3.0, z, 0.0) -- Police Wagon 哈希
            if v then pm.notify("已生成，回车就上车") else pm.notify("模型还没加载完，再试一次") end
        end,
    },
}
