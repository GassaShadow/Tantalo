/// @param {Bool} _won  Resultado já calculado da aposta (true = jogador ganhou)
/// @description Inicia a animação de giro 
function scr_coin_visual_start_flip(_won) {
    if (!instance_exists(obj_coin_visual)) {
        return;
    }
    with (obj_coin_visual) {
        anim_state   = "flipping";
        anim_timer   = 0;
        pending_won  = _won;
    }
}
