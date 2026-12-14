-- 示例 4：每 30 秒提示一次群号；演示定时器与自动停用
local pm = PM.api

return {
    name = "示例·定时播报",
    desc = "每 30 秒提示一次开黑群",

    onTick = function()
        -- 第一次进入时挂个周期任务
        if not PM._broadcast then
            PM._broadcast = pm.every(30.0, function()
                pm.notify("RDR2 开黑群：https://qm.qq.com/q/MOh9ca5HeY")
            end)
        end
    end,
}
