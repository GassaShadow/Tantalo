/// @param {Struct} _data  { title: String, description: String, effects: Array<String> }
/// @param {Real}   _gui_x Posição X 
/// @param {Real}   _gui_y Posição Y 
function scr_draw_tooltip(_data, _gui_x, _gui_y) {
    var _width   = 260;
    var _padding = 10;
    var _sep     = 16;
    var _effects_count = array_length(_data.effects);
    var _effects_text = "";
	
    for (var i = 0; i < _effects_count; i++) {
        _effects_text += "- " + _data.effects[i];
        if (i < _effects_count - 1) {
            _effects_text += "\n";
        }
    }

    var _title_h   = string_height(_data.title) + 6;
    var _desc_h    = string_height_ext(_data.description, _sep, _width);
    var _effects_h = (_effects_count > 0) ? (10 + string_height_ext(_effects_text, _sep, _width)) : 0;
    var _total_w = _width + _padding * 2;
    var _total_h = _padding * 2 + _title_h + _desc_h + _effects_h;
    var _box_x = _gui_x + 16;
    var _box_y = _gui_y + 16;
	
    if (_box_x + _total_w > display_get_gui_width())  { _box_x = _gui_x - _total_w - 16; }
    if (_box_y + _total_h > display_get_gui_height()) { _box_y = _gui_y - _total_h - 16; }

    // Fundo + borda
    draw_set_alpha(0.9);
    draw_set_color(#4d3956);
    draw_rectangle(_box_x, _box_y, _box_x + _total_w, _box_y + _total_h, false);
    draw_set_alpha(1);
    draw_set_color(#3e2a2e);
    draw_rectangle(_box_x, _box_y, _box_x + _total_w, _box_y + _total_h, true);

    var _text_x   = _box_x + _padding;
    var _cursor_y = _box_y + _padding;

    // Título
    draw_set_color(#d2a865);
    draw_text(_text_x, _cursor_y, _data.title);
    _cursor_y += _title_h;

    // Descrição
    draw_set_color(#b18979);
    draw_text_ext(_text_x, _cursor_y, _data.description, _sep, _width);
    _cursor_y += _desc_h;

    // Lista de efeitos
    if (_effects_count > 0) {
        _cursor_y += 10;
        draw_set_color(#457c60);
        draw_text_ext(_text_x, _cursor_y, _effects_text, _sep, _width);
    }

    draw_set_color(c_white);
}
