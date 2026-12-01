local _, addon = ...

-- DATA STRUCTURE
--
-- EMOTE ENTRY FORMAT
-- Each entry contains:
--     {"Button label", "default command", "targeted command"}
--
-- The targeted command is optional. It is used only when a target exists and
-- that target is not the current character. Otherwise, the default command is used.
--
-- Example:
--     {"Observe",
--      "/e watches quietly.",
--      "/e watches {target} quietly."}
--
-- Tokens supported in either command:
--     {target}  Target's name without the realm.
--     {player}  Current character's name without the realm.
--
-- Blizzard also supports %t in many chat commands as the current target's name,
-- but the {target} tokens above are expanded by this addon before the command
-- is sent and are therefore easier to use consistently in custom emotes.

-- Shared byte limits keep native editors and JSON transfers compatible.
-- Missing Send flags inherit the command routing used before per-command toggles.
function addon.GetDefaultCommandSend(command)
    command = type(command) == "string" and command or ""
    if string.sub(command, -1) == '"' then return false end
    return string.match(command, "^/e%s+(.+)$") ~= nil
        or string.match(command, "^/(%S+)$") ~= nil
end

function addon.GetCommandSend(value, command)
    if type(value) == "boolean" then return value end
    return addon.GetDefaultCommandSend(command)
end

addon.ContentTextLimits = {categoryName = 128, emoteLabel = 128, command = 4096}

addon.DefaultSections = {
    -- Category 1
    {
        name = "Favorites",
        emotes = {
            {"Wave", "/wave"},
            {"Cheer", "/cheer"},
            {"Clap", "/clap"},
            {"Cackle", "/cackle"},
            {"Lean", "/lean"},
            {"Look", "/look"},
            {"Pat", "/pat"},
            {"Point", "/point"},
            {"Salute", "/salute"}
        }
    },

    -- Category 2
    {
        name = "Thoughts",
        emotes = {
            {"Blank", "/blank"},
            {"Gaze", "/gaze"},
            {"Ponder", "/e pauses to ponder.", "/e regards {target} thoughtfully, pausing to ponder."},
            {"Quiet and thoughtful", "/e grows quiet and thoughtful.", "/e grows quiet and thoughtful while considering {target}."},
            {"Watches quietly", "/e watches quietly.", "/e watches {target} quietly."},
            {"Peer", "/peer"},
            {"Considers that", "/e considers that for a moment.", "/e considers {target}'s words for a moment."},
            {"Tilts their head", "/e tilts their head slightly.", "/e tilts their head slightly at {target}."}
        }
    },

    -- Category 3
    {
        name = "Reactions",
        emotes = {
            {"Blink", "/blink"},
            {"Nod", "/nod"},
            {"Shrug", "/shrug"},
            {"Sigh", "/sigh"},
            {"Smirk", "/smirk"},
            {"Inhale", "/e takes a slow, deep breath, closing their eyes for a moment."},
            {"Exhale", "/e exhales slowly and opens their eyes.", "/e exhales slowly, opening their eyes to look at {target}."},
            {"Growl", "/e makes a soft growling noise.", "/e makes a soft growling noise at {target}."}
        }
    },

    -- Category 4
    {
        name = "Conversation",
        emotes = {
            {"Says...", "/e says, \"", "/e says to {target}, \""},
            {"Asks...", "/e asks, \"", "/e asks {target}, \""},
            {"Faint smile", "/e lets a faint smile flirt with the corner of their mouth.", "/e lets a faint smile flirt with the corner of their mouth while regarding {target}."},
            {"Quiet chuckle", "/e lets out a quiet chuckle.", "/e lets out a quiet chuckle at {target}."},
            {"Smile", "/smile"},
            {"Laugh", "/lol"},
            {"Thanks", "/ty"},
            {"Welcome", "/welcome"}
        }
    },

    -- Category 5
    {
        name = "Gestures",
        emotes = {
            {"Raise Hand", "/raise"},
            {"Point", "/point"},
            {"Beckon", "/beckon"},
            {"Wave", "/wave"},
            {"Cheer", "/cheer"},
            {"Kiss", "/kiss"},
            {"Salute", "/salute"}
        }
    },

    -- Category 6
    {
        name = "Postures",
        emotes = {
            {"Sit", "/sit"},
            {"Stand", "/stand"},
            {"Stretch", "/e laces their fingers together and stretches skyward, exhaling slowly before letting their arms fall back to their sides."},
            {"Lean", "/lean"},
            {"Bow", "/bow"},
            {"Read", "/read"}
        }
    },

    -- Category 7
    {
        name = "",
        emotes = {
        }
    },

    -- Category 8
    {
        name = "",
        emotes = {
        }
    },

    -- Category 9
    {
        name = "",
        emotes = {
        }
    },

    -- Category 10
    {
        name = "",
        emotes = {
        }
    }
}

