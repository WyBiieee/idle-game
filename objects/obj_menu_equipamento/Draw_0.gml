// verifica se o menu está aberto
if (aberto)
{
    //muda a cor para um cinza escuro
    draw_set_color(make_color_rgb(30, 30, 35));

    //desenha o painel
    draw_rectangle(400, 100, 900, 550, false);

    //volta a cor para branco
    draw_set_color(c_white);

    //título do menu
    draw_text(430, 130, "EQUIPAMENTO");
	
	//mostra o nome da arma equipada
	draw_text(430, 180, obj_player.arma_equipada.nome);

	//mostra o dano da arma equipada
	draw_text(430, 210, "Dano: " + string(obj_player.arma_equipada.dano));
	
	//mostra o custo da próxima melhoria
	draw_text(430, 260, "Próxima melhoria: " + string(obj_player.custo_arma) + " Ouro");

	//quantidade de essência
	draw_text(430, 240, "Essência: " + string(obj_player.essencia));
	
	//muda a cor do botão
	draw_set_color(c_green);

	//desenha o botão de melhoria
	draw_rectangle(430, 280, 650, 330, true);

	//volta a cor para branca
	draw_set_color(c_white);

	//escreve o texto do botão
	draw_text(450, 295, "MELHORAR ESPADA");
	
	//mostra a opção de equipar a SCAR
	draw_text(430, 370, "SCAR - Dano: 15");

	//instrução para equipar a SCAR
	draw_text(430, 400, "Clique para equipar");

}

