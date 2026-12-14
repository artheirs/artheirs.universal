local GAMES = {
    [6739698191] = {
        name      = "Violence District",
        universal = "https://api.luarmor.net/files/v4/loaders/4e5f41d922f44ad28544b9fca9b50117.lua",
    },
    [10776408857] = {
        name      = "Steal with Spider Arms",
        universal = "https://api.luarmor.net/files/v4/loaders/25b12e08721877f6ff082c5d425e7ab9.lua",
    },
    [10772158628] = {
        name      = "Melt and Steal an Egg",
        universal = "https://api.luarmor.net/files/v4/loaders/4bedbd2f6011d63188721726590aa84f.lua",
    },
    [10776692342] = {
        name      = "Snipe for Animals",
        universal = "https://api.luarmor.net/files/v4/loaders/3ad5a6d9eb9c31e8898ac4f8bdefb55e.lua",
    },
    [10769180580] = {
        name      = "Slay and Steal an Egg",
        universal = "https://api.luarmor.net/files/v4/loaders/9f8250d7a954e166089101554fc6a57e.lua",
    },
    [10770618194] = {
        name      = "Drag an Egg",
        universal = "https://api.luarmor.net/files/v4/loaders/ea8d90180f38d5f3cad579b144674329.lua",
    },
    [10769315427] = {
        name      = "Steal a Pet and Ride It",
        universal = "https://api.luarmor.net/files/v4/loaders/63297cdf4a18785db299c358f2403bc6.lua",
    },
    [10765288803] = {
        name      = "Break and Steal an Egg",
        universal = "https://api.luarmor.net/files/v4/loaders/97b253b21bb891c0a5cf03c949e0b333.lua",
    },
}

local gameDef = GAMES[game.GameId]
if not gameDef then
    warn(string.format(
        "[ARTHEIRS] Game belum supported.\nUniverseId: %s · PlaceId: %s\nJoin Discord untuk request game baru.",
        tostring(game.GameId), tostring(game.PlaceId)
    ))
    return
end

loadstring(game:HttpGet(gameDef.universal))()
