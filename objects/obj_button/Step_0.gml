visible_now = scr_array_contains(visible_states, global.game_manager.state);

if (!visible_now) {
    hover = false;
} else {
    hover = point_in_rectangle(mouse_x, mouse_y,
        x - btn_width  / 2, y - btn_height / 2,
        x + btn_width  / 2, y + btn_height / 2);

    if (hover && enabled && mouse_check_button_pressed(mb_left)) {
        event_user(0);
    }
}