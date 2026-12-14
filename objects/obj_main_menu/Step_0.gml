if (keyboard_check_pressed(ord("V"))) scr_music_toggle();

if (mouse_check_button_pressed(mb_left))
{
    var _mx = mouse_x; var _my = mouse_y;
    if (point_in_rectangle(_mx,_my,76,420,390,476)) { if (file_exists("moon_save.json")) file_delete("moon_save.json"); room_goto(Room1); }
    else if (point_in_rectangle(_mx,_my,76,490,390,546)) { if (file_exists("moon_save.json")) room_goto(Room1); else menu_selecao = "NENHUM SAVE ENCONTRADO"; }
    else if (point_in_rectangle(_mx,_my,76,560,390,616)) menu_selecao = (menu_selecao == "OPÇÕES") ? "NOVO JOGO" : "OPÇÕES";
    else if (point_in_rectangle(_mx,_my,76,630,390,686)) game_end();
}