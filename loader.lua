
local GameScripts = {
    -- Anime Pixel Legends
    [127888232241302] = "https://raw.githubusercontent.com/SyntClii/scripts/refs/heads/main/apl.lua",

    -- Murder Mystery 2
    [142823291] = "https://raw.githubusercontent.com/SyntClii/scripts/refs/heads/main/mm2.lua",

    -- Adopt Me
    [920587237] = "https://raw.githubusercontent.com/SyntClii/scripts/refs/heads/main/adm.lua"
}

local scriptUrl = GameScripts[game.PlaceId]

if scriptUrl then
    local success, err = pcall(function()
        local source = game:HttpGet(scriptUrl)
        assert(source and #source > 0, "Empty script response")

        local func, compileError = loadstring(source)
        assert(func, compileError)

        func()
    end)

    if not success then
        warn("Script failed to load: " .. tostring(err))
    end
else
    warn("Unsupported game! PlaceId: " .. game.PlaceId)
end
