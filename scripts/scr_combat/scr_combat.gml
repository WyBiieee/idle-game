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

    // As ondas aumentam a pressão gradualmente sem tornar os primeiros inimigos injustos.
    var _wave = variable_global_exists("moon_wave") ? max(1, global.moon_wave) : 1;
    var _wave_hp_scale = 1 + min(1.8, (_wave - 1) * 0.10);
    var _wave_damage_scale = 1 + min(1.0, (_wave - 1) * 0.055);
    _enemy.hp_max = ceil(_enemy.hp_max * _wave_hp_scale);
    _enemy.attack_damage = ceil(_enemy.attack_damage * _wave_damage_scale);
    _enemy.ouro_drop += floor((_wave - 1) * 1.5);
    _enemy.xp_drop += floor((_wave - 1) * 0.8);

    _enemy.hp = _enemy.hp_max;
    _enemy.burn_timer = 0;
    _enemy.burn_tick = 0;
    _enemy.burn_damage = 0;
    _enemy.ice_timer = 0;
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

    // Fogo deixa queimadura; gelo aplica lentidão. Os efeitos não acumulam infinitamente.
    if (_element == "fogo")
    {
        _enemy.burn_timer = 150;
        _enemy.burn_tick = 0;
        _enemy.burn_damage = max(1, floor(_final * 0.09));
    }
    else if (_element == "gelo")
    {
        _enemy.ice_timer = max(_enemy.ice_timer, 120);
    }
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

            // Progresso da onda.
            global.moon_wave_kills++;
            if (global.moon_wave_kills >= global.moon_wave_goal)
            {
                global.moon_wave++;
                global.moon_wave_kills = 0;
                global.moon_wave_goal += 2;

                var _wave_gold = 30 * global.moon_wave;
                var _wave_essence = 6 + 2 * global.moon_wave;
                _player.ouro += _wave_gold;
                _player.essencia += _wave_essence;
                scr_player_gain_xp(_player, 18 * global.moon_wave);

                global.moon_spawn_queue = min(global.moon_spawn_queue + 2, 10);
                global.moon_wave_banner = 180;
                global.moon_last_reward = "Onda concluída: +" + string(_wave_gold) + " ouro, +" + string(_wave_essence) + " essência";
            }

            // Contrato recorrente de extermínio: objetivo claro além de apenas matar.
            global.moon_contract_kills++;
            if (global.moon_contract_kills >= global.moon_contract_target)
            {
                global.moon_contract_kills = 0;
                global.moon_contracts_completed++;
                var _contract_gold = 100 + global.moon_contracts_completed * 20;
                _player.ouro += _contract_gold;
                _player.essencia += 18;
                scr_player_gain_xp(_player, 35);
                global.moon_wave_banner = 180;
                global.moon_last_reward = "Contrato concluído: +" + string(_contract_gold) + " ouro, +18 essência";
            }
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

        // O diretor de ondas controla o ritmo e escolhe inimigos adequados à região.
        global.moon_spawn_queue = min(global.moon_spawn_queue + 1, 10);
        global.moon_spawn_timer = max(global.moon_spawn_timer, 65);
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

    // Queimadura causa dano periódico; a lentidão do gelo termina sozinha.
    if (_enemy.burn_timer > 0)
    {
        _enemy.burn_timer--;
        _enemy.burn_tick++;

        if (_enemy.burn_tick >= 30)
        {
            _enemy.burn_tick = 0;
            _enemy.hp = max(0, _enemy.hp - _enemy.burn_damage);
            _enemy.flash_hit = 4;
        }
    }
    if (_enemy.ice_timer > 0) _enemy.ice_timer--;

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
        var _slow_multiplier = (_enemy.ice_timer > 0) ? 0.48 : 1;
        _enemy.x += lengthdir_x(_enemy.move_speed * _slow_multiplier, _direction);
        _enemy.y += lengthdir_y(_enemy.move_speed * 0.35 * _slow_multiplier, _direction);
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
            if (_player.invulnerable_timer <= 0)
            {
                _player.hp = max(0, _player.hp - _enemy.attack_damage);
                _player.anim_hurt = 18;
                _player.anim_estado = "hurt";
                _player.anim_timer = 18;
                _player.invulnerable_timer = 30;
            }
            else
            {
                // Impacto bloqueado durante a esquiva: pequeno feedback visual no inimigo.
                _enemy.anim_shake = 4;
            }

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


/// @function scr_enemy_type_for_room()
/// Mantém a composição dos inimigos coerente com a dificuldade de cada região.
function scr_enemy_type_for_room()
{
    var _roll = irandom(99);

    if (room == Room1)
    {
        if (_roll < 82) return obj_monstro1;
        if (global.moon_wave >= 3) return obj_monstro1_2;
        return obj_monstro1;
    }

    if (room == Room2)
    {
        if (_roll < 35) return obj_monstro1;
        if (_roll < 82) return obj_monstro1_2;
        return obj_monstro1_3;
    }

    // A base lunar é a região mais perigosa.
    if (_roll < 28) return obj_monstro1_2;
    return obj_monstro1_3;
}
