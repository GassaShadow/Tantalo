if !visible_now return;
draw_self();
if (anim_state == "result" && flash_alpha > 0) {
    image_blend = merge_color(c_white, flash_color, flash_alpha);
} else {
    image_blend = c_white;
}

if (anim_state == "idle") {
    var _gm_state = global.game_manager.state;
    if (_gm_state == EstadoJogo.APOSTA || _gm_state == EstadoJogo.BOSS) {
        var _coin = scr_get_selected_coin();
        if (_coin != noone) {
            var _offset_y = (sprite_index != -1) ? (sprite_height / 2 + 10) : 40;
            draw_set_color(c_white);
            draw_set_halign(fa_center);
            draw_text(x, y + _offset_y, _coin.name);
            draw_text(x, y + _offset_y*1.5, "Chance atual: " + string(_coin.base_chance*100) + "%");
            draw_set_halign(fa_left);
        }
    }
}
