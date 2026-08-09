//layer effect
effect_vignette = layer_get_fx("Effect_Vignette");
time = 0;
anim = false;
hurt_timer = 0;
hurt_duration = game_get_speed(gamespeed_fps) * 0.5;

global.layer_manager = id;