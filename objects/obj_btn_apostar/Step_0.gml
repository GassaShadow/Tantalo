enabled = (global.game_manager.player_bet == false)
    && !global.game_manager.coin_is_flipping
    && !global.game_manager.qte_active;
if !enabled return;
event_inherited();