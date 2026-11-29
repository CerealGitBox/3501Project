//rhythm game
//player must press space on beat to recalibrate clock
//missing 2 or more times fails

parent_part = noone;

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

box_x = 900;
box_y = 180;
box_w = 1000;
box_h = 600;

tracer_x = box_x;
tracer_y = box_y+box_h - 50;
tracer_prev_x = [];
tracer_prev_y = [];

tracer_base_y = tracer_y;
tracer_speed = 250;
tracer_col = c_lime;

tracer_jump = 0;
tracer_jump_target = 0;

tracer_jump_height = 250;
tracer_jump_height_current = 0;
tracer_jump_timer = 0;
tracer_jump_duration = 0.15;
tracer_jump_speed = 12;

failed_minigame = false;