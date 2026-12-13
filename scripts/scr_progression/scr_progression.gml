/// @function scr_xp_required(_level)
/// Retorna a quantidade de XP necessária para alcançar o próximo nível.
function scr_xp_required(_level)
{
    return ceil(100 * power(1.22, max(0, _level - 1)));
}

/// @function scr_player_gain_xp(_player, _amount)
/// Entrega XP e processa todos os níveis ganhos, inclusive quando sobra XP.
function scr_player_gain_xp(_player, _amount)
{
    if (!instance_exists(_player) || _amount <= 0) return;

    _player.xp += _amount;

    while (_player.xp >= _player.xp_proximo_nivel)
    {
        _player.xp -= _player.xp_proximo_nivel;
        _player.nivel++;
        _player.pontos_atributo += 2;
        _player.xp_proximo_nivel = scr_xp_required(_player.nivel);

        // A evolução recupera parte da vida e fortalece o personagem.
        _player.max_hp += 10;
        _player.hp = min(_player.max_hp, _player.hp + 20);
    }
}

/// @function scr_player_spend_attribute(_player, _attribute)
/// Compra um ponto de atributo se houver pontos disponíveis.
function scr_player_spend_attribute(_player, _attribute)
{
    if (!instance_exists(_player) || _player.pontos_atributo <= 0) return false;

    switch (_attribute)
    {
        case "forca":
            _player.forca++;
        break;

        case "vitalidade":
            _player.vitalidade++;
            _player.max_hp += 15;
            _player.hp += 15;
        break;

        case "arcano":
            _player.arcano++;
        break;

        default:
            return false;
    }

    _player.pontos_atributo--;
    return true;
}


/// @function scr_player_migrate_weapon_stats(_player)
/// Adiciona alcance, cadência e área a saves antigos sem apagar sua progressão.
function scr_player_migrate_weapon_stats(_player)
{
    if (!instance_exists(_player)) return;

    var _ranges = [145, 340, 112, 285];
    var _intervals = [52, 40, 30, 88];
    var _areas = [0, 0, 0, 105];

    for (var i = 0; i < array_length(_player.armas); i++)
    {
        var _weapon = _player.armas[i];

        if (!variable_struct_exists(_weapon, "alcance"))
            _weapon.alcance = _ranges[i];

        if (!variable_struct_exists(_weapon, "intervalo"))
            _weapon.intervalo = _intervals[i];

        if (!variable_struct_exists(_weapon, "area"))
            _weapon.area = _areas[i];
    }
}
