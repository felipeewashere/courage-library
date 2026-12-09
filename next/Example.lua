-- Demo / test script of LibraryNext (the reworked library). Run it in the executor after `node LibraryNext/build.mjs --install`:
--   loadstring(readfile("CourageUINext/Example.lua"))()
-- New here: groupboxes rise in when a tab opens, check box toggles, and the Live tab (wide groupbox, banner, table,
-- ordered dropdown).
local Library = loadstring(readfile("CourageUINext/CourageUI.lua"))()
local ThemeManager, SaveManager = Library.ThemeManager, Library.SaveManager
local Toggles, Options = Library.Toggles, Library.Options

local Window = Library:CreateWindow({ Title = "Courage Hub", Footer = "Demo game", AutoShow = true })

local Home = Window:AddTab("Home", "house")
local Farm = Window:AddTab("Farming", "leaf")
local Combat = Window:AddTab("Combat", "swords")
local Misc = Window:AddTab("Misc", "layout-grid")
local Live = Window:AddTab("Live", "radar")
local Settings = Window:AddTab({ Name = "UI Settings", Icon = "settings", Footer = true })
local Profile = Window:AddTab({ Name = "Profile", Icon = "user", Footer = true })

---------------------------------------------------------------- Home (matches the prototype)
local Farming = Home:AddLeftGroupbox("Farming", "zap")
Farming:AddToggle("AutoFarm", { Text = "Auto Farm", Default = true, Tooltip = "Farms the nearest mob." })
    :AddKeyPicker("AutoFarmKey", { Default = "F", SyncToggleState = true, Text = "Auto Farm" })
Farming:AddDropdown("FarmMode", { Text = "Farm Mode", Values = { "Nearest", "Strongest", "Weakest", "Random" }, Default = 1 })
Farming:AddSlider("FarmDelay", { Text = "Farm Delay", Default = 0.5, Min = 0, Max = 2, Rounding = 1, Suffix = "s" })
local FarmExtra = Farming:AddDependencyBox()
FarmExtra:AddToggle("FarmBosses", { Text = "Include Bosses", Default = false })
FarmExtra:AddDropdown("FarmTargets", { Text = "Targets", Values = { "Bandit", "Wolf", "Golem", "Dragon" }, Multi = true, Default = { "Bandit" } })
FarmExtra:SetupDependencies({ { Toggles.AutoFarm, true } })

local Tp = Home:AddLeftGroupbox("Teleport", "map-pin")
Tp:AddDropdown("Zone", { Text = "Select Zone", Values = { "Starter Village", "Dark Forest", "Frozen Peak", "Lava Cave", "Sky Temple",
    "Sunken City", "Crystal Mine", "Dragon Nest", "Royal Castle", "Ancient Ruins", "Shadow Realm", "Coral Reef", "Thunder Plains" }, Default = 1 })
Tp:AddButton({ Text = "Teleport", Func = function() Library:Notify({ Title = "Teleport", Description = "Going to " .. tostring(Options.Zone.Value) }) end })
Tp:AddToggle("BringMob", { Text = "Bring Mob (Loop)", Default = false })

local Fight = Home:AddRightGroupbox("Combat", "swords")
Fight:AddToggle("AutoAttack", { Text = "Auto Attack", Default = true })
Fight:AddToggle("SkillManager", { Text = "Skill Manager", Default = false })
Fight:AddSlider("AttackDistance", { Text = "Attack Distance", Default = 12, Min = 1, Max = 30, Rounding = 1 })

local Utilities = Home:AddRightGroupbox("Utilities", "sparkles")
Utilities:AddToggle("NoCooldown", { Text = "No Cooldown", Default = true })
Utilities:AddToggle("InfStamina", { Text = "Infinite Stamina", Default = true, Risky = true })
Utilities:AddSlider("WalkSpeed", { Text = "Walk Speed", Default = 32, Min = 16, Max = 200 })
Utilities:AddSlider("JumpPower", { Text = "Jump Power", Default = 100, Min = 50, Max = 300 })

