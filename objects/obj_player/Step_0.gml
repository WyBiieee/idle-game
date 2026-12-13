// Atualiza recargas.
contador_ataque = max(0, contador_ataque - 1);
cooldown_fogo = max(0, cooldown_fogo - 1);
cooldown_gelo = max(0, cooldown_gelo - 1);

// Ataque automático: escolhe apenas o inimigo vivo mais próximo.
if (contador_ataque <= 0)
{
    var _target = scr_nearest_enemy(x, y);

    if (instance_exists(_target))
    {
        var _damage = dano_arma(arma_equipada);
        scr_apply_damage(_target, id, _damage, "fisico");
    }

    contador_ataque = tempo_ataque;
}

// Q: explosão de fogo em todos os inimigos.
if (keyboard_check_pressed(ord("Q")) && cooldown_fogo <= 0 && essencia >= custo_fogo)
{
    essencia -= custo_fogo;
    cooldown_fogo = tempo_recarga_fogo;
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
    hp = max_hp;
    ouro = floor(ouro * 0.9);
    show_debug_message("Você foi derrotado. Perdeu 10% do ouro.");
}
