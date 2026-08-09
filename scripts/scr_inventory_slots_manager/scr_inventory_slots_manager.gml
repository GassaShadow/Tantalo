#macro INV_SLOT_START_X   464
#macro INV_SLOT_Y         640
#macro INV_SLOT_SPACING_X 80
#macro INV_SLOT_LAYER     "Inventory"

/// @description Garante que existam exatamente array_length(global.inventory_stacks)
/// instâncias de obj_inventory_slot, criando ou destruindo o necessário, e reposiciona +
/// reatribui o stack_index de cada uma (na mesma ordem de global.inventory_stacks).
function scr_inventory_slots_sync() {
    var _needed = array_length(global.inventory_stacks);

    while (array_length(global.inventory_slot_instances) < _needed) {
        var _new_slot = instance_create_layer(0, 0, INV_SLOT_LAYER, obj_inventory_slot);
        array_push(global.inventory_slot_instances, _new_slot);
		show_debug_message("a")
    }

    while (array_length(global.inventory_slot_instances) > _needed) {
        var _last_index  = array_length(global.inventory_slot_instances) - 1;
        var _extra_slot  = global.inventory_slot_instances[_last_index];

        if (instance_exists(_extra_slot)) {
            instance_destroy(_extra_slot);
        }

        array_delete(global.inventory_slot_instances, _last_index, 1);
    }

    var _count = array_length(global.inventory_slot_instances);
    for (var i = 0; i < _count; i++) {
        var _slot = global.inventory_slot_instances[i];

        if (!instance_exists(_slot)) {
            continue; 
        }

        _slot.stack_index = i;
        _slot.x = INV_SLOT_START_X + i * INV_SLOT_SPACING_X;
        _slot.y = INV_SLOT_Y;
    }
}