/// @description Define qual moeda do inventário será usada na próxima aposta
function scr_select_coin(_index) {
    if (_index >= 0 && _index < array_length(global.inventory)) {
        global.selected_coin_index = _index;
    }
}

/// @description Retorna o Struct Coin atualmente selecionado (ou noone se inventário vazio)
function scr_get_selected_coin() {
    if (array_length(global.inventory) <= 0) {
        return noone;
    }

    if (global.selected_coin_index >= array_length(global.inventory)) {
        global.selected_coin_index = 0;
    }

    return global.inventory[global.selected_coin_index];
}

/// @description Adiciona uma instância de moeda ao inventário do jogador
function scr_inventory_add_coin(_coin) {
    array_push(global.inventory, _coin);
}

/// @description Remove uma moeda do inventário pelo índice (usado ao perder ou vender)
function scr_inventory_remove_coin(_index) {
    if (_index >= 0 && _index < array_length(global.inventory)) {
        array_delete(global.inventory, _index, 1);

        //Corrige seleção se o índice removido bagunçou a seleção atual
        if (global.selected_coin_index >= array_length(global.inventory)) {
            global.selected_coin_index = max(0, array_length(global.inventory) - 1);
        }
    }
}

/// @description Retorna a quantidade total de moedas no inventário (usado para checar Game Over)
function scr_inventory_total_coins() {
    return array_length(global.inventory);
}
