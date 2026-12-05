-- bridge909.lua
-- Shows current song info for KTBG - 90.9 The Bridge by polling their playlist API

local p = plugin.register({
    name = "bridge909",
    type = "hook",
    version = "1.1.0",
    description = "Shows current song for KTBG - 90.9 The Bridge via playlist API",
    -- "control" is needed for cliamp.player.set_stream_title
    permissions = {"control"},
})

local PLAYLIST_URL = "https://bridge909.org/api/playlist"
local POLL_INTERVAL = 30.0 -- seconds

local timer_id = nil
local last_song = nil
local stop_polling -- forward declaration; used by start_polling's timer

-- cliamp.player.set_stream_title was added in cliamp v2.5.0. cliamp
-- exposes no version number to plugins, so detect the function itself.
local function can_set_stream_title()
    return type(cliamp.player) == "table"
        and type(cliamp.player.set_stream_title) == "function"
end

local function show_song(msg)
    if can_set_stream_title() then
        cliamp.player.set_stream_title(msg)
    else
        -- cliamp < v2.5.0: fall back to a transient status message
        cliamp.message(msg, 5)
    end
end

local function is_bridge909_stream(path)
    if not path then return false end
    return path:find("bridge909", 1, true) ~= nil
        or path:find("ktbgfm", 1, true) ~= nil
end

local function fetch_and_show()
    local body, status = cliamp.http.get(PLAYLIST_URL)
    if not body then
        cliamp.log.warn("bridge909: http request failed: " .. (status or "unknown"))
        return
    end
    if status ~= 200 then
        cliamp.log.warn("bridge909: unexpected status: " .. status)
        return
    end

    local ok, data = pcall(cliamp.json.decode, body)
    if not ok or not data then
        cliamp.log.warn("bridge909: failed to parse JSON")
        return
    end

    local songs = data.songs
    if not songs or #songs == 0 then
        cliamp.log.debug("bridge909: empty playlist")
        return
    end

    -- Playlist returns most-recent-first, so first song is current
    local song = songs[1]
    if not song then return end

    local artist = song.artist or ""
    local title = song.song or ""

    if artist == "" and title == "" then return end

    local msg = artist .. " - " .. title

    -- Only show if changed to avoid flickering
    if msg ~= last_song then
        last_song = msg
        show_song(msg)
    end
end

local function start_polling()
    if timer_id then return end
    fetch_and_show() -- initial fetch
    timer_id = cliamp.timer.every(POLL_INTERVAL, function()
        -- Only poll while 90.9 The Bridge is still playing
        local path = cliamp.track.path()
        if is_bridge909_stream(path) then
            fetch_and_show()
        else
            stop_polling()
        end
    end)
    cliamp.log.info("bridge909: started polling")
end

function stop_polling()
    if timer_id then
        cliamp.timer.cancel(timer_id)
        timer_id = nil
        last_song = nil
        cliamp.log.info("bridge909: stopped polling")
    end
end

local last_status = nil

-- Start/stop polling based on what's playing
p:on("playback.state", function(ev)
    local path = cliamp.track.path()
    if is_bridge909_stream(path) then
        -- cliamp also clears a plugin-set stream title when playback stops,
        -- so set it again when playback resumes after a stop
        if ev.status == "playing" and last_status == "stopped" and timer_id then
            last_song = nil
            fetch_and_show()
        end
        start_polling()
    else
        stop_polling()
    end
    last_status = ev.status
end)

-- Also check on track change (for non-stream tracks that might have path info)
p:on("track.change", function(track)
    local path = track.path
    if is_bridge909_stream(path) then
        -- cliamp clears a plugin-set stream title when a new track starts,
        -- so force the next fetch to set it again
        last_song = nil
        if timer_id then
            fetch_and_show()
        else
            start_polling()
        end
    else
        stop_polling()
    end
end)

p:on("app.quit", function()
    stop_polling()
end)