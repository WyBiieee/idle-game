// Atualiza recargas de combate.
contador_ataque = max(0, contador_ataque - 1);
cooldown_fogo = max(0, cooldown_fogo - 1);
cooldown_gelo = max(0, cooldown_gelo - 1);

// Movimento lateral e atualização da máquina de estados.
var _right=keyboard_check(vk_right)||keyboard_check(ord("D"));
var _left=keyboard_check(vk_left)||keyboard_check(ord("A"));
var _dir=_right-_left;
if(_dir!=0){x=clamp(x+_dir*3.2,48,room_width-48);anim_facing=sign(_dir);anim_walk_phase+=0.28;}
anim_bob+=0.12; anim_timer=max(0,anim_timer-1); anim_hurt=max(0,anim_hurt-1); anim_attack=max(0,anim_attack-1); anim_fire=max(0,anim_fire-1); anim_ice=max(0,anim_ice-1);
if(anim_timer<=0) anim_estado=(_dir!=0)?"walk":"idle";
image_speed=(_dir!=0)?0.24:0.12; image_xscale=1.5*anim_facing;

// Ataque automático: escolhe apenas o inimigo vivo mais próximo.
if (contador_ataque <= 0)
{
    var _target = scr_nearest_enemy(x, y);

    if (instance_exists(_target) && point_distance(x, y, _target.x, _target.y) <= 230)
    {
        var _damage = dano_arma(arma_equipada);
        anim_facing=sign(_target.x-x); if(anim_facing==0) anim_facing=1; image_xscale=1.5*anim_facing; anim_estado="attack"; anim_timer=12; anim_attack=12;
        scr_apply_damage(_target, id, _damage, "fisico");
    }

    contador_ataque = tempo_ataque;
}

// Q: explosão de fogo em todos os inimigos.
if (keyboard_check_pressed(ord("Q")) && cooldown_fogo <= 0 && essencia >= custo_fogo)
{
    essencia -= custo_fogo;
    cooldown_fogo = tempo_recarga_fogo;
    anim_estado="fire"; anim_timer=30; anim_fire=30;
    var _fire_damage = round((18 + arcano * 5 + nivel * 2) * 1.0);

    with (obj_monstro1) scr_apply_damage(id, other, _fire_damage, "fogo");
    with (obj_monstro1_2) scr_apply_damage(id, other, _fire_damage, "fogo");
    with (obj_monstro1_3) scr_apply_damage(id, other, _fire_damage, "fogo");
}

// W: descarga de gelo mais forte, com recarga maior.
if (keyboard_check_pressed(ord("W")) && cooldown_gelo <= 0 && essencia >= custo_gelo)
{
    essencia -= custo_gelo;
    cooldown_gelo = tempo_recarga_gelo;
    anim_estado="ice"; anim_timer=36; anim_ice=36;
    var _ice_damage = round(28 + arcano * 7 + nivel * 3);

    with (obj_monstro1) scr_apply_damage(id, other, _ice_damage, "gelo");
    with (obj_monstro1_2) scr_apply_damage(id, other, _ice_damage, "gelo");
    with (obj_monstro1_3) scr_apply_damage(id, other, _ice_damage, "gelo");
}

// S: salva manualmente a progressão.
if (keyboard_check_pressed(ord("S")))
{
    if (scr_save_game(id)) show_debug_message("Moon: jogo salvo.");
}

// Recuperação simples para evitar bloqueio permanente após perder toda a vida.
if (hp <= 0)
{
    anim_estado="hurt"; anim_timer=18; anim_hurt=18; hp=max_hp;
    ouro = floor(ouro * 0.9);
    show_debug_message("Você foi derrotado. Perdeu 10% do ouro.");
}

// Viagem entre regiões. O personagem é persistente e mantém seus recursos.
if (keyboard_check_pressed(ord("E")))
{
    if (room == Room1) room_goto(Room2);
    else if (room == Room2) room_goto(Room3);
    else room_goto(Room1);
}
