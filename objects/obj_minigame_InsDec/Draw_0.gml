switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		//dim the busy background so the window is easy to read
		draw_set_alpha(0.55);
		draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
		draw_set_alpha(1);

		//InsDecoder.exe window (the MISSING BITS label is part of the sprite)
		draw_sprite(spr_insdec_window, 0, window_x, window_y);

		draw_set_font(fnt_pc);
		draw_set_valign(fa_middle);
		draw_set_halign(fa_left);
		var _blink = ((current_time div 400) mod 2 == 0) ? "_" : "";

		draw_text_transformed_color(window_x + 46, window_y + 110, "FILL IN THE MISSING BIT:", 0.55, 0.55, 0,
			ui_label, ui_label, ui_label, ui_label, 1);

		var _op = "";
		if (operator == 0) {
			_op = "+";
		} else _op = "-";

		//the two binary numbers, one bit per column; the missing bit is a box
		draw_set_halign(fa_center);
		var _rows = [bin_o_str1, bin_o_str2];
		var _rys = [row1_y, row2_y];
		var _b = 0; //counts blanks left to right, top number first
		for (var r = 0; r < 2; r++) {
			var _str = _rows[r];
			var _ry = _rys[r];
			for (var c = 1; c <= string_length(_str); c++) {
				var _bx = bit_x0 + (c - 1) * bit_w + bit_w / 2;
				var _ch = string_char_at(_str, c);
				if (_ch != "_") {
					draw_text_transformed_color(_bx, _ry, _ch, bit_scale, bit_scale, 0,
						ui_green, ui_green, ui_green, ui_green, 1);
					continue;
				}
				var _x1 = _bx - 32;
				var _x2 = _bx + 32;
				var _y1 = _ry - 46;
				var _y2 = _ry + 46;
				if (_b < submitted_count) {
					//already typed
					draw_rectangle_color(_x1, _y1, _x2, _y2, ui_amber_bg, ui_amber_bg, ui_amber_bg, ui_amber_bg, false);
					draw_rectangle_color(_x1, _y1, _x2, _y2, ui_amber, ui_amber, ui_amber, ui_amber, true);
					draw_text_transformed_color(_bx, _ry, string(player_inputs[_b]), bit_scale, bit_scale, 0,
						ui_amber, ui_amber, ui_amber, ui_amber, 1);
				} else if (_b == submitted_count && !answers_inputted) {
					//the bit being typed now
					draw_rectangle_color(_x1, _y1, _x2, _y2, ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
					draw_rectangle_color(_x1, _y1, _x2, _y2, c_lime, c_lime, c_lime, c_lime, true);
					draw_rectangle_color(_x1 + 1, _y1 + 1, _x2 - 1, _y2 - 1, c_lime, c_lime, c_lime, c_lime, true);
					var _t = string(player_text);
					_t = (string_length(_t) > 0) ? string_char_at(_t, string_length(_t)) : _blink;
					draw_text_transformed_color(_bx, _ry, _t, bit_scale, bit_scale, 0,
						c_lime, c_lime, c_lime, c_lime, 1);
				} else {
					//still to come
					draw_rectangle_color(_x1, _y1, _x2, _y2, ui_amber_dim, ui_amber_dim, ui_amber_dim, ui_amber_dim, true);
				}
				_b++;
			}
		}

		//operator, sum line and the decimal result
		draw_text_transformed_color(bit_x0 - 70, row2_y, _op, bit_scale, bit_scale, 0,
			ui_green, ui_green, ui_green, ui_green, 1);
		draw_line_width_color(bit_x0 - 100, sum_line_y, bit_x0 + 8 * bit_w + 20, sum_line_y, 4, ui_green, ui_green);
		draw_text_transformed_color(bit_x0 - 70, result_y, "=", bit_scale, bit_scale, 0,
			ui_green, ui_green, ui_green, ui_green, 1);
		draw_set_halign(fa_left);
		var _res = string(dec_ans);
		draw_text_transformed_color(bit_x0 + 10, result_y, _res, bit_scale, bit_scale, 0,
			ui_green, ui_green, ui_green, ui_green, 1);
		draw_text_transformed_color(bit_x0 + 30 + string_width(_res) * bit_scale, result_y + 10, "(decimal)", 0.5, 0.5, 0,
			ui_label, ui_label, ui_label, ui_label, 1);

		//bottom bar: bits left to fill and the controls
		var _fy = window_y + 761;
		draw_set_halign(fa_right);
		draw_text_transformed_color(window_x + 384, _fy, string(max(missing_digits - submitted_count, 0)), 0.7, 0.7, 0,
			c_black, c_black, c_black, c_black, 1);
		draw_set_halign(fa_left);
		draw_text_transformed_color(window_x + 430, _fy, "> TYPE 0 OR 1, PRESS [ENTER]" + _blink, 0.6, 0.6, 0,
			c_black, c_black, c_black, c_black, 1);

		//TEST MODE result screen (never shows in the real game)
		if (test_mode && test_result != "") {
			draw_set_alpha(0.7);
			draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
			draw_set_alpha(1);
			var _rc = (string_pos("PASSED", test_result) == 1) ? c_lime : c_red;
			draw_set_halign(fa_center);
			draw_text_transformed_color(room_width / 2, room_height / 2 - 60, test_result, 0.9, 0.9, 0,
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
draw_healthbar(timebar_x, timebar_y, timebar_x+timebar_w, timebar_y+timebar_h,
(timebar_current/timebar_max)*100, c_dkgray, c_white, c_white, 3, true, false);
