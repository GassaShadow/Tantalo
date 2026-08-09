if (has_coin &&  scr_array_contains(visible_states, global.game_manager.state)) {
	 if (scr_array_contains(_stack.indices, global.selected_coin_index)) {        
		
		draw_sprite(spr_coin_selected, image_index, x, y);
	
    }
   
    sprite_index = _stack.coin.sprite;
    event_inherited();
	
    var _badge_text = "x" + string(_stack.count);
    var _badge_x = x + btn_width / 2 - 6;
    var _badge_y = y - btn_height / 2 + 6;

    draw_set_halign(fa_right);
    draw_set_valign(fa_top);

    draw_set_color(c_black);
    draw_text(_badge_x + 1, _badge_y + 1, _badge_text);
    draw_set_color(c_white);
    draw_text(_badge_x, _badge_y, _badge_text);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}