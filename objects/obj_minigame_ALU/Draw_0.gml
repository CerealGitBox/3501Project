//dim the busy background so the window is easy to read
draw_set_alpha(0.55);
draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

//ALU_Diagnostic.exe window (column headers and the QUESTION box are part of the sprite)
draw_sprite(spr_alu_window, 0, window_x, window_y);

draw_set_font(fnt_pc);
draw_set_valign(fa_middle);
draw_set_halign(fa_left);
var _blink = ((current_time div 400) mod 2 == 0) ? "_" : "";

//table rows: # | operation | your answer | ALU output
for (var i = 0; i < question_count; i++) {
	var _y = row_y + i * row_h;
	var _current = (!answers_inputted && i == submitted_count);
	var _col = (i < submitted_count) ? ui_green : ui_dim;

	if (_current) {
		//highlight the question being answered; the player types straight into it
		draw_rectangle_color(window_x + 26, _y - 38, window_x + 1034, _y + 38,
			ui_row_bg, ui_row_bg, ui_row_bg, ui_row_bg, false);
		draw_text_transformed_color(col_num, _y, ">", row_scale, row_scale, 0, c_lime, c_lime, c_lime, c_lime, 1);
		draw_text_transformed_color(col_eq, _y, string(equations[i]), row_scale, row_scale, 0,
			c_white, c_white, c_white, c_white, 1);
		var _typed = string(player_text);
		if (string_length(_typed) > 8) _typed = string_copy(_typed, string_length(_typed) - 7, 8); //stays clear of the output column
		draw_text_transformed_color(col_ans, _y, _typed + _blink, row_scale, row_scale, 0,
			c_lime, c_lime, c_lime, c_lime, 1);
	} else {
		draw_text_transformed_color(col_num, _y, string(i + 1), row_scale, row_scale, 0, _col, _col, _col, _col, 1);
		draw_text_transformed_color(col_eq, _y, string(equations[i]), row_scale, row_scale, 0,
			_col, _col, _col, _col, 1);
		if (submitted_count > i) {
			var _ans = string(input_answers[i]);
			if (string_length(_ans) > 9) _ans = string_copy(_ans, 1, 9);
			draw_text_transformed_color(col_ans, _y, _ans, row_scale, row_scale, 0, _col, _col, _col, _col, 1);
		}
	}

	//CPU responses
	if (bools_calculated) {
		var _bc = (string(bool_outputs[i]) == "TRUE") ? c_lime : make_color_rgb(255, 60, 60);
		draw_text_transformed_color(col_out, _y, string(bool_outputs[i]), row_scale, row_scale, 0,
			_bc, _bc, _bc, _bc, 1);
	}
}

//bottom bar: question counter and hint
var _fy = window_y + 855;
draw_set_halign(fa_right);
draw_text_transformed_color(window_x + 384, _fy,
	string(min(submitted_count + 1, question_count)) + " / " + string(question_count), 0.7, 0.7, 0,
	c_black, c_black, c_black, c_black, 1);
draw_set_halign(fa_left);
var _hint = bools_calculated ? "> IS THE ALU FAULTY? ANSWER Y/N" : "> TYPE ANSWER, PRESS [ENTER]";
draw_text_transformed_color(window_x + 420, _fy, _hint + _blink, 0.45, 0.45, 0, //fits the bar beside the QUESTION box
	c_black, c_black, c_black, c_black, 1);

//ALU Check pop-up once the ALU has answered
if (bools_calculated) {
	draw_sprite(spr_alu_dialog, 0, dialog_x, dialog_y);
	var _yn = string(player_text);
	if (string_length(_yn) > 12) _yn = string_copy(_yn, string_length(_yn) - 11, 12);
	draw_text_transformed_color(dialog_x + 70, dialog_y + 240, _yn + _blink, 1, 1, 0,
		c_black, c_black, c_black, c_black, 1);
}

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

//time bar (same as every other minigame)
draw_healthbar(timebar_x, timebar_y, timebar_x+timebar_w, timebar_y+timebar_h,
(timebar_current/timebar_max)*100, c_dkgray, c_white, c_white, 3, true, false);
