draw_set_alpha(alpha);
draw_set_color(color);
draw_set_font(fnt_default);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text_transformed(x, y, text, 2, 2, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);