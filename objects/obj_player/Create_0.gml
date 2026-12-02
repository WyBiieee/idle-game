//quantidade de ouro que o jogador possui
ouro = 0;

//quantidade de essência que o jogador possui
essencia = 0;

//tempo entre cada ataque (60 = 1 segundo)
tempo_ataque = 60;

//contador que vai diminuindo até o próximo ataque
contador_ataque = 0;

//lista com todas as armas do jogo
//para criar uma arma nova, é só adicionar mais uma linha aqui
armas = [
    //posição 0 da lista: a espada
    { nome: "Espada", dano_base: 10, nivel: 1, custo_base: 50 },

    //posição 1 da lista: a SCAR
    { nome: "SCAR", dano_base: 35, nivel: 1, custo_base: 75 }
];

//começa com a espada equipada (posição 0 da lista)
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

//função que calcula o dano de uma arma
function dano_arma(_arma)
{
    //dano base + 5 de dano para cada nível acima do 1
    return _arma.dano_base + (_arma.nivel - 1) * 5;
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

//experiência (xp) que o jogador possui
xp = 0;

//nível do jogador
nivel = 1;

//quanto de xp precisa para subir de nível
xp_proximo_nivel = 100;
