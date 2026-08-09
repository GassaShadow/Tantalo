if (effect_vignette != -1 && anim) {
    
    time += 0.05;
    
    var _base_X = 0.5 + (sin(time) * 0.05);
    var _base_Y = 1.2 + (sin(time) * 0.05);
    
    var _final_X = _base_X;
    var _final_Y = _base_Y;
    
    if (hurt_timer > 0) {
        hurt_timer--;
        
        var _progress = hurt_timer / hurt_duration;
        
        var _abrupt_X = 0.2;
        var _abrupt_Y = 0.6;
        
        _final_X = lerp(_base_X, _abrupt_X, _progress);
        _final_Y = lerp(_base_Y, _abrupt_Y, _progress);
    }
    
    fx_set_parameter(effect_vignette, "g_VignetteEdges", [_final_X, _final_Y]);
}