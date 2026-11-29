switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		//dim the busy background so the windows are easy to read
		draw_set_alpha(0.55);
		draw_set_color(c_black);
		draw_rectangle(0, 0, room_width, room_height, false);
		draw_set_alpha(1);
		
		//cache window: SRAM_Cache.exe (ADDR / DATA rows)
		draw_sprite(spr_sram_window, 0, window_x, window_y);
		draw_set_font(fnt_pc);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		var _digits = "0123456789ABCDEF";
		for (var i = 0; i < array_length(hex_list); i++) {
			var _ry = row_y + i * row_h;
			var _addr = string_char_at(_digits, (i div 16) + 1) + string_char_at(_digits, (i mod 16) + 1);
			draw_text_transformed_color(addr_x, _ry, _addr, text_scale, text_scale, 0,
			addr_col, addr_col, addr_col, addr_col, 1);
			draw_text_transformed_color(data_x, _ry, hex_list[i], text_scale, text_scale, 0,
			cache_col, cache_col, cache_col, cache_col, 1);
		}
		//blinking terminal cursor
		if ((current_time div 500) mod 2 == 0) {
			draw_text_transformed_color(addr_x, window_y + 930, "> _", text_scale, text_scale, 0,
			addr_col, addr_col, addr_col, addr_col, 1);
		}
		
		//question box: Memory Check
		draw_sprite(spr_sram_dialog, 0, dialog_x, dialog_y);
		if (!answers_submitted) {
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
			draw_text_transformed_color(dialog_x + 320, dialog_y + 240, questions[questions_answered],
			1, 1, 0, c_black, c_black, c_black, c_black, 1);
			draw_set_halign(fa_left);
			draw_set_valign(fa_top);
			draw_text_transformed_color(dialog_x + 40, dialog_y + 330,
			"Question " + string(questions_answered + 1) + " of " + string(question_count),
			0.5, 0.5, 0, c_dkgray, c_dkgray, c_dkgray, c_dkgray, 1);
		}
		
		//answer buttons: the shared check / X sprites with a drop shadow,
		//growing slightly while the mouse is over them
		var _btns = [[spr_mg_button_yes, yes_button_x], [spr_mg_button_no, no_button_x]];
		for (var b = 0; b < 2; b++) {
			var _spr = _btns[b][0];
			var _bx = _btns[b][1];
			var _bw = sprite_get_width(_spr) * button_scale;
			var _bh = sprite_get_height(_spr) * button_scale;
			var _hover = point_in_rectangle(mouse_x, mouse_y, _bx, button_y, _bx + _bw, button_y + _bh);
			var _s = button_scale * (_hover ? 1.05 : 1);
			var _off = sprite_get_width(_spr) * (_s - button_scale) / 2;
			draw_sprite_ext(_spr, 0, _bx + 10, button_y + 12, button_scale, button_scale, 0, c_black, 0.45);
			draw_sprite_ext(_spr, 0, _bx - _off, button_y - _off, _s, _s, 0, c_white, 1);
		}
		
		//reset draw settings for everything else
		draw_set_color(c_white);
		draw_set_alpha(1);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	break;
}
draw_healthbar(timebar_x, timebar_y, timebar_x+timebar_w, timebar_y+timebar_h,
(timebar_current/timebar_max)*100, c_dkgray, c_white, c_white, 3, true, false);