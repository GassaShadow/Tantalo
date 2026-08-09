/// @param {Real} _x Posição X 
/// @param {Real} _y Posição Y 
/// @param {Asset.GMParticleSystem} _particle_system_asset Asset criado no Editor de Partículas
/// @param {Real} [_duration] Frames até se autodestruir (padrão: 60 = 1 segundo a 60fps)
/// @param {Asset.GMRoomLayer} [_layer] Layer onde desenhar (padrão: layer da instância que chamou)
/// @returns {Id.ParticleSystem} o id do sistema criado
/// @description Toca um Particle System pronto numa posição qualquer da room. Se autodestrói sozinho após _duration frames.
function scr_particles_spawn_asset(_x, _y, _particle_system_asset, _duration = 60, _layer = undefined) {
    var _layer_id = (_layer != undefined) ? _layer : layer;
    var _ps = part_system_create_layer(_layer_id, false, _particle_system_asset);
    part_system_position(_ps, _x, _y);

    call_later(_duration, time_source_units_frames, method({ ps: _ps }, function() {
        if (part_system_exists(ps)) {
            part_system_destroy(ps);
        }
    }), false);

    return _ps;
}