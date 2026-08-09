/// @description HUD básico (somente texto, sem sprites/UI gráfica)

draw_set_color(c_white);
draw_set_font(fnt_default);

if (state == EstadoJogo.DIALOGO) {
    scr_dialogo_draw();
}
//progress
if (state == EstadoJogo.APOSTA) {
    draw_text(20, 20, "Progresso: " + string(win_streak) + "/" + string(win_streak_target));
}

//boss
if (state == EstadoJogo.BOSS) {
    draw_text(20, 20, "BOSS - Placar: Você " + string(boss_player_score) + " x " + string(boss_boss_score) + " Boss");
}

//qte shoop
if (state == EstadoJogo.LOJA) {
    draw_text(20, 20, "Valor selecionado: " + string(scr_payment_get_value()));
}

//qtd inventory
if (state != EstadoJogo.MENU && state != EstadoJogo.DIALOGO) {
    draw_text(20, 50, "Moedas no inventário: " + string(scr_inventory_total_coins()));
}
if (state == EstadoJogo.MENU)
{
	draw_set_font(fnt_tittle)
	draw_set_halign(fa_center);
	draw_text(room_width/2+50, 380, "Sentar-se a mesa?");
	draw_set_font(global.font);
	draw_set_halign(-1);
}

// debug
//draw_text(20, 80, "Estado: " + string(state));

//mensagem final
if (state == EstadoJogo.GAMEOVER) {
	draw_set_font(fnt_tittle)
	draw_set_halign(fa_center);
    draw_text(room_width/2+50, 380, game_won ? "VOCÊ VENCEU O TÂNTALO!" : "GAME OVER - Sem moedas. Deseja jogar novamente?");
	draw_set_font(global.font);
	draw_set_halign(-1);
}

if (global.tooltip_data != noone) {
    scr_draw_tooltip(global.tooltip_data, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0));
	show_debug_message("kkkk")
}
