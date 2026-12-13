// Personagem: idle, caminhada, ataque, fogo, gelo e dano.
var _walk=(anim_estado=="walk"); var _atk=anim_attack/12; var _fire=anim_fire/30; var _ice=anim_ice/36;
var _bob=sin(anim_bob)*(_walk?3.5:1.4); var _stride=_walk?sin(anim_walk_phase)*5:0; var _face=anim_facing;
// Rastro curto durante a esquiva e brilho de invulnerabilidade.
if (dash_timer > 0)
{
    for (var _trail = 1; _trail <= 3; _trail++)
    {
        draw_set_alpha(0.16 * (4 - _trail));
        draw_sprite_ext(
            sprite_index,
            image_index,
            x - anim_facing * _trail * 13,
            y,
            1.5 * anim_facing,
            1.5,
            0,
            make_color_rgb(105, 185, 255),
            0.45
        );
    }
    draw_set_alpha(1);
}
else if (invulnerable_timer > 0 && anim_hurt <= 0)
{
    draw_set_alpha(0.18);
    draw_set_color(make_color_rgb(95, 180, 255));
    draw_ellipse(x - 34, y - 84, x + 34, y + 8, false);
    draw_set_alpha(1);
}

// Sombra acompanha o movimento.
draw_set_alpha(0.22);draw_set_color(c_black);draw_ellipse(x-28,y-4,x+28,y+5,false);draw_set_alpha(1);
// Rastro sutil de caminhada.
if(_walk){draw_set_alpha(0.14);draw_set_color(make_color_rgb(110,175,255));draw_sprite_ext(sprite_index,image_index,x-_face*12,y+_bob+_stride,-1.5*_face,1.5,0,c_white,0.45);draw_set_alpha(1);}
// Corpo com leve inclinação e compressão.
var _tilt=_walk?sin(anim_walk_phase)*3:(_atk>0?-_face*5*_atk:0);var _tint=(anim_hurt>0)?make_color_rgb(255,120,130):c_white;
draw_sprite_ext(sprite_index,image_index,x,y+_bob+_stride,1.5*_face,1.5*(1+abs(sin(anim_walk_phase))*(_walk?0.035:0.008)),_tilt,_tint,1);
// Feedback do ataque varia conforme a arma equipada.
if (_atk > 0)
{
    var _phase = 1 - _atk;
    var _sx = x + _face * 14;
    var _sy = y - 62 + _bob;

    if (arma_equipada.tipo == "distância")
    {
        draw_set_alpha(0.78 * _atk);
        draw_set_color(make_color_rgb(255, 224, 150));
        draw_line(_sx, _sy, _sx + _face * 180, _sy - 5);
        draw_set_color(make_color_rgb(255, 255, 225));
        draw_circle(_sx + _face * 180, _sy - 5, 5 + _phase * 3, false);
    }
    else if (arma_equipada.tipo == "pesada")
    {
        draw_set_alpha(0.5 * _atk);
        draw_set_color(make_color_rgb(255, 185, 105));
        draw_circle(_sx + _face * 70, _sy, 20 + _phase * 35, true);
        draw_set_alpha(0.85 * _atk);
        draw_line(_sx, _sy, _sx + _face * 105, _sy - 18);
    }
    else
    {
        var _reach = 18 + sin(_phase * pi) * 44;
        draw_set_alpha(0.8 * _atk);
        draw_set_color(make_color_rgb(170, 225, 255));
        draw_line(_sx, _sy, _sx + _face * _reach, _sy - 20 + sin(_phase * pi) * 30);
        draw_set_alpha(0.45 * _atk);
        draw_circle(_sx + _face * _reach, _sy, 13 + _phase * 13, true);
    }

    draw_set_alpha(1);
}
// Fogo: círculo rúnico, núcleo e partículas ascendentes.
if(_fire>0){var _ft=1-_fire;var _fx=x+_face*34;var _fy=y-74+_bob;draw_set_alpha(0.4*_fire);draw_set_color(make_color_rgb(255,80,35));draw_circle(_fx,_fy,14+_ft*54,false);draw_set_alpha(0.68*_fire);draw_circle(_fx,_fy,8+_ft*23,true);draw_set_color(make_color_rgb(255,190,90));for(var i=0;i<5;i++){var _px=_fx+sin(anim_bob*4+i*1.7)*(8+i*3);var _py=_fy-_ft*(18+i*9);draw_circle(_px,_py,2+_fire*2,false);}draw_set_alpha(1);}
// Gelo: runas, anéis e quatro cristais.
if(_ice>0){var _it=1-_ice;var _ix=x+_face*30;var _iy=y-74+_bob;draw_set_alpha(0.65*_ice);draw_set_color(make_color_rgb(105,215,255));draw_circle(_ix,_iy,12+_it*48,false);draw_circle(_ix,_iy,22+_it*58,false);for(var j=0;j<4;j++){var _ang=j*90+_it*180;var _cx=_ix+lengthdir_x(24+_it*20,_ang);var _cy=_iy+lengthdir_y(24+_it*20,_ang);draw_line(_cx,_cy,_cx+lengthdir_x(10,_ang+90),_cy+lengthdir_y(10,_ang+90));}draw_set_alpha(1);}
// Flash curto ao receber dano.
if(anim_hurt>0){draw_set_alpha(anim_hurt/18*0.55);draw_set_color(make_color_rgb(255,55,75));draw_circle(x,y-55,42,true);draw_set_alpha(1);}
draw_set_color(c_white);draw_set_alpha(1);
