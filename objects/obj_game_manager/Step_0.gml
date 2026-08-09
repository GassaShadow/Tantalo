global.tooltip_data = noone;

scr_inventory_compute_stacks();
scr_inventory_slots_sync();

switch (state) {

    case EstadoJogo.MENU:
        
        break;
	
	case EstadoJogo.DIALOGO:
        scr_dialogo_update();
        break;	

    case EstadoJogo.LOJA:
        
        break;

    case EstadoJogo.APOSTA:
        
        break;

    case EstadoJogo.BOSS:
       
        break;

    case EstadoJogo.GAMEOVER:
        
        break;
}

if (scr_inventory_total_coins() <= 0 && state != EstadoJogo.GAMEOVER && state != EstadoJogo.MENU) {
    game_won = false;
    if (coin_is_flipping) {
        pending_state = EstadoJogo.GAMEOVER;
    } else {
        state = EstadoJogo.GAMEOVER;
    }
}
