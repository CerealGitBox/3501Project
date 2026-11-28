switch global.substate {
case SUBSTATE.IN_MINIGAME:
	var _pc = instance_find(obj_pc, 0);
	var _dt = delta_time / 1000000;

	if (!failed_minigame) {
		tracer_x += tracer_speed * _dt;
		if (tracer_x > box_x + box_w) {
			tracer_x = box_x;
		}
		array_push(tracer_prev_x, tracer_x);
		array_push(tracer_prev_y, tracer_y);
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
			
			switch (countdown_beat) {
				case 1:
					countdown_text = "3";
				break;
				case 2:
					countdown_text = "2";
				break;
				case 3:
					countdown_text = "1";
				break;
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
		parent_part.broken = false;
		parent_part.failed = true;
		_pc.parts_failed++;
		global.substate = SUBSTATE.IN_COMPUTER;
		transition_start(rm_pc, sq_fadeout, sq_fadein);
	}
break;
}