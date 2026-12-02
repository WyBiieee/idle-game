//função que desenha um botão e devolve true se ele foi clicado
function botao(_x1, _y1, _x2, _y2, _texto)
{
    //verifica se o mouse está em cima do botão
    var _em_cima = point_in_rectangle(mouse_x, mouse_y, _x1, _y1, _x2, _y2);

    //se o mouse está em cima, o fundo fica um pouco mais claro
    if (_em_cima)
    {
        draw_set_color(make_color_rgb(60, 60, 70));
    }
    else
    {
        draw_set_color(make_color_rgb(40, 40, 48));
    }

    //desenha o fundo do botão
    draw_rectangle(_x1, _y1, _x2, _y2, false);

    //desenha o contorno branco
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, true);

    //centraliza o texto no meio do botão
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text((_x1 + _x2) / 2, (_y1 + _y2) / 2, _texto);

    //volta o alinhamento do texto ao normal
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    //devolve true só se o mouse está em cima e o clique aconteceu agora
    return (_em_cima && mouse_check_button_pressed(mb_left));
}