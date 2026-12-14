-- 示例 2：按住 F 给附近的车点火（演示 onTick + 按键）
local pm = PM.api
local ON = false

return {
    name = "示例·按键点火",
    desc = "按住 F 键给面前的载具点火，松开停止",

    onTick = function(api, dt)
        if pm.keyDown(0x46) then          -- 0x46 = F
            if not ON then ON = true; pm.notify("点火中…") end
            local v = pm.call("GET_VEHICLE_PED_IS_IN", pm.call("PLAYER_PED_ID"), true)
            if v then pm.call("SET_VEHICLE_ENGINE_HEALTH", v, -100.0) end
        elseif ON then
            ON = false
        end
    end,
}
