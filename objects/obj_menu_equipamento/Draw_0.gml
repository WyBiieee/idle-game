draw_set_font(fnt_principal);
var _p = instance_find(obj_player, 0);

// Barra de navegação: um botão independente para cada sistema.
var _x = 610;
var _y = 18;
var _w = 118;
var _h = 42;
var _gap = 7;
var _tabs = ["PERSONAGEM", "EQUIPAMENTO", "MAGIAS", "ATRIBUTOS", "MELHORIAS", "MISSÕES"];
for (var i = 0; i < array_length(_tabs); i++)
{
    var _bx = _x + i * (_w + _gap);
    if (botao(_bx, _y, _bx + _w, _y + _h, _tabs[i]))
    {
        if (tab_ativa == _tabs[i] && aberto) aberto = false;
        else
        {
            tab_ativa = _tabs[i];
            aberto = true;
        }
    }
}

if (aberto && instance_exists(_p))
{
    // Painel principal.
    draw_set_alpha(0.97);
    draw_set_color(make_color_rgb(9, 13, 27));
    draw_roundrect(610, 72, 1345, 720, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(82, 112, 176));
    draw_roundrect(610, 72, 1345, 720, true);
    draw_set_color(c_white);
    draw_text(640, 92, "MOON // " + tab_ativa);
    draw_set_color(make_color_rgb(100, 180, 255));
    draw_line(635, 126, 1320, 126);
    draw_set_color(c_white);

    if (tab_ativa == "PERSONAGEM")
    {
        draw_text(645, 155, "OPERADOR // NÍVEL " + string(_p.nivel));
        draw_text(645, 195, "XP: " + string(_p.xp) + " / " + string(_p.xp_proximo_nivel));
        draw_text(645, 235, "VIDA: " + string(_p.hp) + " / " + string(_p.max_hp));
        draw_text(645, 275, "OURO: " + string(_p.ouro));
        draw_text(645, 315, "ESSÊNCIA: " + string(_p.essencia));
        draw_text(645, 355, "INIMIGOS DERROTADOS: " + string(_p.kills));
        draw_text(645, 420, "PROGRESSO SALVO LOCALMENTE");
        if (botao(645, 470, 850, 520, "SALVAR JOGO"))
        {
            if (scr_save_game(_p)) show_debug_message("Moon: jogo salvo.");
        }
    }
    else if (tab_ativa == "EQUIPAMENTO")
    {
        var _a = _p.arma_equipada;
        var _next = _p.armas[(_p.indice_arma + 1) mod array_length(_p.armas)];
        draw_text(645, 160, "ARMA EQUIPADA");
        draw_text(645, 205, _a.nome);
        draw_text(645, 245, "NÍVEL: " + string(_a.nivel));
        draw_text(645, 285, "DANO: " + string(_p.dano_arma(_a)));
        draw_text(645, 325, "CUSTO DE MELHORIA: " + string(_p.custo_melhoria(_a)) + " OURO");
        if (botao(645, 375, 875, 425, "MELHORAR ARMA")) _p.melhorar_arma(_a);
        draw_text(645, 475, "PRÓXIMA ARMA: " + _next.nome);
        if (botao(645, 520, 875, 570, "EQUIPAR PRÓXIMA")) _p.proxima_arma();
    }
    else if (tab_ativa == "MAGIAS")
    {
        draw_text(645, 160, "Q // EXPLOSÃO DE FOGO");
        draw_text(645, 200, "Custo: " + string(_p.custo_fogo) + " essência");
        draw_text(645, 235, "Recarga: " + string(ceil(_p.cooldown_fogo / 60)) + "s");
        draw_text(645, 310, "W // DESCARGA DE GELO");
        draw_text(645, 350, "Custo: " + string(_p.custo_gelo) + " essência");
        draw_text(645, 385, "Recarga: " + string(ceil(_p.cooldown_gelo / 60)) + "s");
        draw_text(645, 470, "AUMENTE O ATRIBUTO ARCANO PARA FORTALECER AS MAGIAS.");
    }
    else if (tab_ativa == "ATRIBUTOS")
    {
        draw_text(645, 160, "PONTOS DISPONÍVEIS: " + string(_p.pontos_atributo));
        draw_text(645, 220, "FORÇA: " + string(_p.forca) + " // +3 DANO POR PONTO");
        if (botao(1110, 210, 1290, 252, "+ FORÇA")) scr_player_spend_attribute(_p, "forca");
        draw_text(645, 300, "VITALIDADE: " + string(_p.vitalidade) + " // +15 VIDA POR PONTO");
        if (botao(1110, 290, 1290, 332, "+ VITALIDADE")) scr_player_spend_attribute(_p, "vitalidade");
        draw_text(645, 380, "ARCANO: " + string(_p.arcano) + " // FORTALECE MAGIAS");
        if (botao(1110, 370, 1290, 412, "+ ARCANO")) scr_player_spend_attribute(_p, "arcano");
    }
    else if (tab_ativa == "MELHORIAS")
    {
        draw_text(645, 160, "MELHORIAS DE COMBATE");
        draw_text(645, 205, "Cada arma possui nível e custo próprios.");
        draw_text(645, 245, "Aumente o dano melhorando a arma equipada.");
        draw_text(645, 305, "PRÓXIMO PASSO: MELHORIAS DE ARMADURA E");
        draw_text(645, 340, "SUPLEMENTOS SERÃO ADICIONADOS EM UMA");
        draw_text(645, 375, "ATUALIZAÇÃO FUTURA.");
    }
    else if (tab_ativa == "MISSÕES")
    {
        draw_text(645, 160, "REGISTRO DE OPERAÇÕES");
        draw_text(645, 205, "Inimigos derrotados: " + string(_p.kills));
        draw_text(645, 245, "Regiões descobertas: " + string(room == Room1 ? 1 : (room == Room2 ? 2 : 3)) + " / 3");
        draw_text(645, 310, "SISTEMA DE MISSÕES EM CONSTRUÇÃO.");
        draw_text(645, 350, "NOVAS OPERAÇÕES SERÃO LIBERADAS COM");
        draw_text(645, 385, "A PROGRESSÃO DA CAMPANHA.");
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
