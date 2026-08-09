/// @param {Struct.Coin} _coin
/// @returns {String}
/// @description Chave usada pra decidir se duas moedas empilham juntas: mesmo nome E mesmo estado.
function scr_coin_stack_key(_coin) {
    return _coin.name + "|" + string(_coin.used_before);
}

/// @description Recalcula global.inventory_stacks a partir de global.inventory. Cada item é um
/// struct { key, coin, count, indices }:
///   key     {String}          resultado de scr_coin_stack_key() pra essa pilha
///   coin    {Struct.Coin}     moeda representante da pilha (usada pro sprite/tooltip)
///   count   {Real}            quantas moedas dessa pilha existem no inventário agora
///   indices {Array<Real>}     índices (em global.inventory) de cada moeda dessa pilha, na ordem em que aparecem no inventário
function scr_inventory_compute_stacks() {
    var _stacks = [];
    var _len = array_length(global.inventory);

    for (var i = 0; i < _len; i++) {
        var _coin = global.inventory[i];

        if (_coin.selected_for_payment) {
            continue; // está no potinho da loja, não aparece no grid inventario
        }

        var _key = scr_coin_stack_key(_coin);

        // Procura uma pilha existente com a mesma chave
        var _stack_found = noone;
        var _stacks_len = array_length(_stacks);
        for (var j = 0; j < _stacks_len; j++) {
            if (_stacks[j].key == _key) {
                _stack_found = _stacks[j];
                break;
            }
        }

        if (_stack_found == noone) {
            array_push(_stacks, {
                key:     _key,
                coin:    _coin,
                count:   1,
                indices: [i]
            });
        } else {
            _stack_found.count += 1;
            array_push(_stack_found.indices, i);
        }
    }

    global.inventory_stacks = _stacks;
}