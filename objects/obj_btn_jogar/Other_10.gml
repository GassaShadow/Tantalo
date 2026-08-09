global.game_manager.state = EstadoJogo.TRANSICAO;

if (instance_exists(obj_background)) {//anim background
    obj_background.image_speed = 1;
}
if audio_is_playing(snd_music_menu) {
	audio_stop_all();
	audio_play_sound(snd_music_gameplay, 0, true);
}
event_inherited();