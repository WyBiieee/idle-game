draw_sprite_stretched(spr_background_2,0,0,0,room_width,room_height);
draw_set_alpha(0.48); draw_set_color(make_color_rgb(2,4,18)); draw_rectangle(0,0,room_width,room_height,false); draw_set_alpha(1);
draw_set_color(make_color_rgb(5,9,25)); draw_set_alpha(0.93); draw_roundrect(38,38,440,730,false); draw_set_alpha(1);
draw_set_color(make_color_rgb(80,120,190)); draw_roundrect(38,38,440,730,true);
draw_set_font(fnt_principal); draw_set_color(make_color_rgb(130,195,255)); draw_text(78,95,"MOON"); draw_set_color(c_white); draw_text(80,145,"ECHOES OF THE VOID"); draw_set_color(make_color_rgb(155,175,215)); draw_text(80,205,"A LUA NÃO ESTÁ VAZIA."); draw_text(80,238,"SOBREVIVA ÀS ANOMALIAS.");
var _labels=["NOVO JOGO","CONTINUAR","OPÇÕES","SAIR"];
for(var i=0;i<4;i++){var _top=420+i*70; var _hover=point_in_rectangle(mouse_x,mouse_y,76,_top,390,_top+56); draw_set_color(_hover?make_color_rgb(35,77,125):make_color_rgb(13,22,43)); draw_roundrect(76,_top,390,_top+56,false); draw_set_color(_hover?make_color_rgb(135,205,255):make_color_rgb(65,95,150)); draw_roundrect(76,_top,390,_top+56,true); draw_set_color(c_white); draw_text(102,_top+18,_labels[i]);}
if(menu_selecao=="OPÇÕES"){draw_set_color(make_color_rgb(5,9,25));draw_set_alpha(0.95);draw_roundrect(500,270,1050,500,false);draw_set_alpha(1);draw_set_color(c_white);draw_text(540,310,"OPÇÕES");draw_text(540,365,"CONFIGURAÇÕES DE ÁUDIO E VÍDEO EM BREVE.");draw_text(540,425,"CLIQUE EM OPÇÕES NOVAMENTE PARA VOLTAR.");}
else if(menu_selecao=="NENHUM SAVE ENCONTRADO"){draw_set_color(make_color_rgb(255,190,120));draw_text(80,700,"NENHUM PROGRESSO SALVO FOI ENCONTRADO.");}
draw_set_alpha(1);draw_set_color(c_white);