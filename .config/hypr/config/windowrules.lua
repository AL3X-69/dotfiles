local wr = hl.window_rule

local function concat(...)
    local r = "^("
    for _, v in ipairs({...}) do
        r = r .. v .. ")$|^("
    end
    return r:sub(1, -4)
end

wr({
    match = {
        class = "^(kitty)$"
    },
    opacity = "0.8 override 0.8 override 1",
})

wr({
    match = {
        class = "^(.*vlc.*)$|^(.*[Ss]potify.*)$|^(.*firefox-developer-edition.*)$"
    },
    idle_inhibit = "fullscreen"
})

wr({
    match = {
        title = "^(win\\d+)$",
        class = "^(jetbrains-.*)$"
    },
    float = true,
    no_focus = true
})

wr({
    match = {
        class = "^(jetbrains-.*)$"
    },
    no_initial_focus = true
})

wr({
    match = {
        class = concat(
            "it.mijorus.smile",
            "blueman-manager",
            "nm-connection-editor",
            "zenity",
            "xdg-desktop-portal-gtk",
            "steam_proton",
            "nwg-displays"
        )
    },
    float = true
})

wr({
    match = {
        class = "^(it.mijorus.smile)$"
    },
    move = "onscreen cursor"
})

wr({
    match = {
        title = "^((?:[Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)|(?:[Ii]ncrustation\\s[vV]idéo))(.*)$"
    },
    float = true,
    keep_aspect_ratio = true,
    move = "73% 72%",
    size = "25% 25%",
    pin = true,
    no_follow_mouse = true
})

wr({
    match = {
        initial_title = "^(Discord Popout)$"
    },
    float = true,
    keep_aspect_ratio = true,
    move = "73% 72%",
    size = "25% 25%",
    pin = true,
    no_follow_mouse = true
})
