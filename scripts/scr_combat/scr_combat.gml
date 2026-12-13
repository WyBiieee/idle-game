/// @function scr_load_enemy_animations()
/// Carrega quatro spritesheets originais (idle, caminhada, ataque e morte).
function scr_load_enemy_animations()
{
    if (variable_global_exists("moon_enemy_animations_ready")) return;

    global.moon_enemy_spr_walk = sprite_add("moon_monster_walk.png", 4, false, false, 32, 61);
    if (global.moon_enemy_spr_walk < 0) global.moon_enemy_spr_walk = sprite_add("datafiles/moon_monster_walk.png", 4, false, false, 32, 61);
    global.moon_enemy_spr_idle = global.moon_enemy_spr_walk;

    global.moon_enemy_spr_attack = sprite_add("moon_monster_attack.png", 4, false, false, 32, 61);
    if (global.moon_enemy_spr_attack < 0) global.moon_enemy_spr_attack = sprite_add("datafiles/moon_monster_attack.png", 4, false, false, 32, 61);

    global.moon_enemy_spr_death = sprite_add("moon_monster_death.png", 4, false, false, 32, 61);
    if (global.moon_enemy_spr_death < 0) global.moon_enemy_spr_death = sprite_add("datafiles/moon_monster_death.png", 4, false, false, 32, 61);

    // Mantém um fallback caso algum arquivo de arte não seja encontrado.
    if (global.moon_enemy_spr_idle < 0) global.moon_enemy_spr_idle = spr_monstro;
    if (global.moon_enemy_spr_walk < 0) global.moon_enemy_spr_walk = spr_monstro;
    if (global.moon_enemy_spr_attack < 0) global.moon_enemy_spr_attack = spr_monstro;
    if (global.moon_enemy_spr_death < 0) global.moon_enemy_spr_death = spr_monstro;

    global.moon_enemy_animations_ready = true;
}

/// @function scr_enemy_setup(_enemy)
/// Inicializa atributos, aparência e comportamento do inimigo.
function scr_enemy_setup(_enemy)
{
    scr_load_enemy_animations();

    _enemy.hp_max = 55;
    _enemy.ouro_drop = 10;
    _enemy.essencia_drop = 3;
    _enemy.xp_drop = 8;
    _enemy.move_speed = 1.2;
    _enemy.stop_distance = 112;
    _enemy.attack_damage = 4;
    _enemy.resistencia_fogo = false;
    _enemy.resistencia_gelo = false;

    if (_enemy.object_index == obj_monstro1_2)
    {
        _enemy.hp_max = 82;
        _enemy.ouro_drop = 16;
        _enemy.essencia_drop = 5;
        _enemy.xp_drop = 13;
        _enemy.move_speed = 1.35;
        _enemy.attack_damage = 6;
        _enemy.resistencia_fogo = true;
    }
    else if (_enemy.object_index == obj_monstro1_3)
    {
        _enemy.hp_max = 118;
        _enemy.ouro_drop = 24;
        _enemy.essencia_drop = 8;
        _enemy.xp_drop = 20;
        _enemy.move_speed = 1.5;
        _enemy.attack_damage = 8;
        _enemy.resistencia_gelo = true;
    }

    _enemy.hp = _enemy.hp_max;
    _enemy.ultimo_atacante = noone;
    _enemy.ultimo_elemento = "nenhum";
    _enemy.flash_hit = 0;
    _enemy.anim_hit = 0;
    _enemy.anim_shake = 0;
    _enemy.anim_clock = random(6.28);
    _enemy.anim_state = "idle";
    _enemy.morrendo = false;
    _enemy.death_hold = 0;
    _enemy.spawn_timer = 28;
    _enemy.enemy_attack_cooldown = irandom_range(45, 85);
    _enemy.enemy_attack_timer = 0;

    _enemy.sprite_index = global.moon_enemy_spr_idle;
    _enemy.image_index = 0;
    _enemy.image_speed = 0.045;
    _enemy.image_xscale = 2;
    _enemy.image_yscale = 2;

    var _player = instance_find(obj_player, 0);
    if (instance_exists(_player))
    {
        _enemy.image_xscale = (_player.x > _enemy.x) ? 2 : -2;
    }
}

