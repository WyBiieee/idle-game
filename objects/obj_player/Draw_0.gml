// Idle: mantém os oito quadros originais e adiciona respiração sutil.
var _bob = sin(anim_bob) * 1.6;
draw_sprite_ext(sprite_index,image_index,x,y+_bob,image_xscale,image_yscale,0,c_white,1);
var _fx_x=x;
var _fx_y=y-74+_bob;

// Ataque automático: arco de lâmina com brilho que desaparece.
if(anim_ataque>0){var _t=1-anim_ataque/12;draw_set_alpha(0.85*(1-_t));draw_set_color(make_color_rgb(175,220,255));draw_circle(_fx_x+28,_fx_y-6,18+_t*27,true);draw_set_alpha(0.9*(1-_t));draw_line(_fx_x+8,_fx_y-23,_fx_x+49,_fx_y+18);}

// Fogo: dois pulsos que se expandem.
if(anim_fogo>0){var _ft=1-anim_fogo/30;draw_set_alpha(0.52*(1-_ft));draw_set_color(make_color_rgb(255,105,45));draw_circle(_fx_x,_fx_y,18+_ft*48,true);draw_set_alpha(0.7*(1-_ft));draw_circle(_fx_x,_fx_y,30+_ft*58,true);}

// Gelo: anéis frios e fragmentos cruzados.
if(anim_gelo>0){var _it=1-anim_gelo/36;draw_set_alpha(0.62*(1-_it));draw_set_color(make_color_rgb(100,215,255));draw_circle(_fx_x,_fx_y,22+_it*48,true);draw_circle(_fx_x,_fx_y,34+_it*62,true);draw_line(_fx_x-28,_fx_y-28,_fx_x+28,_fx_y+28);draw_line(_fx_x+28,_fx_y-28,_fx_x-28,_fx_y+28);}

// Portal entre as regiões.
var _px=245;var _py=690;var _pulse=4+sin(current_time/220)*3;var _pc=make_color_rgb(100,190,255);var _label="E - VIAJAR PARA AS CRATERAS";
if(room==Room2){_pc=make_color_rgb(185,105,255);_label="E - VIAJAR PARA A BASE LUNAR";}
else if(room==Room3){_label="E - VOLTAR À SUPERFÍCIE";}
draw_set_alpha(0.35);draw_set_color(_pc);draw_circle(_px,_py,28+_pulse,false);draw_circle(_px,_py,18+_pulse*0.5,false);draw_set_alpha(1);draw_set_color(c_white);draw_set_halign(fa_center);draw_text(_px,_py+42,_label);draw_set_halign(fa_left);draw_set_alpha(1);draw_set_color(c_white);
