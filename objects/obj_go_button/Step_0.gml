if (room == rm_results && !global.mid_transition) {
	y = lerp(y, 704, 0.1);
}

if (point_in_rectangle(mouse_x, mouse_y, x, y,
x+sprite_get_width(spr_go_button), y+sprite_get_height(spr_go_button))) {
	var _con = instance_find(obj_game_controller, 0);
	var _mus = instance_find(obj_music_controller, 0);
	if (mouse_check_button_pressed(mb_left)) {
		if (global.level_number <= 3) {
			global.level_number++;
			global.death_timer = global.level_timers[global.level_number];
			global.money_req = _con.money_reqs[global.level_number];
			global.money = 0;
			global.game_state = GAME_STATE.LEVEL;
			_con.won_level = false;
			_con.timebar_current = global.death_timer;
			_con.timebar_max = _con.timebar_current;
			_con.first_folder_spawned = false;
			_con.parts_fixed = 0;
			_con.parts_broken = 0;
			audio_sound_gain(_mus.current, 0, false);
			_mus.music_playing = false;
			transition_start(rm_main, sq_fadeout, sq_fadein);
		} else {
			global.game_finished = true;
			global.level_number = 0;
			global.death_timer = global.level_timers[global.level_number];
			global.money_req = _con.money_reqs[global.level_number];
			global.saved_money = 0;
			global.money = 0;
			global.game_state = GAME_STATE.LEVEL;
			_con.won_level = false;
			_con.timebar_current = global.death_timer;
			_con.timebar_max = _con.timebar_current;
			_con.first_folder_spawned = false;
			_con.parts_fixed = 0;
			_con.parts_broken = 0;
			global.game_state = GAME_STATE.TITLE;
			transition_start(rm_title, sq_fadeout, sq_fadein);
		}
		global.substate = SUBSTATE.DEFAULT;
		instance_destroy();
	}
}