/// @function scr_nearest_enemy(_x, _y)
/// Procura o inimigo vivo mais próximo entre as três famílias atuais.
function scr_nearest_enemy(_x, _y)
{
    var _best = noone;
    var _best_dist = 1000000000;

    var _enemy = instance_nearest(_x, _y, obj_monstro1);
    if (_enemy != noone && _enemy.hp > 0 && !_enemy.morrendo)
    {
        _best = _enemy;
        _best_dist = point_distance(_x, _y, _enemy.x, _enemy.y);
    }

    _enemy = instance_nearest(_x, _y, obj_monstro1_2);
    if (_enemy != noone && _enemy.hp > 0 && !_enemy.morrendo)
    {
        var _dist_guardian = point_distance(_x, _y, _enemy.x, _enemy.y);
        if (_dist_guardian < _best_dist)
        {
            _best = _enemy;
            _best_dist = _dist_guardian;
        }
    }

    _enemy = instance_nearest(_x, _y, obj_monstro1_3);
    if (_enemy != noone && _enemy.hp > 0 && !_enemy.morrendo)
    {
        var _dist_elite = point_distance(_x, _y, _enemy.x, _enemy.y);
        if (_dist_elite < _best_dist)
        {
            _best = _enemy;
            _best_dist = _dist_elite;
        }
    }

    return _best;
}

/// @function scr_apply_damage(_enemy, _attacker, _amount, _element)
/// Aplica dano e registra o responsável pelo golpe.
function scr_apply_damage(_enemy, _attacker, _amount, _element)
{
    if (!instance_exists(_enemy) || _enemy.morrendo || _amount <= 0) return;

    var _final = _amount;
    if (_element == "fogo" && _enemy.resistencia_fogo) _final = round(_final * 0.5);
    if (_element == "gelo" && _enemy.resistencia_gelo) _final = round(_final * 0.5);

    _enemy.hp = max(0, _enemy.hp - max(1, _final));
    _enemy.ultimo_atacante = _attacker;
    _enemy.ultimo_elemento = _element;
    _enemy.flash_hit = 8;
    _enemy.anim_hit = 8;
    _enemy.anim_shake = 5;
}

/// @function scr_enemy_death(_enemy)
/// Toca a animação real de desintegração e traz outro inimigo pela borda da sala.
function scr_enemy_death(_enemy)
{
    if (!instance_exists(_enemy)) return;

    if (!_enemy.morrendo)
    {
        _enemy.morrendo = true;
        _enemy.anim_state = "death";
        _enemy.death_hold = 0;
        _enemy.sprite_index = global.moon_enemy_spr_death;
        _enemy.image_index = 0;
        _enemy.image_speed = 0.24;

        var _player = _enemy.ultimo_atacante;
        if (instance_exists(_player))
        {
            _player.ouro += _enemy.ouro_drop;
            _player.essencia += _enemy.essencia_drop;
            scr_player_gain_xp(_player, _enemy.xp_drop);
            _player.kills++;
        }
    }

    // A animação tem quatro quadros; depois segura o último por alguns instantes.
    if (_enemy.image_index >= _enemy.image_number - 1)
    {
        _enemy.image_index = _enemy.image_number - 1;
        _enemy.image_speed = 0;
        _enemy.death_hold++;
    }

    if (_enemy.death_hold >= 32)
    {
        var _player_now = instance_find(obj_player, 0);
        var _spawn_x = room_width * 0.75;
        var _spawn_y = room_height - 32;

        if (instance_exists(_player_now))
        {
            // Surge na metade oposta da sala, mas já visível para o jogador acompanhar a aproximação.
            var _spawn_direction = (_player_now.x < room_width * 0.5) ? 1 : -1;
            _spawn_x = clamp(
                _player_now.x + _spawn_direction * random_range(480, 600),
                64,
                room_width - 64
            );
            _spawn_y = clamp(_player_now.y, 100, room_height - 24);
        }

        // Alterna as famílias para que não reapareça sempre o mesmo inimigo.
        var _next_type = choose(obj_monstro1, obj_monstro1_2, obj_monstro1_3);
        instance_create_layer(_spawn_x, _spawn_y, "Instances", _next_type);
        instance_destroy(_enemy);
    }
}

