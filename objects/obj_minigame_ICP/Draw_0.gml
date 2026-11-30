switch global.substate {
case SUBSTATE.IN_MINIGAME:
	//dim the busy background so the window is easy to read
	draw_set_alpha(0.55);
	draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
	draw_set_alpha(1);

	//ICP_Pipeline.exe window
	draw_sprite(spr_icp_window, 0, window_x, window_y);

	draw_set_font(fnt_pc);
	draw_set_valign(fa_middle);
	var _blink = ((current_time div 400) mod 2 == 0) ? "_" : "";
	var _cx = room_width / 2;

	//progress bar: finished steps green, current step blue, later steps white
	var _steps = ["1 FETCH", "2 DECODE", "3 EXECUTE", "4 WRITE"];
	var _cur = icp_state; //FETCH, DECODE, EXECUTE, WRITE are 0-3 (OTHER = finished)
	for (var k = 0; k < 4; k++) {
		var _sx = window_x + 26 + k * 376;
		var _sy = window_y + 64;
		var _fill = (k < _cur) ? ui_box : ((k == _cur) ? ui_blue : c_white);
		var _tc = (k <= _cur) ? c_white : c_gray;
		draw_rectangle_color(_sx, _sy, _sx + 366, _sy + 64, _fill, _fill, _fill, _fill, false);
		if (k > _cur) draw_rectangle_color(_sx, _sy, _sx + 366, _sy + 64, c_gray, c_gray, c_gray, c_gray, true);
		draw_set_halign(fa_center);
		draw_text_transformed_color(_sx + 183, _sy + 32, _steps[k], 0.6, 0.6, 0, _tc, _tc, _tc, _tc, 1);
	}

	draw_set_halign(fa_left);
	var _lx = window_x + 46;  //left edge of text in the screen area
	var _ly = window_y + 190; //step instruction line
	var _hint = "";

	switch icp_state {
		case ICP_STATE.FETCH:
			draw_text_transformed_color(_lx, _ly, "FIND THIS INSTRUCTION IN MEMORY:", 0.55, 0.55, 0,
				ui_label, ui_label, ui_label, ui_label, 1);
			//target address
			draw_rectangle_color(940, _ly - 34, 1300, _ly + 34, ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
			draw_rectangle_color(940, _ly - 34, 1300, _ly + 34, c_lime, c_lime, c_lime, c_lime, true);
			draw_set_halign(fa_center);
			draw_text_transformed_color(1120, _ly, hex_list[hex_index], 0.9, 0.9, 0, c_lime, c_lime, c_lime, c_lime, 1);
			//the 8 addresses, highlighted when the mouse is over one
			for (var i = 0; i < array_length(hex_list); i++) {
				var _x1 = hex_x_pos[i];
				var _y1 = hex_y_pos[i];
				var _hover = point_in_rectangle(mouse_x, mouse_y, _x1, _y1, _x1 + hex_w, _y1 + hex_h);
				if (_hover) draw_rectangle_color(_x1, _y1, _x1 + hex_w, _y1 + hex_h,
					ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
				var _bc = _hover ? c_lime : ui_box;
				draw_rectangle_color(_x1, _y1, _x1 + hex_w, _y1 + hex_h, _bc, _bc, _bc, _bc, true);
				draw_rectangle_color(_x1 + 1, _y1 + 1, _x1 + hex_w - 1, _y1 + hex_h - 1, _bc, _bc, _bc, _bc, true);
				var _tc2 = _hover ? c_white : ui_green;
				draw_text_transformed_color(_x1 + hex_w / 2, _y1 + hex_h / 2, hex_list[i], 0.9, 0.9, 0,
					_tc2, _tc2, _tc2, _tc2, 1);
			}
			draw_set_halign(fa_left);
			_hint = "> CLICK THE ADDRESS THAT MATCHES";
		break;

		case ICP_STATE.DECODE:
			draw_text_transformed_color(_lx, _ly, "CONVERT EACH OPERAND FROM BINARY TO DECIMAL:", 0.55, 0.55, 0,
				ui_label, ui_label, ui_label, ui_label, 1);
			var _names = ["A", "B"];
			var _bins = [binary_p1, binary_p2];
			for (var r = 0; r < 2; r++) {
				var _ry = window_y + 340 + r * 120;
				var _done = (r < answers_submitted);
				var _now = (r == answers_submitted);
				var _rc = _done ? ui_green : (_now ? c_white : ui_dim);
				if (_now) {
					draw_rectangle_color(window_x + 26, _ry - 46, window_x + 1514, _ry + 46,
						ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
					draw_text_transformed_color(window_x + 46, _ry, ">", 1, 1, 0, c_lime, c_lime, c_lime, c_lime, 1);
				}
				draw_text_transformed_color(300, _ry, _names[r], 1, 1, 0, _rc, _rc, _rc, _rc, 1);
				draw_text_transformed_color(420, _ry, _bins[r], 1, 1, 0, _rc, _rc, _rc, _rc, 1);
				draw_text_transformed_color(780, _ry, "=", 1, 1, 0, _rc, _rc, _rc, _rc, 1);
				if (_done) draw_text_transformed_color(860, _ry, string(dec_answers[r]), 1, 1, 0,
					ui_green, ui_green, ui_green, ui_green, 1);
				if (_now) draw_text_transformed_color(860, _ry, string(player_text) + _blink, 1, 1, 0,
					c_lime, c_lime, c_lime, c_lime, 1);
			}
			_hint = "> TYPE THE DECIMAL VALUE OF " + ((answers_submitted == 0) ? "A" : "B") + ", PRESS [ENTER]";
		break;

		case ICP_STATE.EXECUTE:
			draw_text_transformed_color(_lx, _ly, "ADD THE DECODED OPERANDS:", 0.55, 0.55, 0,
				ui_label, ui_label, ui_label, ui_label, 1);
			draw_text_transformed_color(300, window_y + 340,
				"A = " + string(dec_p1) + "    B = " + string(dec_p2), 0.8, 0.8, 0,
				ui_green, ui_green, ui_green, ui_green, 1);
			var _ey = window_y + 460;
			draw_rectangle_color(window_x + 26, _ey - 46, window_x + 1514, _ey + 46,
				ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
			draw_text_transformed_color(window_x + 46, _ey, ">", 1, 1, 0, c_lime, c_lime, c_lime, c_lime, 1);
			var _sum = string(dec_p1) + " + " + string(dec_p2) + " = ";
			draw_text_transformed_color(300, _ey, _sum, 1, 1, 0, c_white, c_white, c_white, c_white, 1);
			draw_text_transformed_color(300 + string_width(_sum), _ey, string(player_text) + _blink, 1, 1, 0,
				c_lime, c_lime, c_lime, c_lime, 1);
			_hint = "> TYPE A + B IN DECIMAL, PRESS [ENTER]";
		break;

		case ICP_STATE.WRITE:
			draw_text_transformed_color(_lx, _ly, "RESULT WRITTEN BACK:", 0.55, 0.55, 0,
				ui_label, ui_label, ui_label, ui_label, 1);
			draw_text_transformed_color(300, window_y + 320, rand_hex + "  <-  " + final_bin_string, 1, 1, 0,
				ui_green, ui_green, ui_green, ui_green, 1);
			draw_text_transformed_color(300, window_y + 400,
				"(you calculated " + string(dec_p1) + " + " + string(dec_p2) + " = " + string(dec_ans) + ")",
				0.6, 0.6, 0, ui_label, ui_label, ui_label, ui_label, 1);
			draw_set_halign(fa_center);
			draw_text_transformed_color(_cx, window_y + 510, "Is the ICP faulty?", 0.9, 0.9, 0,
				c_white, c_white, c_white, c_white, 1);
			draw_set_halign(fa_left);
			//check / X buttons with a drop shadow; they grow a little when hovered
			var _sprs = [spr_mg_button_yes, spr_mg_button_no];
			var _bxs = [yes_button_x, no_button_x];
			for (var b = 0; b < 2; b++) {
				var _spr = _sprs[b];
				var _bw = sprite_get_width(_spr) * button_scale;
				var _bh = sprite_get_height(_spr) * button_scale;
				var _bx = _bxs[b];
				var _on = point_in_rectangle(mouse_x, mouse_y, _bx, button_y, _bx + _bw, button_y + _bh);
				var _s = _on ? button_scale * 1.05 : button_scale;
				var _off = _on ? (_bw * 0.025) : 0;
				draw_sprite_ext(_spr, 0, _bx + 8, button_y + 10, button_scale, button_scale, 0, c_black, 0.45);
				draw_sprite_ext(_spr, 0, _bx - _off, button_y - _off, _s, _s, 0, c_white, 1);
			}
			_hint = "> FAULTY? CLICK THE CHECK.  WORKING? CLICK THE X.";
		break;
	}

	//hint line at the bottom of the window
	if (_hint != "") {
		draw_text_transformed_color(window_x + 30, window_y + 855, _hint + _blink, 0.6, 0.6, 0,
			c_black, c_black, c_black, c_black, 1);
	}

	//TEST MODE result screen (never shows in the real game)
	if (test_mode && test_result != "") {
		draw_set_alpha(0.7);
		draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
		draw_set_alpha(1);
		var _res = (string_pos("PASSED", test_result) == 1) ? c_lime : c_red;
		draw_set_halign(fa_center);
		draw_text_transformed_color(_cx, room_height / 2 - 60, test_result, 0.9, 0.9, 0,
			_res, _res, _res, _res, 1);
		draw_text_transformed_color(_cx, room_height / 2 + 40,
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
