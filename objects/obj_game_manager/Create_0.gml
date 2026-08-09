randomize();
audio_stop_all();
state = EstadoJogo.MENU;
//music
audio_play_sound(snd_music_menu, 0, true);
//font
global.font = fnt_default;
// fase
win_streak        = 0;
win_streak_target = 10;
//boss
boss_player_score = 0;
boss_boss_score   = 0;
boss_score_target = 3;

game_won = false;

player_bet    = false;
coin_is_flipping = false;
pending_state    = noone;

qte_active = false;
//tooltip
global.tooltip_data = noone;
//inventory
global.inventory           = [];
global.selected_coin_index = 0;
//initial coins
repeat (6) {
    array_push(global.inventory, scr_create_common_coin());
}
global.inventory_stacks         = []; 
global.inventory_slot_instances = []; 

scr_inventory_compute_stacks();
scr_inventory_slots_sync();

//shop
global.shop_pool  = [scr_create_loaded_coin, scr_create_greedy_coin, scr_create_shield_coin, scr_create_undefined_coin, scr_create_boost_coin];
global.shop_stock = [];
scr_shop_reroll();



global.game_manager = id;
