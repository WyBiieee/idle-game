// Atualiza os textos com os dados do personagem persistente.
var _player = instance_find(obj_player, 0);

if (instance_exists(_player))
{
    layer_text_text(txt_ouro, "Ouro: " + string(_player.ouro));
    layer_text_text(txt_essencia, "Essência: " + string(_player.essencia));
    layer_text_text(txt_nivel, "Nível: " + string(_player.nivel));
    layer_text_text(txt_xp, "XP: " + string(_player.xp) + " / " + string(_player.xp_proximo_nivel));
}

// Diretor de ondas: traz inimigos em intervalos, respeitando um limite simultâneo.
if (variable_global_exists("moon_spawn_timer"))
{
    global.moon_spawn_timer = max(0, global.moon_spawn_timer - 1);
    global.moon_wave_banner = max(0, global.moon_wave_banner - 1);

    var _enemy_count =
        instance_number(obj_monstro1)
        + instance_number(obj_monstro1_2)
        + instance_number(obj_monstro1_3);

    var _enemy_cap = 4 + floor(max(1, global.moon_wave) * 0.5);

    if (global.moon_spawn_queue > 0 && global.moon_spawn_timer <= 0 && _enemy_count < _enemy_cap && instance_exists(_player))
    {
        var _spawn_direction = (_player.x < room_width * 0.5) ? 1 : -1;
        var _spawn_x = clamp(
            _player.x + _spawn_direction * random_range(470, 600),
            72,
            room_width - 72
        );

        // Evita que o spawn fique perto demais se o jogador estiver junto à borda.
        if (abs(_spawn_x - _player.x) < 280)
            _spawn_x = (_player.x < room_width * 0.5) ? room_width - 100 : 100;

        var _spawn_y = clamp(_player.y + random_range(-24, 10), room_height - 150, room_height - 24);
        var _enemy_type = scr_enemy_type_for_room();

        instance_create_layer(_spawn_x, _spawn_y, "Instances", _enemy_type);
        global.moon_spawn_queue--;
        global.moon_spawn_timer = 85;
    }
}
