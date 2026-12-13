/// @function scr_save_game(_player)
/// Salva os dados de progressão em um arquivo local JSON.
function scr_save_game(_player)
{
    if (!instance_exists(_player)) return false;

    var _data = {
        version: 2,
        ouro: _player.ouro,
        essencia: _player.essencia,
        xp: _player.xp,
        nivel: _player.nivel,
        xp_proximo_nivel: _player.xp_proximo_nivel,
        hp: _player.hp,
        max_hp: _player.max_hp,
        forca: _player.forca,
        vitalidade: _player.vitalidade,
        arcano: _player.arcano,
        pontos_atributo: _player.pontos_atributo,
        kills: _player.kills,
        indice_arma: _player.indice_arma,
        armas: _player.armas,
        onda: global.moon_wave,
        abates_onda: global.moon_wave_kills,
        objetivo_onda: global.moon_wave_goal,
        abates_contrato: global.moon_contract_kills,
        contratos_concluidos: global.moon_contracts_completed
    };

    var _file = file_text_open_write("moon_save.json");
    if (_file < 0) return false;

    file_text_write_string(_file, json_stringify(_data));
    file_text_close(_file);
    return true;
}

/// @function scr_load_game(_player)
/// Carrega o arquivo JSON, validando sua existência e versão.
function scr_load_game(_player)
{
    if (!instance_exists(_player) || !file_exists("moon_save.json")) return false;

    var _file = file_text_open_read("moon_save.json");
    if (_file < 0) return false;

    var _json = file_text_read_string(_file);
    file_text_close(_file);

    var _data = json_parse(_json);
    if (!is_struct(_data) || !variable_struct_exists(_data, "version") || _data.version < 1 || _data.version > 2) return false;

    _player.ouro = _data.ouro;
    _player.essencia = _data.essencia;
    _player.xp = _data.xp;
    _player.nivel = _data.nivel;
    _player.xp_proximo_nivel = _data.xp_proximo_nivel;
    _player.hp = _data.hp;
    _player.max_hp = _data.max_hp;
    _player.forca = _data.forca;
    _player.vitalidade = _data.vitalidade;
    _player.arcano = _data.arcano;
    _player.pontos_atributo = _data.pontos_atributo;
    _player.kills = _data.kills;
    _player.armas = _data.armas;
    _player.indice_arma = clamp(_data.indice_arma, 0, array_length(_player.armas) - 1);
    _player.arma_equipada = _player.armas[_player.indice_arma];
    scr_player_migrate_weapon_stats(_player);

    // Saves antigos (v1) começam na primeira onda; os novos restauram o ciclo.
    if (_data.version >= 2)
    {
        global.moon_wave = _data.onda;
        global.moon_wave_kills = _data.abates_onda;
        global.moon_wave_goal = _data.objetivo_onda;
        global.moon_contract_kills = _data.abates_contrato;
        global.moon_contracts_completed = _data.contratos_concluidos;
    }

    return true;
}
