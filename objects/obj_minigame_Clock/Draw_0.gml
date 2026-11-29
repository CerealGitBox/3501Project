switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		draw_rectangle_color(box_x, box_y, box_x+box_w, box_y+box_h,
		c_dkgray, c_dkgray, c_dkgray, c_dkgray, false);
		
		if (countdown_text != "") {
			draw_text_scribble(700, 500, "[fnt_pc][c_white]"+countdown_text);
		}
		
		draw_rectangle_color(tracer_x, tracer_y, tracer_x+6, tracer_y+6,
		tracer_col, tracer_col, tracer_col, tracer_col, false);
		for (var i = 0; i < array_length(tracer_prev_x); i++) {
			draw_rectangle_color(tracer_prev_x[i], tracer_prev_y[i],
			tracer_prev_x[i]+6, tracer_prev_y[i]+6,
			tracer_col, tracer_col, tracer_col, tracer_col, false);
		}
	break;
}
