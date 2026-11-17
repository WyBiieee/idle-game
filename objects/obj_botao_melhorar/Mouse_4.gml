//verifica se o menu de equipamento está aberto
if (obj_menu_equipamento.aberto)
{
    //verifica se o jogador tem ouro suficiente
    if (obj_player.ouro >= obj_player.custo_arma)
    {
        //rira o custo do ouro
        obj_player.ouro -= obj_player.custo_arma;

        //aumenta o dano da espada
        obj_player.arma_dano += 5;
		
		//aumenta o preço da próxima melhoria
		obj_player.custo_arma += 25;
    }
}