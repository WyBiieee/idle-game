if (keyboard_check_pressed(ord("V"))) scr_music_toggle();

// Recargas e temporizadores defensivos.
contador_ataque = max(0, contador_ataque - 1);
cooldown_fogo = max(0, cooldown_fogo - 1);
cooldown_gelo = max(0, cooldown_gelo - 1);
dash_cooldown = max(0, dash_cooldown - 1);
invulnerable_timer = max(0, invulnerable_timer - 1);

// Movimento horizontal. Espaço executa uma esquiva curta com invulnerabilidade.
var _right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var _dir = _right - _left;

if (keyboard_check_pressed(vk_space) && dash_cooldown <= 0)
{
    dash_direction = (_dir != 0) ? sign(_dir) : anim_facing;
    if (dash_direction == 0) dash_direction = 1;

    dash_timer = 9;
    dash_cooldown = 78;
    invulnerable_timer = 18;
    anim_estado = "dash";
    anim_timer = 9;
}

if (dash_timer > 0)
{
    x = clamp(x + dash_direction * 8.5, 48, room_width - 48);
    anim_facing = dash_direction;
    anim_walk_phase += 0.48;
    dash_timer--;
    _dir = 0;
}
else if (_dir != 0)
{
    x = clamp(x + _dir * 3.2, 48, room_width - 48);
    anim_facing = sign(_dir);
    anim_walk_phase += 0.28;
}

anim_bob += 0.12;
anim_timer = max(0, anim_timer - 1);
anim_hurt = max(0, anim_hurt - 1);
anim_attack = max(0, anim_attack - 1);
anim_fire = max(0, anim_fire - 1);
anim_ice = max(0, anim_ice - 1);

if (anim_timer <= 0)
    anim_estado = (_dir != 0) ? "walk" : "idle";

image_speed = (_dir != 0) ? 0.24 : 0.12;
image_xscale = 1.5 * anim_facing;

// Ataque automático respeita o perfil da arma equipada.
if (contador_ataque <= 0 && dash_timer <= 0)
{
    var _target = scr_nearest_enemy(x, y);
    var _weapon = arma_equipada;

    if (instance_exists(_target) && point_distance(x, y, _target.x, _target.y) <= _weapon.alcance)
    {
        var _damage = dano_arma(_weapon);
        var _owner = id;

        anim_facing = sign(_target.x - x);
        if (anim_facing == 0) anim_facing = 1;

        image_xscale = 1.5 * anim_facing;
        anim_estado = "attack";
        anim_timer = 12;
        anim_attack = 12;

        scr_apply_damage(_target, _owner, _damage, "fisico");

        // O Canhão lunar causa dano menor em alvos próximos do impacto.
        if (_weapon.area > 0)
        {
            var _splash = round(_damage * 0.42);

            with (obj_monstro1)
            {
                if (id != _target && !morrendo && point_distance(x, y, _target.x, _target.y) <= _weapon.area)
                    scr_apply_damage(id, _owner, _splash, "fisico");
            }
            with (obj_monstro1_2)
            {
                if (id != _target && !morrendo && point_distance(x, y, _target.x, _target.y) <= _weapon.area)
                    scr_apply_damage(id, _owner, _splash, "fisico");
            }
            with (obj_monstro1_3)
            {
                if (id != _target && !morrendo && point_distance(x, y, _target.x, _target.y) <= _weapon.area)
                    scr_apply_damage(id, _owner, _splash, "fisico");
            }
        }
    }

    contador_ataque = _weapon.intervalo;
}

// Q: explosão de fogo em uma área ao redor do jogador.
// Aplica queimadura por alguns segundos; não atinge inimigos do outro lado da sala.
if (keyboard_check_pressed(ord("Q")) && cooldown_fogo <= 0 && essencia >= custo_fogo)
{
    essencia -= custo_fogo;
    cooldown_fogo = tempo_recarga_fogo;
    anim_estado = "fire";
    anim_timer = 30;
    anim_fire = 30;

    var _fire_damage = round(18 + arcano * 5 + nivel * 2);
    var _owner_fire = id;
    var _fire_radius = 285;

    with (obj_monstro1)
        if (!morrendo && point_distance(x, y, _owner_fire.x, _owner_fire.y) <= _fire_radius)
            scr_apply_damage(id, _owner_fire, _fire_damage, "fogo");
    with (obj_monstro1_2)
        if (!morrendo && point_distance(x, y, _owner_fire.x, _owner_fire.y) <= _fire_radius)
            scr_apply_damage(id, _owner_fire, _fire_damage, "fogo");
    with (obj_monstro1_3)
        if (!morrendo && point_distance(x, y, _owner_fire.x, _owner_fire.y) <= _fire_radius)
            scr_apply_damage(id, _owner_fire, _fire_damage, "fogo");
}

// W: descarga de gelo em uma área menor; causa dano e reduz a velocidade dos alvos.
if (keyboard_check_pressed(ord("W")) && cooldown_gelo <= 0 && essencia >= custo_gelo)
{
    essencia -= custo_gelo;
    cooldown_gelo = tempo_recarga_gelo;
    anim_estado = "ice";
    anim_timer = 36;
    anim_ice = 36;

    var _ice_damage = round(28 + arcano * 7 + nivel * 3);
    var _owner_ice = id;
    var _ice_radius = 245;

    with (obj_monstro1)
        if (!morrendo && point_distance(x, y, _owner_ice.x, _owner_ice.y) <= _ice_radius)
            scr_apply_damage(id, _owner_ice, _ice_damage, "gelo");
    with (obj_monstro1_2)
        if (!morrendo && point_distance(x, y, _owner_ice.x, _owner_ice.y) <= _ice_radius)
            scr_apply_damage(id, _owner_ice, _ice_damage, "gelo");
    with (obj_monstro1_3)
        if (!morrendo && point_distance(x, y, _owner_ice.x, _owner_ice.y) <= _ice_radius)
            scr_apply_damage(id, _owner_ice, _ice_damage, "gelo");
}

// S: salva manualmente a progressão.
if (keyboard_check_pressed(ord("S")))
{
    if (scr_save_game(id)) show_debug_message("Moon: jogo salvo.");
}

// Derrota: mantém o jogador no combate, mas aplica uma pequena penalidade.
if (hp <= 0)
{
    anim_estado = "hurt";
    anim_timer = 18;
    anim_hurt = 18;
    hp = max_hp;
    ouro = floor(ouro * 0.9);
    invulnerable_timer = 90;
    show_debug_message("Você foi derrotado. Perdeu 10% do ouro.");
}

// E alterna entre as três regiões; o personagem e a progressão são persistentes.
if (keyboard_check_pressed(ord("E")))
{
    if (room == Room1) room_goto(Room2);
    else if (room == Room2) room_goto(Room3);
    else room_goto(Room1);
}
