/// @function Coin(_data)
/// @param {Struct} _data Struct com todos os dados da moeda (ver fábricas abaixo para o formato).
///   name          {String}            Nome exibido no HUD
///   description   {String}            Usada no corpo do tooltip
///   effects       {Array<String>}     Lista de efeitos em texto simples, 1 por linha no tooltip
///   cost          {Real}              Custo na loja
///   value         {Real}              Valor da moeda para compras
///   base_chance   {Real}              Chance (0 a 1)
///   profit_on_win {Real}              Quantas moedas Comuns de lucro são geradas ao vencer
///   apply_effect  {Function}          Efeito especial pós-resultado
///   sprite        {Asset.GMSprite}    
function Coin(_data) constructor {
    name          = _data.name;
    description   = _data.description;
    effects       = _data.effects;
    cost          = _data.cost;
    value         = _data.value;
    base_chance   = _data.base_chance;
    profit_on_win = _data.profit_on_win;
    apply_effect  = _data.apply_effect;
    sprite        = _data.sprite;
	qte_bonus_override = _data[$ "qte_bonus_override"] ?? QTE_BONUS_AMOUNT;
    // Flag de controle usada por moedas com efeito "uma vez por run" (ex: Moeda Escudo)
    used_before = false;
    // Flag usada pelo sistema de pagamento da loja: true = esta moeda está no "potinho"
    selected_for_payment = false;
}

function coin_effect_common(_coin, _won) {
    if (_won) {
        return { consumed: false, profit: _coin.profit_on_win };
    } else {
        return { consumed: true, profit: 0 };
    }
}

function coin_effect_shield(_coin, _won) {
    if (_won) {
        return { consumed: false, profit: _coin.profit_on_win };
    }

    // Perdeu
    if (!_coin.used_before) {
        _coin.used_before = true; // consome o "escudo", mas não a moeda
        return { consumed: false, profit: 0 };
    } else {
        return { consumed: true, profit: 0 };
    }
}
function coin_effect_undefined(_coin, _won) {
	if (_won) {
        var _total = array_length(global.inventory);

        if (_total > 1) {
            var _other_index = irandom_range(0, _total - 1);
            while (_other_index == global.selected_coin_index) {
                _other_index = irandom_range(0, _total - 1);
            }

            scr_inventory_remove_coin(_other_index);

            if (_other_index < global.selected_coin_index) {
                global.selected_coin_index--;
            }

            return { consumed: false, profit: 0 };
        }
		
        return { consumed: true, profit: 0 };
    }

    if (!_coin.used_before) {
        _coin.used_before = true;
        return { consumed: false, profit: 0 };
    } else {
        return { consumed: true, profit: 0 };
    }
}

/// Moeda Comum: 50/50, aposta 1, se ganhar +1 de lucro, se perder some do inventário
function scr_create_common_coin() {
    return new Coin({
        name:          "Moeda Comum",
        description:   "A moeda mais comum do reino, gasta de tanto uso mas ainda confiável. É com ela que todo apostador começa a jornada.",
        effects: [
            "50% de chance de vencer a aposta",
            "Se ganhar: devolve a moeda + 1 de lucro",
            "Se perder: a moeda é perdida"
        ],
        cost:          0,
        value:         1,
        base_chance:   0.5,
        profit_on_win: 1,
        apply_effect:  coin_effect_common,
        sprite:        spr_coin_comum
    });
}

/// Moeda Viciada: 70% de chance vitória
function scr_create_loaded_coin() {
    var _cost = 5;
    return new Coin({
        name:          "Moeda Viciada",
        description:   "Forjada por trapaceiros de taverna, tem um peso escondido que a favorece bem mais do que deveria.",
        effects: [
            "70% de chance de vencer a aposta",
            "Se ganhar: devolve a moeda + 1 de lucro",
            "Se perder: a moeda é perdida"
        ],
        cost:          _cost,
        value:         _cost - 1,
        base_chance:   0.7,
        profit_on_win: 1,
        apply_effect:  coin_effect_common,
        sprite:        spr_coin_viciada
    });
}

/// Moeda da Ganância: 50/50, mas lucro de +2 moedas ao vencer
function scr_create_greedy_coin() {
    var _cost = 4;
    return new Coin({
        name:          "Moeda da Ganância",
        description:   "Reluz mais do que o normal, e quem a carrega sente um desejo cada vez maior por lucro.",
        effects: [
            "50% de chance de vencer a aposta",
            "Se ganhar: devolve a moeda + 2 de lucro",
            "Se perder: a moeda é perdida"
        ],
        cost:          _cost,
        value:         _cost - 1,
        base_chance:   0.5,
        profit_on_win: 2,
        apply_effect:  coin_effect_common,
        sprite:        spr_coin_ganancia
    });
}

/// Moeda Escudo: 50/50, mas na primeira derrota da run ela não é destruída
function scr_create_shield_coin() {
    var _cost = 3;
    return new Coin({
        name:          "Moeda Escudo",
        description:   "Envolta por um brilho protetor, essa moeda resiste à primeira derrota antes de sucumbir como as demais.",
        effects: [
            "50% de chance de vencer a aposta",
            "Se ganhar: devolve a moeda + 1 de lucro",
            "Se perder pela 1ª vez na run: sobrevive, sem custo",
            "Se perder de novo: a moeda é perdida"
        ],
        cost:          _cost,
        value:         _cost - 1,
        base_chance:   0.5,
        profit_on_win: 1,
        apply_effect:  coin_effect_shield,
        sprite:        spr_coin_escudo
    });
}

/// Moeda Indefinida: 80% de vitoria, ao ganhar perde uma moeda, mas na primeira derrota da run ela não é destruída
function scr_create_undefined_coin() {
    var _cost = 6;
    return new Coin({
        name:          "???",
        description:   "???",
        effects: [
            "80% de chance de vencer a aposta",
            "Se ganhar: perde uma moeda",
            "Se perder pela 1ª vez na run: sobrevive, sem custo",
            "Se perder de novo: a moeda é perdida"
        ],
        cost:          _cost,
        value:         0,
        base_chance:   0.8,
        profit_on_win: 0,
        apply_effect:  coin_effect_undefined,
        sprite:        spr_coin_undefined
    });
}

/// Moeda Indefinida: 80% de vitoria, ao ganhar perde uma moeda, mas na primeira derrota da run ela não é destruída
function scr_create_boost_coin() {
    var _cost = 3;
    return new Coin({
        name:          "Moeda Ágil",
        description:   "Deslizando entre carteiras, dizem que esta moeda já circulou o mundo inteiro.",
        effects: [
            "10% de chance de vencer a aposta",
            "Bônus de acerto é 80%",
            "Se ganhar: devolve a moeda + 1 de lucro",
            "Se perder: a moeda é perdida"
        ],
        cost:          _cost,
        value:         _cost-1,
        base_chance:   0.1,
        profit_on_win: 1,
        apply_effect:  coin_effect_common,
		qte_bonus_override: 0.8,
        sprite:        spr_coin_boost
    });
}