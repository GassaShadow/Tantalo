#macro DIALOGO_VELOCIDADE_LETRA 2 // frames por letra (menor = mais rápido)

/// @description Inicia um diálogo pelo nome (ver scr_dialogos.gml) e pausa o jogo em EstadoJogo.DIALOGO.
function scr_dialogo_start(_nome, _callback) {
    global.dialogo_lines        = scr_dialogo_get(_nome);
    global.dialogo_line_index   = 0;
    global.dialogo_char_index   = 0;
    global.dialogo_char_timer   = 0;
    global.dialogo_line_done    = false;
    global.dialogo_return_state = global.game_manager.state;
	global.dialogo_callback     = _callback;
    global.game_manager.state   = EstadoJogo.DIALOGO;
}

/// @description Chamar todo Step enquanto state == EstadoJogo.DIALOGO
function scr_dialogo_update() {
    var _texto_completo = global.dialogo_lines[global.dialogo_line_index];
    var _tamanho_total   = string_length(_texto_completo);

    if (!global.dialogo_line_done) {
        global.dialogo_char_timer++;
        if (global.dialogo_char_timer >= DIALOGO_VELOCIDADE_LETRA) {
            global.dialogo_char_timer = 0;
            global.dialogo_char_index++;
            if (global.dialogo_char_index >= _tamanho_total) {
                global.dialogo_char_index = _tamanho_total;
                global.dialogo_line_done  = true;
            }
        }
    }
    if (mouse_check_button_pressed(mb_left)) {
        if (!global.dialogo_line_done) {
            // Complata texto
            global.dialogo_char_index = _tamanho_total;
            global.dialogo_line_done  = true;
        } else {
            // Avança
            global.dialogo_line_index++;
            if (global.dialogo_line_index >= array_length(global.dialogo_lines)) {
                scr_dialogo_end();
            } else {
                global.dialogo_char_index = 0;
                global.dialogo_char_timer = 0;
                global.dialogo_line_done  = false;
            }
        }
    }
}

/// @description Fecha a caixa de diálogo e devolve o controle ao estado anterior.
function scr_dialogo_end() {
    global.game_manager.state = global.dialogo_return_state;
    global.dialogo_lines = [];
	
	var _callback = global.dialogo_callback;
    global.dialogo_callback = undefined;

    if (!is_undefined(_callback)) {
        _callback();
    }
}

function scr_dialogo_draw() {
    var _texto_completo = global.dialogo_lines[global.dialogo_line_index];
    var _texto_visivel  = string_copy(_texto_completo, 1, global.dialogo_char_index);

    var _box_w = 900;
    var _box_h = 160;
    var _box_x = (1280 - _box_w) / 2;
    var _box_y = 720 - _box_h - 40;

    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(_box_x, _box_y, _box_x + _box_w, _box_y + _box_h, false);
    draw_set_alpha(1);

    draw_set_color(c_white);
    draw_set_font(fnt_default);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text_ext(_box_x + 30, _box_y + 30, _texto_visivel, 28, _box_w - 60);

    if (global.dialogo_line_done && (current_time div 400) mod 2 == 0) {
        draw_set_halign(fa_right);
        draw_text(_box_x + _box_w - 20, _box_y + _box_h - 30, "clique esq para continuar");
        draw_set_halign(fa_left);
    }
}