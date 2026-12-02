//se o hp chegar a 0 ou menos
if (hp <= 0)
{
    //se existe alguém que atacou o monstro
    if (instance_exists(ultimo_atacante))
    {
        //da o ouro para quem matou
        ultimo_atacante.ouro += ouro_drop;
		
		// dá essência para quem matou
        ultimo_atacante.essencia += essencia_drop;
		
		//dá xp para quem matou
		ultimo_atacante.xp += xp_drop;
    }
		// cria outro monstro na posição original
		instance_create_layer(x, y, "Instances", obj_monstro1);
		
		show_debug_message("morri")
    //destrói o monstro
    instance_destroy();
}