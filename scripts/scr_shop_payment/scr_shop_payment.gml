function scr_payment_get_value() {
    var _total = 0;
    var _len = array_length(global.inventory);
    for (var i = 0; i < _len; i++) {
        if (global.inventory[i].selected_for_payment) {
            _total += global.inventory[i].value;
        }
    }
    return _total;
}

function scr_payment_get_inventory_index_at(_pool_position) {
    var _count = 0;
    var _len = array_length(global.inventory);
    for (var i = 0; i < _len; i++) {
        if (global.inventory[i].selected_for_payment) {
            if (_count == _pool_position) {
                return i;
            }
            _count++;
        }
    }
    return -1;
}


function scr_payment_clear_selection() {
    var _len = array_length(global.inventory);
    for (var i = 0; i < _len; i++) {
        global.inventory[i].selected_for_payment = false;
    }
}
