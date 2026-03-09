Config = {}

Config.App = {
    AppId = 123123123123, -- Discord Application ID
    LargeAsset = "large", -- Discord Image Asset Name for the large image (configured in Discord Developer Portal)
    LargeText = "Join this server!" -- Text for the large image
}

Config.Server = {
    Ip = "123.123.123.123",
    -- false = always use Ip value above.
    -- true = try to fetch endpoint from current connection automatically.
    AutoFetchCurrentEndpoint = true,
    ConnectLink = "fivem://connect/{server_ip}" -- Automatic connect link based on server IP.
}

Config.Buttons = {
    {
        enabled = true,
        label = "Play",
        -- true = use automatic server connect link (with IP)
        -- false = use custom URL below
        UseAutoServerLink = true,
        url = "https://example.com"
    },
    {
        enabled = true,
        label = "Discord",
        UseAutoServerLink = false,
        url = "https://discord.gg/example"
    }
}

Config.Presence = {
    HeaderFormat = "Online: %d/%d",
    -- Privacy toggle: true = show player name and server id, false = hide it.
    ShowPlayerIdentity = true
}

Config.Updates = {
    JoinLeaveDelayMs = 1000,
    ResourceStartDelayMs = 2000,
    -- Optional fallback update. Keep disabled if join/leave updates are enough for your server.
    PeriodicUpdateEnabled = false,
    PeriodicIntervalMs = 30000  -- 30 seconds
}
