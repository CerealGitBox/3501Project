//generate 3-7 random math questions
//have player answer questions, CPU will say if they were correct or wrong
//if player answers correctly, CPU will always repsond true (if fine) or false (if faulty)
//if player answers incorrectly, CPU has 50/50 chance to respond true or false
//if player chooses wrong state of CPU, time penalty

parent_part = noone;
	//set to part id when spawned by an ALU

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

faulty = choose(true, false);
	//bool determining if the ALU is faulty
	//if false, correct answers are returned as true
	//otherwise, correct answers are returned as false
question_count = irandom_range(3, 7);
	//set number of questions

ranges = [10, 22, 31, 36, 49];
digit_range = ranges[global.level_number];
	//make numbers larger based on level for difficulty scaling

equations_generated = false;
submitted_count = 0;
answers_inputted = false;
bools_calculated = false;

keyboard_string = "";
player_text = "";

equations = array_create(7);
correct_answers = array_create(7);
input_answers = [];
bool_outputs = array_create(7);
wrong_count = 0;

equation_pos_x = 700;
answer_pos_x = 1108;
bool_pos_x = 1400;
text_y = [64, 208, 352, 496, 640, 784, 928];

//UI layout: ALU_Diagnostic.exe window (spr_alu_window) and ALU Check pop-up (spr_alu_dialog)
window_x = 190;
window_y = 60;
row_y = window_y + 160; //centre of the first table row
row_h = 88;
col_num = window_x + 40;
col_eq = window_x + 100;
col_ans = window_x + 440;
col_out = window_x + 780;
row_scale = 0.9;
dialog_x = 1268;
dialog_y = 320;
ui_green = make_color_rgb(120, 255, 170);
ui_dim = make_color_rgb(46, 107, 68);
ui_row_bg = make_color_rgb(13, 58, 28);

level_timers = [10, 10, 8, 8, 5];
var _fps = game_get_speed(gamespeed_fps);
timer = _fps * level_timers[global.level_number];

timebar_x = 80;
timebar_y = 140;
timebar_w = 40;
timebar_h = 240;
timebar_current = timer;
timebar_max = timebar_current;

failed_minigame = false;