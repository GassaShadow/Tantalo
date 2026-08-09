event_inherited();
btn_width  = 64;
btn_height = 64;
anim_state = "idle";
anim_timer = 0;

flip_duration         = 45;
result_hold_duration  = 30; 

pending_won = false; 
flash_color = c_white;
flash_alpha = 0;
y_pos = y;
image_xscale = 1;
image_blend  = c_white;

visible_states= [EstadoJogo.LOJA, EstadoJogo.APOSTA, EstadoJogo.BOSS];
var _initial_coin = scr_get_selected_coin();
if (_initial_coin != noone) {
    sprite_index = _initial_coin.sprite;
}
