_stack = (stack_index >= 0 && stack_index < array_length(global.inventory_stacks))
    ? global.inventory_stacks[stack_index]
    : noone;

has_coin = (_stack != noone);
enabled  = has_coin;
label    = "";

event_inherited();

if (has_coin && hover) {
    global.tooltip_data = {
        title:       _stack.coin.name,
        description: _stack.coin.description,
        effects:     _stack.coin.effects
    };
}