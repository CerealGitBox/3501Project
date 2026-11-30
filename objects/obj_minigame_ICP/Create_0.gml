//simulation of the ICP loop
//go through each step of fetch-decode-execute-write
//fetch:
//	spawn list of hex values, force player to find correct one
//decode:
//	player must decode the hex instruction into binary
//execute:
//	player must find the correct answer to the expression
//write:
//	player must determine if the written answer is correct

parent_part = noone;

//TEST MODE: lets this minigame run on its own in a test room (no main game running).
//When a round ends the result shows on screen: R or Enter replays, 1-5 picks the level.
//(Level keys only work on the result screen, since digits are used for answers.)
//Has no effect during the real game.
test_mode = !instance_exists(obj_game_controller);
if (test_mode) {
	global.substate = SUBSTATE.IN_MINIGAME;
	if (!variable_global_exists("level_number")) global.level_number = 0;
	randomize();
}
test_result = "";
test_finish = function(_msg) {
	test_result = _msg; //shown by Draw; no pop-up (pop-ups break in the browser)
};

level_timers = [40, 10, 8, 8, 5];
timer = level_timers[global.level_number];

timebar_x = 80;
timebar_y = 140;
timebar_w = 40;
timebar_h = 240;
timebar_current = timer;
timebar_max = timebar_current;

hex_list = [];
for (var i = 0; i < 8; i++) {
	var _hex = make_hex();
	array_push(hex_list, _hex);
}

hex_index = irandom_range(0, array_length(hex_list)-1);

//UI layout: the 8 addresses sit in a 2 x 4 grid of boxes inside the ICP_Pipeline.exe window
//(the click areas follow these values)
hex_x_pos = [500, 1000, 500, 1000, 500, 1000, 500, 1000];
hex_y_pos = [360, 360, 460, 460, 560, 560, 660, 660];

hex_w = 420;
hex_h = 72;

hex_rect_x1 = hex_x_pos[0];
hex_rect_y1 = hex_y_pos[0];
hex_rect_x2 = hex_x_pos[7];
hex_rect_y2 = hex_y_pos[7];

equation_ranges = [10, 22, 31, 36, 49];
equation_range = equation_ranges[global.level_number];

dec_answers = [];
player_answers = [];
answers_submitted = 0;
dec_p1 = irandom_range(0, equation_range);
dec_p2 = irandom_range(0, equation_range);
while (dec_p1 == dec_p2) dec_p2 = irandom_range(equation_range*-1, equation_range);
array_push(dec_answers, dec_p1, dec_p2);
show_debug_message("Dec1: "+string(dec_p1)+", Dec2: "+string(dec_p2));

dec_ans = 0;
dec_ans = dec_p1 + dec_p2;

binary_p1 = dec_to_bin(dec_p1, 8);
binary_p2 = dec_to_bin(dec_p2, 8);

faulty = choose(true, false);

enum ICP_STATE {
	FETCH,
	DECODE,
	EXECUTE,
	WRITE,
	OTHER
}
icp_state = ICP_STATE.FETCH;

player_text = "";
keyboard_string = "";

rand_hex = make_hex();

final_bin_string = ""
if (faulty) {
	var _rn = irandom_range(0, 49);
	final_bin_string = dec_to_bin(_rn, 8);
} else final_bin_string = (dec_to_bin(dec_ans, 8));

//check / X buttons drawn at 60% size; their click areas are scaled to match
button_scale = 0.6;
yes_button_x = 720;
no_button_x = 1020;
button_y = 640;

//UI layout: ICP_Pipeline.exe window (spr_icp_window)
window_x = 190;
window_y = 60;
ui_green = make_color_rgb(120, 255, 170);
ui_label = make_color_rgb(0, 170, 90);
ui_dim = make_color_rgb(46, 107, 68);
ui_row_bg = make_color_rgb(13, 58, 28);
ui_box = make_color_rgb(29, 107, 58);
ui_blue = make_color_rgb(10, 74, 138);

failed_minigame = false;