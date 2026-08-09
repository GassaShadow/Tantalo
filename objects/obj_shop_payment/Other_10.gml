if (inventory_index != -1) {
    global.inventory[inventory_index].selected_for_payment = false;
	audio_play_sound(Coins_in_Sack_Dropped_on_Soft_Surface, 0, false);
}
