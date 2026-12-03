//quantidade de ouro que o jogador possui
ouro = 0;

//quantidade de essência que o jogador possui
essencia = 0;

//experiência (xp) que o jogador possui
xp = 0;

//nível do jogador
nivel = 1;

//quanto de xp precisa para subir de nível
//(para testar mais rápido, troque 100 por 20 e depois volte)
xp_proximo_nivel = 100;

//tempo entre cada ataque (60 = 1 segundo)
tempo_ataque = 60;

//contador que vai diminuindo até o próximo ataque
contador_ataque = 0;

//lista com todas as armas do jogo
//mult_base: multiplicador da arma no nível 1
//mult_melhoria: quanto cada melhoria soma ao multiplicador
armas = [
    //posição 0 da lista: a espada
    { nome: "Espada", mult_base: 2, mult_melhoria: 0.5, nivel: 1, custo_base: 50 },

    //posição 1 da lista: a SCAR
    { nome: "SCAR", mult_base: 7, mult_melhoria: 1, nivel: 1, custo_base: 75 }
];

//posição da arma equipada na lista (0 = Espada, 1 = SCAR...)
indice_arma = 0;

//arma equipada (pega da lista usando a posição)
arma_equipada = armas[indice_arma];

//função que troca para a próxima arma da lista
function proxima_arma()
{
    //soma 1 na posição; depois da última, o mod volta para a primeira
    indice_arma = (indice_arma + 1) mod array_length(armas);

    //atualiza a arma equipada
    arma_equipada = armas[indice_arma];
}

//dano base do jogador (vem do nível; depois vai incluir os atributos, como força)
function dano_jogador()
{
    //começa em 5 e ganha 2 de dano base por nível acima do 1
    return 5 + (nivel - 1) * 2;
}

//multiplicador de uma arma (valor inicial da arma + o que as melhorias somaram)
function mult_arma(_arma)
{
    return _arma.mult_base + (_arma.nivel - 1) * _arma.mult_melhoria;
}

//dano final de um ataque com uma arma
function dano_arma(_arma)
{
    //dano base do jogador vezes o multiplicador da arma, arredondado
    return round(dano_jogador() * mult_arma(_arma));
}

//função que calcula o custo da próxima melhoria de uma arma
function custo_melhoria(_arma)
{
    //custo base + 25 de ouro para cada nível acima do 1
    return _arma.custo_base + (_arma.nivel - 1) * 25;
}

//função que tenta melhorar uma arma
function melhorar_arma(_arma)
{
    //guarda o custo da melhoria numa variável temporária
    var _custo = custo_melhoria(_arma);

    //se o jogador tem ouro suficiente
    if (ouro >= _custo)
    {
        //tira o ouro do jogador
        ouro -= _custo;

        //sobe o nível da arma
        _arma.nivel++;
    }
}