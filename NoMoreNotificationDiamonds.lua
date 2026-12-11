-- Hides the notification diamond on the Legacy,
-- Guild & Communities and Shop micro menu buttons, and keeps it hidden.
-- Each button can be switched on or off in the AddOns settings panel.

local ADDON_NAME = ...

-- key: saved-variable key. words: a micro button belongs to this option if
-- its global name ends in "MicroButton" and contains one of the words.
local OPTIONS = {
    { key = "legacy", label = "Legacy", words = { "Legacy" } },
    { key = "guild", label = "Guild & Communities", words = { "Guild" } },
    { key = "shop", label = "Shop", words = { "Store", "Shop" } },
}

local db                -- NoMoreNotificationDiamondsDB: key -> true when the diamond is hidden
local overlays = {}     -- button name -> { overlay, key, wanted }
local hidingOurselves = false

local function OptionKeyFor(name)
    if not name:find("MicroButton$") then
        return nil
    end
    for _, option in ipairs(OPTIONS) do
        for _, word in ipairs(option.words) do
            if name:find(word, 1, true) then
                return option.key
            end
        end
    end
    return nil
end

local function HideOverlay(overlay)
    hidingOurselves = true
    overlay:Hide()
    hidingOurselves = false
end

local function Track(name, overlay, key)
    if overlays[name] then
        return
    end
    -- "wanted" remembers whether the game wants the diamond shown, so it can
    -- be restored if the option is switched off.
    local entry = { overlay = overlay, key = key, wanted = overlay:IsShown() }
    overlays[name] = entry

    hooksecurefunc(overlay, "Show", function(self)
        entry.wanted = true
        if db[key] then
            HideOverlay(self)
        end
    end)
    hooksecurefunc(overlay, "Hide", function()
        if not hidingOurselves then
            entry.wanted = false
        end
    end)
    hooksecurefunc(overlay, "SetShown", function(self, shown)
        entry.wanted = shown and true or false
        if shown and db[key] then
            HideOverlay(self)
        end
    end)
end

local function Apply()
    for _, entry in pairs(overlays) do
        if db[entry.key] then
            HideOverlay(entry.overlay)
        elseif entry.wanted then
            entry.overlay:Show()
        end
    end
end

local function Scan()
    for name, obj in pairs(_G) do
        if type(name) == "string" and type(obj) == "table" then
            local key = OptionKeyFor(name)
            if key then
                local overlay = rawget(obj, "NotificationOverlay")
                if type(overlay) == "table" and overlay.Hide then
                    Track(name, overlay, key)
                end
            end
        end
    end
    Apply()
end

local function RegisterSettings()
    if not (Settings and Settings.RegisterVerticalLayoutCategory) then
        return
    end
    local category, layout = Settings.RegisterVerticalLayoutCategory("No More Notification Diamonds")
    -- The header lets the checkboxes carry just the button name, which keeps
    -- the labels short enough not to be cut off.
    if layout and layout.AddInitializer and CreateSettingsListSectionHeaderInitializer then
        layout:AddInitializer(CreateSettingsListSectionHeaderInitializer("Hide the notification diamond on"))
    end
    for _, option in ipairs(OPTIONS) do
        local variable = "NoMoreNotificationDiamonds_" .. option.key
        local setting = Settings.RegisterAddOnSetting(category, variable, option.key, db,
            "boolean", option.label, true)
        Settings.CreateCheckbox(category, setting,
            "Hide the notification diamond on the " .. option.label .. " menu button.")
        Settings.SetOnValueChangedCallback(variable, function()
            Apply()
        end)
    end
    Settings.RegisterAddOnCategory(category)
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 ~= ADDON_NAME then
            return
        end
        NoMoreNotificationDiamondsDB = NoMoreNotificationDiamondsDB or {}
        db = NoMoreNotificationDiamondsDB
        for _, option in ipairs(OPTIONS) do
            if db[option.key] == nil then
                db[option.key] = true
            end
        end
        RegisterSettings()
        return
    end
    Scan()
    -- Catch buttons that are set up slightly after login.
    C_Timer.After(5, Scan)
end)
