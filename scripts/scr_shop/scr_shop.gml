/// @description Sorteia 3 moedas aleatórias (sem repetição) do pool e preenche global.shop_stock.
function scr_shop_reroll() {
    var _pool = global.shop_pool;
    var _pool_size = array_length(_pool);

    var _indices = array_create(_pool_size);
    for (var i = 0; i < _pool_size; i++) {
        _indices[i] = i;
    }
    for (var i = _pool_size - 1; i > 0; i--) {
        var _j = irandom(i);
        var _temp = _indices[i];
        _indices[i] = _indices[_j];
        _indices[_j] = _temp;
    }

    global.shop_stock = [];
    var _slots = min(3, _pool_size);
    for (var i = 0; i < _slots; i++) {
        var _factory = _pool[_indices[i]];
        array_push(global.shop_stock, _factory());
    }
}


/// @returns {Bool} true se a compra foi concluída
function scr_shop_buy_coin(_shop_index) {
    if (global.game_manager.state != EstadoJogo.LOJA) {
        return false;
    }

    if (_shop_index < 0 || _shop_index >= array_length(global.shop_stock)) {
        return false;
    }

    var _coin_to_buy = global.shop_stock[_shop_index];
    var _pool_value  = scr_payment_get_value();

    if (_pool_value < _coin_to_buy.cost) {
        return false;
    }

    var _change = _pool_value - _coin_to_buy.cost;

    //Remove do inventário todas as moedas que estavam marcadas para pagamento.
    for (var i = array_length(global.inventory) - 1; i >= 0; i--) {
        if (global.inventory[i].selected_for_payment) {
            array_delete(global.inventory, i, 1);
        }
    }

    scr_inventory_add_coin(_coin_to_buy);
    array_delete(global.shop_stock, _shop_index, 1);

    // Troco em Moedas Comuns
	repeat (_change) {
        scr_inventory_add_coin(scr_create_common_coin());
    }
	//preca
    if (global.selected_coin_index >= array_length(global.inventory)) {
        global.selected_coin_index = max(0, array_length(global.inventory) - 1);
    }

    return true;
}

function scr_open_shop() {
    if (global.game_manager.state == EstadoJogo.APOSTA || global.game_manager.state == EstadoJogo.MENU) {
        global.game_manager.state = EstadoJogo.LOJA;
		layer_set_visible("Assets", true);
    }
}

function scr_close_shop() {
    scr_payment_clear_selection();
    global.game_manager.state = EstadoJogo.APOSTA;
	layer_set_visible("Assets", false);
}
