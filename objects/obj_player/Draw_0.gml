// Sprite animado do personagem.
draw_self();
var _fx_x = x;
var _fx_y = y - 78;

// Arco rápido do ataque automático.
if (anim_ataque > 0)
{
    draw_set_alpha(anim_ataque / 12);
    draw_set_color(make_color_rgb(190, 220, 255));
    draw_circle(_fx_x + 25, _fx_y - 4, 24 + (10 - anim_ataque) * 2, true);
}

// Anéis de fogo e gelo ao ativar as habilidades.
if (anim_fogo > 0)
{
    draw_set_alpha(anim_fogo / 30);
    draw_set_color(make_color_rgb(255, 112, 48));
    draw_circle(_fx_x, _fx_y, 28 + (24 - anim_fogo) * 2, true);
    draw_circle(_fx_x, _fx_y, 42 + (24 - anim_fogo) * 2, true);
}
if (anim_gelo > 0)
{
    draw_set_alpha(anim_gelo / 36);
    draw_set_color(make_color_rgb(100, 210, 255));
    draw_circle(_fx_x, _fx_y, 32 + (30 - anim_gelo) * 2, true);
    draw_circle(_fx_x, _fx_y, 48 + (30 - anim_gelo) * 2, true);
}

// Portal de viagem visível em todas as regiões.
var _portal_x = 245;
var _portal_y = 690;
var _pulse = 4 + sin(current_time / 220) * 3;
var _portal_color = make_color_rgb(100, 190, 255);
var _travel_label = "E - VIAJAR PARA AS CRATERAS";
if (room == Room2)
{
    _portal_color = make_color_rgb(185, 105, 255);
    _travel_label = "E - VIAJAR PARA A BASE LUNAR";
}
else if (room == Room3)
{
    _portal_color = make_color_rgb(100, 190, 255);
    _travel_label = "E - VOLTAR À SUPERFÍCIE";
}
draw_set_alpha(0.35);
draw_set_color(_portal_color);
draw_circle(_portal_x, _portal_y, 28 + _pulse, false);
draw_circle(_portal_x, _portal_y, 18 + _pulse * 0.5, false);
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text(_portal_x, _portal_y + 42, _travel_label);
draw_set_halign(fa_left);

draw_set_alpha(1);
draw_set_color(c_white);
