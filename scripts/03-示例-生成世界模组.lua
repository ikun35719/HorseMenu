-- 示例 3：调菜单的模组生成器（走的是防卡死的分帧队列，不会卡）
return {
    name = "示例·刷世界模组",
    desc = "拜访瓦伦丁大改造（185 物件，约 2 秒分帧生成）",

    commands = {
        ["逛瓦伦丁"] = function()
            -- 世界模组的编号在 模组浏览.html 里查，例如 W001
            local ok, msg = PM.ModSpawn("world", "W001")
            if not ok then PM.api.notify(msg) end
        end,
        ["清场"] = function()
            PM.ModClear()
            PM.api.notify("已清场")
        end,
    },
}
