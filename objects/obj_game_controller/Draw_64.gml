switch global.game_state {
	case GAME_STATE.LEVEL:
		var _total_seconds = ceil(global.death_timer);
		var _mins = _total_seconds div 60;
		var _secs = _total_seconds mod 60;
		var _sec_string = (_secs < 10) ? "0" + string(_secs) : string(_secs);
		draw_text_scribble(timer_x, timer_y, "[fnt_timer][c_white]"+string(_mins) + ":" + string(_sec_string));
		
		draw_healthbar(timebar_x, timebar_y,
		timebar_x+timebar_w, timebar_y+timebar_h,
		(timebar_current/timebar_max)*100,
		c_gray, c_red, c_white, 0, true, false);
		
		draw_text_scribble(1700, 16, "[fnt_main][c_green]$"+string(global.money)+"/$"+string(global.money_req[global.level_number]));
	break;
	
	case GAME_STATE.TITLE:
		if (global.game_finished && room == rm_title) {
			draw_sprite(spr_complete_star, 0, 40, 850);
		}
	break;
}