addon.BuiltInFonts = {
    {name = "Friz Quadrata", path = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"},
    {name = "Arial Narrow", path = "Fonts\\ARIALN.TTF"},
    {name = "Morpheus", path = "Fonts\\MORPHEUS.TTF"},
    {name = "Skurri", path = "Fonts\\skurri.ttf"}
}

addon.DefaultGlobalSettings = {
    hideSettingsGear = false,
    tooltipDelayMs = 350,
    categoryHoverDelayMs = 250,
    active = true
}

addon.DefaultProfileSettings = {
    locked = false,
    minimizeMode = "NONE",
    minimizedIconSize = 32,
    selectedCategory = 1,
    hideCategoryPane = false,
    point = "CENTER",
    relativePoint = "CENTER",
    x = 0,
    y = 0,
    height = 250,
    fadeEnabled = false,
    fadeDelay = 3,
    inactiveOpacity = 0.5
}

addon.DefaultThemeSettings = {
    titleBarPosition = "TOP",
    minimizedIconColor = {r = 1.0, g = 0.82, b = 0.0},
    categoryFont = "Friz Quadrata",
    emoteFont = "Friz Quadrata",
    categoryFontSize = 12,
    emoteFontSize = 12,
    categoryTextColor = {r = 0.8, g = 0.8, b = 0.8},
    selectedCategoryTextColor = {r = 0.8, g = 0.8, b = 0.8},
    emoteTextColor = {r = 1.0, g = 1.0, b = 1.0},
    categoryHighlightColor = {r = 0.3, g = 0.25, b = 0.12},
    categoryHighlightEffect = "background",
    categoryHighlightThickness = 2,
    categoryBackgroundColor = {r = 0.12, g = 0.12, b = 0.12},
    emoteBackgroundColor = {r = 0.12, g = 0.12, b = 0.12},
    windowOpacity = 1.0
}

addon.GlobalSettingKeys = {
    "hideSettingsGear",
    "tooltipDelayMs",
    "categoryHoverDelayMs",
    "active"
}

addon.ProfileSettingKeys = {
    "locked",
    "minimizeMode",
    "minimizedIconSize",
    "selectedCategory",
    "hideCategoryPane",
    "point",
    "relativePoint",
    "x",
    "y",
    "height",
    "fadeEnabled",
    "fadeDelay",
    "inactiveOpacity"
}

addon.ThemeSettingKeys = {
    "titleBarPosition",
    "minimizedIconColor",
    "categoryFont",
    "emoteFont",
    "categoryFontSize",
    "emoteFontSize",
    "categoryTextColor",
    "selectedCategoryTextColor",
    "emoteTextColor",
    "categoryHighlightColor",
    "categoryHighlightEffect",
    "categoryHighlightThickness",
    "categoryBackgroundColor",
    "emoteBackgroundColor",
    "windowOpacity"
}

addon.DefaultSettings = {}
for key, value in pairs(addon.DefaultGlobalSettings) do
    addon.DefaultSettings[key] = value
end
for key, value in pairs(addon.DefaultProfileSettings) do
    addon.DefaultSettings[key] = value
end
for key, value in pairs(addon.DefaultThemeSettings) do
    addon.DefaultSettings[key] = value
end

addon.EmoteAliases = {
    lol = "LAUGH",
    ty = "THANK"
}

addon.MAX_CATEGORIES = #addon.DefaultSections
addon.MAX_EMOTES = 10
addon.MIN_SIDEBAR_WIDTH = 60
addon.MAX_SIDEBAR_WIDTH = 220
addon.MIN_EMOTE_COLUMN_WIDTH = 45
addon.MAX_EMOTE_COLUMN_WIDTH = 345
addon.COLUMN_CHROME_WIDTH = 35
addon.MIN_MINIMIZED_ICON_SIZE = 16
addon.MAX_MINIMIZED_ICON_SIZE = 64

