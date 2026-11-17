
//pintando
draw_set_colour(c_red)

//desenha um retângulo para representar o botão
draw_rectangle(32, 400, 200, 450, false);

//pintando
draw_set_colour(c_white)

//escreve o nome e o preço do upgrade
draw_text(45, 415, "Dano +5 | " + string(obj_player.custo_dano) + " Ouro");

//mostra o dano
draw_text(32, 55, "Dano: " + string(obj_player.dano));

