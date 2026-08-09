inventory_index = scr_payment_get_inventory_index_at(slot_index);
has_coin = (inventory_index != -1);
enabled  = has_coin;

if (has_coin) {
     _coin = global.inventory[inventory_index];
}

event_inherited();

if (has_coin && hover) {
    global.tooltip_data = {
        title:       _coin.name,
        description: _coin.description,
        effects:     _coin.effects
    };
}
