// HUD compacto do ciclo de combate.
draw_set_font(fnt_principal);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

var _cx = room_width * 0.5;
draw_set_color(make_color_rgb(15, 19, 34));
draw_roundrect(_cx - 112, 16, _cx + 112, 78, false);
draw_set_color(make_color_rgb(95, 165, 235));
draw_roundrect(_cx - 112, 16, _cx + 112, 78, true);

draw_set_color(c_white);
draw_text(_cx, 22, "ONDA " + string(global.moon_wave));

var _progress = clamp(global.moon_wave_kills / max(1, global.moon_wave_goal), 0, 1);
draw_set_color(make_color_rgb(30, 38, 57));
draw_roundrect(_cx - 88, 49, _cx + 88, 57, false);
draw_set_color(make_color_rgb(95, 185, 255));
draw_roundrect(_cx - 88, 49, _cx - 88 + 176 * _progress, 57, false);

draw_set_color(make_color_rgb(185, 200, 225));
draw_text(_cx, 61, string(global.moon_wave_kills) + " / " + string(global.moon_wave_goal) + " abates");

if (global.moon_wave_banner > 0 && global.moon_last_reward != "")
{
    draw_set_alpha(min(1, global.moon_wave_banner / 30));
    draw_set_color(make_color_rgb(255, 220, 145));
    draw_text(_cx, 92, global.moon_last_reward);
    draw_set_alpha(1);
}


draw_set_color(make_color_rgb(190, 205, 230));
draw_text(_cx, 116, "A/D mover  |  ESPAÇO esquivar  |  Q fogo  |  W gelo  |  E região  |  V música");

// Vida do operador, abaixo dos recursos da HUD.
var _player = instance_find(obj_player, 0);
if (instance_exists(_player))
{
    draw_set_halign(fa_left);
    draw_set_color(make_color_rgb(190, 205, 230));
    draw_text(22, 120, "VIDA  " + string(_player.hp) + " / " + string(_player.max_hp));

    var _hp_ratio = clamp(_player.hp / max(1, _player.max_hp), 0, 1);
    draw_set_color(make_color_rgb(28, 34, 50));
    draw_roundrect(22, 145, 212, 157, false);

    if (_hp_ratio > 0.55) draw_set_color(make_color_rgb(85, 205, 160));
    else if (_hp_ratio > 0.25) draw_set_color(make_color_rgb(235, 180, 80));
    else draw_set_color(make_color_rgb(235, 85, 105));

    draw_roundrect(22, 145, 22 + 190 * _hp_ratio, 157, false);

    draw_set_color(make_color_rgb(160, 180, 215));
    draw_text(22, 166, "ESQUIVA  " + string(ceil(_player.dash_cooldown / 60)) + "s");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
