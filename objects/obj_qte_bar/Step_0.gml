if (!active) {
    exit;
}

cursor_pos += dir * QTE_CURSOR_SPEED * (delta_time / 1000000);

if (cursor_pos >= 1) {
    cursor_pos = 1;
    dir  = -1;
	show_debug_message("a");
} else if (cursor_pos <= 0) {
    cursor_pos = 0;
    dir  = 1;
	show_debug_message("b");
}

if (mouse_check_button_pressed(mb_right)) {
    scr_qte_lock();
}

show_debug_message(cursor_pos);