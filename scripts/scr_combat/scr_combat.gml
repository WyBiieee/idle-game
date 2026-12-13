/// @function scr_nearest_enemy(_x, _y)
/// Procura o inimigo vivo mais próximo entre as três famílias atuais.
function scr_nearest_enemy(_x, _y)
{
    var _best = noone;
    var _best_dist = 1000000000;

    var _enemy = instance_nearest(_x, _y, obj_monstro1);
    if (_enemy != noone && _enemy.hp > 0)
    {
        _best = _enemy;
        _best_dist = point_distance(_x, _y, _enemy.x, _enemy.y);
    }

    _enemy = instance_nearest(_x, _y, obj_monstro1_2);
    if (_enemy != noone && _enemy.hp > 0)
    {
        var _dist_guardian = point_distance(_x, _y, _enemy.x, _enemy.y);
        if (_dist_guardian < _best_dist)
        {
            _best = _enemy;
            _best_dist = _dist_guardian;
        }
    }

    _enemy = instance_nearest(_x, _y, obj_monstro1_3);
    if (_enemy != noone && _enemy.hp > 0)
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
    if (!instance_exists(_enemy) || _amount <= 0) return;

    var _final = _amount;
    if (_element == "fogo" && _enemy.resistencia_fogo) _final = round(_final * 0.5);
    if (_element == "gelo" && _enemy.resistencia_gelo) _final = round(_final * 0.5);

    _enemy.hp -= max(1, _final);
    _enemy.ultimo_atacante = _attacker;
    _enemy.ultimo_elemento = _element;
    _enemy.flash_hit = 8;
    _enemy.anim_hit = 8;
    _enemy.anim_shake = 5;
}

/// @function scr_enemy_death(_enemy)
/// Entrega recompensas, recria o mesmo tipo de inimigo e encerra a instância derrotada.
function scr_enemy_death(_enemy)
{
    if (!instance_exists(_enemy) || _enemy.hp > 0) return;
    if (!_enemy.morrendo)
    {
        _enemy.morrendo = true;
        _enemy.death_timer = 24;
        var _player = _enemy.ultimo_atacante;
        if (instance_exists(_player))
        {
            _player.ouro += _enemy.ouro_drop;
            _player.essencia += _enemy.essencia_drop;
            scr_player_gain_xp(_player, _enemy.xp_drop);
            _player.kills++;
        }
    }
    _enemy.death_timer = max(0, _enemy.death_timer - 1);
    if (_enemy.death_timer <= 0)
    {
        var _spawn_x = _enemy.x; var _spawn_y = _enemy.y; var _enemy_type = _enemy.object_index;
        instance_create_layer(_spawn_x, _spawn_y, "Instances", _enemy_type);
        instance_destroy(_enemy);
    }
}

/// @function scr_enemy_tick(_enemy)
/// Rotina comum de atualização para todos os inimigos.
function scr_enemy_tick(_enemy)
{
    if (!instance_exists(_enemy)) return;
    if (_enemy.flash_hit > 0) _enemy.flash_hit--;
    if (_enemy.anim_hit > 0) _enemy.anim_hit--;
    if (_enemy.anim_shake > 0) _enemy.anim_shake--;
    _enemy.anim_clock += 0.12;
    if (_enemy.hp <= 0) scr_enemy_death(_enemy);
}

/// @function scr_enemy_draw(_enemy)
/// Renderiza idle, impacto, morte e barra de vida.
function scr_enemy_draw(_enemy)
{
    var _dead = _enemy.morrendo;
    var _fade = _dead ? clamp(_enemy.death_timer / 24, 0, 1) : 1;
    var _pulse = sin(_enemy.anim_clock) * (_dead ? 0 : 1.8);
    var _shake = (_enemy.anim_shake > 0) ? random_range(-2, 2) : 0;
    var _sx = _dead ? 1 + (1 - _fade) * 0.22 : 1;
    var _sy = _dead ? _fade : 1 + sin(_enemy.anim_clock * 2) * 0.025;
    var _tint = (_enemy.anim_hit > 0) ? make_color_rgb(255, 115, 125) : c_white;
    if (_enemy.object_index == obj_monstro1_2) _tint = (_enemy.anim_hit > 0) ? make_color_rgb(255, 150, 115) : make_color_rgb(205, 220, 255);
    if (_enemy.object_index == obj_monstro1_3) _tint = (_enemy.anim_hit > 0) ? make_color_rgb(255, 115, 160) : make_color_rgb(205, 175, 255);
    draw_sprite_ext(_enemy.sprite_index, _enemy.image_index, _enemy.x + _shake, _enemy.y + _pulse, _enemy.image_xscale * _sx, _enemy.image_yscale * _sy, _dead ? (1 - _fade) * 12 : 0, _tint, _fade);
    if (!_dead)
    {
        var _bw=54; var _bh=6; var _bx=_enemy.x-_bw*0.5; var _by=_enemy.y-48; var _ratio=clamp(_enemy.hp/_enemy.hp_max,0,1);
        draw_set_alpha(0.9); draw_set_color(make_color_rgb(12,12,18)); draw_rectangle(_bx-1,_by-1,_bx+_bw+1,_by+_bh+1,false);
        if(_ratio>0.5) draw_set_color(make_color_rgb(75,205,150)); else if(_ratio>0.25) draw_set_color(make_color_rgb(235,180,75)); else draw_set_color(make_color_rgb(225,75,95));
        draw_rectangle(_bx,_by,_bx+_bw*_ratio,_by+_bh,false); draw_set_alpha(1); draw_set_color(c_white);
    }
}
