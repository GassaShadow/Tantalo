function scr_array_contains(_array, _value) {
    var _len = array_length(_array);
    for (var i = 0; i < _len; i++) {
        if (_array[i] == _value) {
            return true;
        }
    }
    return false;
}
