if (!active) {
    exit;
}

var _bar_x = (room_width/ 2) - (bar_width / 2);
var _zone_x1 = _bar_x + zone_start * bar_width;
var _zone_x2 = _bar_x + (zone_start + QTE_ZONE_WIDTH) * bar_width;

//titulo
draw_sprite(spr_qte_tittle, 0, x, y - bar_height);
draw_self();

//alvo
draw_set_color(#75a165);
draw_rectangle(_zone_x1, bar_y, _zone_x2, bar_y + bar_height, false);

// deubg
//draw_rectangle(_bar_x, bar_y, _bar_x + bar_width, bar_y + bar_height, true);

// Cursor
var _cursor_x = _bar_x + cursor_pos * bar_width;
var _cursor_y = bar_y + bar_height;
draw_sprite(spr_cursor, 0, _cursor_x, _cursor_y)
draw_set_color(c_white);
//controle
draw_text(_bar_x, bar_y + 50, "Clique direito do mouse!")

