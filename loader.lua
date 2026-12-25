
local GameScripts = {
    -- Anime Pixel Legends
    [127888232241302] = "https://api.elysium-on.top/files/v4/loaders/0c45de51ef0b5ad240c9e061017ef6e582.lua",

    -- Murder Mystery 2
    [142823291] = "https://your-link/MM2.lua",

    -- Adopt Me
    [920587237] = "https://your-link/AdoptMe.lua"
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
