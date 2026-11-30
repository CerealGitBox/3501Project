//rhythm game
//player must press space on beat to recalibrate clock
//missing 2 or more times fails

parent_part = noone;

//TEST MODE: lets this minigame run on its own in a test room (no main game running).
//Press 1-5 to pick a level. When a round ends it shows PASSED/FAILED on screen;
//press R or Enter to play again. Has no effect during the real game.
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

bpm_list = [120, 140, 160, 180, 200];
total_list = [8, 8, 8, 12, 12];
target_bpm = bpm_list[global.level_number];
beat_interval = (time_bpm_to_seconds(target_bpm));

total_beats = total_list[global.level_number];
perfect_beats = 0;
beats_hit = 0;
beats_missed = 0;
beats_completed = 0;

perfect_tolerance = 0.05;
tolerance = 0.15;
beat_registered = false;

elapsed_time = 0;
next_beat = 1;

preview_timer = 0;
preview_beat = 0;
preview_total = total_beats / 2;
preview_done = false;

countdown_timer = 0;
countdown_beat = 0;
countdown_total = total_beats / 2;
countdown_text = "";

checking_bpm = false;
beat_played = false;

//UI layout: the scope screen inside the Clock_Sync.exe window (spr_clock_window)
window_x = 340;
window_y = 120;
box_x = window_x + 30;
box_y = window_y + 64;
box_w = 1180;
box_h = 560;

tracer_x = box_x;
tracer_y = box_y+box_h - 50;
tracer_prev_x = [];
tracer_prev_y = [];

tracer_base_y = tracer_y;
tracer_speed = 250;
sweep_num = 1;  //UI: which trace sweep we're on (1 = listen + countdown, 2 = player tapping)
sweep_time = 0; //UI: seconds into the current sweep
tracer_col = c_lime;

tracer_jump = 0;
tracer_jump_target = 0;

tracer_jump_height = 250;
tracer_jump_height_current = 0;
tracer_jump_timer = 0;
tracer_jump_duration = 0.15;
tracer_jump_speed = 12;

failed_minigame = false;

//UI only: PERFECT / GOOD / MISS flash (read from what Step already does)
ui_seen_beats = 0;
ui_flash_text = "";
ui_flash_col = c_white;
ui_flash_timer = 0;
