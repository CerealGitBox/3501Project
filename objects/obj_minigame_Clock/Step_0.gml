//TEST MODE (only when the main game isn't running): keys 1-5 pick the level,
//R or Enter replays after a round ends
if (test_mode) {
	if (test_result != "") {
		if (keyboard_check_pressed(ord("R")) || keyboard_check_pressed(vk_enter)) room_restart();
		else {
			for (var _k = 1; _k <= 5; _k++) {
				if (keyboard_check_pressed(ord(string(_k)))) { global.level_number = _k - 1; room_restart(); }
			}
		}
		exit; //round is over: freeze the minigame
	}
	for (var _k = 1; _k <= 5; _k++) {
		if (keyboard_check_pressed(ord(string(_k)))) {
			global.level_number = _k - 1;
			room_restart();
			exit;
		}
	}
}

switch global.substate {
case SUBSTATE.IN_MINIGAME:
	var _pc = instance_find(obj_pc, 0);
	var _dt = delta_time / 1000000;

	if (!failed_minigame) {
		//UI: the trace makes two sweeps timed to the beats (instead of wrapping forever).
		//Sweep 1 = the game's pulses (listen + countdown), sweep 2 = the beats the player taps.
		//Each one reaches the right edge half a beat after its last beat; the second one stops there.
		sweep_time += _dt;
		var _len1 = (preview_total + countdown_total + 0.5) * beat_interval;
		var _len2 = total_beats * beat_interval;
		var _len = (sweep_num == 1) ? _len1 : _len2;
		if (sweep_num == 1 && sweep_time >= _len1) {
			sweep_num = 2;
			sweep_time -= _len1;
			_len = _len2;
			tracer_prev_x = [];
			tracer_prev_y = [];
		}
		tracer_x = box_x + box_w * min(sweep_time / _len, 1);
		if (sweep_time <= _len) {
			array_push(tracer_prev_x, tracer_x);
			array_push(tracer_prev_y, tracer_y);
		}
	}

	//preview
	if (!preview_done) {
		preview_timer += _dt;
		if (preview_timer >= beat_interval) {
			preview_timer -= beat_interval;
			preview_beat++;
			audio_play_sound(snd_beat, 1, false);
		
			tracer_jump_height_current = tracer_jump_height;
			tracer_jump_timer = tracer_jump_duration;
		
			if (preview_beat >= preview_total) {
				countdown_timer = 0;
				countdown_beat = 0;
				preview_done = true;
			}
		}
	}
	
	if (preview_done && !checking_bpm && countdown_beat < countdown_total) {
		countdown_timer += _dt;
		if (countdown_timer >= beat_interval) {
			countdown_timer -= beat_interval;
			countdown_beat++;
			audio_play_sound(snd_beat, 1, false);
			
			tracer_jump_height_current = tracer_jump_height;
			tracer_jump_timer = tracer_jump_duration;
			
			//count down on every countdown beat (3-2-1 on levels 1-3, 5-4-3-2-1 on levels 4-5);
			//the last countdown beat shows GO! below
			if (countdown_beat < countdown_total) {
				countdown_text = string(countdown_total - countdown_beat);
			}
			if (countdown_beat >= countdown_total) {
				checking_bpm = true;
				elapsed_time = 0;
				next_beat = 1;
				countdown_text = "GO!";
			}
		}
	}

	if (checking_bpm && !failed_minigame) {
		if (next_beat > 1) countdown_text = "";
		elapsed_time += _dt;
		var _target_time = next_beat * beat_interval;
		if (keyboard_check_pressed(vk_space)) {
			audio_play_sound(snd_beat, 1, false);
			var _error = abs(elapsed_time - _target_time);
		
			if (_error <= tolerance) {
				beats_hit++;
				beats_completed++;
				if (_error <= perfect_tolerance) {
					tracer_col = c_lime;
					show_debug_message("PERFECT");
					tracer_jump_height_current = tracer_jump_height;
					perfect_beats++;
				} else {
					show_debug_message("GOOD");
					tracer_col = c_yellow;
					tracer_jump_height_current = tracer_jump_height * 0.5;
				}
				tracer_jump_timer = tracer_jump_duration;
				next_beat++;
			}
		}
		_target_time = next_beat * beat_interval;
		if (elapsed_time > _target_time + tolerance) {
			tracer_col = c_red;
			show_debug_message("MISSED");
			beats_missed++;
			beats_completed++;
			next_beat++;
			tracer_jump_height_current = 0;
			if (beats_missed >= 2) {

				failed_minigame = true;
				checking_bpm = false;
			}
		}
		if (beats_completed >= total_beats && !failed_minigame) {
			checking_bpm = false;
			if (beats_missed < 2) {
				show_debug_message("WON");
				audio_play_sound(snd_mg_win, 1, false);
				if (test_mode) { test_finish("PASSED (level " + string(global.level_number + 1) + ")"); exit; }
				parent_part.broken = false;
				_pc.parts_fixed++;
				global.substate = SUBSTATE.IN_COMPUTER;
				transition_start(rm_pc, sq_fadeout_white, sq_fadein_white);
			} else {
				failed_minigame = true;
			}
		}
	}

	if (tracer_jump_timer > 0) {
		tracer_jump_timer -= _dt;
	} else {
		tracer_jump_height_current = 0;
	}
	var _target_y = tracer_base_y - tracer_jump_height_current;
	tracer_y = lerp(tracer_y, _target_y, min(1, tracer_jump_speed * _dt));

	if (failed_minigame) {
		show_debug_message("FAILED");
		audio_play_sound(snd_mg_failed, 1, false);
		if (test_mode) { test_finish("FAILED - 2 missed beats (level " + string(global.level_number + 1) + ")"); exit; }
		parent_part.broken = false;
		parent_part.failed = true;
		_pc.parts_failed++;
		global.substate = SUBSTATE.IN_COMPUTER;
		transition_start(rm_pc, sq_fadeout, sq_fadein);
	}
break;
}