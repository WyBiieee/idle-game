// TAB abre/fecha; ESC fecha. O botão M reabre o painel.
if(keyboard_check_pressed(vk_tab)) aberto=!aberto;
if(keyboard_check_pressed(vk_escape)) aberto=false;
if(mouse_check_button_pressed(mb_left)){
 var _mx=mouse_x; var _my=mouse_y;
 if(!aberto){if(point_in_rectangle(_mx,_my,room_width-58,14,room_width-14,58)) aberto=true;}
 else if(point_in_rectangle(_mx,_my,1280,20,1338,66)) aberto=false;
 else {var _tabs=["PERSONAGEM","EQUIPAMENTO","MAGIAS","ATRIBUTOS","MELHORIAS","MISSÕES"];for(var i=0;i<array_length(_tabs);i++){var _top=126+i*54;if(point_in_rectangle(_mx,_my,24,_top,198,_top+42)){tab_ativa=_tabs[i];break;}}}
}