//usa a fonte com acentos
draw_set_font(fnt_principal);

//mostra a quantidade de essência
draw_text(32, 12, "Essência: " + string(obj_player.essencia));

//mostra a quantidade de ouro
draw_text(32, 32, "Ouro: " + string(obj_player.ouro));

//mostra o nível do jogador
draw_text(32, 80, "Nível: " + string(obj_player.nivel));

//mostra o xp atual e quanto falta para o próximo nível
draw_text(32, 100, "XP: " + string(obj_player.xp) + " / " + string(obj_player.xp_proximo_nivel));
