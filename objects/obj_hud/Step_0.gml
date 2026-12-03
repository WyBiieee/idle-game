//atualiza o texto de ouro com o valor atual do jogador
layer_text_text(txt_ouro, "Ouro: " + string(obj_player.ouro));

//atualiza o texto de essência
layer_text_text(txt_essencia, "Essência: " + string(obj_player.essencia));

//atualiza o texto de nível
layer_text_text(txt_nivel, "Nível: " + string(obj_player.nivel));

//atualiza o texto de xp (atual / necessário para o próximo nível)
layer_text_text(txt_xp, "XP: " + string(obj_player.xp) + " / " + string(obj_player.xp_proximo_nivel));