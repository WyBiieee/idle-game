/// @function scr_music_start()
/// Starts the Moon ambient track once. The stream keeps playing across room changes.
function scr_music_start()
{
    if (!variable_global_exists("moon_music_stream") || global.moon_music_stream < 0)
    {
        global.moon_music_stream = audio_create_stream("datafiles/moon_sector.ogg");

        // Included files can resolve from the project root in some runtime targets.
        if (global.moon_music_stream < 0)
            global.moon_music_stream = audio_create_stream("moon_sector.ogg");

        global.moon_music_instance = -1;
    }

    if (global.moon_music_stream < 0)
    {
        show_debug_message("Moon: não foi possível carregar moon_sector.ogg.");
        return false;
    }

    if (!variable_global_exists("moon_music_muted"))
        global.moon_music_muted = false;

    if (!variable_global_exists("moon_music_instance")
        || global.moon_music_instance == -1
        || !audio_is_playing(global.moon_music_instance))
    {
        global.moon_music_instance = audio_play_sound(global.moon_music_stream, 0, true);
    }

    if (global.moon_music_instance != -1)
    {
        audio_sound_gain(global.moon_music_instance, global.moon_music_muted ? 0 : 0.38, 700);
        return true;
    }

    return false;
}

/// @function scr_music_toggle()
/// Toggles the soundtrack without stopping or recreating the stream.
function scr_music_toggle()
{
    scr_music_start();
    global.moon_music_muted = !global.moon_music_muted;

    if (variable_global_exists("moon_music_instance")
        && global.moon_music_instance != -1
        && audio_is_playing(global.moon_music_instance))
    {
        audio_sound_gain(global.moon_music_instance, global.moon_music_muted ? 0 : 0.38, 300);
    }

    return !global.moon_music_muted;
}
