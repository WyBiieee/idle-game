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
}

/// @function scr_enemy_death(_enemy)
/// Entrega recompensas, recria o mesmo tipo de inimigo e encerra a instância derrotada.
function scr_enemy_death(_enemy)
{
    if (!instance_exists(_enemy) || _enemy.hp > 0 || _enemy.morrendo) return;

    _enemy.morrendo = true;
    var _player = _enemy.ultimo_atacante;

    if (instance_exists(_player))
    {
        _player.ouro += _enemy.ouro_drop;
        _player.essencia += _enemy.essencia_drop;
        scr_player_gain_xp(_player, _enemy.xp_drop);
        _player.kills++;
    }

    var _spawn_x = _enemy.x;
    var _spawn_y = _enemy.y;
    var _enemy_type = _enemy.object_index;

    instance_create_layer(_spawn_x, _spawn_y, "Instances", _enemy_type);
    instance_destroy(_enemy);
}

/// @function scr_enemy_tick(_enemy)
/// Rotina comum de atualização para todos os inimigos.
function scr_enemy_tick(_enemy)
{
    if (!instance_exists(_enemy)) return;
    if (_enemy.flash_hit > 0) _enemy.flash_hit--;
    if (_enemy.hp <= 0) scr_enemy_death(_enemy);
}
