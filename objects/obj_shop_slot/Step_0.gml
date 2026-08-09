has_coin = slot_index < array_length(global.shop_stock);

if (has_coin) {
    _coin = global.shop_stock[slot_index];
    var _pool_value = scr_payment_get_value();

    enabled = (_pool_value >= _coin.cost);
    label = "Preço: " + string(_coin.cost);
} else {
    enabled = false;
    label = "";
}

event_inherited();

if (has_coin && hover) {
    global.tooltip_data = {
        title:       _coin.name,
        description: _coin.description,
        effects:     _coin.effects
    };
}