---------------------------------------------------------------- Farming: sub tabs + tabbox
local Mobs = Farm:AddSubTab("Mobs")
local Quests = Farm:AddSubTab("Quests")
local MobBox = Mobs:AddLeftGroupbox("Mob Farm", "skull")
MobBox:AddToggle("MobFarm", { Text = "Farm Mobs" })
MobBox:AddInput("MobName", { Text = "Mob Name", Placeholder = "Bandit" })
MobBox:AddInput("MobCount", { Text = "Kill Count", Numeric = true, Default = "10" })
local Tabbed = Mobs:AddRightTabbox("Loot")
local Drops = Tabbed:AddTab("Drops")
Drops:AddToggle("AutoLoot", { Text = "Auto Loot", Default = true })
Drops:AddSlider("LootRange", { Text = "Range", Default = 40, Min = 10, Max = 100 })
local Sell = Tabbed:AddTab("Sell")
Sell:AddToggle("AutoSell", { Text = "Auto Sell" })
Sell:AddDropdown("SellRarity", { Text = "Rarity", Values = { "Common", "Rare", "Epic", "Legendary" }, Multi = true })
local QuestBox = Quests:AddLeftGroupbox("Quests", "scroll")
QuestBox:AddToggle("AutoQuest", { Text = "Auto Quest" })
QuestBox:AddLabel("Quests are picked by level. This label wraps over several lines when the text is long.", true)

---------------------------------------------------------------- Combat: colours, keys, player list, a long list to scroll
local Esp = Combat:AddLeftGroupbox("ESP", "eye")
Esp:AddToggle("Esp", { Text = "Player ESP" }):AddColorPicker("EspColor", { Default = Color3.fromRGB(150, 84, 255), Transparency = 0 })
local Tracers = Esp:AddToggle("Tracers", { Text = "Tracers" })
Tracers:AddColorPicker("TracerColor", { Default = Color3.fromRGB(255, 92, 150) })
Tracers:AddKeyPicker("TracerKey", { Default = "T", Mode = "Hold", Text = "Tracers" })
Esp:AddDropdown("Target", { Text = "Target", SpecialType = "Player", AllowNull = true })
Esp:AddLabel("Aim key"):AddKeyPicker("AimKey", { Default = "MB2", Mode = "Hold", Text = "Aim" })
local Many = Combat:AddRightGroupbox("Scrolling test", "list")
for index = 1, 22 do Many:AddToggle("Scroll" .. index, { Text = "Option " .. index }) end

---------------------------------------------------------------- Misc
local Actions = Misc:AddLeftGroupbox("Actions", "mouse-pointer-click")
Actions:AddButton("Notify", function() Library:Notify("A plain notification.", 4) end)
    :AddButton("Long notify", function()
        Library:Notify({ Title = "Boss spawned", Description = "The Dragon King spawned in Lava Cave. This text wraps onto more lines.", Time = 6 })
    end)
Actions:AddButton("Warning", function()
    Library:Notify({ Type = "Warning", Title = "Moderator joined", Description = "A staff member is in this server.", Time = 6 })
end):AddButton("Danger", function()
    Library:Notify({ Type = "Danger", Title = "Risky feature", Description = "This one can get the account flagged.", Time = 6 })
end)
Actions:AddButton("Success", function()
    Library:Notify({ Type = "Success", Title = "Config saved", Description = "Saved as default.", Time = 6 })
end):AddButton("Info", function()
    Library:Notify({ Type = "Info", Title = "Update", Description = "A new version is out.", Time = 6 })
end)
Actions:AddButton({ Text = "Dialog", Style = "Secondary", Func = function()
    Window:AddDialog("Test", { Title = "Rejoin the server?", Description = "You will lose unsaved progress.", FooterButtons = {
        No = { Title = "Cancel", Order = 1 },
        Yes = { Title = "Rejoin", Variant = "Primary", Order = 2, Callback = function(dialog)
            dialog.Dismiss()
            Library:Notify("Rejoining (not really).")
        end },
    } })
end })
Actions:AddButton({ Text = "Dangerous", Risky = true, DoubleClick = true, Func = function() Library:Notify("Done.") end })

