// Mantém o sprite original e mostra a vida restante do inimigo.
draw_self();

var _bar_width = 54;
var _bar_height = 6;
var _bar_x = x - _bar_width * 0.5;
var _bar_y = y - 48;
var _ratio = clamp(hp / hp_max, 0, 1);

draw_set_alpha(0.9);
draw_set_color(make_color_rgb(12, 12, 18));
draw_rectangle(_bar_x - 1, _bar_y - 1, _bar_x + _bar_width + 1, _bar_y + _bar_height + 1, false);

if (_ratio > 0.5) draw_set_color(make_color_rgb(75, 205, 150));
else if (_ratio > 0.25) draw_set_color(make_color_rgb(235, 180, 75));
else draw_set_color(make_color_rgb(225, 75, 95));

draw_rectangle(_bar_x, _bar_y, _bar_x + _bar_width * _ratio, _bar_y + _bar_height, false);
draw_set_alpha(1);
draw_set_color(c_white);
