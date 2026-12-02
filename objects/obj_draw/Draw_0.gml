//usa a fonte com acentos
draw_set_font(fnt_principal);

//mostra a quantidade de essência
draw_text(32, 12, "Essência: " + string(obj_player.essencia));

//mostra a quantidade de ouro
draw_text(32, 32, "Ouro: " + string(obj_player.ouro));