---------------------------------------------------------------- Live: wide groupbox, banner, table, ordered dropdown
do
    local KINDS = {
        Boss = { Color = Color3.fromRGB(255, 86, 110), Icon = "skull" },
        Meteor = { Color = Color3.fromRGB(255, 140, 70), Icon = "flame" },
        Trader = { Color = Color3.fromRGB(190, 150, 255), Icon = "shopping-bag" },
        Arrow = { Color = Color3.fromRGB(255, 211, 77), Icon = "sparkles" },
    }
    local colors = {}
    for kind, face in pairs(KINDS) do colors[kind] = face.Color end

    local Servers = Live:AddWideGroupbox("Servers", "radar")
    local banner = Servers:AddBanner({ Title = "Server Sniper", Subtitle = "Click a row to join it.", Icon = "radar", Height = 84 })
    local list
    list = Servers:AddTable("DemoServers", {
        Loading = true, Height = 190, Empty = "Nothing to snipe right now.",
        Columns = {
            { Key = "kind", Title = "Spawn", Width = 0.3, Kind = "chip", Colors = colors },
            { Key = "area", Title = "Area", Width = 0.28 },
            { Key = "players", Title = "Players", Width = 0.14 },
            { Key = "ends", Title = "Time Left", Width = 0.15, Kind = "countdown", From = "from" },
            { Key = "server", Title = "Server", Width = 0.13 },
        },
        OnClick = function(row)
            local face = KINDS[row.kind]
            banner:Set({ Title = row.kind, Subtitle = row.area .. "  -  " .. row.players .. " players  -  server " .. row.server,
                Color = face.Color, Icon = face.Icon })
            list:SetBusy(row.Id, "Joining...")
            task.delay(2.5, function()
                list:SetBusy(nil)
                Library:Notify({ Title = "Sniper", Description = "Joined " .. row.server .. " (not really)." })
            end)
        end,
    })
    -- a pretend feed: rows come and go so the unfolding / folding and the countdowns can be seen
    task.spawn(function()
        local areas = { "Park", "Harbour", "Old Town", "Beach", "Station", "Desert Road" }
        local kinds = { "Boss", "Meteor", "Trader", "Arrow" }
        local random, rows, serial = Random.new(), {}, 0
        task.wait(2)
        while not Library.Unloaded do
            local now = DateTime.now().UnixTimestampMillis / 1000
            for index = #rows, 1, -1 do
                if rows[index].ends <= now then table.remove(rows, index) end
            end
            if #rows < 7 and random:NextNumber() < 0.6 then
                serial += 1
                local life = random:NextInteger(15, 90)
                table.insert(rows, 1, { Id = "row" .. serial, kind = kinds[random:NextInteger(1, #kinds)], area = areas[random:NextInteger(1, #areas)],
                    players = random:NextInteger(1, 11) .. "/12", server = string.format("#%06x", random:NextInteger(0, 0xffffff)), from = now, ends = now + life })
            end
            list:SetRows(rows)
            task.wait(2)
        end
    end)

    local Order = Live:AddLeftGroupbox("Ordered dropdown", "list")
    Order:AddDropdown("DemoRaids", { Text = "Raids", Multi = true, Ordered = true, Values = { "Nijimura", "Train", "Highway Star", "Rings", "Underworld" },
        Default = { "Train" }, Tooltip = "The first one you tick goes first.",
        Callback = function() Library:Notify({ Title = "Order", Description = table.concat(Options.DemoRaids.Order, " > ") }) end })
    local Look = Live:AddRightGroupbox("Look", "sliders-horizontal")
    Look:AddDropdown("DemoToggleStyle", { Text = "Toggle Style", Values = { "Checkbox", "Switch" }, Default = "Checkbox",
        Callback = function(style) Library:SetToggleStyle(style) end })
    Look:AddToggle("DemoRisky", { Text = "A Risky Toggle", Risky = true })
end

---------------------------------------------------------------- Settings + Profile (the two icons under the divider)
ThemeManager:SetFolder("CourageUI")
SaveManager:SetFolder("CourageUI/Demo")
SaveManager:IgnoreThemeSettings()
ThemeManager:ApplyToTab(Settings)
ThemeManager:CreateMenuSettings(Settings:AddRightGroupbox("Menu", "sliders-horizontal"))
SaveManager:BuildConfigSection(Settings)

local Account = Profile:AddLeftGroupbox("Discord", "message-circle")
Account:AddLabel("Join the server for updates and support.", true)
Account:AddButton("Copy invite", function()
    if setclipboard then setclipboard("https://discord.gg/48gGrFK3YE") end
    Library:Notify({ Title = "Discord", Description = "Invite copied." })
end)
local Me = Profile:AddRightGroupbox("Roblox", "user")
Me:AddLabel("Name: " .. game:GetService("Players").LocalPlayer.Name)
Me:AddLabel("Executor: " .. (identifyexecutor and identifyexecutor() or "Unknown"))

Library:SetWatermark("Courage Hub")
Toggles.Menu_Watermark:SetValue(true)
SaveManager:LoadAutoloadConfig()
Library:Notify({ Title = "Courage Hub", Description = "Loaded. Right Shift hides the menu.", Time = 5 })
return Library
