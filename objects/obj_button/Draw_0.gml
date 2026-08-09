if (!visible_now) {
  
} else {
    if (sprite_index != -1) {
        
        draw_self();
		
    } else {
        draw_set_color(!enabled ? c_dkgray : (hover ? c_yellow : c_gray));
        draw_rectangle(x - btn_width / 2, y - btn_height / 2, x + btn_width / 2, y + btn_height / 2, false);
    }

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x, y, label);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}