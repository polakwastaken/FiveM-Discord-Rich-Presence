local function getResolvedServerEndpoint()
    if Config.Server.AutoFetchCurrentEndpoint then
        local currentEndpoint = GetCurrentServerEndpoint()
        if currentEndpoint and currentEndpoint ~= "" then
            return tostring(currentEndpoint)
        end
    end

    return tostring(Config.Server.Ip or "")
end

local resolveButtonUrl

local function validateConfig()
    local ok = true

    if not Config or not Config.App or type(Config.App.AppId) ~= "number" or Config.App.AppId <= 0 then
        print("^1Invalid Config.App.AppId^7")
        ok = false
    end

    local buttons = (Config and Config.Buttons) or {}
    for i = 1, 2 do
        local button = buttons[i]
        if button and button.enabled == true then
            local url = resolveButtonUrl(button)
            if not url or url == "" then
                print("^1Button " .. i .. " is enabled but has no valid URL^7")
                ok = false
            end
        end
    end

    return ok
end

resolveButtonUrl = function(button)
    if not button then
        return nil
    end

    local useAuto = button.UseAutoServerLink == true
    local url = ""

    if useAuto then
        url = tostring(Config.Server.ConnectLink or "")
    else
        url = tostring(button.url or "")
    end

    if string.find(url, "{server_connect}", 1, true) then
        url = string.gsub(url, "{server_connect}", tostring(Config.Server.ConnectLink or ""))
    end

    if string.find(url, "{server_ip}", 1, true) then
        return string.gsub(url, "{server_ip}", getResolvedServerEndpoint())
    end

    return url
end

local function applyDiscordButtons()
    local buttons = Config.Buttons or {}
    local activeButtons = {}

    SetDiscordRichPresenceAction(0, "", "")
    SetDiscordRichPresenceAction(1, "", "")

    for i = 1, #buttons do
        local button = buttons[i]
        if button and button.enabled == true then
            local buttonUrl = resolveButtonUrl(button)
            if buttonUrl ~= "" then
                activeButtons[#activeButtons + 1] = {
                    label = tostring(button.label or "Open"),
                    url = buttonUrl
                }
            end
        end
        if #activeButtons >= 2 then
            break
        end
    end

    for i = 1, #activeButtons do
        SetDiscordRichPresenceAction(i - 1, activeButtons[i].label, activeButtons[i].url)
    end
end

local function buildPresenceText(playerCount, maxPlayers)
    local lines = {
        string.format(Config.Presence.HeaderFormat, playerCount, maxPlayers)
    }

    if Config.Presence.ShowPlayerIdentity == true then
        local name = GetPlayerName(PlayerId())
        local id = GetPlayerServerId(PlayerId())
        lines[#lines + 1] = name .. " | ID: " .. id
    end

    return table.concat(lines, "\n")
end

CreateThread(function()
    if not validateConfig() then
        return
    end

    SetDiscordAppId(Config.App.AppId)
    SetDiscordRichPresenceAsset(Config.App.LargeAsset)
    SetDiscordRichPresenceAssetText(Config.App.LargeText)
    applyDiscordButtons()
end)

RegisterNetEvent("rpc:updatePresence")
AddEventHandler("rpc:updatePresence", function(playerCount, maxPlayers)
    SetRichPresence(buildPresenceText(playerCount, maxPlayers))
end)
