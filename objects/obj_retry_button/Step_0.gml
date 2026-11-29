if (point_in_rectangle(mouse_y, mouse_y, x, y,
x+sprite_get_width(spr_retry_button), y+sprite_get_height(spr_retry_button))) {
	var _con = instance_find(obj_game_controller, 0);
	if (mouse_check_button_pressed(mb_left)) {
		global.death_timer = global.level_timers[global.level_number];
		global.money_req = _con.money_reqs[global.level_number];
		global.money = 0;
		global.dragging_id = noone;
		global.folder_open_id = noone;
		global.part_instances = [];
		global.part_list = [];
		_con.pc_spawned = false;
		_con.timebar_current = global.death_timer;
		_con.timebar_max = _con.timebar_current;
		_con.first_folder_spawned = false;
		global.substate = SUBSTATE.DEFAULT;
		global.game_state = GAME_STATE.LEVEL;
		transition_start(rm_main, sq_fadeout, sq_fadein);
		instance_destroy();
	}
}