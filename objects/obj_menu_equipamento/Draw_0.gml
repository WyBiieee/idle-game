draw_set_font(fnt_principal);

// Botão de acesso ao menu.
if (botao(1120, 20, 1325, 62, "PERSONAGEM"))
{
    aberto = !aberto;
}

if (aberto)
{
    var _p = instance_find(obj_player, 0);

    if (instance_exists(_p))
    {
        var _a = _p.arma_equipada;
        var _next_index = (_p.indice_arma + 1) mod array_length(_p.armas);
        var _next_weapon = _p.armas[_next_index];

        // Painel.
        draw_set_alpha(0.96);
        draw_set_color(make_color_rgb(12, 15, 28));
        draw_roundrect(300, 70, 1065, 690, false);
        draw_set_alpha(1);
        draw_set_color(make_color_rgb(80, 105, 160));
        draw_roundrect(300, 70, 1065, 690, true);
        draw_set_color(c_white);

        draw_text(335, 95, "MOON // STATUS DO OPERADOR");
        draw_text(335, 140, "Nível " + string(_p.nivel) + "    XP " + string(_p.xp) + " / " + string(_p.xp_proximo_nivel));
        draw_text(335, 170, "Vida: " + string(_p.hp) + " / " + string(_p.max_hp));
        draw_text(335, 200, "Ouro: " + string(_p.ouro) + "    Essência: " + string(_p.essencia));
        draw_text(335, 230, "Inimigos derrotados: " + string(_p.kills));

        draw_text(335, 285, "ARMA EQUIPADA");
        draw_text(335, 315, _a.nome + "  |  Nível " + string(_a.nivel));
        draw_text(335, 345, "Dano: " + string(_p.dano_arma(_a)) + "  |  Melhoria: " + string(_p.custo_melhoria(_a)) + " ouro");

        if (botao(335, 385, 610, 430, "MELHORAR ARMA"))
        {
            _p.melhorar_arma(_a);
        }

        draw_text(650, 315, "Próxima: " + _next_weapon.nome);
        draw_text(650, 345, "Dano: " + string(_p.dano_arma(_next_weapon)));
        if (botao(650, 385, 925, 430, "TROCAR ARMA"))
        {
            _p.proxima_arma();
        }

        draw_text(335, 470, "ATRIBUTOS  |  Pontos disponíveis: " + string(_p.pontos_atributo));
        draw_text(335, 505, "Força: " + string(_p.forca) + "  (+3 dano por ponto)");
        if (botao(700, 495, 790, 530, "+ FOR"))
            scr_player_spend_attribute(_p, "forca");

        draw_text(335, 545, "Vitalidade: " + string(_p.vitalidade) + "  (+15 vida por ponto)");
        if (botao(700, 535, 790, 570, "+ VIT"))
            scr_player_spend_attribute(_p, "vitalidade");

        draw_text(335, 585, "Arcano: " + string(_p.arcano) + "  (fortalece magia)");
        if (botao(700, 575, 790, 610, "+ ARC"))
            scr_player_spend_attribute(_p, "arcano");

        draw_text(835, 470, "HABILIDADES");
        draw_text(835, 505, "Q - Fogo: " + string(_p.custo_fogo) + " essência");
        draw_text(835, 535, "W - Gelo: " + string(_p.custo_gelo) + " essência");
        draw_text(835, 585, "S - Salvar jogo");

        if (botao(835, 625, 1015, 665, "SALVAR"))
        {
            if (scr_save_game(_p)) show_debug_message("Moon: jogo salvo.");
        }
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
