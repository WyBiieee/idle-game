// verifica se o jogador tem ouro suficiente
if (obj_player.ouro >= obj_player.custo_dano)
{
    // tira o preço do upgrade do ouro
    obj_player.ouro -= obj_player.custo_dano;

    // aumenta o dano do jogador
    obj_player.dano += 5;

    // aumenta o preço do próximo upgrade
    obj_player.custo_dano += 25;
}