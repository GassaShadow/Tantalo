#macro QTE_BONUS_AMOUNT   0.05   
#macro QTE_ZONE_WIDTH     0.08
#macro QTE_CURSOR_SPEED   1.4

/// @description Inicia o QTE: sorteia a posição da faixa verde e ativa a barra.
function scr_qte_start() {
    if (!instance_exists(obj_qte_bar)) {
        scr_finalize_bet(0);
        return;
    }
	
    global.game_manager.qte_active = true;

    with (obj_qte_bar) {
        zone_start = random(1 - QTE_ZONE_WIDTH);
        cursor_pos = 0;
        dir  = 1;
        active     = true;
    }
}


/// @description Trava o cursor na posição atual, verifica se caiu na faixa verde e finaliza a aposta com/sem bônus.
function scr_qte_lock() {
    if (!instance_exists(obj_qte_bar)) {
        return;
    }

    var _hit = false;

    with (obj_qte_bar) {
        active = false;
        _hit = (cursor_pos >= zone_start) && (cursor_pos <= zone_start + QTE_ZONE_WIDTH);
    }

    global.game_manager.qte_active = false;
	
	 var _coin         = scr_get_selected_coin();
    var _bonus_amount = (_coin != noone) ? _coin.qte_bonus_override : QTE_BONUS_AMOUNT;
    var _bonus = _hit ? _bonus_amount : 0;
	scr_qte_spawn_bonus_popup(730, 320, _bonus);
    scr_finalize_bet(_hit ? _bonus : 0);
	
}

/// @param {Real} _x Posição X
/// @param {Real} _y Posição Y
/// @param {Real} _bonus_amount Valor de bônus
/// @param {String} [_layer] Layer da room onde o popup nasce (padrão "Particles")
/// @description Cria o popup flutuante de bônus (obj_qte_bonus_popup) numa posição qualquer.
function scr_qte_spawn_bonus_popup(_x, _y, _bonus_amount, _layer = "Particles") {
    var _popup = instance_create_layer(_x, _y, _layer, obj_qte_bonus_popup);
	if (_bonus_amount > 0) {
		_popup.color = c_lime;
	} else if (_bonus_amount < 0) {
		_popup.color = c_red;
	} else {
		_popup.color = c_white;
	}
    _popup.text = "+" + string(round(_bonus_amount * 100)) + "%";
    return _popup;
}

/// @param {Real} _bonus Bônus de chance (0 a 1) a somar temporariamente ao base_chance da moeda
/// @description Aplica o bônus do QTE na moeda selecionada, resolve a aposta (scr_resolve_bet,
/// sem nenhuma alteração nele) e dispara a animação da moeda. Restaura o base_chance original
/// da moeda depois, caso ela ainda exista no inventário (evita o bônus "grudar" pra sempre).
function scr_finalize_bet(_bonus) {
    var _coin = scr_get_selected_coin();
    var _original_chance = undefined;

    if (_coin != noone && _bonus > 0) {
        _original_chance = _coin.base_chance;
        _coin.base_chance = min(1, _coin.base_chance + _bonus); // nnunca passa de 100%
    }

    var _won = scr_resolve_bet();

    // Restaura o base_chance original
    if (_coin != noone && _original_chance != undefined && scr_array_contains(global.inventory, _coin)) {
        _coin.base_chance = _original_chance;
    }

    if (_won != undefined) {
        global.game_manager.coin_is_flipping = true;
        scr_coin_visual_start_flip(_won);
		audio_play_sound(Coin_Flung, 0, false);
    }

    global.game_manager.player_bet = false;
}