/// @function scr_enemy_tick(_enemy)
/// Atualiza perseguição, animações e ataques do inimigo.
function scr_enemy_tick(_enemy)
{
    if (!instance_exists(_enemy)) return;

    _enemy.anim_clock += 0.14;
    if (_enemy.flash_hit > 0) _enemy.flash_hit--;
    if (_enemy.anim_hit > 0) _enemy.anim_hit--;
    if (_enemy.anim_shake > 0) _enemy.anim_shake--;
    if (_enemy.spawn_timer > 0) _enemy.spawn_timer--;

    if (_enemy.hp <= 0 || _enemy.morrendo)
    {
        scr_enemy_death(_enemy);
        return;
    }

    var _player = instance_find(obj_player, 0);
    if (!instance_exists(_player)) return;

    // Durante o golpe, o inimigo termina os quadros da animação antes de voltar a perseguir.
    if (_enemy.enemy_attack_timer > 0)
    {
        _enemy.enemy_attack_timer--;
        if (_enemy.image_index >= _enemy.image_number - 1)
        {
            _enemy.image_index = _enemy.image_number - 1;
            _enemy.image_speed = 0;
        }

        if (_enemy.enemy_attack_timer <= 0)
        {
            _enemy.anim_state = "idle";
            _enemy.sprite_index = global.moon_enemy_spr_idle;
            _enemy.image_index = 0;
            _enemy.image_speed = 0.045;
        }
        return;
    }

    var _dist = point_distance(_enemy.x, _enemy.y, _player.x, _player.y);

    if (_dist > _enemy.stop_distance)
    {
        if (_enemy.anim_state != "walk")
        {
            _enemy.anim_state = "walk";
            _enemy.sprite_index = global.moon_enemy_spr_walk;
            _enemy.image_index = 0;
            _enemy.image_speed = 0.2;
        }

        var _direction = point_direction(_enemy.x, _enemy.y, _player.x, _player.y);
        _enemy.x += lengthdir_x(_enemy.move_speed, _direction);
        _enemy.y += lengthdir_y(_enemy.move_speed * 0.35, _direction);
        _enemy.image_xscale = (_player.x > _enemy.x) ? 2 : -2;
    }
    else
    {
        if (_enemy.anim_state != "idle")
        {
            _enemy.anim_state = "idle";
            _enemy.sprite_index = global.moon_enemy_spr_idle;
            _enemy.image_index = 0;
            _enemy.image_speed = 0.045;
        }

        _enemy.enemy_attack_cooldown--;
        if (_enemy.enemy_attack_cooldown <= 0)
        {
            _player.hp = max(0, _player.hp - _enemy.attack_damage);
            _enemy.anim_state = "attack";
            _enemy.sprite_index = global.moon_enemy_spr_attack;
            _enemy.image_index = 0;
            _enemy.image_speed = 0.24;
            _enemy.enemy_attack_timer = 18;
            _enemy.enemy_attack_cooldown = 105;
        }
    }
}

/// @function scr_enemy_draw(_enemy)
/// Desenha o inimigo animado, a aura de surgimento e sua barra de vida.
function scr_enemy_draw(_enemy)
{
    var _dead = _enemy.morrendo;
    var _walk_bob = (_enemy.anim_state == "walk") ? abs(sin(_enemy.anim_clock * 5)) * 1.8 : 0;
    var _pulse = sin(_enemy.anim_clock) * (_dead ? 0 : 1.2);
    var _shake = (_enemy.anim_shake > 0) ? random_range(-2, 2) : 0;
    var _sx = 1 + ((_enemy.anim_state == "walk") ? sin(_enemy.anim_clock * 5) * 0.025 : 0);
    var _sy = 1 - ((_enemy.anim_state == "walk") ? sin(_enemy.anim_clock * 5) * 0.025 : 0);
    var _tint = c_white;

    if (_enemy.object_index == obj_monstro1_2) _tint = make_color_rgb(195, 220, 255);
    if (_enemy.object_index == obj_monstro1_3) _tint = make_color_rgb(215, 175, 255);
    if (_enemy.anim_hit > 0 && !_dead) _tint = make_color_rgb(255, 125, 140);

    if (_enemy.spawn_timer > 0 && !_dead)
    {
        draw_set_alpha((_enemy.spawn_timer / 28) * 0.45);
        draw_set_color(make_color_rgb(90, 190, 255));
        draw_ellipse(_enemy.x - 24, _enemy.y - 8, _enemy.x + 24, _enemy.y + 7, false);
        draw_set_alpha(1);
    }

    draw_sprite_ext(
        _enemy.sprite_index,
        _enemy.image_index,
        _enemy.x + _shake,
        _enemy.y + _pulse - _walk_bob,
        _enemy.image_xscale * _sx,
        _enemy.image_yscale * _sy,
        _dead ? 5 : 0,
        _tint,
        1
    );

    if (!_dead)
    {
        var _bw = 58;
        var _bh = 6;
        var _bx = _enemy.x - _bw * 0.5;
        var _by = _enemy.y - 136;
        var _ratio = clamp(_enemy.hp / _enemy.hp_max, 0, 1);

        draw_set_alpha(0.9);
        draw_set_color(make_color_rgb(12, 12, 18));
        draw_rectangle(_bx - 1, _by - 1, _bx + _bw + 1, _by + _bh + 1, false);

        if (_ratio > 0.5) draw_set_color(make_color_rgb(75, 205, 150));
        else if (_ratio > 0.25) draw_set_color(make_color_rgb(235, 180, 75));
        else draw_set_color(make_color_rgb(225, 75, 95));

        draw_rectangle(_bx, _by, _bx + _bw * _ratio, _by + _bh, false);
        draw_set_alpha(1);
    }

    draw_set_color(c_white);
    draw_set_alpha(1);
}
