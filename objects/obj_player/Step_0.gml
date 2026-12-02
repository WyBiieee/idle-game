
//contador de ataque diminui
contador_ataque--;

//se o contador de ataque for menor ou igual a 0
if (contador_ataque <= 0)
{
	//e a instacia existe
    if (instance_exists(obj_monstro1))
    {
        with (obj_monstro1)
        {
			//aplica o dano da arma equipada
			hp -= other.arma_equipada.dano;
			
			//guarda quem causou o dano
			ultimo_atacante = other;
        }
    }
	//e o ocntador de ataque fica igual o tempo de ataque
    contador_ataque = tempo_ataque;
}