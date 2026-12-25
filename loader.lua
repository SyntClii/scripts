local GameScripts = {
    -- Anime Pixel Legends
    [127888232241302] = "loadstring(game:HttpGet("https://api.elysium-on.top/files/v4/loaders/0c45de51ef0b5ad240c9e061017ef6e582.lua"))()",

    -- Murder Mystery 2
    [142823291] = "https://your-link/MM2.lua",

    -- Adopt Me
    [920587237] = "https://your-link/AdoptMe.lua"
}

local scriptUrl = GameScripts[game.PlaceId]

if scriptUrl then
    loadstring(game:HttpGet(scriptUrl))()
else
    warn("Unsupported game! PlaceId: " .. game.PlaceId)
end
