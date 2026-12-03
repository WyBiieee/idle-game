//contador de ataque diminui
contador_ataque--;

//se o contador de ataque for menor ou igual a 0
if (contador_ataque <= 0)
{
    //calcula o dano da arma equipada (uma vez só, antes de bater)
    var _dano = dano_arma(arma_equipada);

    //se existe algum monstro
    if (instance_exists(obj_monstro1))
    {
        //executa o código dentro de cada monstro
        with (obj_monstro1)
        {
            //tira vida do monstro
            hp -= _dano;

            //guarda quem causou o dano (o jogador)
            ultimo_atacante = other;
        }
    }

    //o contador volta para o tempo de ataque
    contador_ataque = tempo_ataque;
}

//enquanto o xp for suficiente para o próximo nível
//(usa while, e não if, para subir vários níveis de uma vez se vier muito xp)
while (xp >= xp_proximo_nivel)
{
    //gasta o xp necessário (o que sobrar continua acumulado)
    xp -= xp_proximo_nivel;

    //sobe um nível
    nivel++;

    //o próximo nível exige 20% mais xp, arredondado para cima
    xp_proximo_nivel = ceil(xp_proximo_nivel * 1.2);
}