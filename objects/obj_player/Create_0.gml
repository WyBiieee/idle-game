// Máquina de estados de animação do personagem.
image_speed=0.12; anim_estado="idle"; anim_timer=0; anim_bob=0; anim_walk_phase=0; anim_facing=1; anim_hurt=0; anim_attack=0; anim_fire=0; anim_ice=0;

// Recursos e progressão do personagem.
ouro = 0;
essencia = 0;
xp = 0;
nivel = 1;
xp_proximo_nivel = scr_xp_required(nivel);

// Atributos: força aumenta dano, vitalidade aumenta vida e arcano fortalece magia.
forca = 0;
vitalidade = 0;
arcano = 0;
pontos_atributo = 0;
kills = 0;

max_hp = 100;
hp = max_hp;

// Combate automático.
tempo_ataque = 60;
contador_ataque = 0;

// Habilidades mágicas.
cooldown_fogo = 0;
cooldown_gelo = 0;
tempo_recarga_fogo = 180;
tempo_recarga_gelo = 240;
custo_fogo = 10;
custo_gelo = 14;

// Cada arma mantém seu próprio nível e custo.
armas = [
    { nome: "Espada lunar", tipo: "corpo a corpo", mult_base: 2.0, mult_melhoria: 0.5, nivel: 1, custo_base: 50, alcance: 145, intervalo: 52, area: 0 },
    { nome: "SCAR", tipo: "distância", mult_base: 7.0, mult_melhoria: 1.0, nivel: 1, custo_base: 75, alcance: 340, intervalo: 40, area: 0 },
    { nome: "Adagas gêmeas", tipo: "corpo a corpo", mult_base: 1.5, mult_melhoria: 0.4, nivel: 1, custo_base: 65, alcance: 112, intervalo: 30, area: 0 },
    { nome: "Canhão lunar", tipo: "pesada", mult_base: 12.0, mult_melhoria: 1.8, nivel: 1, custo_base: 150, alcance: 285, intervalo: 88, area: 105 }
];

indice_arma = 0;
arma_equipada = armas[indice_arma];

function proxima_arma()
{
    indice_arma = (indice_arma + 1) mod array_length(armas);
    arma_equipada = armas[indice_arma];
}

function dano_jogador()
{
    return 5 + (nivel - 1) * 2 + forca * 3;
}

function mult_arma(_arma)
{
    return _arma.mult_base + (_arma.nivel - 1) * _arma.mult_melhoria;
}

function dano_arma(_arma)
{
    return round(dano_jogador() * mult_arma(_arma));
}

function custo_melhoria(_arma)
{
    return ceil(_arma.custo_base * power(1.35, _arma.nivel - 1));
}

function melhorar_arma(_arma)
{
    var _custo = custo_melhoria(_arma);
    if (ouro < _custo) return false;

    ouro -= _custo;
    _arma.nivel++;
    return true;
}

// Estado global do ciclo de ondas e contratos. Persiste entre as salas.
if (!variable_global_exists("moon_wave")) global.moon_wave = 1;
if (!variable_global_exists("moon_wave_kills")) global.moon_wave_kills = 0;
if (!variable_global_exists("moon_wave_goal")) global.moon_wave_goal = 5;
if (!variable_global_exists("moon_spawn_queue")) global.moon_spawn_queue = 0;
if (!variable_global_exists("moon_spawn_timer")) global.moon_spawn_timer = 75;
if (!variable_global_exists("moon_wave_banner")) global.moon_wave_banner = 0;
if (!variable_global_exists("moon_contract_kills")) global.moon_contract_kills = 0;
if (!variable_global_exists("moon_contract_target")) global.moon_contract_target = 10;
if (!variable_global_exists("moon_contracts_completed")) global.moon_contracts_completed = 0;
if (!variable_global_exists("moon_last_reward")) global.moon_last_reward = "";

// Esquiva e invulnerabilidade curta para dar uma resposta ativa ao combate.
dash_timer = 0;
dash_cooldown = 0;
dash_direction = 1;
invulnerable_timer = 0;

// Recupera o progresso salvo, se existir, e migra saves antigos.
scr_load_game(id);
scr_player_migrate_weapon_stats(id);
arma_equipada = armas[indice_arma];
contador_ataque = 0;

scr_music_start();
