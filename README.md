# FiveM Discord RPC

Simple and configurable **Discord Rich Presence** resource for **FiveM** servers.
This script displays server information directly in a player's Discord profile while they are connected to the server (Discord Activity). 
It supports automatic server connection links, customizable buttons and optional player identity display.

## Features

- Discord Rich Presence integration
- Custom Discord Application support
- Configurable large image asset
- Custom presence text
- Automatic server connect button
- Custom buttons (Discord, Website, etc.)
- Player count display
- Optional player identity visibility
- Automatic server endpoint detection
- Lightweight and easy to configure

## Requirements

- FiveM Server
- Discord Application with Rich Presence enabled
- No framework (ESX, QBCore, etc.) is required.

# Installation

1.  Download the folder and place it in your server's `resources` directory.
2.  **Discord Setup:**
    - Go to the [Discord Developer Portal](https://discord.com/developers/applications).
    - Create a "New Application" and copy the **Application ID**.
    - Navigate to "Rich Presence" -> "Art Assets" and upload a large image (e.g., your server logo). Name it `large` (or any name you prefer).
3.  **Configuration:** Open `config.lua` and paste your Application ID and asset names.
4.  **Activation:** Add `ensure discordrpc` to your `server.cfg`.


## Config.lua
```Config = {}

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
```

# MIT License

This project is released under the MIT License.
