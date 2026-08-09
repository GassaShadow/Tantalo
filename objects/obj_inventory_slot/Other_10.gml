if (_stack == noone) {
    exit;
}

if (global.game_manager.state == EstadoJogo.LOJA) {
    // Manda 1 moeda desta pilha (a primeira disponível) pro potinho de pagamento
	audio_play_sound(Coin_Dropped_on_Wood_Rattle, 0, false);
    var _idx = _stack.indices[0];
    global.inventory[_idx].selected_for_payment = true;
} else {
    //Seleciona 1 moeda desta pilha pra próxima aposta
    scr_select_coin(_stack.indices[0]);
}