switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		var _op = "";
		if (operator == 0) {
			_op = " + ";
		} else _op = " - ";
		draw_text_scribble(520, 430,
		"[fnt_pc][c_white]"+bin_o_str1+_op+bin_o_str2+" = "+string(dec_ans));
		draw_text_scribble(700, 700, "[fnt_pc][c_lime]"+player_text);
	break;
}
draw_healthbar(timebar_x, timebar_y, timebar_x+timebar_w, timebar_y+timebar_h,
(timebar_current/timebar_max)*100, c_dkgray, c_white, c_white, 3, true, false);