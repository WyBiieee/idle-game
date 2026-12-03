//define a fonte com acentos antes de desenhar qualquer texto
draw_set_font(fnt_principal);

//botão que abre e fecha o menu (fica sempre visível)
if (botao(1000, 400, 1150, 450, "EQUIPAMENTO"))
{
    //inverte entre aberto e fechado
    aberto = !aberto;
}

//só desenha o resto se o menu estiver aberto
if (aberto)
{
    //guarda o jogador e a arma equipada em variáveis curtas
    var _p = obj_player;
    var _a = _p.arma_equipada;

    //calcula qual é a próxima arma da lista (a que o botão vai equipar)
    var _prox = (_p.indice_arma + 1) mod array_length(_p.armas);
    var _arma_prox = _p.armas[_prox];

    //muda a cor para um cinza escuro
    draw_set_color(make_color_rgb(30, 30, 35));

    //desenha o painel do menu
    draw_rectangle(400, 100, 900, 550, false);

    //volta a cor para branco
    draw_set_color(c_white);

    //título do menu
    draw_text(430, 130, "EQUIPAMENTO");

    //mostra o nome e o nível da arma equipada
    draw_text(430, 180, _a.nome + "  (Nível " + string(_a.nivel) + ")");

    //mostra o dano atual da arma
    draw_text(430, 205, "Dano: " + string(_p.dano_arma(_a)));

    //mostra a quantidade de essência
    draw_text(430, 230, "Essência: " + string(_p.essencia));

    //mostra o custo da próxima melhoria
    draw_text(430, 255, "Próxima melhoria: " + string(_p.custo_melhoria(_a)) + " Ouro");

    //botão de melhorar a arma equipada
    if (botao(430, 290, 650, 340, "MELHORAR " + string_upper(_a.nome)))
    {
        //tenta melhorar (a função confere se tem ouro)
        _p.melhorar_arma(_a);
    }

    //mostra qual é a próxima arma e o dano dela
    draw_text(430, 390, "Próxima arma: " + _arma_prox.nome);
    draw_text(430, 415, "Dano: " + string(_p.dano_arma(_arma_prox)));

    //botão de trocar para a próxima arma
    if (botao(430, 450, 650, 500, "TROCAR PARA " + string_upper(_arma_prox.nome)))
    {
        //equipa a próxima arma da lista
        _p.proxima_arma();
    }
}