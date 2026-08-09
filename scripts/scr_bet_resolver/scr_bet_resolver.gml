/// @description Resolve a aposta usando a moeda atualmente selecionada no inventário.
/// @returns {Bool} true se o jogador ganhou a rodada (undefined se não havia aposta a resolver)
function scr_resolve_bet() {
    var _gm = global.game_manager;

    if (_gm.state != EstadoJogo.APOSTA && _gm.state != EstadoJogo.BOSS) {
        return undefined;
    }

    var _coin = scr_get_selected_coin();
    if (_coin == noone) {
        return undefined;
    }

    var _won = (random(1) < _coin.base_chance);

    var _result = _coin.apply_effect(_coin, _won);

    if (_result.consumed) {
        scr_inventory_remove_coin(global.selected_coin_index);
    } else if (_won && _result.profit > 0) {
        repeat (_result.profit) {
            scr_inventory_add_coin(scr_create_common_coin());	
        }
    }

    if (_gm.state == EstadoJogo.APOSTA) {
        if (_won) {
            _gm.win_streak++;
            if (_gm.win_streak >= _gm.win_streak_target) {
                _gm.pending_state = EstadoJogo.BOSS;
                _gm.boss_player_score = 0;
                _gm.boss_boss_score = 0;
            }
        } else {
           // _gm.win_streak = 0; // sequência zera, mas o jogo continua
        }
    } else if (_gm.state == EstadoJogo.BOSS) {
        if (_won) {
            _gm.boss_player_score++;
            if (_gm.boss_player_score >= _gm.boss_score_target) {
                _gm.game_won = true;
                _gm.state = EstadoJogo.GAMEOVER;
            }
        } else {
            _gm.boss_boss_score++;
            if (_gm.boss_boss_score >= _gm.boss_score_target) {
                _gm.game_won = false;
                _gm.state = EstadoJogo.GAMEOVER;
            }
        }
    }
    scr_shop_reroll();
	
    if (scr_inventory_total_coins() <= 0) {
        _gm.game_won = false;
        _gm.state = EstadoJogo.GAMEOVER;
    }

    return _won;
}