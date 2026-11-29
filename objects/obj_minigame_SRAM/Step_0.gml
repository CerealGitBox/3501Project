//TEST MODE: number keys pick the level; a finished round shows the result and restarts
//(instead of returning to the PC, which doesn't exist in a test room)
if (test_mode) {
	for (var _k = 0; _k < 5; _k++) {
		if (keyboard_check_pressed(ord(string(_k + 1)))) {
			global.level_number = _k;
			room_restart();
			exit;
		}
	}
	if (answers_submitted || timer <= 0) {
		var _passed = answers_submitted;
		if (answers_submitted) {
			for (var _i = 0; _i < questions_answered; _i++) {
				if (correct_answers[_i] != player_answers[_i]) _passed = false;
			}
		}
		if (_passed) show_message("TEST: PASSED - all 3 answers were correct");
		else if (answers_submitted) show_message("TEST: FAILED - at least one answer was wrong");
		else show_message("TEST: FAILED - time ran out");
		room_restart();
		exit;
	}
}

switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		var _pc = instance_find(obj_pc, 0);
		
		if (!answers_submitted) {
			if (timer > 0) {
				timer -= delta_time / 1000000;
				timebar_current = timer;
			} else failed_minigame = true;
		}
		
		if (!answers_submitted) {
			//yes, current hex is in cache
			if (point_in_rectangle(mouse_x, mouse_y, yes_button_x, button_y,
			yes_button_x+sprite_get_width(spr_mg_button_yes)*button_scale,
			button_y+sprite_get_height(spr_mg_button_yes)*button_scale)) {
				if (mouse_check_button_pressed(mb_left)) {
					timer = level_timers[global.level_number];
					array_push(player_answers, questions[questions_answered]);
					questions_answered++;
				}
			}
			//no, current hex is not in cache
			if (point_in_rectangle(mouse_x, mouse_y, no_button_x, button_y,
			no_button_x+sprite_get_width(spr_mg_button_no)*button_scale,
			button_y+sprite_get_height(spr_mg_button_no)*button_scale)) {
				if (mouse_check_button_pressed(mb_left)) {
					timer = level_timers[global.level_number];
					array_push(player_answers, "NULL");
					questions_answered++;
				}
			}
		} else { //answers submitted
			for (var i = 0; i < questions_answered; i++) {
				if (correct_answers[i] != player_answers[i] && !failed_minigame) {
					show_debug_message("FAILED");
					failed_minigame = true;
				}
			}
			if (!failed_minigame) {
				show_debug_message("MINIGAME WON");
				audio_play_sound(snd_mg_win, 1, false);
				parent_part.broken = false;
				_pc.parts_fixed++;
				global.substate = SUBSTATE.IN_COMPUTER;
				transition_start(rm_pc, sq_fadeout_white, sq_fadein_white);
			}
		}
		
		if (failed_minigame) {
			audio_play_sound(snd_mg_failed, 1, false);
			parent_part.broken = false;
			parent_part.failed = true;
			_pc.parts_failed++;
			global.substate = SUBSTATE.IN_COMPUTER;
			transition_start(rm_pc, sq_fadeout, sq_fadein);
		}
		
		if (questions_answered == array_length(questions)) answers_submitted = true;
		
	break;
}