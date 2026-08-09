event_inherited();

switch (anim_state) {

    case "idle":
        image_xscale = 1;

        var _coin = scr_get_selected_coin();
        if (_coin != noone && sprite_index != _coin.sprite) {
            sprite_index = _coin.sprite;
        }
        break;

    case "flipping":
        anim_timer++;

        image_yscale = cos(anim_timer * 0.6);
		
		var _flip_height = 80;
		var _progress = anim_timer / flip_duration;
		
		y = y_pos - (sin(_progress * pi) * _flip_height);
		
        if (anim_timer >= flip_duration) {
            anim_state   = "result";
            anim_timer   = 0;
            image_yscale = 1;
			y = y_pos;

            flash_color = pending_won ? c_yellow : c_red;
            flash_alpha = 1;
			if pending_won scr_particles_spawn_asset(630, 290, ParticleSystem1, 40, "Particles");
			audio_play_sound(pending_won ? Coin_Dropped_on_Ceramic_Dish : Coins_Placed_Down_Hardcover_Pitched, 0, false);
			global.camera.shakeValue = pending_won ? 0 : 3;
			global.layer_manager.hurt_timer = pending_won ? 0 : global.layer_manager.hurt_duration;
            
        }
        break;

    case "result":
        anim_timer++;

        flash_alpha = max(0, sin((anim_timer / result_hold_duration) * pi));

        if (anim_timer >= result_hold_duration) {
            anim_state  = "idle";
            anim_timer  = 0;
            flash_alpha = 0;
			
			global.game_manager.coin_is_flipping = false;

            if (global.game_manager.pending_state != noone) {
                global.game_manager.state = global.game_manager.pending_state;
                global.game_manager.pending_state = noone;
            }
        }
        break;
}