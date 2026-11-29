if (point_in_rectangle(mouse_y, mouse_y, x, y,
x+sprite_get_width(spr_go_button), y+sprite_get_height(spr_go_button))) {
	if (mouse_check_button_pressed(mb_left)) {
		global.substate = SUBSTATE.DEFAULT;
		global.game_state = GAME_STATE.LEVEL;
		transition_start(rm_main, sq_fadeout, sq_fadein);
		instance_destroy();
	}
}