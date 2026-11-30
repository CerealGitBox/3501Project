switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		//dim the busy background so the window is easy to read
		draw_set_alpha(0.55);
		draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
		draw_set_alpha(1);

		//Clock_Sync.exe window (scope grid and box labels are part of the sprite)
		draw_sprite(spr_clock_window, 0, window_x, window_y);

		//trace: only the current sweep (cleared in Step when the dot wraps)
		var _n = array_length(tracer_prev_x);
		for (var i = 1; i < _n; i++) {
			draw_line_width_color(tracer_prev_x[i-1] + 3, tracer_prev_y[i-1] + 3,
				tracer_prev_x[i] + 3, tracer_prev_y[i] + 3, 5, tracer_col, tracer_col);
		}
		draw_rectangle_color(tracer_x - 3, tracer_y - 3, tracer_x + 9, tracer_y + 9,
			tracer_col, tracer_col, tracer_col, tracer_col, false);

		draw_set_font(fnt_pc);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		var _cx = box_x + box_w / 2;

		//PERFECT / GOOD / MISS flash. Step sets the trace colour on every judged beat:
		//lime = perfect, yellow = good, red = miss
		if (beats_completed != ui_seen_beats) {
			ui_seen_beats = beats_completed;
			if (tracer_col == c_red) ui_flash_text = "MISS";
			else if (tracer_col == c_yellow) ui_flash_text = "GOOD";
			else ui_flash_text = "PERFECT";
			ui_flash_col = tracer_col;
			ui_flash_timer = 0.6;
		}
		if (ui_flash_timer > 0) {
			ui_flash_timer -= delta_time / 1000000;
			var _a = clamp(ui_flash_timer / 0.6, 0, 1);
			var _fs = 1.4 + (1 - _a) * 0.3;
			draw_text_transformed_color(_cx, box_y + 90, ui_flash_text, _fs, _fs, 0,
				ui_flash_col, ui_flash_col, ui_flash_col, ui_flash_col, _a);
		}

		//countdown 3 - 2 - 1 - GO! in the middle of the scope
		if (countdown_text != "") {
			var _cc = (countdown_text == "GO!") ? c_lime : c_white;
			draw_text_transformed_color(_cx, box_y + box_h / 2 - 40, countdown_text, 3, 3, 0,
				_cc, _cc, _cc, _cc, 1);
		}

		//status boxes: target BPM, beat counter, miss lights
		var _sy = window_y + 683;
		draw_set_halign(fa_right);
		draw_text_transformed_color(window_x + 394, _sy, string(target_bpm) + " BPM", 0.7, 0.7, 0,
			c_black, c_black, c_black, c_black, 1);
		draw_text_transformed_color(window_x + 794, _sy,
			string(min(beats_completed, total_beats)) + " / " + string(total_beats), 0.7, 0.7, 0,
			c_black, c_black, c_black, c_black, 1);
		for (var m = 0; m < 2; m++) { //2 misses fails the round
			var _lx = window_x + 1080 + m * 64;
			var _lc = (m < beats_missed) ? make_color_rgb(235, 30, 30) : make_color_rgb(90, 16, 16);
			draw_circle_color(_lx, _sy, 18, _lc, _lc, false);
			draw_circle_color(_lx, _sy, 18, c_black, c_black, true);
		}

		//hint line under the boxes
		//tells the player what to do before their turn starts
		var _hint = "> NOW PRESS [SPACE] ON THE BEAT";
		if (!preview_done) _hint = "> LISTEN... THEN PRESS [SPACE] ON THE BEAT";
		else if (!checking_bpm) _hint = "> GET READY TO PRESS [SPACE] ON THE BEAT";
		_hint += ((current_time div 400) mod 2 == 0) ? "_" : " "; //blinking cursor
		draw_set_halign(fa_center);
		draw_text_transformed_color(window_x + 620, window_y + 780, _hint, 0.7, 0.7, 0,
			c_black, c_black, c_black, c_black, 1);

		//TEST MODE result screen (never shows in the real game)
		if (test_mode && test_result != "") {
			draw_set_alpha(0.7);
			draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
			draw_set_alpha(1);
			var _rc = (string_pos("PASSED", test_result) == 1) ? c_lime : c_red;
			draw_set_halign(fa_center);
			draw_text_transformed_color(room_width / 2, room_height / 2 - 60, test_result, 1, 1, 0,
				_rc, _rc, _rc, _rc, 1);
			draw_text_transformed_color(room_width / 2, room_height / 2 + 40,
				"R / ENTER = play again    1-5 = change level", 0.6, 0.6, 0,
				c_white, c_white, c_white, c_white, 1);
		}

		//reset draw settings for other objects
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		draw_set_alpha(1);
	break;
}
