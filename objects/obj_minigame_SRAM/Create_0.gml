//generate a cache of hex values
//give random hex values to the player
//player must determine if they are already in the cache

parent_part = noone;

//TEST MODE: lets this minigame run on its own in a test room (no main game running).
//Press 1-5 to pick a level. When a round ends it shows PASSED/FAILED and restarts.
//Has no effect during the real game.
test_mode = !instance_exists(obj_game_controller);
if (test_mode) {
	global.substate = SUBSTATE.IN_MINIGAME;
	if (!variable_global_exists("level_number")) global.level_number = 0;
	randomize();
}

hex_ranges = [8, 10, 12, 14, 15];
hex_range = hex_ranges[global.level_number];
hex_count = irandom_range(hex_ranges[0], hex_range);

hex_list = [];
for (var i = 0; i < hex_range; i++) {
	var _hex = make_hex();
	array_push(hex_list, _hex);
}

questions = [];
correct_answers = [];
player_answers = [];

for (var i = 0; i < 3; i++) {
	var _torf = choose(0, 1); //0 = not in cache, 1 = in cache
	if (_torf == 0) {
		var _hex = make_hex();
		while (array_contains(questions, _hex)) _hex = make_hex();
		//prevent duplicates (literally a 0.000006% chance but whatever)
		array_push(questions, _hex);
		array_push(correct_answers, "NULL");
	} else {
		var _hex = hex_list[irandom_range(0, array_length(hex_list)-1)];
		array_push(questions, _hex);
		array_push(correct_answers, _hex);
	}
}

for (var i = 0; i < array_length(hex_list); i++) {
	show_debug_message(hex_list[i]);
}
for (var i = 0; i < 3; i++) {
	show_debug_message("Question "+string(i+1)+": "+questions[i]);
	show_debug_message("Answer "+string(i+1)+": "+correct_answers[i]);
}
question_count = array_length(questions);

questions_answered = 0;
answers_submitted = false;

//answer buttons (the shared check / X sprites, drawn at 80% size)
button_scale = 0.8;
yes_button_x = 1000;
no_button_x = 1420;
button_y = 640;

level_timers = [10, 10, 8, 8, 5];
	//timer per question
timer = level_timers[global.level_number];

timebar_x = 80;
timebar_y = 140;
timebar_w = 40;
timebar_h = 240;
timebar_current = timer;
timebar_max = timebar_current;

//computer-style layout (sprites: spr_sram_window, spr_sram_dialog)
//cache window "SRAM_Cache.exe" on the left, question box "Memory Check" on the right
window_x = 190;
window_y = 50;
row_y = window_y + 130;		//first cache row
row_h = 54;					//space between rows (fits all 15 rows at level 5)
addr_x = window_x + 36;
data_x = window_x + 150;

dialog_x = 930;
dialog_y = 110;

text_scale = 0.62;			//fnt_pc is 48pt; this makes the rows about 30px tall
cache_col = make_color_rgb(120, 255, 170);
addr_col = make_color_rgb(0, 170, 90);

failed_minigame = false;