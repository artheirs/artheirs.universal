local GAMES = {
    [6739698191] = {
        name      = "Violence District",
        pc        = "https://api.luarmor.net/files/v4/loaders/00613186e4cced3dc9f6e8a69fd87f3d.lua",
        mobile    = "https://api.luarmor.net/files/v4/loaders/dca1106d0ce20b26d23e7747bb3fe124.lua",
    },
    [111958650] = {
        name      = "Arsenal",
        universal = "https://api.luarmor.net/files/v4/loaders/562218396e1aaf7329744aeefe2f0cbb.lua",
    },
    [9051406594] = {
        name      = "Dueling Grounds",
        universal = "https://api.luarmor.net/files/v4/loaders/ebdfe08c86f5692fe4cfbce17b41fee5.lua",
    },
    [10200395747] = {
        name      = "Grow a Garden 2",
        universal = "https://api.luarmor.net/files/v4/loaders/99286ae1187e6ca234c6f7d16f937e4d.lua",
    },
    [10187294555] = {
        name      = "Mine a Mountain",
        universal = "https://api.luarmor.net/files/v4/loaders/7ea03107f69378386e8ba2f3f2e1cf42.lua",
    },
    [10131390815] = {
        name      = "Throw a Coin",
        universal = "https://api.luarmor.net/files/v4/loaders/19afdd44cfd56ced6ec6e9ca75cd0bb6.lua",
    },
    [10563114921] = {
        name      = "Steal an Egg",
        universal = "https://api.luarmor.net/files/v4/loaders/18832dd2aa61a363b139f4b8fad5402e.lua",
    },
    [9931749389] = {
        name      = "Dungeon Quest Reborn",
        universal = "https://api.luarmor.net/files/v4/loaders/7494481a850702f77c4438cade96f377.lua",
    },
    [9656201728] = {
        name      = "Dungeon Lootr",
        universal = "https://api.luarmor.net/files/v4/loaders/abdc9970713d55ec730cf1ef7888235a.lua",
    },
    [10035204815] = {
        name      = "Ride a Pet",
        universal = "https://api.luarmor.net/files/v4/loaders/070dbcde33b3bbbea8c5ad43bdec468d.lua",
    },
    [5595353122] = {
        name      = "Project Slayers 2",
        universal = "https://api.luarmor.net/files/v4/loaders/48b04b956069fff6ca4f53e26791db9d.lua",
    },
}

local UIS       = game:GetService("UserInputService")
local IS_MOBILE = UIS.TouchEnabled and not UIS.MouseEnabled
local UNIVERSE  = game.GameId
local PLACE     = game.PlaceId

local gameDef = GAMES[UNIVERSE]
if not gameDef then
    warn(string.format(
        "[ARTHEIRS] Game belum supported.\nUniverseId: %s · PlaceId: %s\nJoin Discord untuk request game baru.",
        tostring(UNIVERSE), tostring(PLACE)
    ))
    return
end

local loaderUrl
if gameDef.universal then
    loaderUrl = gameDef.universal
elseif IS_MOBILE then
    loaderUrl = gameDef.mobile
else
    loaderUrl = gameDef.pc
end

if not loaderUrl then
    warn(string.format(
        "[ARTHEIRS] %s belum support platform %s.\nJoin Discord untuk update info.",
        gameDef.name, IS_MOBILE and "Mobile" or "PC"
    ))
    return
end

loadstring(game:HttpGet(loaderUrl))()
