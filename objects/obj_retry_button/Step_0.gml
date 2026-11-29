var _dt = delta_time / 1000000;
fail_timer += _dt;

//UNEMPLOYED fades in and slowly grows, like Dark Souls' YOU DIED
var _t = clamp((fail_timer - title_delay) / title_fade, 0, 1);
title_alpha = _t;
title_scale = 0.92 + 0.10 * (1 - power(1 - _t, 3));
//keep creeping larger very slowly afterwards
title_scale = min(title_scale + 0.01 * max(0, fail_timer - title_delay - title_fade), 1.06);

//Retry fades in after the title
prompt_alpha = clamp((fail_timer - prompt_delay) / prompt_fade, 0, 1);

//retry only works once Retry is visible
retry_hover = false;
if (prompt_alpha >= 0.5) {
	retry_hover = point_in_rectangle(mouse_x, mouse_y,
	screen_cx - retry_w / 2 - 30, retry_y - retry_h / 2 - 10,
	screen_cx + retry_w / 2 + 30, retry_y + retry_h / 2 + 10);

	if ((retry_hover && mouse_check_button_pressed(mb_left))
	|| keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
		var _con = instance_find(obj_game_controller, 0);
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
