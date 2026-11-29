if (point_in_rectangle(mouse_x, mouse_y, x, y,
x+sprite_get_width(spr_go_button), y+sprite_get_height(spr_go_button))) {
	var _con = instance_find(obj_game_controller, 0);
	if (mouse_check_button_pressed(mb_left)) {
		if (global.level_number <= 3) {
			global.level_number++;
			global.death_timer = global.level_timers[global.level_number];
			global.money_req = _con.money_reqs[global.level_number];
			global.saved_money = global.money;
			global.money = 0;
			global.game_state = GAME_STATE.LEVEL;
			_con.won_level = false;
			_con.timebar_current = global.death_timer;
			_con.timebar_max = _con.timebar_current;
			_con.first_folder_spawned = false;
			transition_start(rm_main, sq_fadeout, sq_fadein);
		} else {
			global.game_finished = true;
			global.game_state = GAME_STATE.TITLE;
			transition_start(rm_title, sq_fadeout, sq_fadein);
		}
		global.substate = SUBSTATE.DEFAULT;
		instance_destroy();
	}
}